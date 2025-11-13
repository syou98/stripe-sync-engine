ALTER TABLE charges
    ADD COLUMN application_fee_amount INTEGER,
    ADD COLUMN transfer TEXT,
    ADD COLUMN transfer_data JSONB;

ALTER TABLE subscriptions
    ADD COLUMN application TEXT,
    ADD COLUMN on_behalf_of TEXT;

ALTER TABLE events
    ADD COLUMN account TEXT;

ALTER TABLE payouts
    ADD COLUMN application_fee TEXT,
    ADD COLUMN application_fee_amount INTEGER;

ALTER TABLE setup_intents
    ADD COLUMN application TEXT;

ALTER TABLE invoices
    ADD COLUMN application TEXT;
