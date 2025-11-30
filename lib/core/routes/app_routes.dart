import 'package:get/get.dart';
import '../../features/auth/presentation/login_page.dart';
import '../../features/auth/presentation/signup_page.dart';
import '../../features/auth/presentation/forgot_password_page.dart';
import '../../features/home/presentation/home_page.dart';
import '../../features/subscription/presentation/subscription_page.dart';
import '../bindings/app_bindings.dart';

class AppRoutes {
  // Auth routes
  static const String login = '/login';
  static const String signUp = '/sign-up';
  static const String forgotPassword = '/forgot-password';

  // Main routes
  static const String home = '/home';
  static const String subscription = '/subscription';

  static List<GetPage> routes = [
    // Auth
    GetPage(
      name: login,
      page: () => const LoginPage(),
      binding: LoginBinding(),
    ),
    GetPage(
      name: signUp,
      page: () => const SignUpPage(),
      binding: SignUpBinding(),
    ),
    GetPage(
      name: forgotPassword,
      page: () => const ForgotPasswordPage(),
      binding: ForgotPasswordBinding(),
    ),

    // Main
    GetPage(name: home, page: () => const HomePage(), binding: HomeBinding()),
    GetPage(
      name: subscription,
      page: () => const SubscriptionPage(),
      binding: SubscriptionBinding(),
    ),
  ];
}
