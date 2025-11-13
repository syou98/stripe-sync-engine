create table
    if not exists "stripe"."accounts" (
        "id" text primary key,
        "business_type" text,
        "capabilities" jsonb,
        "company" jsonb,
        "country" text,
        "email" text,
        "individual" jsonb,
        "metadata" jsonb,
        "requirements" jsonb,
        "tos_acceptance" jsonb,
        "type" text,
        "object" text,
        "business_profile" jsonb,
        "charges_enabled" boolean,
        "controller" jsonb,
        "created" timestamptz,
        "default_currency" text,
        "details_submitted" boolean,
        "external_accounts" jsonb,
        "future_requirements" jsonb,
        "groups" jsonb,
        "payouts_enabled" boolean,
        "settings" jsonb
        updated_at timestamptz default timezone('utc'::text, now()) not null,
        last_synced_at timestamptz
    );

create trigger handle_updated_at
    before update
    on stripe.accounts
    for each row
    execute procedure set_updated_at();
