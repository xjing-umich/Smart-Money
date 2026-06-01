-- Smart Money Monitor — 13F schema (Phase A)
create table if not exists managers (
  cik text primary key,
  slug text unique not null,
  name text not null,
  person text not null,
  created_at timestamptz default now()
);

create table if not exists filings (
  id bigint generated always as identity primary key,
  cik text not null references managers(cik) on delete cascade,
  period date not null,
  filed_at date,
  accession text unique not null,
  total_value bigint not null default 0,
  holding_count int not null default 0
);
create index if not exists filings_cik_period_idx on filings (cik, period desc);

create table if not exists holdings (
  id bigint generated always as identity primary key,
  filing_id bigint not null references filings(id) on delete cascade,
  cusip text not null,
  issuer text not null,
  title_of_class text,
  value bigint not null default 0,
  shares numeric not null default 0,
  put_call text,
  weight numeric not null default 0
);
create index if not exists holdings_filing_idx on holdings (filing_id);
create index if not exists holdings_cusip_idx on holdings (cusip);

create table if not exists securities (
  cusip text primary key,
  ticker text,
  name text,
  sector text,
  updated_at timestamptz default now()
);
