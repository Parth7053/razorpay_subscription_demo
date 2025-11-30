import 'package:supabase_flutter/supabase_flutter.dart';

/// Repository for subscription operations with Supabase Edge Functions
abstract class SubscriptionRepository {
  /// Create a new subscription via Supabase Edge Function
  Future<Map<String, dynamic>> createSubscription({
    required String userId,
    required String planId,
  });

  /// Verify payment after successful Razorpay checkout
  Future<Map<String, dynamic>> verifyPayment({
    required String razorpayPaymentId,
    required String razorpaySubscriptionId,
    required String razorpaySignature,
    required String userId,
    required String planId,
  });

  /// Cancel an existing subscription
  Future<Map<String, dynamic>> cancelSubscription({
    required String subscriptionId,
    required String userId,
  });

  /// Get user's current subscription status
  Future<Map<String, dynamic>?> getSubscriptionStatus({required String userId});
}

class SubscriptionRepositoryImpl implements SubscriptionRepository {
  final SupabaseClient _client;

  SubscriptionRepositoryImpl(this._client);

  /// Helper to safely convert response data to Map
  Map<String, dynamic> _parseResponse(dynamic data) {
    if (data == null) {
      return {'success': false, 'error': 'No response data'};
    }
    if (data is Map<String, dynamic>) {
      return data;
    }
    if (data is Map) {
      return Map<String, dynamic>.from(data);
    }
    return {
      'success': false,
      'error': 'Invalid response format',
      'raw': data.toString(),
    };
  }

  @override
  Future<Map<String, dynamic>> createSubscription({
    required String userId,
    required String planId,
  }) async {
    final response = await _client.functions.invoke(
      'create_subscription',
      body: {'user_id': userId, 'plan_id': planId},
    );

    final data = _parseResponse(response.data);

    if (response.status != 200) {
      throw Exception(
        'Subscription creation failed: ${data['error'] ?? 'Unknown error'}',
      );
    }

    return data;
  }

  @override
  Future<Map<String, dynamic>> verifyPayment({
    required String razorpayPaymentId,
    required String razorpaySubscriptionId,
    required String razorpaySignature,
    required String userId,
    required String planId,
  }) async {
    final response = await _client.functions.invoke(
      'verify_payment',
      body: {
        'razorpay_payment_id': razorpayPaymentId,
        'razorpay_subscription_id': razorpaySubscriptionId,
        'razorpay_signature': razorpaySignature,
        'user_id': userId,
        'plan_id': planId,
      },
    );

    final data = _parseResponse(response.data);

    if (response.status != 200) {
      throw Exception(
        'Payment verification failed: ${data['error'] ?? 'Unknown error'}',
      );
    }

    return data;
  }

  @override
  Future<Map<String, dynamic>> cancelSubscription({
    required String subscriptionId,
    required String userId,
  }) async {
    final response = await _client.functions.invoke(
      'cancel_subscription',
      body: {'subscription_id': subscriptionId, 'user_id': userId},
    );

    final data = _parseResponse(response.data);

    if (response.status != 200) {
      throw Exception(
        'Subscription cancellation failed: ${data['error'] ?? 'Unknown error'}',
      );
    }

    return data;
  }

  @override
  Future<Map<String, dynamic>?> getSubscriptionStatus({
    required String userId,
  }) async {
    try {
      final response = await _client
          .from('users')
          .select(
            'subscription_status, subscription_id, subscription_start, subscription_end, current_plan_id',
          )
          .eq('auth_id', userId)
          .maybeSingle();

      return response;
    } catch (e) {
      return null;
    }
  }
}
