import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../constants/supabase_config.dart';

/// Service for managing Supabase client and authentication state
class SupabaseService extends GetxService {
  static SupabaseService get to => Get.find<SupabaseService>();

  late final SupabaseClient _client;

  /// Supabase client instance
  SupabaseClient get client => _client;

  /// Observable current user
  final Rx<User?> currentUser = Rx<User?>(null);

  /// Observable login state
  final RxBool isLoggedIn = false.obs;

  /// Initialize Supabase and return service instance
  static Future<SupabaseService> init() async {
    await Supabase.initialize(
      url: SupabaseConfig.supabaseUrl,
      anonKey: SupabaseConfig.supabaseAnonKey,
    );
    return SupabaseService();
  }

  @override
  void onInit() {
    super.onInit();
    _client = Supabase.instance.client;

    // Check initial session
    _checkInitialSession();

    // Listen to auth state changes
    _listenToAuthChanges();
  }

  void _checkInitialSession() {
    final session = _client.auth.currentSession;
    if (session != null) {
      currentUser.value = session.user;
      isLoggedIn.value = true;
    }
  }

  void _listenToAuthChanges() {
    _client.auth.onAuthStateChange.listen((data) {
      final AuthChangeEvent event = data.event;
      final Session? session = data.session;

      switch (event) {
        case AuthChangeEvent.signedIn:
          currentUser.value = session?.user;
          isLoggedIn.value = true;
          break;
        case AuthChangeEvent.signedOut:
          currentUser.value = null;
          isLoggedIn.value = false;
          break;
        case AuthChangeEvent.tokenRefreshed:
          currentUser.value = session?.user;
          break;
        default:
          break;
      }
    });
  }

  /// Check if user is authenticated
  bool get isAuthenticated => _client.auth.currentSession != null;

  /// Get current user
  User? get user => _client.auth.currentUser;

  /// Get current session
  Session? get session => _client.auth.currentSession;
}
