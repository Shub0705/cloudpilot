--
-- PostgreSQL database dump
--

\restrict 9WSmGcRhqvgeagheVxoXuABV9MA5mRZ2EDMTcFPkPUh2Hee7IwqlZXmmK55bFfG

-- Dumped from database version 16.16 (Debian 16.16-1.pgdg13+1)
-- Dumped by pg_dump version 16.16 (Debian 16.16-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: cm_actual_costs; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.cm_actual_costs (
    id bigint NOT NULL,
    billing_import_id bigint NOT NULL,
    account_id character varying(12) NOT NULL,
    billing_date timestamp with time zone NOT NULL,
    employee_id bigint,
    resource_id character varying(1024),
    service_code character varying(100) NOT NULL,
    amount numeric(24,10) NOT NULL,
    currency character varying(8) NOT NULL,
    line_item_type character varying(100),
    source_line_item_key character varying(512) NOT NULL
);


--
-- Name: cm_actual_costs_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.cm_actual_costs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: cm_actual_costs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.cm_actual_costs_id_seq OWNED BY public.cm_actual_costs.id;


--
-- Name: cm_aws_accounts; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.cm_aws_accounts (
    account_id character varying(12) NOT NULL,
    account_name character varying(200) NOT NULL,
    enabled boolean DEFAULT true NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: cm_aws_resources; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.cm_aws_resources (
    id bigint NOT NULL,
    account_id character varying(12) NOT NULL,
    resource_id character varying(1024) NOT NULL,
    service_code character varying(100) NOT NULL,
    region character varying(100),
    owner_employee_id bigint,
    allocation_method character varying(40) DEFAULT 'unallocated'::character varying NOT NULL,
    tags_json text,
    resource_name text,
    created_at timestamp with time zone,
    created_by text,
    created_by_type text,
    resource_status character varying(32) DEFAULT 'unknown'::character varying NOT NULL,
    status_checked_at timestamp with time zone,
    last_event_at timestamp with time zone
);


--
-- Name: cm_aws_resources_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.cm_aws_resources_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: cm_aws_resources_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.cm_aws_resources_id_seq OWNED BY public.cm_aws_resources.id;


--
-- Name: cm_billing_imports; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.cm_billing_imports (
    id bigint NOT NULL,
    account_id character varying(12) NOT NULL,
    billing_date timestamp with time zone NOT NULL,
    s3_key character varying(1024) NOT NULL,
    s3_version_id character varying(255) DEFAULT ''::character varying NOT NULL,
    manifest_status character varying(30) DEFAULT 'pending'::character varying NOT NULL,
    imported_at timestamp with time zone
);


--
-- Name: cm_billing_imports_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.cm_billing_imports_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: cm_billing_imports_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.cm_billing_imports_id_seq OWNED BY public.cm_billing_imports.id;


--
-- Name: cm_daily_cost_status; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.cm_daily_cost_status (
    id bigint NOT NULL,
    account_id character varying(12) NOT NULL,
    billing_date timestamp with time zone NOT NULL,
    status character varying(30) DEFAULT 'pending'::character varying NOT NULL,
    last_reconciled_at timestamp with time zone,
    finalized_at timestamp with time zone,
    finalized_by character varying(255),
    report_s3_key character varying(1024)
);


--
-- Name: cm_daily_cost_status_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.cm_daily_cost_status_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: cm_daily_cost_status_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.cm_daily_cost_status_id_seq OWNED BY public.cm_daily_cost_status.id;


--
-- Name: cm_employees; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.cm_employees (
    id bigint NOT NULL,
    identity_center_user_id character varying(255) NOT NULL,
    email character varying(320) NOT NULL,
    display_name character varying(255),
    enabled boolean DEFAULT true NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: cm_employees_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.cm_employees_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: cm_employees_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.cm_employees_id_seq OWNED BY public.cm_employees.id;


--
-- Name: cm_estimated_costs; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.cm_estimated_costs (
    id bigint NOT NULL,
    usage_record_id bigint NOT NULL,
    pricing_rate_id bigint NOT NULL,
    amount numeric(24,10) NOT NULL,
    currency character varying(8) NOT NULL,
    calculation_version character varying(40) DEFAULT 'v1'::character varying NOT NULL,
    calculated_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: cm_estimated_costs_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.cm_estimated_costs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: cm_estimated_costs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.cm_estimated_costs_id_seq OWNED BY public.cm_estimated_costs.id;


--
-- Name: cm_identity_mappings; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.cm_identity_mappings (
    id bigint NOT NULL,
    identity_id character varying(512) NOT NULL,
    employee_id bigint NOT NULL,
    valid_from timestamp with time zone NOT NULL,
    valid_to timestamp with time zone,
    source character varying(50) DEFAULT 'identity_center'::character varying NOT NULL
);


--
-- Name: cm_identity_mappings_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.cm_identity_mappings_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: cm_identity_mappings_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.cm_identity_mappings_id_seq OWNED BY public.cm_identity_mappings.id;


--
-- Name: cm_pricing_products; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.cm_pricing_products (
    id bigint NOT NULL,
    provider character varying(40) DEFAULT 'aws_price_list'::character varying NOT NULL,
    sku character varying(128) NOT NULL,
    service_code character varying(100) NOT NULL,
    region character varying(100),
    attributes_json text,
    imported_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: cm_pricing_products_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.cm_pricing_products_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: cm_pricing_products_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.cm_pricing_products_id_seq OWNED BY public.cm_pricing_products.id;


--
-- Name: cm_pricing_rates; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.cm_pricing_rates (
    id bigint NOT NULL,
    product_id bigint NOT NULL,
    rate_code character varying(255) NOT NULL,
    unit character varying(80) NOT NULL,
    currency character varying(8) NOT NULL,
    price_per_unit numeric(24,12) NOT NULL,
    effective_from timestamp with time zone NOT NULL,
    effective_to timestamp with time zone,
    source_version character varying(255),
    imported_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: cm_pricing_rates_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.cm_pricing_rates_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: cm_pricing_rates_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.cm_pricing_rates_id_seq OWNED BY public.cm_pricing_rates.id;


--
-- Name: cm_reconciliation_items; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.cm_reconciliation_items (
    id bigint NOT NULL,
    run_id bigint NOT NULL,
    estimated_cost_id bigint,
    actual_cost_id bigint,
    estimated_amount numeric(24,10),
    actual_amount numeric(24,10),
    difference numeric(24,10),
    currency character varying(8) NOT NULL,
    status character varying(30) NOT NULL,
    reason text
);


--
-- Name: cm_reconciliation_items_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.cm_reconciliation_items_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: cm_reconciliation_items_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.cm_reconciliation_items_id_seq OWNED BY public.cm_reconciliation_items.id;


--
-- Name: cm_reconciliation_runs; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.cm_reconciliation_runs (
    id bigint NOT NULL,
    account_id character varying(12) NOT NULL,
    billing_date timestamp with time zone NOT NULL,
    attempt integer NOT NULL,
    status character varying(30) DEFAULT 'pending'::character varying NOT NULL,
    source_complete boolean DEFAULT false NOT NULL,
    mismatch_count integer DEFAULT 0 NOT NULL,
    notes text
);


--
-- Name: cm_reconciliation_runs_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.cm_reconciliation_runs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: cm_reconciliation_runs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.cm_reconciliation_runs_id_seq OWNED BY public.cm_reconciliation_runs.id;


--
-- Name: cm_resource_collector_state; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.cm_resource_collector_state (
    account_id character varying(12) NOT NULL,
    region character varying(100) NOT NULL,
    source character varying(32) DEFAULT 'lookup'::character varying NOT NULL,
    checkpoint timestamp with time zone NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: cm_resource_cost_summary; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.cm_resource_cost_summary AS
SELECT
    NULL::bigint AS id,
    NULL::character varying(12) AS account_id,
    NULL::character varying(200) AS account_name,
    NULL::character varying(1024) AS resource_id,
    NULL::text AS resource_name,
    NULL::character varying(100) AS service_code,
    NULL::character varying(100) AS region,
    NULL::timestamp with time zone AS created_at,
    NULL::text AS created_by,
    NULL::text AS created_by_type,
    NULL::character varying(32) AS resource_status,
    NULL::timestamp with time zone AS last_event_at,
    NULL::numeric AS collected_cost_usd,
    NULL::date AS billing_from,
    NULL::date AS billing_to,
    NULL::bigint AS billing_days,
    NULL::boolean AS provisional_billing,
    NULL::timestamp with time zone AS last_cost_sync,
    NULL::text AS cost_status;


--
-- Name: cm_resource_cost_sync; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.cm_resource_cost_sync (
    id bigint NOT NULL,
    account_id character varying(12) NOT NULL,
    service_code character varying(100) NOT NULL,
    window_start date NOT NULL,
    window_end date NOT NULL,
    status character varying(30) DEFAULT 'running'::character varying NOT NULL,
    records_received integer DEFAULT 0 NOT NULL,
    records_matched integer DEFAULT 0 NOT NULL,
    records_unmatched integer DEFAULT 0 NOT NULL,
    started_at timestamp with time zone DEFAULT now() NOT NULL,
    completed_at timestamp with time zone,
    error_message text,
    CONSTRAINT cm_resource_cost_sync_check CHECK ((window_end > window_start)),
    CONSTRAINT cm_resource_cost_sync_status_check CHECK (((status)::text = ANY ((ARRAY['running'::character varying, 'success'::character varying, 'failed'::character varying])::text[])))
);


--
-- Name: cm_resource_cost_sync_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.cm_resource_cost_sync_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: cm_resource_cost_sync_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.cm_resource_cost_sync_id_seq OWNED BY public.cm_resource_cost_sync.id;


--
-- Name: cm_resource_daily_costs; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.cm_resource_daily_costs (
    id bigint NOT NULL,
    account_id character varying(12) NOT NULL,
    service_code character varying(100) NOT NULL,
    resource_id character varying(1024) NOT NULL,
    billing_resource_id character varying(1024) NOT NULL,
    region character varying(100),
    usage_date date NOT NULL,
    amount numeric(30,15) NOT NULL,
    currency character varying(8) DEFAULT 'USD'::character varying NOT NULL,
    is_estimated boolean DEFAULT true NOT NULL,
    cost_metric character varying(50) DEFAULT 'UnblendedCost'::character varying NOT NULL,
    source character varying(50) DEFAULT 'AWS_COST_EXPLORER'::character varying NOT NULL,
    collected_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: cm_resource_daily_costs_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.cm_resource_daily_costs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: cm_resource_daily_costs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.cm_resource_daily_costs_id_seq OWNED BY public.cm_resource_daily_costs.id;


--
-- Name: cm_resource_events; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.cm_resource_events (
    id bigint NOT NULL,
    account_id character varying(12) NOT NULL,
    event_id text NOT NULL,
    resource_id character varying(1024) NOT NULL,
    service_code character varying(100) NOT NULL,
    region character varying(100),
    event_name text NOT NULL,
    event_time timestamp with time zone NOT NULL,
    actor text,
    actor_type text,
    event_source text,
    event_json jsonb NOT NULL,
    ingested_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: cm_resource_events_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.cm_resource_events_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: cm_resource_events_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.cm_resource_events_id_seq OWNED BY public.cm_resource_events.id;


--
-- Name: cm_resource_monthly_costs; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.cm_resource_monthly_costs (
    id bigint NOT NULL,
    account_id character varying(12) NOT NULL,
    resource_id character varying(1024) NOT NULL,
    billing_month date NOT NULL,
    cost_type character varying(20) NOT NULL,
    amount numeric(20,8) NOT NULL,
    currency character varying(8) DEFAULT 'USD'::character varying NOT NULL,
    source text NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT cm_resource_monthly_costs_cost_type_check CHECK (((cost_type)::text = ANY ((ARRAY['actual'::character varying, 'estimated'::character varying, 'allocated'::character varying])::text[])))
);


--
-- Name: cm_resource_monthly_costs_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.cm_resource_monthly_costs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: cm_resource_monthly_costs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.cm_resource_monthly_costs_id_seq OWNED BY public.cm_resource_monthly_costs.id;


--
-- Name: cm_usage_batches; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.cm_usage_batches (
    id bigint NOT NULL,
    account_id character varying(12) NOT NULL,
    window_start timestamp with time zone NOT NULL,
    window_end timestamp with time zone NOT NULL,
    status character varying(30) DEFAULT 'pending'::character varying NOT NULL,
    started_at timestamp with time zone,
    completed_at timestamp with time zone,
    error_message text
);


--
-- Name: cm_usage_batches_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.cm_usage_batches_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: cm_usage_batches_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.cm_usage_batches_id_seq OWNED BY public.cm_usage_batches.id;


--
-- Name: cm_usage_records; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.cm_usage_records (
    id bigint NOT NULL,
    batch_id bigint NOT NULL,
    account_id character varying(12) NOT NULL,
    employee_id bigint,
    resource_id character varying(1024),
    service_code character varying(100) NOT NULL,
    usage_type character varying(255) NOT NULL,
    quantity numeric(24,10) NOT NULL,
    unit character varying(80) NOT NULL,
    period_start timestamp with time zone NOT NULL,
    period_end timestamp with time zone NOT NULL,
    source character varying(50) NOT NULL,
    source_key character varying(512) NOT NULL,
    attribution_status character varying(30) DEFAULT 'unallocated'::character varying NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: cm_usage_records_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.cm_usage_records_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: cm_usage_records_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.cm_usage_records_id_seq OWNED BY public.cm_usage_records.id;


--
-- Name: cm_actual_costs id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cm_actual_costs ALTER COLUMN id SET DEFAULT nextval('public.cm_actual_costs_id_seq'::regclass);


--
-- Name: cm_aws_resources id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cm_aws_resources ALTER COLUMN id SET DEFAULT nextval('public.cm_aws_resources_id_seq'::regclass);


--
-- Name: cm_billing_imports id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cm_billing_imports ALTER COLUMN id SET DEFAULT nextval('public.cm_billing_imports_id_seq'::regclass);


--
-- Name: cm_daily_cost_status id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cm_daily_cost_status ALTER COLUMN id SET DEFAULT nextval('public.cm_daily_cost_status_id_seq'::regclass);


--
-- Name: cm_employees id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cm_employees ALTER COLUMN id SET DEFAULT nextval('public.cm_employees_id_seq'::regclass);


--
-- Name: cm_estimated_costs id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cm_estimated_costs ALTER COLUMN id SET DEFAULT nextval('public.cm_estimated_costs_id_seq'::regclass);


--
-- Name: cm_identity_mappings id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cm_identity_mappings ALTER COLUMN id SET DEFAULT nextval('public.cm_identity_mappings_id_seq'::regclass);


--
-- Name: cm_pricing_products id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cm_pricing_products ALTER COLUMN id SET DEFAULT nextval('public.cm_pricing_products_id_seq'::regclass);


--
-- Name: cm_pricing_rates id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cm_pricing_rates ALTER COLUMN id SET DEFAULT nextval('public.cm_pricing_rates_id_seq'::regclass);


--
-- Name: cm_reconciliation_items id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cm_reconciliation_items ALTER COLUMN id SET DEFAULT nextval('public.cm_reconciliation_items_id_seq'::regclass);


--
-- Name: cm_reconciliation_runs id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cm_reconciliation_runs ALTER COLUMN id SET DEFAULT nextval('public.cm_reconciliation_runs_id_seq'::regclass);


--
-- Name: cm_resource_cost_sync id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cm_resource_cost_sync ALTER COLUMN id SET DEFAULT nextval('public.cm_resource_cost_sync_id_seq'::regclass);


--
-- Name: cm_resource_daily_costs id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cm_resource_daily_costs ALTER COLUMN id SET DEFAULT nextval('public.cm_resource_daily_costs_id_seq'::regclass);


--
-- Name: cm_resource_events id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cm_resource_events ALTER COLUMN id SET DEFAULT nextval('public.cm_resource_events_id_seq'::regclass);


--
-- Name: cm_resource_monthly_costs id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cm_resource_monthly_costs ALTER COLUMN id SET DEFAULT nextval('public.cm_resource_monthly_costs_id_seq'::regclass);


--
-- Name: cm_usage_batches id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cm_usage_batches ALTER COLUMN id SET DEFAULT nextval('public.cm_usage_batches_id_seq'::regclass);


--
-- Name: cm_usage_records id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cm_usage_records ALTER COLUMN id SET DEFAULT nextval('public.cm_usage_records_id_seq'::regclass);


--
-- Name: cm_actual_costs cm_actual_costs_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cm_actual_costs
    ADD CONSTRAINT cm_actual_costs_pkey PRIMARY KEY (id);


--
-- Name: cm_aws_accounts cm_aws_accounts_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cm_aws_accounts
    ADD CONSTRAINT cm_aws_accounts_pkey PRIMARY KEY (account_id);


--
-- Name: cm_aws_resources cm_aws_resources_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cm_aws_resources
    ADD CONSTRAINT cm_aws_resources_pkey PRIMARY KEY (id);


--
-- Name: cm_billing_imports cm_billing_imports_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cm_billing_imports
    ADD CONSTRAINT cm_billing_imports_pkey PRIMARY KEY (id);


--
-- Name: cm_daily_cost_status cm_daily_cost_status_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cm_daily_cost_status
    ADD CONSTRAINT cm_daily_cost_status_pkey PRIMARY KEY (id);


--
-- Name: cm_employees cm_employees_identity_center_user_id_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cm_employees
    ADD CONSTRAINT cm_employees_identity_center_user_id_key UNIQUE (identity_center_user_id);


--
-- Name: cm_employees cm_employees_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cm_employees
    ADD CONSTRAINT cm_employees_pkey PRIMARY KEY (id);


--
-- Name: cm_estimated_costs cm_estimated_costs_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cm_estimated_costs
    ADD CONSTRAINT cm_estimated_costs_pkey PRIMARY KEY (id);


--
-- Name: cm_identity_mappings cm_identity_mappings_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cm_identity_mappings
    ADD CONSTRAINT cm_identity_mappings_pkey PRIMARY KEY (id);


--
-- Name: cm_pricing_products cm_pricing_products_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cm_pricing_products
    ADD CONSTRAINT cm_pricing_products_pkey PRIMARY KEY (id);


--
-- Name: cm_pricing_rates cm_pricing_rates_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cm_pricing_rates
    ADD CONSTRAINT cm_pricing_rates_pkey PRIMARY KEY (id);


--
-- Name: cm_reconciliation_items cm_reconciliation_items_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cm_reconciliation_items
    ADD CONSTRAINT cm_reconciliation_items_pkey PRIMARY KEY (id);


--
-- Name: cm_reconciliation_runs cm_reconciliation_runs_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cm_reconciliation_runs
    ADD CONSTRAINT cm_reconciliation_runs_pkey PRIMARY KEY (id);


--
-- Name: cm_resource_collector_state cm_resource_collector_state_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cm_resource_collector_state
    ADD CONSTRAINT cm_resource_collector_state_pkey PRIMARY KEY (account_id, region, source);


--
-- Name: cm_resource_cost_sync cm_resource_cost_sync_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cm_resource_cost_sync
    ADD CONSTRAINT cm_resource_cost_sync_pkey PRIMARY KEY (id);


--
-- Name: cm_resource_daily_costs cm_resource_daily_costs_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cm_resource_daily_costs
    ADD CONSTRAINT cm_resource_daily_costs_pkey PRIMARY KEY (id);


--
-- Name: cm_resource_events cm_resource_events_account_id_event_id_resource_id_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cm_resource_events
    ADD CONSTRAINT cm_resource_events_account_id_event_id_resource_id_key UNIQUE (account_id, event_id, resource_id);


--
-- Name: cm_resource_events cm_resource_events_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cm_resource_events
    ADD CONSTRAINT cm_resource_events_pkey PRIMARY KEY (id);


--
-- Name: cm_resource_monthly_costs cm_resource_monthly_costs_account_id_resource_id_billing_mo_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cm_resource_monthly_costs
    ADD CONSTRAINT cm_resource_monthly_costs_account_id_resource_id_billing_mo_key UNIQUE (account_id, resource_id, billing_month, cost_type, source);


--
-- Name: cm_resource_monthly_costs cm_resource_monthly_costs_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cm_resource_monthly_costs
    ADD CONSTRAINT cm_resource_monthly_costs_pkey PRIMARY KEY (id);


--
-- Name: cm_usage_batches cm_usage_batches_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cm_usage_batches
    ADD CONSTRAINT cm_usage_batches_pkey PRIMARY KEY (id);


--
-- Name: cm_usage_records cm_usage_records_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cm_usage_records
    ADD CONSTRAINT cm_usage_records_pkey PRIMARY KEY (id);


--
-- Name: cm_usage_records cm_usage_records_source_key_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cm_usage_records
    ADD CONSTRAINT cm_usage_records_source_key_key UNIQUE (source_key);


--
-- Name: cm_actual_costs uq_cm_actual_line; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cm_actual_costs
    ADD CONSTRAINT uq_cm_actual_line UNIQUE (account_id, source_line_item_key);


--
-- Name: cm_billing_imports uq_cm_billing_object; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cm_billing_imports
    ADD CONSTRAINT uq_cm_billing_object UNIQUE (account_id, s3_key, s3_version_id);


--
-- Name: cm_daily_cost_status uq_cm_daily_status; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cm_daily_cost_status
    ADD CONSTRAINT uq_cm_daily_status UNIQUE (account_id, billing_date);


--
-- Name: cm_estimated_costs uq_cm_estimate; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cm_estimated_costs
    ADD CONSTRAINT uq_cm_estimate UNIQUE (usage_record_id, pricing_rate_id);


--
-- Name: cm_identity_mappings uq_cm_identity_valid_from; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cm_identity_mappings
    ADD CONSTRAINT uq_cm_identity_valid_from UNIQUE (identity_id, valid_from);


--
-- Name: cm_pricing_products uq_cm_pricing_sku; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cm_pricing_products
    ADD CONSTRAINT uq_cm_pricing_sku UNIQUE (provider, sku);


--
-- Name: cm_pricing_rates uq_cm_rate_version; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cm_pricing_rates
    ADD CONSTRAINT uq_cm_rate_version UNIQUE (product_id, rate_code, effective_from);


--
-- Name: cm_reconciliation_runs uq_cm_recon_attempt; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cm_reconciliation_runs
    ADD CONSTRAINT uq_cm_recon_attempt UNIQUE (account_id, billing_date, attempt);


--
-- Name: cm_aws_resources uq_cm_resource; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cm_aws_resources
    ADD CONSTRAINT uq_cm_resource UNIQUE (account_id, resource_id);


--
-- Name: cm_usage_batches uq_cm_usage_window; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cm_usage_batches
    ADD CONSTRAINT uq_cm_usage_window UNIQUE (account_id, window_start, window_end);


--
-- Name: cm_resource_daily_costs uq_resource_daily_billing; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cm_resource_daily_costs
    ADD CONSTRAINT uq_resource_daily_billing UNIQUE (account_id, service_code, billing_resource_id, usage_date, currency, cost_metric, source);


--
-- Name: idx_cm_resource_events_time; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_cm_resource_events_time ON public.cm_resource_events USING btree (account_id, event_time DESC);


--
-- Name: idx_daily_cost_date; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_daily_cost_date ON public.cm_resource_daily_costs USING btree (usage_date);


--
-- Name: idx_daily_cost_resource; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_daily_cost_resource ON public.cm_resource_daily_costs USING btree (account_id, service_code, resource_id, usage_date);


--
-- Name: idx_resource_cost_sync; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_resource_cost_sync ON public.cm_resource_cost_sync USING btree (account_id, service_code, started_at DESC);


--
-- Name: ix_cm_employees_email; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_cm_employees_email ON public.cm_employees USING btree (email);


--
-- Name: ix_cm_pricing_service; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_cm_pricing_service ON public.cm_pricing_products USING btree (service_code);


--
-- Name: ix_cm_rate_lookup; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_cm_rate_lookup ON public.cm_pricing_rates USING btree (product_id, effective_from, effective_to);


--
-- Name: ix_cm_usage_period; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_cm_usage_period ON public.cm_usage_records USING btree (account_id, period_start, period_end);


--
-- Name: cm_resource_cost_summary _RETURN; Type: RULE; Schema: public; Owner: -
--

CREATE OR REPLACE VIEW public.cm_resource_cost_summary AS
 SELECT r.id,
    r.account_id,
    a.account_name,
    r.resource_id,
    r.resource_name,
    r.service_code,
    r.region,
    r.created_at,
    r.created_by,
    r.created_by_type,
    r.resource_status,
    r.last_event_at,
        CASE
            WHEN (count(c.id) > 0) THEN sum(c.amount)
            WHEN ((r.service_code)::text = ANY ((ARRAY['VPC'::character varying, 'SUBNET'::character varying, 'SECURITY_GROUP'::character varying])::text[])) THEN (0)::numeric
            ELSE NULL::numeric
        END AS collected_cost_usd,
    min(c.usage_date) AS billing_from,
    max(c.usage_date) AS billing_to,
    count(DISTINCT c.usage_date) AS billing_days,
    bool_or(c.is_estimated) AS provisional_billing,
    max(c.collected_at) AS last_cost_sync,
        CASE
            WHEN ((count(c.id) = 0) AND ((r.service_code)::text = ANY ((ARRAY['VPC'::character varying, 'SUBNET'::character varying, 'SECURITY_GROUP'::character varying])::text[]))) THEN 'NO_DIRECT_CHARGE'::text
            WHEN (count(c.id) = 0) THEN 'BILLING_UNAVAILABLE'::text
            WHEN (min(c.usage_date) > ((r.created_at AT TIME ZONE 'UTC'::text))::date) THEN 'POSSIBLE_PARTIAL_HISTORY'::text
            WHEN (count(DISTINCT c.usage_date) < ((max(c.usage_date) - ((r.created_at AT TIME ZONE 'UTC'::text))::date) + 1)) THEN 'POSSIBLE_BILLING_GAPS'::text
            WHEN bool_or(c.is_estimated) THEN 'PROVISIONAL'::text
            ELSE 'AVAILABLE'::text
        END AS cost_status
   FROM ((public.cm_aws_resources r
     LEFT JOIN public.cm_aws_accounts a ON (((a.account_id)::text = (r.account_id)::text)))
     LEFT JOIN public.cm_resource_daily_costs c ON ((((c.account_id)::text = (r.account_id)::text) AND ((c.resource_id)::text = (r.resource_id)::text) AND ((c.service_code)::text = (r.service_code)::text) AND (c.usage_date >= ((r.created_at AT TIME ZONE 'UTC'::text))::date) AND ((c.currency)::text = 'USD'::text) AND ((c.source)::text = 'AWS_COST_EXPLORER'::text) AND ((c.cost_metric)::text = 'UnblendedCost'::text))))
  WHERE (r.created_by_type = 'human'::text)
  GROUP BY r.id, a.account_name;


--
-- Name: cm_actual_costs cm_actual_costs_account_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cm_actual_costs
    ADD CONSTRAINT cm_actual_costs_account_id_fkey FOREIGN KEY (account_id) REFERENCES public.cm_aws_accounts(account_id);


--
-- Name: cm_actual_costs cm_actual_costs_billing_import_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cm_actual_costs
    ADD CONSTRAINT cm_actual_costs_billing_import_id_fkey FOREIGN KEY (billing_import_id) REFERENCES public.cm_billing_imports(id);


--
-- Name: cm_actual_costs cm_actual_costs_employee_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cm_actual_costs
    ADD CONSTRAINT cm_actual_costs_employee_id_fkey FOREIGN KEY (employee_id) REFERENCES public.cm_employees(id);


--
-- Name: cm_aws_resources cm_aws_resources_account_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cm_aws_resources
    ADD CONSTRAINT cm_aws_resources_account_id_fkey FOREIGN KEY (account_id) REFERENCES public.cm_aws_accounts(account_id);


--
-- Name: cm_aws_resources cm_aws_resources_owner_employee_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cm_aws_resources
    ADD CONSTRAINT cm_aws_resources_owner_employee_id_fkey FOREIGN KEY (owner_employee_id) REFERENCES public.cm_employees(id);


--
-- Name: cm_billing_imports cm_billing_imports_account_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cm_billing_imports
    ADD CONSTRAINT cm_billing_imports_account_id_fkey FOREIGN KEY (account_id) REFERENCES public.cm_aws_accounts(account_id);


--
-- Name: cm_daily_cost_status cm_daily_cost_status_account_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cm_daily_cost_status
    ADD CONSTRAINT cm_daily_cost_status_account_id_fkey FOREIGN KEY (account_id) REFERENCES public.cm_aws_accounts(account_id);


--
-- Name: cm_estimated_costs cm_estimated_costs_pricing_rate_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cm_estimated_costs
    ADD CONSTRAINT cm_estimated_costs_pricing_rate_id_fkey FOREIGN KEY (pricing_rate_id) REFERENCES public.cm_pricing_rates(id);


--
-- Name: cm_estimated_costs cm_estimated_costs_usage_record_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cm_estimated_costs
    ADD CONSTRAINT cm_estimated_costs_usage_record_id_fkey FOREIGN KEY (usage_record_id) REFERENCES public.cm_usage_records(id);


--
-- Name: cm_identity_mappings cm_identity_mappings_employee_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cm_identity_mappings
    ADD CONSTRAINT cm_identity_mappings_employee_id_fkey FOREIGN KEY (employee_id) REFERENCES public.cm_employees(id);


--
-- Name: cm_pricing_rates cm_pricing_rates_product_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cm_pricing_rates
    ADD CONSTRAINT cm_pricing_rates_product_id_fkey FOREIGN KEY (product_id) REFERENCES public.cm_pricing_products(id);


--
-- Name: cm_reconciliation_items cm_reconciliation_items_actual_cost_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cm_reconciliation_items
    ADD CONSTRAINT cm_reconciliation_items_actual_cost_id_fkey FOREIGN KEY (actual_cost_id) REFERENCES public.cm_actual_costs(id);


--
-- Name: cm_reconciliation_items cm_reconciliation_items_estimated_cost_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cm_reconciliation_items
    ADD CONSTRAINT cm_reconciliation_items_estimated_cost_id_fkey FOREIGN KEY (estimated_cost_id) REFERENCES public.cm_estimated_costs(id);


--
-- Name: cm_reconciliation_items cm_reconciliation_items_run_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cm_reconciliation_items
    ADD CONSTRAINT cm_reconciliation_items_run_id_fkey FOREIGN KEY (run_id) REFERENCES public.cm_reconciliation_runs(id);


--
-- Name: cm_reconciliation_runs cm_reconciliation_runs_account_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cm_reconciliation_runs
    ADD CONSTRAINT cm_reconciliation_runs_account_id_fkey FOREIGN KEY (account_id) REFERENCES public.cm_aws_accounts(account_id);


--
-- Name: cm_usage_batches cm_usage_batches_account_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cm_usage_batches
    ADD CONSTRAINT cm_usage_batches_account_id_fkey FOREIGN KEY (account_id) REFERENCES public.cm_aws_accounts(account_id);


--
-- Name: cm_usage_records cm_usage_records_account_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cm_usage_records
    ADD CONSTRAINT cm_usage_records_account_id_fkey FOREIGN KEY (account_id) REFERENCES public.cm_aws_accounts(account_id);


--
-- Name: cm_usage_records cm_usage_records_batch_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cm_usage_records
    ADD CONSTRAINT cm_usage_records_batch_id_fkey FOREIGN KEY (batch_id) REFERENCES public.cm_usage_batches(id);


--
-- Name: cm_usage_records cm_usage_records_employee_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cm_usage_records
    ADD CONSTRAINT cm_usage_records_employee_id_fkey FOREIGN KEY (employee_id) REFERENCES public.cm_employees(id);


--
-- PostgreSQL database dump complete
--

\unrestrict 9WSmGcRhqvgeagheVxoXuABV9MA5mRZ2EDMTcFPkPUh2Hee7IwqlZXmmK55bFfG

