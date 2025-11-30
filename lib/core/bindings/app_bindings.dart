import 'package:get/get.dart';
import '../../features/auth/controller/login_controller.dart';
import '../../features/auth/controller/signup_controller.dart';
import '../../features/auth/controller/forgot_password_controller.dart';
import '../../features/home/controller/home_controller.dart';
import '../../features/subscription/controller/subscription_controller.dart';

/// Binding for Login page
class LoginBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LoginController>(() => LoginController(), fenix: true);
  }
}

/// Binding for SignUp page
class SignUpBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SignUpController>(() => SignUpController(), fenix: true);
  }
}

/// Binding for Forgot Password page
class ForgotPasswordBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ForgotPasswordController>(
      () => ForgotPasswordController(),
      fenix: true,
    );
  }
}

/// Binding for Home page
class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<HomeController>(() => HomeController(), fenix: true);
  }
}

/// Binding for Subscription page
class SubscriptionBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SubscriptionController>(
      () => SubscriptionController(),
      fenix: true,
    );
  }
}
