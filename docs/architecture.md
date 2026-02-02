# Subscription Billing & Reminder SaaS Architecture

## App Structure
- **Frontend (web/)**: Responsive UI shell for dashboards, customer profiles, subscription management, and reminders.
- **Backend (API)**: Multi-tenant service for authentication, billing workflows, and reminder scheduling.
- **Database (db/schema.sql)**: PostgreSQL schema with tenant isolation, audit-friendly ledgers, and reminder logs.
- **Storage**: Invoice and receipt PDFs stored in object storage and referenced in invoice/receipt tables.

## UI Pages
1. **Dashboard**: KPIs (MRR, due today, overdue, next 7 days), reminder health.
2. **Customers**: Full profile (name, business, WhatsApp number, email, address, notes, status).
3. **Subscriptions**: Multiple subscriptions per customer with type, fees, due dates, and status.
4. **Reminders**: Queue view with scheduled reminders and manual WhatsApp trigger.
5. **Invoices & Ledger**: Latest invoices, receipts, and per-customer ledger.
6. **Analytics**: MRR, trial conversions, collected vs pending.
7. **Roles & Settings**: Admin, billing, support permissions.

## Subscription Logic
- **Monthly recurring**: `due_date = start_date + n months`, auto-renew unless `auto_renew = false`.
- **Fixed duration**: `end_date` set by selected term; total amount tracked.
- **Lifetime**: one-time payment, no recurring due date.
- **Free trial**: `subscription_type = trial`, auto-converts to monthly when trial ends.
- **Manual renewal**: system blocks auto-renew; staff triggers renewal manually.
- **Status rules**:
  - Active → Due Soon (<= 7 days)
  - Due Soon → Overdue (due_date < today)
  - Overdue → Paid (payment marked)
  - Paid → Active (next due date calculated if recurring)

## Reminder Engine
- Scheduler runs daily (cron/queue worker).
- Generates reminder records for 7 days, 3 days, 2 days, due date, and overdue sequence.
- Stops reminders once payment is recorded or subscription expires.
- Logs each reminder in `reminders` table with sent timestamp.

## WhatsApp Message Templates (Phase 1: manual send)
**Template**
```
Hello {{customer_name}},

This is a reminder that your subscription for {{subscription_name}} is due on {{due_date}}. Amount due: {{amount}}.

Pay Now: {{payment_link}}
Request Extension: {{extension_link}}
View Invoice: {{invoice_link}}
Renew Subscription: {{renew_link}}
Contact Support: {{support_link}}

EasyPaisa Reference: {{easypaisa_reference}}
```

## Invoice & Ledger Logic
- Invoices created at subscription start and each billing cycle.
- Payment receipt issued once payment is marked as paid.
- Ledger entries created for each charge and payment, enabling a full timeline.
- PDFs stored and linked via `pdf_url`.

## SaaS-Ready Foundation
- **Multi-tenant isolation** via `tenant_id` on every entity.
- **Plan limits** enforced at API layer (customer count, subscription count, reminder volume).
- **White-label support**: tenant-level branding, email sender configuration, and custom domains.
- **Future integrations**: WhatsApp API adapter, Stripe/PayPal/Razorpay payment processors.
