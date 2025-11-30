import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';
import '../constants/app_strings.dart';

/// Callback type definitions
typedef PaymentSuccessCallback = void Function(PaymentSuccessResponse response);
typedef PaymentErrorCallback = void Function(PaymentFailureResponse response);

/// Simple Razorpay service for subscription payments
class RazorpayService extends GetxService {
  late Razorpay _razorpay;

  PaymentSuccessCallback? _onPaymentSuccess;
  PaymentErrorCallback? _onPaymentError;

  @override
  void onInit() {
    super.onInit();
    _razorpay = Razorpay();
    _razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, _handlePaymentSuccess);
    _razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, _handlePaymentError);
    _razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET, _handleExternalWallet);
  }

  @override
  void onClose() {
    _razorpay.clear();
    super.onClose();
  }

  /// Open Razorpay checkout for subscription
  void openSubscriptionCheckout({
    required String keyId,
    required String subscriptionId,
    required String name,
    required String description,
    required String customerName,
    required String customerEmail,
    required String customerPhone,
    String themeColor = '#6C63FF',
    PaymentSuccessCallback? onSuccess,
    PaymentErrorCallback? onError,
  }) {
    _onPaymentSuccess = onSuccess;
    _onPaymentError = onError;

    final options = {
      'key': keyId,
      'subscription_id': subscriptionId,
      'name': name,
      'description': description,
      'prefill': {
        'name': customerName,
        'email': customerEmail,
        'contact': customerPhone,
      },
      'theme': {'color': themeColor},
    };

    try {
      _razorpay.open(options);
    } catch (e) {
      debugPrint('Razorpay Error: $e');
      _onPaymentError?.call(
        PaymentFailureResponse(Razorpay.UNKNOWN_ERROR, e.toString(), null),
      );
    }
  }

  void _handlePaymentSuccess(PaymentSuccessResponse response) {
    debugPrint('Payment Success: ${response.paymentId}');
    _onPaymentSuccess?.call(response);
    _clearCallbacks();
  }

  void _handlePaymentError(PaymentFailureResponse response) {
    debugPrint('Payment Error: ${response.code} - ${response.message}');
    _onPaymentError?.call(response);
    _clearCallbacks();
  }

  void _handleExternalWallet(ExternalWalletResponse response) {
    debugPrint('External Wallet: ${response.walletName}');
  }

  void _clearCallbacks() {
    _onPaymentSuccess = null;
    _onPaymentError = null;
  }

  /// Get error message from error code
  String getErrorMessage(int code) {
    switch (code) {
      case Razorpay.NETWORK_ERROR:
        return AppStrings.networkError;
      case Razorpay.INVALID_OPTIONS:
        return AppStrings.invalidPaymentOptions;
      case Razorpay.PAYMENT_CANCELLED:
        return AppStrings.paymentCancelled;
      default:
        return AppStrings.paymentFailedTryAgain;
    }
  }
}
