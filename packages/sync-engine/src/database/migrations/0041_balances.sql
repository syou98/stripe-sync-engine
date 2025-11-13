create table
    if not exists "stripe"."balances" (
        "available" jsonb,
        "pending" jsonb,
        "object" text,
        "connect_reserved" jsonb,
        "instant_available" jsonb,
        "issuing" jsonb,
        "livemode" boolean,
        "refund_and_dispute_prefunding" jsonb
        updated_at timestamptz default timezone('utc'::text, now()) not null,
        last_synced_at timestamptz
    );

create trigger handle_updated_at
    before update
    on stripe.balances
    for each row
    execute procedure set_updated_at();
