// supabase/functions/create_subscription/index.ts
// 1. Use 'npm:' specifier for Razorpay. This is the most stable way to use it in Supabase.
import Razorpay from "npm:razorpay@2.9.2";
import { createClient } from "https://esm.sh/@supabase/supabase-js@2";
// CORS headers to allow requests from your frontend
const corsHeaders = {
  'Access-Control-Allow-Origin': '*',
  'Access-Control-Allow-Headers': 'authorization, x-client-info, apikey, content-type'
};
Deno.serve(async (req)=>{
  // 1. Handle CORS Preflight Request
  if (req.method === 'OPTIONS') {
    return new Response('ok', {
      headers: corsHeaders
    });
  }
  try {
    // 2. Parse Request Body
    // check if body exists to avoid "Unexpected end of JSON input"
    if (!req.body) {
      return new Response(JSON.stringify({
        error: "Request body is empty"
      }), {
        status: 400,
        headers: {
          ...corsHeaders,
          'Content-Type': 'application/json'
        }
      });
    }
    const { user_id, plan_id } = await req.json();
    // Validate inputs
    if (!user_id || !plan_id) {
      return new Response(JSON.stringify({
        error: "Missing user_id or plan_id"
      }), {
        status: 400,
        headers: {
          ...corsHeaders,
          'Content-Type': 'application/json'
        }
      });
    }
    // 3. Initialize Supabase Client
    const supabase = createClient(Deno.env.get("SUPABASE_URL") ?? "", Deno.env.get("SUPABASE_SERVICE_ROLE_KEY") ?? "");
    // 4. Check for Existing Subscription
    const { data: existing } = await supabase.from("user_subscriptions").select("*").eq("user_id", user_id).eq("plan_id", plan_id).in("status", [
      "created",
      "active",
      "pending"
    ]).maybeSingle();
    if (existing) {
      return new Response(JSON.stringify({
        message: "Subscription already exists",
        subscription_id: existing.subscription_id,
        status: existing.status,
        existing: true
      }), {
        status: 200,
        headers: {
          ...corsHeaders,
          'Content-Type': 'application/json'
        }
      });
    }
    // 5. Fetch Plan Details from Database
    const { data: plan, error: planErr } = await supabase.from("plans").select("*").eq("id", plan_id).single();
    if (planErr || !plan) {
      return new Response(JSON.stringify({
        error: "Plan not found in database"
      }), {
        status: 404,
        headers: {
          ...corsHeaders,
          'Content-Type': 'application/json'
        }
      });
    }
    // 6. Initialize Razorpay API
    const razorpay = new Razorpay({
      key_id: Deno.env.get("RAZORPAY_KEY_ID") ?? "",
      key_secret: Deno.env.get("RAZORPAY_KEY_SECRET") ?? ""
    });
    // 7. Create Subscription via Razorpay API
    // Docs: https://razorpay.com/docs/api/subscriptions/#create-a-subscription
    const subscription = await razorpay.subscriptions.create({
      plan_id: plan.razorpay_plan_id,
      total_count: 12,
      quantity: 1,
      customer_notify: 1,
      addons: [],
      notes: {
        user_id: user_id,
        internal_plan_id: plan_id
      }
    });
    // 8. Save to Database
    const { error: insertError } = await supabase.from("user_subscriptions").insert({
      user_id: user_id,
      plan_id: plan_id,
      subscription_id: subscription.id,
      status: "created",
      start_date: subscription.start_at ? new Date(subscription.start_at * 1000).toISOString() : null,
      end_date: subscription.end_at ? new Date(subscription.end_at * 1000).toISOString() : null,
      total_cycles: subscription.total_count
    });
    if (insertError) {
      throw new Error(`Database insert failed: ${insertError.message}`);
    }
    // 9. Success Response
    return new Response(JSON.stringify({
      subscription_id: subscription.id,
      status: "created",
      existing: false,
      razorpay_response: subscription // sending full object back for debugging if needed
    }), {
      status: 200,
      headers: {
        ...corsHeaders,
        'Content-Type': 'application/json'
      }
    });
  } catch (err) {
    console.error("Function Error:", err);
    return new Response(JSON.stringify({
      error: err.message || "Internal Server Error"
    }), {
      status: 500,
      headers: {
        ...corsHeaders,
        'Content-Type': 'application/json'
      }
    });
  }
});
