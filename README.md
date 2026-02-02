# Subscription Billing, Reminder & Customer Management SaaS

This repository contains a SaaS-ready foundation for a subscription billing and reminder system that centralizes customer subscriptions, automates reminders, and tracks invoices, receipts, and ledgers.

## Features
- Role-based access (Admin, Billing Staff, Support Staff)
- Customer and subscription management (trial, monthly, fixed-term, lifetime)
- Automated reminder scheduling with WhatsApp manual send flow
- Payment tracking with manual marking and next due date calculation
- Invoice, receipt, and ledger generation
- Multi-tenant ready architecture

## Structure
```
web/          # UI shell and interaction script
  index.html
  styles.css
  app.js

db/           # PostgreSQL schema
  schema.sql

docs/         # Architecture and workflow documentation
  architecture.md
```

## Quick Start
Open `web/index.html` in a browser to view the UI prototype.

## Next Steps
- Implement API layer (Node.js/Python) with multi-tenant auth.
- Add PDF generation for invoices and receipts.
- Integrate WhatsApp API and payment gateways.
