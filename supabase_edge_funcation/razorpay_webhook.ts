// supabase/functions/razorpay_webhook/index.ts
import { createClient } from "https://esm.sh/@supabase/supabase-js@2";
import crypto from "npm:crypto-js@4.2.0";
// CORS not required for webhooks
const OK_HEADERS = {
  "Content-Type": "application/json"
};
Deno.serve(async (req)=>{
  try {
    const payload = await req.text();
    const signature = req.headers.get("x-razorpay-signature");
    if (!signature) {
      return new Response(JSON.stringify({
        error: "Missing signature"
      }), {
        status: 400,
        headers: OK_HEADERS
      });
    }
    // 1️⃣ Verify Webhook Signature
    const secret = Deno.env.get("RAZORPAY_WEBHOOK_SECRET");
    const expected = crypto.HmacSHA256(payload, secret).toString();
    if (expected !== signature) {
      return new Response(JSON.stringify({
        error: "Invalid signature"
      }), {
        status: 401,
        headers: OK_HEADERS
      });
    }
    // Parse JSON after signature validation
    const event = JSON.parse(payload);
    // INIT Supabase
    const supabase = createClient(Deno.env.get("SUPABASE_URL"), Deno.env.get("SUPABASE_SERVICE_ROLE_KEY"));
    const eventType = event.event;
    const subscription = event.payload.subscription?.entity;
    const payment = event.payload.payment?.entity;
    // Extract values
    const subscriptionId = subscription?.id;
    const status = subscription?.status;
    // Extract our own metadata (we set in create_subscription function)
    const userId = subscription?.notes?.user_id;
    const internalPlanId = subscription?.notes?.internal_plan_id;
    // Helpers
    const iso = (t)=>t ? new Date(t * 1000).toISOString() : null;
    // 2️⃣ Handle subscription events
    if (eventType === "subscription.activated") {
      // Update user table
      await supabase.from("users").update({
        current_plan_id: internalPlanId,
        subscription_status: "active",
        subscription_id: subscriptionId,
        subscription_start: iso(subscription.start_at),
        subscription_end: iso(subscription.current_end)
      }).eq("id", userId);
      // Update subscription history table
      await supabase.from("user_subscriptions").update({
        status: "active",
        start_date: iso(subscription.start_at),
        end_date: iso(subscription.current_end),
        raw_payload: event
      }).eq("subscription_id", subscriptionId);
    }
    if (eventType === "subscription.charged") {
      // Auto-renewal success
      await supabase.from("user_subscriptions").update({
        status: "active",
        end_date: iso(subscription.current_end),
        payment_count: subscription.total_count,
        raw_payload: event
      }).eq("subscription_id", subscriptionId);
      await supabase.from("users").update({
        subscription_status: "active",
        subscription_end: iso(subscription.current_end)
      }).eq("id", userId);
    }
    if (eventType === "subscription.completed") {
      await supabase.from("users").update({
        subscription_status: "completed"
      }).eq("id", userId);
      await supabase.from("user_subscriptions").update({
        status: "completed",
        raw_payload: event
      }).eq("subscription_id", subscriptionId);
    }
    if (eventType === "subscription.paused") {
      await supabase.from("users").update({
        subscription_status: "paused"
      }).eq("id", userId);
      await supabase.from("user_subscriptions").update({
        status: "paused",
        raw_payload: event
      }).eq("subscription_id", subscriptionId);
    }
    if (eventType === "subscription.cancelled") {
      await supabase.from("users").update({
        current_plan_id: null,
        subscription_status: "cancelled"
      }).eq("id", userId);
      await supabase.from("user_subscriptions").update({
        status: "cancelled",
        raw_payload: event
      }).eq("subscription_id", subscriptionId);
    }
    // 3️⃣ Payment failure during auto-renew
    if (eventType === "payment.failed") {
      await supabase.from("user_subscriptions").update({
        status: "payment_failed",
        raw_payload: event
      }).eq("subscription_id", subscriptionId);
      await supabase.from("users").update({
        subscription_status: "payment_failed"
      }).eq("id", userId);
    }
    return new Response(JSON.stringify({
      success: true
    }), {
      status: 200,
      headers: OK_HEADERS
    });
  } catch (err) {
    return new Response(JSON.stringify({
      error: err.message
    }), {
      status: 500,
      headers: OK_HEADERS
    });
  }
});
