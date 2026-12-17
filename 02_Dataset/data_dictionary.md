# SaaS Product Analytics — Data Dictionary

## Dataset Overview

This project uses seven synthetic CSV datasets containing approximately 200,000 records.

| Dataset | Rows | Primary Key |
|---|---:|---|
| users | 10,000 | user_id |
| product_events | 100,000 | event_id |
| sessions | 30,000 | session_id |
| subscriptions | 10,000 | subscription_id |
| feature_usage | 30,000 | usage_id |
| payments | 15,000 | payment_id |
| support_tickets | 5,000 | ticket_id |

## 1. Users

File: users.csv

- user_id: Unique user identifier.
- signup_date: User registration date.
- country: User country.
- acquisition_source: User acquisition channel.
- user_type: Free or paid user.
- company_size: Company size category.

Primary Key: user_id

## 2. Product Events

File: product_events.csv

- event_id: Unique event identifier.
- user_id: Associated user identifier.
- event_name: Product activity.
- feature_name: Related product feature.
- event_timestamp: Event timestamp.
- device_type: Device used.

Primary Key: event_id

Foreign Key: user_id

## 3. Sessions

File: sessions.csv

- session_id: Unique session identifier.
- user_id: Associated user identifier.
- session_start: Session start timestamp.
- session_end: Session end timestamp.
- duration_minutes: Session duration.
- events_count: Number of events.

Primary Key: session_id

Foreign Key: user_id

## 4. Subscriptions

File: subscriptions.csv

- subscription_id: Unique subscription identifier.
- user_id: Associated user identifier.
- plan_name: Subscription plan.
- start_date: Subscription start date.
- end_date: Subscription end date.
- subscription_status: Subscription status.
- monthly_price: Monthly subscription price.

Primary Key: subscription_id

Foreign Key: user_id

## 5. Feature Usage

File: feature_usage.csv

- usage_id: Unique usage record.
- user_id: Associated user identifier.
- feature_name: Product feature.
- usage_date: Feature usage date.
- usage_count: Number of feature uses.

Primary Key: usage_id

Foreign Key: user_id

## 6. Payments

File: payments.csv

- payment_id: Unique payment identifier.
- user_id: Associated user identifier.
- payment_date: Transaction date.
- amount: Payment amount.
- payment_method: Payment method.
- payment_status: Payment status.

Primary Key: payment_id

Foreign Key: user_id

## 7. Support Tickets

File: support_tickets.csv

- ticket_id: Unique support ticket identifier.
- user_id: Associated user identifier.
- ticket_date: Ticket creation date.
- category: Support category.
- priority: Ticket priority.
- ticket_status: Ticket status.
- resolution_hours: Time required to resolve the ticket.

Primary Key: ticket_id

Foreign Key: user_id

## Data Relationships

All six related datasets connect to the users dataset through user_id.

## Data Source

All datasets are synthetically generated using Python, Pandas and NumPy.

They do not represent real customer records.