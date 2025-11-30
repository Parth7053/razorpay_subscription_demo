import 'package:get/get.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../core/constants/app_config.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/services/supabase_service.dart';
import '../../../core/services/razorpay_service.dart';
import '../../../core/utils/app_snackbar.dart';
import '../../auth/data/model/user_model.dart';
import '../../home/data/model/plan_model.dart';
import '../../home/data/repo/plan_repository.dart';
import '../data/repo/subscription_repository.dart';

class SubscriptionController extends GetxController {
  final PlanRepository _planRepository = PlanRepositoryImpl(
    Supabase.instance.client,
  );
  final SubscriptionRepository _subscriptionRepository =
      SubscriptionRepositoryImpl(Supabase.instance.client);
  final SupabaseService _supabaseService = Get.find<SupabaseService>();
  final RazorpayService _razorpayService = Get.find<RazorpayService>();

  final RxBool isLoading = false.obs;
  final RxBool isSubscribing = false.obs;
  final RxList<PlanModel> plans = <PlanModel>[].obs;
  final RxString errorMessage = ''.obs;

  // Current user subscription data
  final Rxn<UserModel> currentUser = Rxn<UserModel>();

  // Store current plan and subscription for payment
  PlanModel? _currentPlan;
  String? _currentSubscriptionId;

  @override
  void onInit() {
    super.onInit();
    loadPlans();
    _fetchCurrentUser();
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
      }
    } catch (e) {
      // Handle error silently
    }
  }

  /// Check if a plan is the user's current active plan
  bool isCurrentPlan(String planId) {
    final user = currentUser.value;
    return user?.currentPlanId == planId && user?.hasActiveSubscription == true;
  }

  Future<void> loadPlans() async {
    isLoading.value = true;
    errorMessage.value = '';

    try {
      final result = await _planRepository.getActivePlans();
      plans.value = result;
      await _fetchCurrentUser();
    } catch (e) {
      errorMessage.value = AppStrings.failedToLoadPlans;
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> subscribeToPlan(PlanModel plan) async {
    final user = _supabaseService.user;
    if (user == null) {
      AppSnackbar.showError(message: AppStrings.pleaseLoginToSubscribe);
      return;
    }

    _currentPlan = plan;
    isSubscribing.value = true;

    try {
      AppSnackbar.showInfo(
        title: AppStrings.processing,
        message:
            '${AppStrings.creatingSubscription} ${plan.name} ${AppStrings.plan}...',
      );

      final response = await _subscriptionRepository.createSubscription(
        userId: user.id,
        planId: plan.id,
      );

      // Handle the response from Edge Function
      // Response format: { subscription_id, status, existing, razorpay_response }
      final subscriptionId = response['subscription_id'] as String?;
      final status = response['status'] as String?;

      if (subscriptionId != null && status == 'created') {
        _currentSubscriptionId = subscriptionId;
        _handlePayment(subscriptionId: subscriptionId);
      } else if (response['existing'] == true) {
        AppSnackbar.showInfo(message: AppStrings.alreadyHaveActiveSubscription);
        isSubscribing.value = false;
      } else {
        AppSnackbar.showError(
          message: response['message'] ?? AppStrings.failedToCreateSubscription,
        );
        isSubscribing.value = false;
      }
    } catch (e) {
      AppSnackbar.showError(
        message: '${AppStrings.failedToCreateSubscription}: ${e.toString()}',
      );
      isSubscribing.value = false;
    }
  }

  void _handlePayment({required String subscriptionId}) {
    // Get user details for prefill
    final user = _supabaseService.user;
    final userEmail = user?.email ?? '';
    final userName = user?.userMetadata?['full_name'] as String? ?? '';
    final userPhone = user?.userMetadata?['phone'] as String? ?? '';

    // Open Razorpay checkout
    _razorpayService.openSubscriptionCheckout(
      keyId: AppConfig.razorpayKeyId,
      subscriptionId: subscriptionId,
      name: _currentPlan?.name ?? AppStrings.subscription,
      description: _currentPlan?.description ?? AppStrings.subscriptionPayment,
      customerName: userName,
      customerEmail: userEmail,
      customerPhone: userPhone,
      onSuccess: _onPaymentSuccess,
      onError: _onPaymentError,
    );
  }

  Future<void> _onPaymentSuccess(PaymentSuccessResponse response) async {
    try {
      AppSnackbar.showInfo(
        title: AppStrings.verifying,
        message: AppStrings.verifyingPayment,
      );

      final userId = _supabaseService.user?.id;
      if (userId == null || _currentPlan == null) {
        throw Exception(AppStrings.userOrPlanNotFound);
      }

      final result = await _subscriptionRepository.verifyPayment(
        razorpayPaymentId: response.paymentId ?? '',
        razorpaySubscriptionId: _currentSubscriptionId ?? '',
        razorpaySignature: response.signature ?? '',
        userId: userId,
        planId: _currentPlan!.id,
      );

      if (result['success'] == true) {
        AppSnackbar.showSuccess(
          title: AppStrings.success,
          message: AppStrings.subscriptionActivated,
        );
      } else {
        AppSnackbar.showError(
          title: AppStrings.verificationFailed,
          message: result['message'] ?? AppStrings.paymentVerificationFailed,
        );
      }
    } catch (e) {
      AppSnackbar.showError(
        title: AppStrings.error,
        message: '${AppStrings.paymentVerificationFailed}: ${e.toString()}',
      );
    } finally {
      isSubscribing.value = false;
      _currentSubscriptionId = null;
      loadPlans();
    }
  }

  void _onPaymentError(PaymentFailureResponse response) {
    isSubscribing.value = false;
    final errorMsg = _razorpayService.getErrorMessage(response.code ?? 0);
    AppSnackbar.showError(title: AppStrings.paymentFailed, message: errorMsg);
  }
}
