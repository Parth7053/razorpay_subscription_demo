/// Plan model matching Supabase plans table schema
class PlanModel {
  final String id;
  final String razorpayPlanId;
  final String name;
  final int price;
  final int amountInPaisa;
  final String period;
  final int interval;
  final String? description;
  final List<String> features;
  final bool isActive;
  final DateTime createdAt;

  const PlanModel({
    required this.id,
    required this.razorpayPlanId,
    required this.name,
    required this.price,
    required this.amountInPaisa,
    this.period = 'monthly',
    this.interval = 1,
    this.description,
    this.features = const [],
    this.isActive = true,
    required this.createdAt,
  });

  /// Create PlanModel from Supabase JSON response
  factory PlanModel.fromJson(Map<String, dynamic> json) {
    // Parse features from JSONB
    List<String> parseFeatures(dynamic featuresJson) {
      if (featuresJson == null) return [];
      if (featuresJson is List) {
        return featuresJson.map((e) => e.toString()).toList();
      }
      return [];
    }

    return PlanModel(
      id: json['id'] as String,
      razorpayPlanId: json['razorpay_plan_id'] as String,
      name: json['name'] as String,
      price: json['price'] as int,
      amountInPaisa: json['amount_in_paisa'] as int,
      period: json['period'] as String? ?? 'monthly',
      interval: json['interval'] as int? ?? 1,
      description: json['description'] as String?,
      features: parseFeatures(json['features']),
      isActive: json['is_active'] as bool? ?? true,
      createdAt: DateTime.parse(json['created_at'] as String),
    );
  }

  /// Convert PlanModel to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'razorpay_plan_id': razorpayPlanId,
      'name': name,
      'price': price,
      'amount_in_paisa': amountInPaisa,
      'period': period,
      'interval': interval,
      'description': description,
      'features': features,
      'is_active': isActive,
      'created_at': createdAt.toIso8601String(),
    };
  }

  /// Get formatted price string
  String get formattedPrice => '₹$price';

  /// Get period display text
  String get periodText {
    if (interval == 1) {
      return period;
    }
    return '$interval $period';
  }

  /// Get full price text (e.g., "₹499/monthly")
  String get priceText => '$formattedPrice/$periodText';

  @override
  String toString() {
    return 'PlanModel(id: $id, name: $name, price: $price, period: $period)';
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PlanModel && runtimeType == other.runtimeType && id == other.id;

  @override
  int get hashCode => id.hashCode;
}
