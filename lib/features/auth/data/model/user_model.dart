/// User model matching Supabase users table schema
class UserModel {
  final String id;
  final String authId;
  final String? fullName;
  final String email;
  final String? avatarUrl;
  final String? phone;
  final String? razorpayCustomerId;
  final String? currentPlanId;
  final String subscriptionStatus;
  final String? subscriptionId;
  final DateTime? subscriptionStart;
  final DateTime? subscriptionEnd;
  final bool isActive;
  final DateTime createdAt;

  const UserModel({
    required this.id,
    required this.authId,
    this.fullName,
    required this.email,
    this.avatarUrl,
    this.phone,
    this.razorpayCustomerId,
    this.currentPlanId,
    this.subscriptionStatus = 'none',
    this.subscriptionId,
    this.subscriptionStart,
    this.subscriptionEnd,
    this.isActive = true,
    required this.createdAt,
  });

  /// Create UserModel from Supabase JSON response
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as String,
      authId: json['auth_id'] as String,
      fullName: json['full_name'] as String?,
      email: json['email'] as String,
      avatarUrl: json['avatar_url'] as String?,
      phone: json['phone'] as String?,
      razorpayCustomerId: json['razorpay_customer_id'] as String?,
      currentPlanId: json['current_plan_id'] as String?,
      subscriptionStatus: json['subscription_status'] as String? ?? 'none',
      subscriptionId: json['subscription_id'] as String?,
      subscriptionStart: json['subscription_start'] != null
          ? DateTime.parse(json['subscription_start'] as String)
          : null,
      subscriptionEnd: json['subscription_end'] != null
          ? DateTime.parse(json['subscription_end'] as String)
          : null,
      isActive: json['is_active'] as bool? ?? true,
      createdAt: DateTime.parse(json['created_at'] as String),
    );
  }

  /// Convert UserModel to JSON for Supabase insert/update
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'auth_id': authId,
      'full_name': fullName,
      'email': email,
      'avatar_url': avatarUrl,
      'phone': phone,
      'razorpay_customer_id': razorpayCustomerId,
      'current_plan_id': currentPlanId,
      'subscription_status': subscriptionStatus,
      'subscription_id': subscriptionId,
      'subscription_start': subscriptionStart?.toIso8601String(),
      'subscription_end': subscriptionEnd?.toIso8601String(),
      'is_active': isActive,
      'created_at': createdAt.toIso8601String(),
    };
  }

  /// Create a new user record (without id - let Supabase generate)
  Map<String, dynamic> toInsertJson() {
    return {
      'auth_id': authId,
      'full_name': fullName,
      'email': email,
      'avatar_url': avatarUrl,
      'phone': phone,
      'subscription_status': subscriptionStatus,
      'is_active': isActive,
    };
  }

  /// Check if user has an active subscription
  bool get hasActiveSubscription =>
      subscriptionStatus == 'active' &&
      subscriptionEnd != null &&
      subscriptionEnd!.isAfter(DateTime.now());

  /// Copy with method for updating user
  UserModel copyWith({
    String? id,
    String? authId,
    String? fullName,
    String? email,
    String? avatarUrl,
    String? phone,
    String? razorpayCustomerId,
    String? currentPlanId,
    String? subscriptionStatus,
    String? subscriptionId,
    DateTime? subscriptionStart,
    DateTime? subscriptionEnd,
    bool? isActive,
    DateTime? createdAt,
  }) {
    return UserModel(
      id: id ?? this.id,
      authId: authId ?? this.authId,
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      phone: phone ?? this.phone,
      razorpayCustomerId: razorpayCustomerId ?? this.razorpayCustomerId,
      currentPlanId: currentPlanId ?? this.currentPlanId,
      subscriptionStatus: subscriptionStatus ?? this.subscriptionStatus,
      subscriptionId: subscriptionId ?? this.subscriptionId,
      subscriptionStart: subscriptionStart ?? this.subscriptionStart,
      subscriptionEnd: subscriptionEnd ?? this.subscriptionEnd,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  String toString() {
    return 'UserModel(id: $id, email: $email, fullName: $fullName, subscriptionStatus: $subscriptionStatus)';
  }
}
