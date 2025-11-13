create table
    if not exists "stripe"."capabilities" (
        "id" text primary key,
        "account" text,
        "requested" boolean,
        "requirements" jsonb,
        "status" text,
        "object" text,
        "future_requirements" jsonb,
        "requested_at" timestamptz,
        updated_at timestamptz default timezone('utc'::text, now()) not null,
        last_synced_at timestamptz
    );

create trigger handle_updated_at
    before update
    on stripe.capabilities
    for each row
    execute procedure set_updated_at();
