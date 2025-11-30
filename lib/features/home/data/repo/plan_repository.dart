import 'package:supabase_flutter/supabase_flutter.dart';
import '../model/plan_model.dart';

/// Repository for fetching plans from Supabase
abstract class PlanRepository {
  Future<List<PlanModel>> getActivePlans();
  Future<PlanModel?> getPlanById(String id);
  Future<PlanModel?> getPlanByRazorpayId(String razorpayPlanId);
}

class PlanRepositoryImpl implements PlanRepository {
  final SupabaseClient _client;

  PlanRepositoryImpl(this._client);

  @override
  Future<List<PlanModel>> getActivePlans() async {
    try {
      final response = await _client
          .from('plans')
          .select()
          .eq('is_active', true)
          .order('price', ascending: true);

      return (response as List)
          .map((json) => PlanModel.fromJson(json))
          .toList();
    } catch (e) {
      return [];
    }
  }

  @override
  Future<PlanModel?> getPlanById(String id) async {
    try {
      final response = await _client
          .from('plans')
          .select()
          .eq('id', id)
          .maybeSingle();

      if (response != null) {
        return PlanModel.fromJson(response);
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  @override
  Future<PlanModel?> getPlanByRazorpayId(String razorpayPlanId) async {
    try {
      final response = await _client
          .from('plans')
          .select()
          .eq('razorpay_plan_id', razorpayPlanId)
          .maybeSingle();

      if (response != null) {
        return PlanModel.fromJson(response);
      }
      return null;
    } catch (e) {
      return null;
    }
  }
}
