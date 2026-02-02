-- Subscription Billing & Reminder System (PostgreSQL)

CREATE TABLE tenants (
  id UUID PRIMARY KEY,
  name TEXT NOT NULL,
  plan_name TEXT NOT NULL,
  timezone TEXT NOT NULL DEFAULT 'Asia/Karachi',
  created_at TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE users (
  id UUID PRIMARY KEY,
  tenant_id UUID NOT NULL REFERENCES tenants(id),
  full_name TEXT NOT NULL,
  email TEXT NOT NULL UNIQUE,
  password_hash TEXT NOT NULL,
  role TEXT NOT NULL CHECK (role IN ('admin', 'billing', 'support')),
  is_active BOOLEAN NOT NULL DEFAULT TRUE,
  created_at TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE customers (
  id UUID PRIMARY KEY,
  tenant_id UUID NOT NULL REFERENCES tenants(id),
  full_name TEXT NOT NULL,
  business_name TEXT,
  phone_whatsapp TEXT NOT NULL,
  email TEXT,
  address TEXT,
  notes TEXT,
  status TEXT NOT NULL CHECK (status IN ('active', 'trial', 'overdue', 'expired')),
  created_at TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE subscriptions (
  id UUID PRIMARY KEY,
  tenant_id UUID NOT NULL REFERENCES tenants(id),
  customer_id UUID NOT NULL REFERENCES customers(id),
  product_name TEXT NOT NULL,
  subscription_type TEXT NOT NULL CHECK (
    subscription_type IN ('monthly', 'fixed', 'lifetime', 'trial', 'manual')
  ),
  start_date DATE NOT NULL,
  end_date DATE,
  monthly_fee NUMERIC(12, 2),
  total_amount NUMERIC(12, 2),
  due_date DATE,
  status TEXT NOT NULL CHECK (status IN ('active', 'due_soon', 'overdue', 'paid', 'expired')),
  auto_renew BOOLEAN NOT NULL DEFAULT TRUE,
  created_at TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE reminders (
  id UUID PRIMARY KEY,
  tenant_id UUID NOT NULL REFERENCES tenants(id),
  subscription_id UUID NOT NULL REFERENCES subscriptions(id),
  scheduled_for TIMESTAMP NOT NULL,
  sent_at TIMESTAMP,
  reminder_type TEXT NOT NULL CHECK (
    reminder_type IN ('7_days', '3_days', '2_days', 'due_today', 'overdue')
  ),
  status TEXT NOT NULL CHECK (status IN ('queued', 'sent', 'skipped')),
  created_at TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE payments (
  id UUID PRIMARY KEY,
  tenant_id UUID NOT NULL REFERENCES tenants(id),
  subscription_id UUID NOT NULL REFERENCES subscriptions(id),
  amount NUMERIC(12, 2) NOT NULL,
  method TEXT NOT NULL CHECK (method IN ('easypaisa', 'cash', 'bank')),
  paid_on DATE NOT NULL,
  notes TEXT,
  created_at TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE invoices (
  id UUID PRIMARY KEY,
  tenant_id UUID NOT NULL REFERENCES tenants(id),
  subscription_id UUID NOT NULL REFERENCES subscriptions(id),
  invoice_number TEXT NOT NULL,
  issued_on DATE NOT NULL,
  due_on DATE NOT NULL,
  amount NUMERIC(12, 2) NOT NULL,
  status TEXT NOT NULL CHECK (status IN ('draft', 'sent', 'paid', 'overdue')),
  pdf_url TEXT,
  created_at TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE receipts (
  id UUID PRIMARY KEY,
  tenant_id UUID NOT NULL REFERENCES tenants(id),
  payment_id UUID NOT NULL REFERENCES payments(id),
  receipt_number TEXT NOT NULL,
  issued_on DATE NOT NULL,
  pdf_url TEXT,
  created_at TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE ledger_entries (
  id UUID PRIMARY KEY,
  tenant_id UUID NOT NULL REFERENCES tenants(id),
  customer_id UUID NOT NULL REFERENCES customers(id),
  subscription_id UUID NOT NULL REFERENCES subscriptions(id),
  entry_type TEXT NOT NULL CHECK (entry_type IN ('charge', 'payment')),
  amount NUMERIC(12, 2) NOT NULL,
  entry_date DATE NOT NULL,
  reference_id UUID NOT NULL,
  created_at TIMESTAMP NOT NULL DEFAULT NOW()
);
