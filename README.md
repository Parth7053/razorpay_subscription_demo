# Flutter Razorpay Subscription Integration with Supabase Backend

A Flutter app that handles subscriptions with Razorpay payments and Supabase as the backend. I built this to figure out how to properly handle recurring payments, webhooks, and keep the UI in sync with subscription status changes.

![Flutter](https://img.shields.io/badge/Flutter-02569B?style=flat&logo=flutter&logoColor=white)
![Supabase](https://img.shields.io/badge/Supabase-3ECF8E?style=flat&logo=supabase&logoColor=white)
![Razorpay](https://img.shields.io/badge/Razorpay-0C2451?style=flat&logo=razorpay&logoColor=white)

## Demo

Check out the app in action: [Watch Demo Video](https://drive.google.com/file/d/1WVa3Fezt8NtvmCMAMapr9GVS79HaCGiW/view?usp=sharing)

## What's this about?

If you've ever tried to implement subscriptions in a mobile app, you know it's not straightforward. You need to:
- Create subscriptions on a payment gateway
- Handle the checkout flow
- Verify that payments are legit (not tampered with)
- Listen for webhooks when renewals happen or payments fail
- Keep your database in sync
- Update the UI without making users refresh

This project does all of that. It's not a toy example - it handles the full lifecycle including auto-renewals and cancellations.

## Tech Stack

- **Flutter** - the app itself
- **Supabase** - auth, database, realtime subscriptions, and edge functions
- **Razorpay** - payment processing (subscriptions specifically, not one-time payments)
- **GetX** - state management (I know, I know - but it works well here)

## What can it do?

**For users:**
- Sign up / login / reset password
- Browse subscription plans
- Subscribe to a plan via Razorpay checkout
- View current subscription status
- Cancel subscription

**Under the hood:**
- Payment signature verification (HMAC-SHA256)
- Webhook processing for subscription events
- Realtime UI updates when subscription changes
- All sensitive stuff runs on Edge Functions, not in the app

## How it works (the big picture)

```
Flutter App  →  Supabase Edge Functions  →  Razorpay API
     ↑                    ↓
     └──── Supabase DB ←──┘
              ↓
         Realtime updates back to app
```

The basic flow:
1. User picks a plan in the app
2. App calls an Edge Function to create a subscription on Razorpay
3. Razorpay checkout opens, user pays
4. App sends the payment response to another Edge Function for verification
5. Edge Function checks the signature, updates the database
6. The app gets a realtime update and shows the new subscription

For renewals and cancellations, Razorpay sends webhooks to an Edge Function, which updates the DB, and the app picks up changes via realtime.

## Project structure

I went with a feature-first layout. Everything related to auth is in `features/auth/`, everything for subscriptions is in `features/subscription/`, etc. Makes it easy to find things.

```
lib/
├── main.dart
├── core/                     # Shared stuff - services, theme, constants
│   ├── bindings/             # GetX dependency setup
│   ├── constants/            # API keys, strings
│   ├── routes/               # Navigation
│   ├── services/             # Razorpay + Supabase wrappers
│   ├── theme/                # Colors, text styles
│   └── utils/                # Validators, snackbars
│
├── features/
│   ├── auth/                 # Login, signup, forgot password
│   ├── home/                 # Main screen, shows current subscription
│   └── subscription/         # Plan listing, subscribe, cancel
│
└── shared/widgets/           # Buttons, text fields, cards, etc.

supabase_edge_funcation/      # The backend bits (yes, it's misspelled in the folder name)
├── create_subscription.ts
├── verify_payment.ts
├── cancel_subscription.ts
└── razorpay_webhook.ts
```

Each feature follows this pattern:
```
feature/
├── controller/      # GetX controller (business logic)
├── data/
│   ├── model/       # Data classes
│   └── repo/        # Repository (talks to Supabase)
└── presentation/    # UI - pages and widgets
```

## Database

Three tables:

**users** - stores user info and their current subscription status
```sql
CREATE TABLE users (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  auth_id UUID REFERENCES auth.users(id) ON DELETE CASCADE,
  email TEXT NOT NULL UNIQUE,
  full_name TEXT,
  current_plan_id UUID REFERENCES plans(id),
  subscription_id TEXT,
  subscription_status TEXT DEFAULT 'inactive',
  subscription_start TIMESTAMPTZ,
  subscription_end TIMESTAMPTZ,
  created_at TIMESTAMPTZ DEFAULT NOW()
);
```

**plans** - the subscription plans you're selling
```sql
CREATE TABLE plans (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  razorpay_plan_id TEXT NOT NULL UNIQUE,  -- you create this in Razorpay dashboard
  name TEXT NOT NULL,
  price INTEGER NOT NULL,
  amount_in_paisa INTEGER NOT NULL,  -- Razorpay wants amounts in paisa
  period TEXT DEFAULT 'monthly',
  features JSONB DEFAULT '[]'::jsonb,
  is_active BOOLEAN DEFAULT true,
  created_at TIMESTAMPTZ DEFAULT NOW()
);
```

**user_subscriptions** - history of all subscriptions (useful for debugging webhooks)
```sql
CREATE TABLE user_subscriptions (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID REFERENCES users(id) ON DELETE CASCADE,
  plan_id UUID REFERENCES plans(id),
  subscription_id TEXT NOT NULL,
  status TEXT DEFAULT 'created',
  start_date TIMESTAMPTZ,
  end_date TIMESTAMPTZ,
  raw_payload JSONB,  -- dump webhook data here for debugging
  created_at TIMESTAMPTZ DEFAULT NOW()
);
```

Don't forget to enable realtime on the users table:
```sql
ALTER PUBLICATION supabase_realtime ADD TABLE users;
```

## Edge Functions

There are 4 serverless functions that handle the payment stuff. All written in TypeScript, deployed to Supabase.

### create_subscription

Called when user wants to subscribe. It:
1. Checks if they already have an active subscription (returns existing one if so)
2. Fetches the plan from DB to get the Razorpay plan ID
3. Calls Razorpay API to create the subscription
4. Saves it to `user_subscriptions` table
5. Returns the subscription ID so the app can open checkout

### verify_payment

Called after Razorpay checkout succeeds. This is important - you can't trust client-side payment responses. The function:
1. Takes the payment_id, subscription_id, and signature from the app
2. Computes HMAC-SHA256 of `payment_id|subscription_id` using your Razorpay secret
3. Compares with the provided signature
4. If valid, updates both `users` and `user_subscriptions` tables

### razorpay_webhook

Razorpay calls this when stuff happens - renewals, cancellations, failed payments. It:
1. Verifies the webhook signature (similar to payment verification)
2. Parses the event type
3. Updates the database accordingly

Events handled:
- `subscription.activated` - mark as active
- `subscription.charged` - extend the end date (renewal worked)
- `subscription.cancelled` - clear user's subscription
- `subscription.completed` - all cycles done
- `payment.failed` - mark as failed

### cancel_subscription

Called when user cancels. Just hits Razorpay's cancel API and updates the DB.

## The subscription flow

Here's what actually happens when someone subscribes:

1. **User taps "Subscribe"** on a plan
2. **App calls Edge Function** (`create_subscription`) with user_id and plan_id
3. **Edge Function creates subscription on Razorpay** and returns the subscription_id
4. **App opens Razorpay checkout** using that subscription_id
5. **User completes payment** in the Razorpay UI
6. **Razorpay returns payment details** to the app (payment_id, signature, etc.)
7. **App calls another Edge Function** (`verify_payment`) with those details
8. **Edge Function verifies the signature** and updates the database
9. **App gets a realtime update** because we're subscribed to changes on the users table
10. **UI updates** to show the active subscription

For renewals, Razorpay sends a webhook and the whole process is automatic. User doesn't have to do anything.

## API endpoints

Quick reference for the Edge Functions:

**Create subscription**
```
POST /functions/v1/create_subscription
Body: { "user_id": "...", "plan_id": "..." }
Returns: { "subscription_id": "sub_xxx", "status": "created" }
```

**Verify payment**
```
POST /functions/v1/verify_payment
Body: {
  "razorpay_payment_id": "pay_xxx",
  "razorpay_subscription_id": "sub_xxx",
  "razorpay_signature": "...",
  "user_id": "...",
  "plan_id": "..."
}
Returns: { "success": true }
```

**Cancel subscription**
```
POST /functions/v1/cancel_subscription
Body: { "subscription_id": "sub_xxx", "user_id": "..." }
Returns: { "success": true }
```

**Webhook** (called by Razorpay, not by your app)
```
POST /functions/v1/razorpay_webhook
```

## Realtime updates

One thing I really like about this setup - you don't need to poll for subscription changes. The app subscribes to the `users` table via Supabase Realtime, so when a webhook updates the database, the UI just... updates.

Here's the basic idea:
```dart
Supabase.instance.client
    .channel('user-updates-$userId')
    .onPostgresChanges(
      event: PostgresChangeEvent.update,
      table: 'users',
      filter: PostgresChangeFilter(
        type: PostgresChangeFilterType.eq,
        column: 'id',
        value: userId,
      ),
      callback: (payload) {
        // user data changed, update UI
        currentUser.value = UserModel.fromJson(payload.newRecord);
      },
    )
    .subscribe();
```

So when Razorpay sends a webhook saying the subscription renewed, the Edge Function updates the DB, and the app immediately knows about it.

## Why Edge Functions?

Quick note on why I'm not just calling Razorpay directly from the app:

1. **API secrets would be in your APK** - anyone can decompile it
2. **Signature verification needs your secret key** - can't do that safely on client
3. **Webhooks need a server endpoint** - can't hit your Flutter app directly
4. **You want server-side validation** before updating payment status in DB

Edge Functions solve all of this. They run on Supabase's servers, have access to environment secrets, and can receive webhooks.

## Setup

### What you need

- Flutter 3.9+
- A Supabase project (free tier is fine)
- A Razorpay account (test mode works)

### 1. Clone and install

```bash
git clone https://github.com/yourusername/razorpay_subscription_demo.git
cd razorpay_subscription_demo
flutter pub get
```

### 2. Supabase setup

1. Create a project at [supabase.com](https://supabase.com)
2. Run the SQL from the Database section above to create tables
3. Enable realtime: `ALTER PUBLICATION supabase_realtime ADD TABLE users;`
4. Deploy the Edge Functions:

```bash
npm install -g supabase
supabase login
supabase link --project-ref your-project-ref

# Set your secrets
supabase secrets set RAZORPAY_KEY_ID=rzp_test_xxx
supabase secrets set RAZORPAY_KEY_SECRET=your_secret
supabase secrets set RAZORPAY_WEBHOOK_SECRET=your_webhook_secret

# Deploy
supabase functions deploy create_subscription
supabase functions deploy verify_payment
supabase functions deploy cancel_subscription
supabase functions deploy razorpay_webhook
```

### 3. Razorpay setup

1. Sign up at [razorpay.com](https://razorpay.com)
2. Go to Settings → API Keys and generate test keys
3. Go to Subscriptions → Plans and create your plans
4. Copy the plan IDs and add them to your `plans` table
5. Go to Settings → Webhooks
   - Add webhook URL: `https://your-project.supabase.co/functions/v1/razorpay_webhook`
   - Select all `subscription.*` events + `payment.failed`
   - Copy the webhook secret

### 4. Configure the app

Update `lib/core/constants/supabase_config.dart`:
```dart
class SupabaseConfig {
  static const String supabaseUrl = 'https://xxxxx.supabase.co';
  static const String supabaseAnonKey = 'your-anon-key';
}
```

Update `lib/core/constants/app_config.dart`:
```dart
class AppConfig {
  static const String razorpayKeyId = 'rzp_test_xxx';  // only the KEY ID, not the secret
}
```

### 5. Run it

```bash
flutter run
```

Or for release:
```bash
flutter build apk --release
```

## Dependencies

- `get` - state management
- `supabase_flutter` - backend stuff
- `razorpay_flutter` - payment SDK
- `get_storage` - local storage
- `intl` - date formatting

---

Built with Flutter, Supabase, and Razorpay. Feel free to use this as a starting point for your own subscription-based app.
