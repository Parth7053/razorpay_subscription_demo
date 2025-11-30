// supabase/functions/verify_payment/index.ts
import { createClient } from "https://esm.sh/@supabase/supabase-js@2";
import crypto from "npm:crypto-js@4.2.0";
const corsHeaders = {
  "Access-Control-Allow-Origin": "*",
  "Access-Control-Allow-Headers": "authorization, x-client-info, apikey, content-type"
};
Deno.serve(async (req)=>{
  if (req.method === "OPTIONS") return new Response("ok", {
    headers: corsHeaders
  });
  try {
    const body = await req.json();
    const { razorpay_payment_id, razorpay_subscription_id, razorpay_signature, user_id, plan_id } = body;
    if (!razorpay_payment_id || !razorpay_subscription_id || !razorpay_signature || !user_id || !plan_id) {
      return new Response(JSON.stringify({
        error: "Missing required fields."
      }), {
        status: 400,
        headers: {
          ...corsHeaders,
          "Content-Type": "application/json"
        }
      });
    }
    // INIT SUPABASE
    const supabase = createClient(Deno.env.get("SUPABASE_URL"), Deno.env.get("SUPABASE_SERVICE_ROLE_KEY"));
    // 1️⃣ VERIFY SIGNATURE
    const keySecret = Deno.env.get("RAZORPAY_KEY_SECRET");
    const generatedSignature = crypto.HmacSHA256(razorpay_payment_id + "|" + razorpay_subscription_id, keySecret).toString();
    if (generatedSignature !== razorpay_signature) {
      return new Response(JSON.stringify({
        error: "Invalid payment signature"
      }), {
        status: 400,
        headers: {
          ...corsHeaders,
          "Content-Type": "application/json"
        }
      });
    }
    // 2️⃣ Fetch plan for dates or plan config
    const { data: plan } = await supabase.from("plans").select("*").eq("id", plan_id).single();
    // Set subscription cycle (1 month)
    const startDate = new Date();
    const endDate = new Date();
    endDate.setMonth(endDate.getMonth() + 1);
    // 3️⃣ Update USERS table (current subscription snapshot)
    await supabase.from("users").update({
      current_plan_id: plan_id,
      subscription_id: razorpay_subscription_id,
      subscription_status: "active",
      subscription_start: startDate.toISOString(),
      subscription_end: endDate.toISOString()
    }).eq("id", user_id);
    // 4️⃣ Update user_subscriptions table
    await supabase.from("user_subscriptions").update({
      status: "active",
      start_date: startDate.toISOString(),
      end_date: endDate.toISOString()
    }).eq("subscription_id", razorpay_subscription_id);
    return new Response(JSON.stringify({
      success: true,
      message: "Payment verified and subscription activated."
    }), {
      status: 200,
      headers: {
        ...corsHeaders,
        "Content-Type": "application/json"
      }
    });
  } catch (err) {
    return new Response(JSON.stringify({
      error: err.message
    }), {
      status: 500,
      headers: {
        ...corsHeaders,
        "Content-Type": "application/json"
      }
    });
  }
});
