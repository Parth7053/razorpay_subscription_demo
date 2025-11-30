import { createClient } from "https://esm.sh/@supabase/supabase-js@2";
const corsHeaders = {
  "Access-Control-Allow-Origin": "*",
  "Access-Control-Allow-Headers": "authorization, x-client-info, apikey, content-type"
};
Deno.serve(async (req)=>{
  if (req.method === "OPTIONS") {
    return new Response("ok", {
      headers: corsHeaders
    });
  }
  try {
    const { subscription_id, user_id } = await req.json();
    if (!subscription_id || !user_id) {
      return new Response(JSON.stringify({
        error: "subscription_id & user_id required"
      }), {
        status: 400,
        headers: corsHeaders
      });
    }
    const supabase = createClient(Deno.env.get("SUPABASE_URL"), Deno.env.get("SUPABASE_SERVICE_ROLE_KEY"));
    // 1️⃣ Prepare Razorpay auth header
    const keyId = Deno.env.get("RAZORPAY_KEY_ID");
    const keySecret = Deno.env.get("RAZORPAY_KEY_SECRET");
    const authHeader = btoa(`${keyId}:${keySecret}`);
    // 2️⃣ Call Razorpay cancel API (EXACT curl equivalent)
    const razorpayResponse = await fetch(`https://api.razorpay.com/v1/subscriptions/${subscription_id}/cancel`, {
      method: "POST",
      headers: {
        "Authorization": `Basic ${authHeader}`,
        "Content-Type": "application/json"
      },
      body: JSON.stringify({
        cancel_at_cycle_end: false // MUST be boolean
      })
    }).then((res)=>res.json());
    // Razorpay returned an error
    if (razorpayResponse.error) {
      console.error("RAZORPAY ERROR:", razorpayResponse.error);
      return new Response(JSON.stringify({
        error: "Razorpay cancellation failed",
        details: razorpayResponse.error.description
      }), {
        status: 500,
        headers: corsHeaders
      });
    }
    // 3️⃣ Update user_subscriptions
    await supabase.from("user_subscriptions").update({
      status: "cancelled",
      raw_payload: razorpayResponse
    }).eq("subscription_id", subscription_id);
    // 4️⃣ Update users table
    await supabase.from("users").update({
      subscription_status: "cancelled",
      current_plan_id: null,
      subscription_id: null,
      subscription_start: null,
      subscription_end: null
    }).eq("id", user_id);
    return new Response(JSON.stringify({
      success: true,
      message: "Subscription cancelled successfully",
      razorpay_response: razorpayResponse
    }), {
      status: 200,
      headers: corsHeaders
    });
  } catch (err) {
    console.error("UNHANDLED ERROR:", err);
    return new Response(JSON.stringify({
      error: "Internal server error",
      details: err?.message || err
    }), {
      status: 500,
      headers: corsHeaders
    });
  }
});
