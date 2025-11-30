import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/routes/app_routes.dart';
import '../../../core/services/supabase_service.dart';
import '../../../core/utils/app_snackbar.dart';
import '../../auth/data/model/user_model.dart';
import '../../auth/data/repo/auth_repository.dart';
import '../../subscription/data/repo/subscription_repository.dart';
import '../data/model/plan_model.dart';
import '../data/repo/plan_repository.dart';

class HomeController extends GetxController {
  final AuthRepository _authRepository = AuthRepositoryImpl();
  final PlanRepository _planRepository = PlanRepositoryImpl(
    Supabase.instance.client,
  );
  final SupabaseService _supabaseService = Get.find<SupabaseService>();
  final SubscriptionRepository _subscriptionRepository =
      SubscriptionRepositoryImpl(Supabase.instance.client);

  final RxList<PlanModel> plans = <PlanModel>[].obs;
  final RxBool isLoading = false.obs;
  final RxBool isCancelling = false.obs;
  final RxString errorMessage = ''.obs;

  // User data with realtime updates
  final Rxn<UserModel> currentUser = Rxn<UserModel>();
  final Rxn<PlanModel> currentPlan = Rxn<PlanModel>();

  RealtimeChannel? _userChannel;

  @override
  void onInit() {
    super.onInit();
    fetchPlans();
    _fetchCurrentUser();
    _subscribeToUserUpdates();
  }

  @override
  void onClose() {
    _userChannel?.unsubscribe();
    super.onClose();
  }

  Future<void> _fetchCurrentUser() async {
    final userId = _supabaseService.user?.id;
    if (userId == null) return;

    try {
      final response = await Supabase.instance.client
          .from('users')
          .select()
          .eq('id', userId)
          .maybeSingle();

      if (response != null) {
        currentUser.value = UserModel.fromJson(response);
        _fetchCurrentPlan();
      }
    } catch (e) {
      // Handle error silently
    }
  }

  Future<void> _fetchCurrentPlan() async {
    final planId = currentUser.value?.currentPlanId;
    if (planId == null) {
      currentPlan.value = null;
      return;
    }

    try {
      final plan = plans.firstWhereOrNull((p) => p.id == planId);
      if (plan != null) {
        currentPlan.value = plan;
      } else {
        // Fetch from database if not in plans list
        final response = await Supabase.instance.client
            .from('plans')
            .select()
            .eq('id', planId)
            .maybeSingle();

        if (response != null) {
          currentPlan.value = PlanModel.fromJson(response);
        }
      }
    } catch (e) {
      // Handle error silently
    }
  }

  void _subscribeToUserUpdates() {
    final userId = _supabaseService.user?.id;
    if (userId == null) return;

    _userChannel = Supabase.instance.client
        .channel('user-updates-$userId')
        .onPostgresChanges(
          event: PostgresChangeEvent.update,
          schema: 'public',
          table: 'users',
          filter: PostgresChangeFilter(
            type: PostgresChangeFilterType.eq,
            column: 'id',
            value: userId,
          ),
          callback: (payload) {
            final newRecord = payload.newRecord;
            if (newRecord.isNotEmpty) {
              currentUser.value = UserModel.fromJson(newRecord);
              _fetchCurrentPlan();
            }
          },
        )
        .subscribe();
  }

  Future<void> fetchPlans() async {
    isLoading.value = true;
    errorMessage.value = '';

    try {
      final result = await _planRepository.getActivePlans();
      plans.value = result;
    } catch (e) {
      errorMessage.value = AppStrings.failedToLoadPlans;
    } finally {
      isLoading.value = false;
    }
  }

  void navigateToSubscriptions() {
    Get.toNamed(AppRoutes.subscription);
  }

  Future<void> cancelSubscription() async {
    final user = currentUser.value;
    final subscriptionId = user?.subscriptionId;
    final userId = _supabaseService.user?.id;

    if (subscriptionId == null || userId == null) {
      AppSnackbar.showError(message: AppStrings.noActiveSubscription);
      return;
    }

    isCancelling.value = true;

    try {
      final result = await _subscriptionRepository.cancelSubscription(
        subscriptionId: subscriptionId,
        userId: userId,
      );

      if (result['success'] == true) {
        AppSnackbar.showSuccess(
          title: AppStrings.cancelled,
          message: AppStrings.subscriptionCancelled,
        );
      } else {
        AppSnackbar.showError(
          message: result['message'] ?? AppStrings.failedToCancelSubscription,
        );
      }
    } catch (e) {
      AppSnackbar.showError(
        message: '${AppStrings.failedToCancelSubscription}: ${e.toString()}',
      );
    } finally {
      isCancelling.value = false;
    }
  }

  Future<void> logout() async {
    final result = await _authRepository.signOut();
    if (result.success) {
      Get.offAllNamed(AppRoutes.login);
    }
  }
}
