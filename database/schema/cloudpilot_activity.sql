--
-- PostgreSQL database dump
--

\restrict TjXaDMQ4Jdp9nkgwzolkyvXUAVYrTh2NCtTFrc9pkYRGqntZ7KTM83CfsXtCD4w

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

--
-- Name: create_activity_partitions(); Type: PROCEDURE; Schema: public; Owner: -
--

CREATE PROCEDURE public.create_activity_partitions()
    LANGUAGE plpgsql
    AS $$
DECLARE
    partition_date DATE;
    partition_name TEXT;
BEGIN
    FOR partition_date IN
        SELECT generate_series(
            (CURRENT_TIMESTAMP AT TIME ZONE 'UTC')::date - 30,
            (CURRENT_TIMESTAMP AT TIME ZONE 'UTC')::date + 7,
            INTERVAL '1 day'
        )::date
    LOOP
        partition_name :=
            'employee_activity_events_' ||
            to_char(partition_date, 'YYYYMMDD');

        EXECUTE format(
            'CREATE TABLE IF NOT EXISTS %I
             PARTITION OF employee_activity_events
             FOR VALUES FROM (%L) TO (%L)',
            partition_name,
            partition_date,
            partition_date + 1
        );
    END LOOP;
END;
$$;


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: activity_event_dedup; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.activity_event_dedup (
    account_id character varying(20) NOT NULL,
    aws_region character varying(50) NOT NULL,
    event_id character varying(255) NOT NULL,
    event_time timestamp with time zone NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: employee_activity_events; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.employee_activity_events (
    event_id character varying(255) NOT NULL,
    account_id character varying(20) NOT NULL,
    aws_region character varying(50) NOT NULL,
    employee_id bigint,
    identity_id character varying(512),
    actor_type character varying(50),
    event_name character varying(255) NOT NULL,
    event_source character varying(255),
    event_time timestamp with time zone NOT NULL,
    read_only boolean,
    error_code character varying(255),
    created_at timestamp with time zone DEFAULT now() NOT NULL
)
PARTITION BY RANGE (event_time);


--
-- Name: employee_activity_events_20261021; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.employee_activity_events_20261021 (
    event_id character varying(255) NOT NULL,
    account_id character varying(20) NOT NULL,
    aws_region character varying(50) NOT NULL,
    employee_id bigint,
    identity_id character varying(512),
    actor_type character varying(50),
    event_name character varying(255) NOT NULL,
    event_source character varying(255),
    event_time timestamp with time zone NOT NULL,
    read_only boolean,
    error_code character varying(255),
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: employee_activity_events_20261022; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.employee_activity_events_20261022 (
    event_id character varying(255) NOT NULL,
    account_id character varying(20) NOT NULL,
    aws_region character varying(50) NOT NULL,
    employee_id bigint,
    identity_id character varying(512),
    actor_type character varying(50),
    event_name character varying(255) NOT NULL,
    event_source character varying(255),
    event_time timestamp with time zone NOT NULL,
    read_only boolean,
    error_code character varying(255),
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: employee_activity_events_20261023; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.employee_activity_events_20261023 (
    event_id character varying(255) NOT NULL,
    account_id character varying(20) NOT NULL,
    aws_region character varying(50) NOT NULL,
    employee_id bigint,
    identity_id character varying(512),
    actor_type character varying(50),
    event_name character varying(255) NOT NULL,
    event_source character varying(255),
    event_time timestamp with time zone NOT NULL,
    read_only boolean,
    error_code character varying(255),
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: employee_activity_events_20261024; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.employee_activity_events_20261024 (
    event_id character varying(255) NOT NULL,
    account_id character varying(20) NOT NULL,
    aws_region character varying(50) NOT NULL,
    employee_id bigint,
    identity_id character varying(512),
    actor_type character varying(50),
    event_name character varying(255) NOT NULL,
    event_source character varying(255),
    event_time timestamp with time zone NOT NULL,
    read_only boolean,
    error_code character varying(255),
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: employee_activity_events_20261025; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.employee_activity_events_20261025 (
    event_id character varying(255) NOT NULL,
    account_id character varying(20) NOT NULL,
    aws_region character varying(50) NOT NULL,
    employee_id bigint,
    identity_id character varying(512),
    actor_type character varying(50),
    event_name character varying(255) NOT NULL,
    event_source character varying(255),
    event_time timestamp with time zone NOT NULL,
    read_only boolean,
    error_code character varying(255),
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: employee_activity_events_20261026; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.employee_activity_events_20261026 (
    event_id character varying(255) NOT NULL,
    account_id character varying(20) NOT NULL,
    aws_region character varying(50) NOT NULL,
    employee_id bigint,
    identity_id character varying(512),
    actor_type character varying(50),
    event_name character varying(255) NOT NULL,
    event_source character varying(255),
    event_time timestamp with time zone NOT NULL,
    read_only boolean,
    error_code character varying(255),
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: employee_activity_events_20261027; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.employee_activity_events_20261027 (
    event_id character varying(255) NOT NULL,
    account_id character varying(20) NOT NULL,
    aws_region character varying(50) NOT NULL,
    employee_id bigint,
    identity_id character varying(512),
    actor_type character varying(50),
    event_name character varying(255) NOT NULL,
    event_source character varying(255),
    event_time timestamp with time zone NOT NULL,
    read_only boolean,
    error_code character varying(255),
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: employee_activity_events_20261028; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.employee_activity_events_20261028 (
    event_id character varying(255) NOT NULL,
    account_id character varying(20) NOT NULL,
    aws_region character varying(50) NOT NULL,
    employee_id bigint,
    identity_id character varying(512),
    actor_type character varying(50),
    event_name character varying(255) NOT NULL,
    event_source character varying(255),
    event_time timestamp with time zone NOT NULL,
    read_only boolean,
    error_code character varying(255),
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: employee_activity_events_20261029; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.employee_activity_events_20261029 (
    event_id character varying(255) NOT NULL,
    account_id character varying(20) NOT NULL,
    aws_region character varying(50) NOT NULL,
    employee_id bigint,
    identity_id character varying(512),
    actor_type character varying(50),
    event_name character varying(255) NOT NULL,
    event_source character varying(255),
    event_time timestamp with time zone NOT NULL,
    read_only boolean,
    error_code character varying(255),
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: employee_activity_events_20261030; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.employee_activity_events_20261030 (
    event_id character varying(255) NOT NULL,
    account_id character varying(20) NOT NULL,
    aws_region character varying(50) NOT NULL,
    employee_id bigint,
    identity_id character varying(512),
    actor_type character varying(50),
    event_name character varying(255) NOT NULL,
    event_source character varying(255),
    event_time timestamp with time zone NOT NULL,
    read_only boolean,
    error_code character varying(255),
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: employee_activity_events_20261031; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.employee_activity_events_20261031 (
    event_id character varying(255) NOT NULL,
    account_id character varying(20) NOT NULL,
    aws_region character varying(50) NOT NULL,
    employee_id bigint,
    identity_id character varying(512),
    actor_type character varying(50),
    event_name character varying(255) NOT NULL,
    event_source character varying(255),
    event_time timestamp with time zone NOT NULL,
    read_only boolean,
    error_code character varying(255),
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: employee_activity_events_20261101; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.employee_activity_events_20261101 (
    event_id character varying(255) NOT NULL,
    account_id character varying(20) NOT NULL,
    aws_region character varying(50) NOT NULL,
    employee_id bigint,
    identity_id character varying(512),
    actor_type character varying(50),
    event_name character varying(255) NOT NULL,
    event_source character varying(255),
    event_time timestamp with time zone NOT NULL,
    read_only boolean,
    error_code character varying(255),
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: employee_activity_events_20261102; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.employee_activity_events_20261102 (
    event_id character varying(255) NOT NULL,
    account_id character varying(20) NOT NULL,
    aws_region character varying(50) NOT NULL,
    employee_id bigint,
    identity_id character varying(512),
    actor_type character varying(50),
    event_name character varying(255) NOT NULL,
    event_source character varying(255),
    event_time timestamp with time zone NOT NULL,
    read_only boolean,
    error_code character varying(255),
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: employee_activity_events_20261103; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.employee_activity_events_20261103 (
    event_id character varying(255) NOT NULL,
    account_id character varying(20) NOT NULL,
    aws_region character varying(50) NOT NULL,
    employee_id bigint,
    identity_id character varying(512),
    actor_type character varying(50),
    event_name character varying(255) NOT NULL,
    event_source character varying(255),
    event_time timestamp with time zone NOT NULL,
    read_only boolean,
    error_code character varying(255),
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: employee_activity_events_20261104; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.employee_activity_events_20261104 (
    event_id character varying(255) NOT NULL,
    account_id character varying(20) NOT NULL,
    aws_region character varying(50) NOT NULL,
    employee_id bigint,
    identity_id character varying(512),
    actor_type character varying(50),
    event_name character varying(255) NOT NULL,
    event_source character varying(255),
    event_time timestamp with time zone NOT NULL,
    read_only boolean,
    error_code character varying(255),
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: employee_activity_events_20261105; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.employee_activity_events_20261105 (
    event_id character varying(255) NOT NULL,
    account_id character varying(20) NOT NULL,
    aws_region character varying(50) NOT NULL,
    employee_id bigint,
    identity_id character varying(512),
    actor_type character varying(50),
    event_name character varying(255) NOT NULL,
    event_source character varying(255),
    event_time timestamp with time zone NOT NULL,
    read_only boolean,
    error_code character varying(255),
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: employee_activity_events_20261106; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.employee_activity_events_20261106 (
    event_id character varying(255) NOT NULL,
    account_id character varying(20) NOT NULL,
    aws_region character varying(50) NOT NULL,
    employee_id bigint,
    identity_id character varying(512),
    actor_type character varying(50),
    event_name character varying(255) NOT NULL,
    event_source character varying(255),
    event_time timestamp with time zone NOT NULL,
    read_only boolean,
    error_code character varying(255),
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: employee_activity_events_20261107; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.employee_activity_events_20261107 (
    event_id character varying(255) NOT NULL,
    account_id character varying(20) NOT NULL,
    aws_region character varying(50) NOT NULL,
    employee_id bigint,
    identity_id character varying(512),
    actor_type character varying(50),
    event_name character varying(255) NOT NULL,
    event_source character varying(255),
    event_time timestamp with time zone NOT NULL,
    read_only boolean,
    error_code character varying(255),
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: employee_activity_events_20261108; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.employee_activity_events_20261108 (
    event_id character varying(255) NOT NULL,
    account_id character varying(20) NOT NULL,
    aws_region character varying(50) NOT NULL,
    employee_id bigint,
    identity_id character varying(512),
    actor_type character varying(50),
    event_name character varying(255) NOT NULL,
    event_source character varying(255),
    event_time timestamp with time zone NOT NULL,
    read_only boolean,
    error_code character varying(255),
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: employee_activity_events_20261109; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.employee_activity_events_20261109 (
    event_id character varying(255) NOT NULL,
    account_id character varying(20) NOT NULL,
    aws_region character varying(50) NOT NULL,
    employee_id bigint,
    identity_id character varying(512),
    actor_type character varying(50),
    event_name character varying(255) NOT NULL,
    event_source character varying(255),
    event_time timestamp with time zone NOT NULL,
    read_only boolean,
    error_code character varying(255),
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: employee_activity_events_20261110; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.employee_activity_events_20261110 (
    event_id character varying(255) NOT NULL,
    account_id character varying(20) NOT NULL,
    aws_region character varying(50) NOT NULL,
    employee_id bigint,
    identity_id character varying(512),
    actor_type character varying(50),
    event_name character varying(255) NOT NULL,
    event_source character varying(255),
    event_time timestamp with time zone NOT NULL,
    read_only boolean,
    error_code character varying(255),
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: employee_activity_events_20261111; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.employee_activity_events_20261111 (
    event_id character varying(255) NOT NULL,
    account_id character varying(20) NOT NULL,
    aws_region character varying(50) NOT NULL,
    employee_id bigint,
    identity_id character varying(512),
    actor_type character varying(50),
    event_name character varying(255) NOT NULL,
    event_source character varying(255),
    event_time timestamp with time zone NOT NULL,
    read_only boolean,
    error_code character varying(255),
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: employee_activity_events_20261112; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.employee_activity_events_20261112 (
    event_id character varying(255) NOT NULL,
    account_id character varying(20) NOT NULL,
    aws_region character varying(50) NOT NULL,
    employee_id bigint,
    identity_id character varying(512),
    actor_type character varying(50),
    event_name character varying(255) NOT NULL,
    event_source character varying(255),
    event_time timestamp with time zone NOT NULL,
    read_only boolean,
    error_code character varying(255),
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: employee_activity_events_20261113; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.employee_activity_events_20261113 (
    event_id character varying(255) NOT NULL,
    account_id character varying(20) NOT NULL,
    aws_region character varying(50) NOT NULL,
    employee_id bigint,
    identity_id character varying(512),
    actor_type character varying(50),
    event_name character varying(255) NOT NULL,
    event_source character varying(255),
    event_time timestamp with time zone NOT NULL,
    read_only boolean,
    error_code character varying(255),
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: employee_activity_events_20261114; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.employee_activity_events_20261114 (
    event_id character varying(255) NOT NULL,
    account_id character varying(20) NOT NULL,
    aws_region character varying(50) NOT NULL,
    employee_id bigint,
    identity_id character varying(512),
    actor_type character varying(50),
    event_name character varying(255) NOT NULL,
    event_source character varying(255),
    event_time timestamp with time zone NOT NULL,
    read_only boolean,
    error_code character varying(255),
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: employee_activity_events_20261115; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.employee_activity_events_20261115 (
    event_id character varying(255) NOT NULL,
    account_id character varying(20) NOT NULL,
    aws_region character varying(50) NOT NULL,
    employee_id bigint,
    identity_id character varying(512),
    actor_type character varying(50),
    event_name character varying(255) NOT NULL,
    event_source character varying(255),
    event_time timestamp with time zone NOT NULL,
    read_only boolean,
    error_code character varying(255),
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: employee_activity_events_20261116; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.employee_activity_events_20261116 (
    event_id character varying(255) NOT NULL,
    account_id character varying(20) NOT NULL,
    aws_region character varying(50) NOT NULL,
    employee_id bigint,
    identity_id character varying(512),
    actor_type character varying(50),
    event_name character varying(255) NOT NULL,
    event_source character varying(255),
    event_time timestamp with time zone NOT NULL,
    read_only boolean,
    error_code character varying(255),
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: employee_activity_events_20261117; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.employee_activity_events_20261117 (
    event_id character varying(255) NOT NULL,
    account_id character varying(20) NOT NULL,
    aws_region character varying(50) NOT NULL,
    employee_id bigint,
    identity_id character varying(512),
    actor_type character varying(50),
    event_name character varying(255) NOT NULL,
    event_source character varying(255),
    event_time timestamp with time zone NOT NULL,
    read_only boolean,
    error_code character varying(255),
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: employee_activity_events_20261118; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.employee_activity_events_20261118 (
    event_id character varying(255) NOT NULL,
    account_id character varying(20) NOT NULL,
    aws_region character varying(50) NOT NULL,
    employee_id bigint,
    identity_id character varying(512),
    actor_type character varying(50),
    event_name character varying(255) NOT NULL,
    event_source character varying(255),
    event_time timestamp with time zone NOT NULL,
    read_only boolean,
    error_code character varying(255),
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: employee_activity_events_20261119; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.employee_activity_events_20261119 (
    event_id character varying(255) NOT NULL,
    account_id character varying(20) NOT NULL,
    aws_region character varying(50) NOT NULL,
    employee_id bigint,
    identity_id character varying(512),
    actor_type character varying(50),
    event_name character varying(255) NOT NULL,
    event_source character varying(255),
    event_time timestamp with time zone NOT NULL,
    read_only boolean,
    error_code character varying(255),
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: employee_activity_events_20261120; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.employee_activity_events_20261120 (
    event_id character varying(255) NOT NULL,
    account_id character varying(20) NOT NULL,
    aws_region character varying(50) NOT NULL,
    employee_id bigint,
    identity_id character varying(512),
    actor_type character varying(50),
    event_name character varying(255) NOT NULL,
    event_source character varying(255),
    event_time timestamp with time zone NOT NULL,
    read_only boolean,
    error_code character varying(255),
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: employee_activity_events_20261121; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.employee_activity_events_20261121 (
    event_id character varying(255) NOT NULL,
    account_id character varying(20) NOT NULL,
    aws_region character varying(50) NOT NULL,
    employee_id bigint,
    identity_id character varying(512),
    actor_type character varying(50),
    event_name character varying(255) NOT NULL,
    event_source character varying(255),
    event_time timestamp with time zone NOT NULL,
    read_only boolean,
    error_code character varying(255),
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: employee_activity_events_20261122; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.employee_activity_events_20261122 (
    event_id character varying(255) NOT NULL,
    account_id character varying(20) NOT NULL,
    aws_region character varying(50) NOT NULL,
    employee_id bigint,
    identity_id character varying(512),
    actor_type character varying(50),
    event_name character varying(255) NOT NULL,
    event_source character varying(255),
    event_time timestamp with time zone NOT NULL,
    read_only boolean,
    error_code character varying(255),
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: employee_activity_events_20261123; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.employee_activity_events_20261123 (
    event_id character varying(255) NOT NULL,
    account_id character varying(20) NOT NULL,
    aws_region character varying(50) NOT NULL,
    employee_id bigint,
    identity_id character varying(512),
    actor_type character varying(50),
    event_name character varying(255) NOT NULL,
    event_source character varying(255),
    event_time timestamp with time zone NOT NULL,
    read_only boolean,
    error_code character varying(255),
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: employee_activity_events_20261124; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.employee_activity_events_20261124 (
    event_id character varying(255) NOT NULL,
    account_id character varying(20) NOT NULL,
    aws_region character varying(50) NOT NULL,
    employee_id bigint,
    identity_id character varying(512),
    actor_type character varying(50),
    event_name character varying(255) NOT NULL,
    event_source character varying(255),
    event_time timestamp with time zone NOT NULL,
    read_only boolean,
    error_code character varying(255),
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: employee_activity_events_20261125; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.employee_activity_events_20261125 (
    event_id character varying(255) NOT NULL,
    account_id character varying(20) NOT NULL,
    aws_region character varying(50) NOT NULL,
    employee_id bigint,
    identity_id character varying(512),
    actor_type character varying(50),
    event_name character varying(255) NOT NULL,
    event_source character varying(255),
    event_time timestamp with time zone NOT NULL,
    read_only boolean,
    error_code character varying(255),
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: employee_activity_events_20261126; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.employee_activity_events_20261126 (
    event_id character varying(255) NOT NULL,
    account_id character varying(20) NOT NULL,
    aws_region character varying(50) NOT NULL,
    employee_id bigint,
    identity_id character varying(512),
    actor_type character varying(50),
    event_name character varying(255) NOT NULL,
    event_source character varying(255),
    event_time timestamp with time zone NOT NULL,
    read_only boolean,
    error_code character varying(255),
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: employee_activity_events_20261127; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.employee_activity_events_20261127 (
    event_id character varying(255) NOT NULL,
    account_id character varying(20) NOT NULL,
    aws_region character varying(50) NOT NULL,
    employee_id bigint,
    identity_id character varying(512),
    actor_type character varying(50),
    event_name character varying(255) NOT NULL,
    event_source character varying(255),
    event_time timestamp with time zone NOT NULL,
    read_only boolean,
    error_code character varying(255),
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: employee_console_logins; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.employee_console_logins (
    id bigint NOT NULL,
    employee_id bigint,
    identity_id character varying(512),
    account_id character varying(20) NOT NULL,
    aws_region character varying(50) NOT NULL,
    event_id character varying(255) NOT NULL,
    login_time timestamp with time zone NOT NULL,
    login_result character varying(50)
);


--
-- Name: employee_console_logins_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.employee_console_logins ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.employee_console_logins_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: employee_daily_summary; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.employee_daily_summary (
    employee_id bigint NOT NULL,
    account_id character varying(20) NOT NULL,
    activity_date date NOT NULL,
    api_event_count bigint DEFAULT 0 NOT NULL,
    console_login_count bigint DEFAULT 0 NOT NULL,
    last_activity_at timestamp with time zone
);


--
-- Name: employees; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.employees (
    id bigint NOT NULL,
    identity_id character varying(512) NOT NULL,
    identity_center_user_id character varying(255),
    email character varying(320),
    display_name character varying(255),
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: employees_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.employees ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.employees_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: sync_checkpoints; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.sync_checkpoints (
    account_id character varying(20) NOT NULL,
    aws_region character varying(50) NOT NULL,
    last_successful_sync timestamp with time zone,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: employee_activity_events_20261021; Type: TABLE ATTACH; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_activity_events ATTACH PARTITION public.employee_activity_events_20261021 FOR VALUES FROM ('2026-10-21 00:00:00+00') TO ('2026-10-22 00:00:00+00');


--
-- Name: employee_activity_events_20261022; Type: TABLE ATTACH; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_activity_events ATTACH PARTITION public.employee_activity_events_20261022 FOR VALUES FROM ('2026-10-22 00:00:00+00') TO ('2026-10-23 00:00:00+00');


--
-- Name: employee_activity_events_20261023; Type: TABLE ATTACH; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_activity_events ATTACH PARTITION public.employee_activity_events_20261023 FOR VALUES FROM ('2026-10-23 00:00:00+00') TO ('2026-10-24 00:00:00+00');


--
-- Name: employee_activity_events_20261024; Type: TABLE ATTACH; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_activity_events ATTACH PARTITION public.employee_activity_events_20261024 FOR VALUES FROM ('2026-10-24 00:00:00+00') TO ('2026-10-25 00:00:00+00');


--
-- Name: employee_activity_events_20261025; Type: TABLE ATTACH; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_activity_events ATTACH PARTITION public.employee_activity_events_20261025 FOR VALUES FROM ('2026-10-25 00:00:00+00') TO ('2026-10-26 00:00:00+00');


--
-- Name: employee_activity_events_20261026; Type: TABLE ATTACH; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_activity_events ATTACH PARTITION public.employee_activity_events_20261026 FOR VALUES FROM ('2026-10-26 00:00:00+00') TO ('2026-10-27 00:00:00+00');


--
-- Name: employee_activity_events_20261027; Type: TABLE ATTACH; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_activity_events ATTACH PARTITION public.employee_activity_events_20261027 FOR VALUES FROM ('2026-10-27 00:00:00+00') TO ('2026-10-28 00:00:00+00');


--
-- Name: employee_activity_events_20261028; Type: TABLE ATTACH; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_activity_events ATTACH PARTITION public.employee_activity_events_20261028 FOR VALUES FROM ('2026-10-28 00:00:00+00') TO ('2026-10-29 00:00:00+00');


--
-- Name: employee_activity_events_20261029; Type: TABLE ATTACH; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_activity_events ATTACH PARTITION public.employee_activity_events_20261029 FOR VALUES FROM ('2026-10-29 00:00:00+00') TO ('2026-10-30 00:00:00+00');


--
-- Name: employee_activity_events_20261030; Type: TABLE ATTACH; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_activity_events ATTACH PARTITION public.employee_activity_events_20261030 FOR VALUES FROM ('2026-10-30 00:00:00+00') TO ('2026-10-31 00:00:00+00');


--
-- Name: employee_activity_events_20261031; Type: TABLE ATTACH; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_activity_events ATTACH PARTITION public.employee_activity_events_20261031 FOR VALUES FROM ('2026-10-31 00:00:00+00') TO ('2026-11-01 00:00:00+00');


--
-- Name: employee_activity_events_20261101; Type: TABLE ATTACH; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_activity_events ATTACH PARTITION public.employee_activity_events_20261101 FOR VALUES FROM ('2026-11-01 00:00:00+00') TO ('2026-11-02 00:00:00+00');


--
-- Name: employee_activity_events_20261102; Type: TABLE ATTACH; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_activity_events ATTACH PARTITION public.employee_activity_events_20261102 FOR VALUES FROM ('2026-11-02 00:00:00+00') TO ('2026-11-03 00:00:00+00');


--
-- Name: employee_activity_events_20261103; Type: TABLE ATTACH; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_activity_events ATTACH PARTITION public.employee_activity_events_20261103 FOR VALUES FROM ('2026-11-03 00:00:00+00') TO ('2026-11-04 00:00:00+00');


--
-- Name: employee_activity_events_20261104; Type: TABLE ATTACH; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_activity_events ATTACH PARTITION public.employee_activity_events_20261104 FOR VALUES FROM ('2026-11-04 00:00:00+00') TO ('2026-11-05 00:00:00+00');


--
-- Name: employee_activity_events_20261105; Type: TABLE ATTACH; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_activity_events ATTACH PARTITION public.employee_activity_events_20261105 FOR VALUES FROM ('2026-11-05 00:00:00+00') TO ('2026-11-06 00:00:00+00');


--
-- Name: employee_activity_events_20261106; Type: TABLE ATTACH; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_activity_events ATTACH PARTITION public.employee_activity_events_20261106 FOR VALUES FROM ('2026-11-06 00:00:00+00') TO ('2026-11-07 00:00:00+00');


--
-- Name: employee_activity_events_20261107; Type: TABLE ATTACH; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_activity_events ATTACH PARTITION public.employee_activity_events_20261107 FOR VALUES FROM ('2026-11-07 00:00:00+00') TO ('2026-11-08 00:00:00+00');


--
-- Name: employee_activity_events_20261108; Type: TABLE ATTACH; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_activity_events ATTACH PARTITION public.employee_activity_events_20261108 FOR VALUES FROM ('2026-11-08 00:00:00+00') TO ('2026-11-09 00:00:00+00');


--
-- Name: employee_activity_events_20261109; Type: TABLE ATTACH; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_activity_events ATTACH PARTITION public.employee_activity_events_20261109 FOR VALUES FROM ('2026-11-09 00:00:00+00') TO ('2026-11-10 00:00:00+00');


--
-- Name: employee_activity_events_20261110; Type: TABLE ATTACH; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_activity_events ATTACH PARTITION public.employee_activity_events_20261110 FOR VALUES FROM ('2026-11-10 00:00:00+00') TO ('2026-11-11 00:00:00+00');


--
-- Name: employee_activity_events_20261111; Type: TABLE ATTACH; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_activity_events ATTACH PARTITION public.employee_activity_events_20261111 FOR VALUES FROM ('2026-11-11 00:00:00+00') TO ('2026-11-12 00:00:00+00');


--
-- Name: employee_activity_events_20261112; Type: TABLE ATTACH; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_activity_events ATTACH PARTITION public.employee_activity_events_20261112 FOR VALUES FROM ('2026-11-12 00:00:00+00') TO ('2026-11-13 00:00:00+00');


--
-- Name: employee_activity_events_20261113; Type: TABLE ATTACH; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_activity_events ATTACH PARTITION public.employee_activity_events_20261113 FOR VALUES FROM ('2026-11-13 00:00:00+00') TO ('2026-11-14 00:00:00+00');


--
-- Name: employee_activity_events_20261114; Type: TABLE ATTACH; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_activity_events ATTACH PARTITION public.employee_activity_events_20261114 FOR VALUES FROM ('2026-11-14 00:00:00+00') TO ('2026-11-15 00:00:00+00');


--
-- Name: employee_activity_events_20261115; Type: TABLE ATTACH; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_activity_events ATTACH PARTITION public.employee_activity_events_20261115 FOR VALUES FROM ('2026-11-15 00:00:00+00') TO ('2026-11-16 00:00:00+00');


--
-- Name: employee_activity_events_20261116; Type: TABLE ATTACH; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_activity_events ATTACH PARTITION public.employee_activity_events_20261116 FOR VALUES FROM ('2026-11-16 00:00:00+00') TO ('2026-11-17 00:00:00+00');


--
-- Name: employee_activity_events_20261117; Type: TABLE ATTACH; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_activity_events ATTACH PARTITION public.employee_activity_events_20261117 FOR VALUES FROM ('2026-11-17 00:00:00+00') TO ('2026-11-18 00:00:00+00');


--
-- Name: employee_activity_events_20261118; Type: TABLE ATTACH; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_activity_events ATTACH PARTITION public.employee_activity_events_20261118 FOR VALUES FROM ('2026-11-18 00:00:00+00') TO ('2026-11-19 00:00:00+00');


--
-- Name: employee_activity_events_20261119; Type: TABLE ATTACH; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_activity_events ATTACH PARTITION public.employee_activity_events_20261119 FOR VALUES FROM ('2026-11-19 00:00:00+00') TO ('2026-11-20 00:00:00+00');


--
-- Name: employee_activity_events_20261120; Type: TABLE ATTACH; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_activity_events ATTACH PARTITION public.employee_activity_events_20261120 FOR VALUES FROM ('2026-11-20 00:00:00+00') TO ('2026-11-21 00:00:00+00');


--
-- Name: employee_activity_events_20261121; Type: TABLE ATTACH; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_activity_events ATTACH PARTITION public.employee_activity_events_20261121 FOR VALUES FROM ('2026-11-21 00:00:00+00') TO ('2026-11-22 00:00:00+00');


--
-- Name: employee_activity_events_20261122; Type: TABLE ATTACH; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_activity_events ATTACH PARTITION public.employee_activity_events_20261122 FOR VALUES FROM ('2026-11-22 00:00:00+00') TO ('2026-11-23 00:00:00+00');


--
-- Name: employee_activity_events_20261123; Type: TABLE ATTACH; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_activity_events ATTACH PARTITION public.employee_activity_events_20261123 FOR VALUES FROM ('2026-11-23 00:00:00+00') TO ('2026-11-24 00:00:00+00');


--
-- Name: employee_activity_events_20261124; Type: TABLE ATTACH; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_activity_events ATTACH PARTITION public.employee_activity_events_20261124 FOR VALUES FROM ('2026-11-24 00:00:00+00') TO ('2026-11-25 00:00:00+00');


--
-- Name: employee_activity_events_20261125; Type: TABLE ATTACH; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_activity_events ATTACH PARTITION public.employee_activity_events_20261125 FOR VALUES FROM ('2026-11-25 00:00:00+00') TO ('2026-11-26 00:00:00+00');


--
-- Name: employee_activity_events_20261126; Type: TABLE ATTACH; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_activity_events ATTACH PARTITION public.employee_activity_events_20261126 FOR VALUES FROM ('2026-11-26 00:00:00+00') TO ('2026-11-27 00:00:00+00');


--
-- Name: employee_activity_events_20261127; Type: TABLE ATTACH; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_activity_events ATTACH PARTITION public.employee_activity_events_20261127 FOR VALUES FROM ('2026-11-27 00:00:00+00') TO ('2026-11-28 00:00:00+00');


--
-- Name: activity_event_dedup activity_event_dedup_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.activity_event_dedup
    ADD CONSTRAINT activity_event_dedup_pkey PRIMARY KEY (account_id, aws_region, event_id);


--
-- Name: employee_activity_events employee_activity_events_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_activity_events
    ADD CONSTRAINT employee_activity_events_pkey PRIMARY KEY (event_time, account_id, aws_region, event_id);


--
-- Name: employee_activity_events_20261021 employee_activity_events_20261021_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_activity_events_20261021
    ADD CONSTRAINT employee_activity_events_20261021_pkey PRIMARY KEY (event_time, account_id, aws_region, event_id);


--
-- Name: employee_activity_events_20261022 employee_activity_events_20261022_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_activity_events_20261022
    ADD CONSTRAINT employee_activity_events_20261022_pkey PRIMARY KEY (event_time, account_id, aws_region, event_id);


--
-- Name: employee_activity_events_20261023 employee_activity_events_20261023_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_activity_events_20261023
    ADD CONSTRAINT employee_activity_events_20261023_pkey PRIMARY KEY (event_time, account_id, aws_region, event_id);


--
-- Name: employee_activity_events_20261024 employee_activity_events_20261024_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_activity_events_20261024
    ADD CONSTRAINT employee_activity_events_20261024_pkey PRIMARY KEY (event_time, account_id, aws_region, event_id);


--
-- Name: employee_activity_events_20261025 employee_activity_events_20261025_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_activity_events_20261025
    ADD CONSTRAINT employee_activity_events_20261025_pkey PRIMARY KEY (event_time, account_id, aws_region, event_id);


--
-- Name: employee_activity_events_20261026 employee_activity_events_20261026_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_activity_events_20261026
    ADD CONSTRAINT employee_activity_events_20261026_pkey PRIMARY KEY (event_time, account_id, aws_region, event_id);


--
-- Name: employee_activity_events_20261027 employee_activity_events_20261027_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_activity_events_20261027
    ADD CONSTRAINT employee_activity_events_20261027_pkey PRIMARY KEY (event_time, account_id, aws_region, event_id);


--
-- Name: employee_activity_events_20261028 employee_activity_events_20261028_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_activity_events_20261028
    ADD CONSTRAINT employee_activity_events_20261028_pkey PRIMARY KEY (event_time, account_id, aws_region, event_id);


--
-- Name: employee_activity_events_20261029 employee_activity_events_20261029_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_activity_events_20261029
    ADD CONSTRAINT employee_activity_events_20261029_pkey PRIMARY KEY (event_time, account_id, aws_region, event_id);


--
-- Name: employee_activity_events_20261030 employee_activity_events_20261030_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_activity_events_20261030
    ADD CONSTRAINT employee_activity_events_20261030_pkey PRIMARY KEY (event_time, account_id, aws_region, event_id);


--
-- Name: employee_activity_events_20261031 employee_activity_events_20261031_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_activity_events_20261031
    ADD CONSTRAINT employee_activity_events_20261031_pkey PRIMARY KEY (event_time, account_id, aws_region, event_id);


--
-- Name: employee_activity_events_20261101 employee_activity_events_20261101_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_activity_events_20261101
    ADD CONSTRAINT employee_activity_events_20261101_pkey PRIMARY KEY (event_time, account_id, aws_region, event_id);


--
-- Name: employee_activity_events_20261102 employee_activity_events_20261102_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_activity_events_20261102
    ADD CONSTRAINT employee_activity_events_20261102_pkey PRIMARY KEY (event_time, account_id, aws_region, event_id);


--
-- Name: employee_activity_events_20261103 employee_activity_events_20261103_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_activity_events_20261103
    ADD CONSTRAINT employee_activity_events_20261103_pkey PRIMARY KEY (event_time, account_id, aws_region, event_id);


--
-- Name: employee_activity_events_20261104 employee_activity_events_20261104_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_activity_events_20261104
    ADD CONSTRAINT employee_activity_events_20261104_pkey PRIMARY KEY (event_time, account_id, aws_region, event_id);


--
-- Name: employee_activity_events_20261105 employee_activity_events_20261105_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_activity_events_20261105
    ADD CONSTRAINT employee_activity_events_20261105_pkey PRIMARY KEY (event_time, account_id, aws_region, event_id);


--
-- Name: employee_activity_events_20261106 employee_activity_events_20261106_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_activity_events_20261106
    ADD CONSTRAINT employee_activity_events_20261106_pkey PRIMARY KEY (event_time, account_id, aws_region, event_id);


--
-- Name: employee_activity_events_20261107 employee_activity_events_20261107_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_activity_events_20261107
    ADD CONSTRAINT employee_activity_events_20261107_pkey PRIMARY KEY (event_time, account_id, aws_region, event_id);


--
-- Name: employee_activity_events_20261108 employee_activity_events_20261108_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_activity_events_20261108
    ADD CONSTRAINT employee_activity_events_20261108_pkey PRIMARY KEY (event_time, account_id, aws_region, event_id);


--
-- Name: employee_activity_events_20261109 employee_activity_events_20261109_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_activity_events_20261109
    ADD CONSTRAINT employee_activity_events_20261109_pkey PRIMARY KEY (event_time, account_id, aws_region, event_id);


--
-- Name: employee_activity_events_20261110 employee_activity_events_20261110_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_activity_events_20261110
    ADD CONSTRAINT employee_activity_events_20261110_pkey PRIMARY KEY (event_time, account_id, aws_region, event_id);


--
-- Name: employee_activity_events_20261111 employee_activity_events_20261111_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_activity_events_20261111
    ADD CONSTRAINT employee_activity_events_20261111_pkey PRIMARY KEY (event_time, account_id, aws_region, event_id);


--
-- Name: employee_activity_events_20261112 employee_activity_events_20261112_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_activity_events_20261112
    ADD CONSTRAINT employee_activity_events_20261112_pkey PRIMARY KEY (event_time, account_id, aws_region, event_id);


--
-- Name: employee_activity_events_20261113 employee_activity_events_20261113_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_activity_events_20261113
    ADD CONSTRAINT employee_activity_events_20261113_pkey PRIMARY KEY (event_time, account_id, aws_region, event_id);


--
-- Name: employee_activity_events_20261114 employee_activity_events_20261114_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_activity_events_20261114
    ADD CONSTRAINT employee_activity_events_20261114_pkey PRIMARY KEY (event_time, account_id, aws_region, event_id);


--
-- Name: employee_activity_events_20261115 employee_activity_events_20261115_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_activity_events_20261115
    ADD CONSTRAINT employee_activity_events_20261115_pkey PRIMARY KEY (event_time, account_id, aws_region, event_id);


--
-- Name: employee_activity_events_20261116 employee_activity_events_20261116_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_activity_events_20261116
    ADD CONSTRAINT employee_activity_events_20261116_pkey PRIMARY KEY (event_time, account_id, aws_region, event_id);


--
-- Name: employee_activity_events_20261117 employee_activity_events_20261117_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_activity_events_20261117
    ADD CONSTRAINT employee_activity_events_20261117_pkey PRIMARY KEY (event_time, account_id, aws_region, event_id);


--
-- Name: employee_activity_events_20261118 employee_activity_events_20261118_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_activity_events_20261118
    ADD CONSTRAINT employee_activity_events_20261118_pkey PRIMARY KEY (event_time, account_id, aws_region, event_id);


--
-- Name: employee_activity_events_20261119 employee_activity_events_20261119_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_activity_events_20261119
    ADD CONSTRAINT employee_activity_events_20261119_pkey PRIMARY KEY (event_time, account_id, aws_region, event_id);


--
-- Name: employee_activity_events_20261120 employee_activity_events_20261120_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_activity_events_20261120
    ADD CONSTRAINT employee_activity_events_20261120_pkey PRIMARY KEY (event_time, account_id, aws_region, event_id);


--
-- Name: employee_activity_events_20261121 employee_activity_events_20261121_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_activity_events_20261121
    ADD CONSTRAINT employee_activity_events_20261121_pkey PRIMARY KEY (event_time, account_id, aws_region, event_id);


--
-- Name: employee_activity_events_20261122 employee_activity_events_20261122_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_activity_events_20261122
    ADD CONSTRAINT employee_activity_events_20261122_pkey PRIMARY KEY (event_time, account_id, aws_region, event_id);


--
-- Name: employee_activity_events_20261123 employee_activity_events_20261123_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_activity_events_20261123
    ADD CONSTRAINT employee_activity_events_20261123_pkey PRIMARY KEY (event_time, account_id, aws_region, event_id);


--
-- Name: employee_activity_events_20261124 employee_activity_events_20261124_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_activity_events_20261124
    ADD CONSTRAINT employee_activity_events_20261124_pkey PRIMARY KEY (event_time, account_id, aws_region, event_id);


--
-- Name: employee_activity_events_20261125 employee_activity_events_20261125_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_activity_events_20261125
    ADD CONSTRAINT employee_activity_events_20261125_pkey PRIMARY KEY (event_time, account_id, aws_region, event_id);


--
-- Name: employee_activity_events_20261126 employee_activity_events_20261126_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_activity_events_20261126
    ADD CONSTRAINT employee_activity_events_20261126_pkey PRIMARY KEY (event_time, account_id, aws_region, event_id);


--
-- Name: employee_activity_events_20261127 employee_activity_events_20261127_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_activity_events_20261127
    ADD CONSTRAINT employee_activity_events_20261127_pkey PRIMARY KEY (event_time, account_id, aws_region, event_id);


--
-- Name: employee_console_logins employee_console_logins_account_id_aws_region_event_id_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_console_logins
    ADD CONSTRAINT employee_console_logins_account_id_aws_region_event_id_key UNIQUE (account_id, aws_region, event_id);


--
-- Name: employee_console_logins employee_console_logins_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_console_logins
    ADD CONSTRAINT employee_console_logins_pkey PRIMARY KEY (id);


--
-- Name: employee_daily_summary employee_daily_summary_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employee_daily_summary
    ADD CONSTRAINT employee_daily_summary_pkey PRIMARY KEY (employee_id, account_id, activity_date);


--
-- Name: employees employees_identity_id_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employees
    ADD CONSTRAINT employees_identity_id_key UNIQUE (identity_id);


--
-- Name: employees employees_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.employees
    ADD CONSTRAINT employees_pkey PRIMARY KEY (id);


--
-- Name: sync_checkpoints sync_checkpoints_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sync_checkpoints
    ADD CONSTRAINT sync_checkpoints_pkey PRIMARY KEY (account_id, aws_region);


--
-- Name: idx_activity_account_time; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_activity_account_time ON ONLY public.employee_activity_events USING btree (account_id, event_time DESC);


--
-- Name: employee_activity_events_20261021_account_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261021_account_id_event_time_idx ON public.employee_activity_events_20261021 USING btree (account_id, event_time DESC);


--
-- Name: idx_activity_employee_time; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_activity_employee_time ON ONLY public.employee_activity_events USING btree (employee_id, event_time DESC);


--
-- Name: employee_activity_events_20261021_employee_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261021_employee_id_event_time_idx ON public.employee_activity_events_20261021 USING btree (employee_id, event_time DESC);


--
-- Name: idx_activity_identity_time; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_activity_identity_time ON ONLY public.employee_activity_events USING btree (identity_id, event_time DESC);


--
-- Name: employee_activity_events_20261021_identity_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261021_identity_id_event_time_idx ON public.employee_activity_events_20261021 USING btree (identity_id, event_time DESC);


--
-- Name: employee_activity_events_20261022_account_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261022_account_id_event_time_idx ON public.employee_activity_events_20261022 USING btree (account_id, event_time DESC);


--
-- Name: employee_activity_events_20261022_employee_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261022_employee_id_event_time_idx ON public.employee_activity_events_20261022 USING btree (employee_id, event_time DESC);


--
-- Name: employee_activity_events_20261022_identity_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261022_identity_id_event_time_idx ON public.employee_activity_events_20261022 USING btree (identity_id, event_time DESC);


--
-- Name: employee_activity_events_20261023_account_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261023_account_id_event_time_idx ON public.employee_activity_events_20261023 USING btree (account_id, event_time DESC);


--
-- Name: employee_activity_events_20261023_employee_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261023_employee_id_event_time_idx ON public.employee_activity_events_20261023 USING btree (employee_id, event_time DESC);


--
-- Name: employee_activity_events_20261023_identity_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261023_identity_id_event_time_idx ON public.employee_activity_events_20261023 USING btree (identity_id, event_time DESC);


--
-- Name: employee_activity_events_20261024_account_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261024_account_id_event_time_idx ON public.employee_activity_events_20261024 USING btree (account_id, event_time DESC);


--
-- Name: employee_activity_events_20261024_employee_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261024_employee_id_event_time_idx ON public.employee_activity_events_20261024 USING btree (employee_id, event_time DESC);


--
-- Name: employee_activity_events_20261024_identity_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261024_identity_id_event_time_idx ON public.employee_activity_events_20261024 USING btree (identity_id, event_time DESC);


--
-- Name: employee_activity_events_20261025_account_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261025_account_id_event_time_idx ON public.employee_activity_events_20261025 USING btree (account_id, event_time DESC);


--
-- Name: employee_activity_events_20261025_employee_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261025_employee_id_event_time_idx ON public.employee_activity_events_20261025 USING btree (employee_id, event_time DESC);


--
-- Name: employee_activity_events_20261025_identity_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261025_identity_id_event_time_idx ON public.employee_activity_events_20261025 USING btree (identity_id, event_time DESC);


--
-- Name: employee_activity_events_20261026_account_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261026_account_id_event_time_idx ON public.employee_activity_events_20261026 USING btree (account_id, event_time DESC);


--
-- Name: employee_activity_events_20261026_employee_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261026_employee_id_event_time_idx ON public.employee_activity_events_20261026 USING btree (employee_id, event_time DESC);


--
-- Name: employee_activity_events_20261026_identity_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261026_identity_id_event_time_idx ON public.employee_activity_events_20261026 USING btree (identity_id, event_time DESC);


--
-- Name: employee_activity_events_20261027_account_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261027_account_id_event_time_idx ON public.employee_activity_events_20261027 USING btree (account_id, event_time DESC);


--
-- Name: employee_activity_events_20261027_employee_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261027_employee_id_event_time_idx ON public.employee_activity_events_20261027 USING btree (employee_id, event_time DESC);


--
-- Name: employee_activity_events_20261027_identity_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261027_identity_id_event_time_idx ON public.employee_activity_events_20261027 USING btree (identity_id, event_time DESC);


--
-- Name: employee_activity_events_20261028_account_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261028_account_id_event_time_idx ON public.employee_activity_events_20261028 USING btree (account_id, event_time DESC);


--
-- Name: employee_activity_events_20261028_employee_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261028_employee_id_event_time_idx ON public.employee_activity_events_20261028 USING btree (employee_id, event_time DESC);


--
-- Name: employee_activity_events_20261028_identity_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261028_identity_id_event_time_idx ON public.employee_activity_events_20261028 USING btree (identity_id, event_time DESC);


--
-- Name: employee_activity_events_20261029_account_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261029_account_id_event_time_idx ON public.employee_activity_events_20261029 USING btree (account_id, event_time DESC);


--
-- Name: employee_activity_events_20261029_employee_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261029_employee_id_event_time_idx ON public.employee_activity_events_20261029 USING btree (employee_id, event_time DESC);


--
-- Name: employee_activity_events_20261029_identity_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261029_identity_id_event_time_idx ON public.employee_activity_events_20261029 USING btree (identity_id, event_time DESC);


--
-- Name: employee_activity_events_20261030_account_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261030_account_id_event_time_idx ON public.employee_activity_events_20261030 USING btree (account_id, event_time DESC);


--
-- Name: employee_activity_events_20261030_employee_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261030_employee_id_event_time_idx ON public.employee_activity_events_20261030 USING btree (employee_id, event_time DESC);


--
-- Name: employee_activity_events_20261030_identity_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261030_identity_id_event_time_idx ON public.employee_activity_events_20261030 USING btree (identity_id, event_time DESC);


--
-- Name: employee_activity_events_20261031_account_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261031_account_id_event_time_idx ON public.employee_activity_events_20261031 USING btree (account_id, event_time DESC);


--
-- Name: employee_activity_events_20261031_employee_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261031_employee_id_event_time_idx ON public.employee_activity_events_20261031 USING btree (employee_id, event_time DESC);


--
-- Name: employee_activity_events_20261031_identity_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261031_identity_id_event_time_idx ON public.employee_activity_events_20261031 USING btree (identity_id, event_time DESC);


--
-- Name: employee_activity_events_20261101_account_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261101_account_id_event_time_idx ON public.employee_activity_events_20261101 USING btree (account_id, event_time DESC);


--
-- Name: employee_activity_events_20261101_employee_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261101_employee_id_event_time_idx ON public.employee_activity_events_20261101 USING btree (employee_id, event_time DESC);


--
-- Name: employee_activity_events_20261101_identity_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261101_identity_id_event_time_idx ON public.employee_activity_events_20261101 USING btree (identity_id, event_time DESC);


--
-- Name: employee_activity_events_20261102_account_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261102_account_id_event_time_idx ON public.employee_activity_events_20261102 USING btree (account_id, event_time DESC);


--
-- Name: employee_activity_events_20261102_employee_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261102_employee_id_event_time_idx ON public.employee_activity_events_20261102 USING btree (employee_id, event_time DESC);


--
-- Name: employee_activity_events_20261102_identity_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261102_identity_id_event_time_idx ON public.employee_activity_events_20261102 USING btree (identity_id, event_time DESC);


--
-- Name: employee_activity_events_20261103_account_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261103_account_id_event_time_idx ON public.employee_activity_events_20261103 USING btree (account_id, event_time DESC);


--
-- Name: employee_activity_events_20261103_employee_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261103_employee_id_event_time_idx ON public.employee_activity_events_20261103 USING btree (employee_id, event_time DESC);


--
-- Name: employee_activity_events_20261103_identity_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261103_identity_id_event_time_idx ON public.employee_activity_events_20261103 USING btree (identity_id, event_time DESC);


--
-- Name: employee_activity_events_20261104_account_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261104_account_id_event_time_idx ON public.employee_activity_events_20261104 USING btree (account_id, event_time DESC);


--
-- Name: employee_activity_events_20261104_employee_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261104_employee_id_event_time_idx ON public.employee_activity_events_20261104 USING btree (employee_id, event_time DESC);


--
-- Name: employee_activity_events_20261104_identity_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261104_identity_id_event_time_idx ON public.employee_activity_events_20261104 USING btree (identity_id, event_time DESC);


--
-- Name: employee_activity_events_20261105_account_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261105_account_id_event_time_idx ON public.employee_activity_events_20261105 USING btree (account_id, event_time DESC);


--
-- Name: employee_activity_events_20261105_employee_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261105_employee_id_event_time_idx ON public.employee_activity_events_20261105 USING btree (employee_id, event_time DESC);


--
-- Name: employee_activity_events_20261105_identity_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261105_identity_id_event_time_idx ON public.employee_activity_events_20261105 USING btree (identity_id, event_time DESC);


--
-- Name: employee_activity_events_20261106_account_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261106_account_id_event_time_idx ON public.employee_activity_events_20261106 USING btree (account_id, event_time DESC);


--
-- Name: employee_activity_events_20261106_employee_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261106_employee_id_event_time_idx ON public.employee_activity_events_20261106 USING btree (employee_id, event_time DESC);


--
-- Name: employee_activity_events_20261106_identity_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261106_identity_id_event_time_idx ON public.employee_activity_events_20261106 USING btree (identity_id, event_time DESC);


--
-- Name: employee_activity_events_20261107_account_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261107_account_id_event_time_idx ON public.employee_activity_events_20261107 USING btree (account_id, event_time DESC);


--
-- Name: employee_activity_events_20261107_employee_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261107_employee_id_event_time_idx ON public.employee_activity_events_20261107 USING btree (employee_id, event_time DESC);


--
-- Name: employee_activity_events_20261107_identity_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261107_identity_id_event_time_idx ON public.employee_activity_events_20261107 USING btree (identity_id, event_time DESC);


--
-- Name: employee_activity_events_20261108_account_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261108_account_id_event_time_idx ON public.employee_activity_events_20261108 USING btree (account_id, event_time DESC);


--
-- Name: employee_activity_events_20261108_employee_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261108_employee_id_event_time_idx ON public.employee_activity_events_20261108 USING btree (employee_id, event_time DESC);


--
-- Name: employee_activity_events_20261108_identity_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261108_identity_id_event_time_idx ON public.employee_activity_events_20261108 USING btree (identity_id, event_time DESC);


--
-- Name: employee_activity_events_20261109_account_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261109_account_id_event_time_idx ON public.employee_activity_events_20261109 USING btree (account_id, event_time DESC);


--
-- Name: employee_activity_events_20261109_employee_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261109_employee_id_event_time_idx ON public.employee_activity_events_20261109 USING btree (employee_id, event_time DESC);


--
-- Name: employee_activity_events_20261109_identity_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261109_identity_id_event_time_idx ON public.employee_activity_events_20261109 USING btree (identity_id, event_time DESC);


--
-- Name: employee_activity_events_20261110_account_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261110_account_id_event_time_idx ON public.employee_activity_events_20261110 USING btree (account_id, event_time DESC);


--
-- Name: employee_activity_events_20261110_employee_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261110_employee_id_event_time_idx ON public.employee_activity_events_20261110 USING btree (employee_id, event_time DESC);


--
-- Name: employee_activity_events_20261110_identity_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261110_identity_id_event_time_idx ON public.employee_activity_events_20261110 USING btree (identity_id, event_time DESC);


--
-- Name: employee_activity_events_20261111_account_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261111_account_id_event_time_idx ON public.employee_activity_events_20261111 USING btree (account_id, event_time DESC);


--
-- Name: employee_activity_events_20261111_employee_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261111_employee_id_event_time_idx ON public.employee_activity_events_20261111 USING btree (employee_id, event_time DESC);


--
-- Name: employee_activity_events_20261111_identity_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261111_identity_id_event_time_idx ON public.employee_activity_events_20261111 USING btree (identity_id, event_time DESC);


--
-- Name: employee_activity_events_20261112_account_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261112_account_id_event_time_idx ON public.employee_activity_events_20261112 USING btree (account_id, event_time DESC);


--
-- Name: employee_activity_events_20261112_employee_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261112_employee_id_event_time_idx ON public.employee_activity_events_20261112 USING btree (employee_id, event_time DESC);


--
-- Name: employee_activity_events_20261112_identity_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261112_identity_id_event_time_idx ON public.employee_activity_events_20261112 USING btree (identity_id, event_time DESC);


--
-- Name: employee_activity_events_20261113_account_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261113_account_id_event_time_idx ON public.employee_activity_events_20261113 USING btree (account_id, event_time DESC);


--
-- Name: employee_activity_events_20261113_employee_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261113_employee_id_event_time_idx ON public.employee_activity_events_20261113 USING btree (employee_id, event_time DESC);


--
-- Name: employee_activity_events_20261113_identity_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261113_identity_id_event_time_idx ON public.employee_activity_events_20261113 USING btree (identity_id, event_time DESC);


--
-- Name: employee_activity_events_20261114_account_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261114_account_id_event_time_idx ON public.employee_activity_events_20261114 USING btree (account_id, event_time DESC);


--
-- Name: employee_activity_events_20261114_employee_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261114_employee_id_event_time_idx ON public.employee_activity_events_20261114 USING btree (employee_id, event_time DESC);


--
-- Name: employee_activity_events_20261114_identity_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261114_identity_id_event_time_idx ON public.employee_activity_events_20261114 USING btree (identity_id, event_time DESC);


--
-- Name: employee_activity_events_20261115_account_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261115_account_id_event_time_idx ON public.employee_activity_events_20261115 USING btree (account_id, event_time DESC);


--
-- Name: employee_activity_events_20261115_employee_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261115_employee_id_event_time_idx ON public.employee_activity_events_20261115 USING btree (employee_id, event_time DESC);


--
-- Name: employee_activity_events_20261115_identity_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261115_identity_id_event_time_idx ON public.employee_activity_events_20261115 USING btree (identity_id, event_time DESC);


--
-- Name: employee_activity_events_20261116_account_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261116_account_id_event_time_idx ON public.employee_activity_events_20261116 USING btree (account_id, event_time DESC);


--
-- Name: employee_activity_events_20261116_employee_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261116_employee_id_event_time_idx ON public.employee_activity_events_20261116 USING btree (employee_id, event_time DESC);


--
-- Name: employee_activity_events_20261116_identity_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261116_identity_id_event_time_idx ON public.employee_activity_events_20261116 USING btree (identity_id, event_time DESC);


--
-- Name: employee_activity_events_20261117_account_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261117_account_id_event_time_idx ON public.employee_activity_events_20261117 USING btree (account_id, event_time DESC);


--
-- Name: employee_activity_events_20261117_employee_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261117_employee_id_event_time_idx ON public.employee_activity_events_20261117 USING btree (employee_id, event_time DESC);


--
-- Name: employee_activity_events_20261117_identity_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261117_identity_id_event_time_idx ON public.employee_activity_events_20261117 USING btree (identity_id, event_time DESC);


--
-- Name: employee_activity_events_20261118_account_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261118_account_id_event_time_idx ON public.employee_activity_events_20261118 USING btree (account_id, event_time DESC);


--
-- Name: employee_activity_events_20261118_employee_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261118_employee_id_event_time_idx ON public.employee_activity_events_20261118 USING btree (employee_id, event_time DESC);


--
-- Name: employee_activity_events_20261118_identity_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261118_identity_id_event_time_idx ON public.employee_activity_events_20261118 USING btree (identity_id, event_time DESC);


--
-- Name: employee_activity_events_20261119_account_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261119_account_id_event_time_idx ON public.employee_activity_events_20261119 USING btree (account_id, event_time DESC);


--
-- Name: employee_activity_events_20261119_employee_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261119_employee_id_event_time_idx ON public.employee_activity_events_20261119 USING btree (employee_id, event_time DESC);


--
-- Name: employee_activity_events_20261119_identity_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261119_identity_id_event_time_idx ON public.employee_activity_events_20261119 USING btree (identity_id, event_time DESC);


--
-- Name: employee_activity_events_20261120_account_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261120_account_id_event_time_idx ON public.employee_activity_events_20261120 USING btree (account_id, event_time DESC);


--
-- Name: employee_activity_events_20261120_employee_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261120_employee_id_event_time_idx ON public.employee_activity_events_20261120 USING btree (employee_id, event_time DESC);


--
-- Name: employee_activity_events_20261120_identity_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261120_identity_id_event_time_idx ON public.employee_activity_events_20261120 USING btree (identity_id, event_time DESC);


--
-- Name: employee_activity_events_20261121_account_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261121_account_id_event_time_idx ON public.employee_activity_events_20261121 USING btree (account_id, event_time DESC);


--
-- Name: employee_activity_events_20261121_employee_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261121_employee_id_event_time_idx ON public.employee_activity_events_20261121 USING btree (employee_id, event_time DESC);


--
-- Name: employee_activity_events_20261121_identity_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261121_identity_id_event_time_idx ON public.employee_activity_events_20261121 USING btree (identity_id, event_time DESC);


--
-- Name: employee_activity_events_20261122_account_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261122_account_id_event_time_idx ON public.employee_activity_events_20261122 USING btree (account_id, event_time DESC);


--
-- Name: employee_activity_events_20261122_employee_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261122_employee_id_event_time_idx ON public.employee_activity_events_20261122 USING btree (employee_id, event_time DESC);


--
-- Name: employee_activity_events_20261122_identity_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261122_identity_id_event_time_idx ON public.employee_activity_events_20261122 USING btree (identity_id, event_time DESC);


--
-- Name: employee_activity_events_20261123_account_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261123_account_id_event_time_idx ON public.employee_activity_events_20261123 USING btree (account_id, event_time DESC);


--
-- Name: employee_activity_events_20261123_employee_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261123_employee_id_event_time_idx ON public.employee_activity_events_20261123 USING btree (employee_id, event_time DESC);


--
-- Name: employee_activity_events_20261123_identity_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261123_identity_id_event_time_idx ON public.employee_activity_events_20261123 USING btree (identity_id, event_time DESC);


--
-- Name: employee_activity_events_20261124_account_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261124_account_id_event_time_idx ON public.employee_activity_events_20261124 USING btree (account_id, event_time DESC);


--
-- Name: employee_activity_events_20261124_employee_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261124_employee_id_event_time_idx ON public.employee_activity_events_20261124 USING btree (employee_id, event_time DESC);


--
-- Name: employee_activity_events_20261124_identity_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261124_identity_id_event_time_idx ON public.employee_activity_events_20261124 USING btree (identity_id, event_time DESC);


--
-- Name: employee_activity_events_20261125_account_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261125_account_id_event_time_idx ON public.employee_activity_events_20261125 USING btree (account_id, event_time DESC);


--
-- Name: employee_activity_events_20261125_employee_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261125_employee_id_event_time_idx ON public.employee_activity_events_20261125 USING btree (employee_id, event_time DESC);


--
-- Name: employee_activity_events_20261125_identity_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261125_identity_id_event_time_idx ON public.employee_activity_events_20261125 USING btree (identity_id, event_time DESC);


--
-- Name: employee_activity_events_20261126_account_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261126_account_id_event_time_idx ON public.employee_activity_events_20261126 USING btree (account_id, event_time DESC);


--
-- Name: employee_activity_events_20261126_employee_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261126_employee_id_event_time_idx ON public.employee_activity_events_20261126 USING btree (employee_id, event_time DESC);


--
-- Name: employee_activity_events_20261126_identity_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261126_identity_id_event_time_idx ON public.employee_activity_events_20261126 USING btree (identity_id, event_time DESC);


--
-- Name: employee_activity_events_20261127_account_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261127_account_id_event_time_idx ON public.employee_activity_events_20261127 USING btree (account_id, event_time DESC);


--
-- Name: employee_activity_events_20261127_employee_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261127_employee_id_event_time_idx ON public.employee_activity_events_20261127 USING btree (employee_id, event_time DESC);


--
-- Name: employee_activity_events_20261127_identity_id_event_time_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX employee_activity_events_20261127_identity_id_event_time_idx ON public.employee_activity_events_20261127 USING btree (identity_id, event_time DESC);


--
-- Name: idx_activity_dedup_event_time; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_activity_dedup_event_time ON public.activity_event_dedup USING btree (event_time);


--
-- Name: idx_console_logins_employee_time; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_console_logins_employee_time ON public.employee_console_logins USING btree (employee_id, login_time DESC);


--
-- Name: employee_activity_events_20261021_account_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_account_time ATTACH PARTITION public.employee_activity_events_20261021_account_id_event_time_idx;


--
-- Name: employee_activity_events_20261021_employee_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_employee_time ATTACH PARTITION public.employee_activity_events_20261021_employee_id_event_time_idx;


--
-- Name: employee_activity_events_20261021_identity_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_identity_time ATTACH PARTITION public.employee_activity_events_20261021_identity_id_event_time_idx;


--
-- Name: employee_activity_events_20261021_pkey; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.employee_activity_events_pkey ATTACH PARTITION public.employee_activity_events_20261021_pkey;


--
-- Name: employee_activity_events_20261022_account_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_account_time ATTACH PARTITION public.employee_activity_events_20261022_account_id_event_time_idx;


--
-- Name: employee_activity_events_20261022_employee_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_employee_time ATTACH PARTITION public.employee_activity_events_20261022_employee_id_event_time_idx;


--
-- Name: employee_activity_events_20261022_identity_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_identity_time ATTACH PARTITION public.employee_activity_events_20261022_identity_id_event_time_idx;


--
-- Name: employee_activity_events_20261022_pkey; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.employee_activity_events_pkey ATTACH PARTITION public.employee_activity_events_20261022_pkey;


--
-- Name: employee_activity_events_20261023_account_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_account_time ATTACH PARTITION public.employee_activity_events_20261023_account_id_event_time_idx;


--
-- Name: employee_activity_events_20261023_employee_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_employee_time ATTACH PARTITION public.employee_activity_events_20261023_employee_id_event_time_idx;


--
-- Name: employee_activity_events_20261023_identity_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_identity_time ATTACH PARTITION public.employee_activity_events_20261023_identity_id_event_time_idx;


--
-- Name: employee_activity_events_20261023_pkey; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.employee_activity_events_pkey ATTACH PARTITION public.employee_activity_events_20261023_pkey;


--
-- Name: employee_activity_events_20261024_account_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_account_time ATTACH PARTITION public.employee_activity_events_20261024_account_id_event_time_idx;


--
-- Name: employee_activity_events_20261024_employee_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_employee_time ATTACH PARTITION public.employee_activity_events_20261024_employee_id_event_time_idx;


--
-- Name: employee_activity_events_20261024_identity_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_identity_time ATTACH PARTITION public.employee_activity_events_20261024_identity_id_event_time_idx;


--
-- Name: employee_activity_events_20261024_pkey; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.employee_activity_events_pkey ATTACH PARTITION public.employee_activity_events_20261024_pkey;


--
-- Name: employee_activity_events_20261025_account_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_account_time ATTACH PARTITION public.employee_activity_events_20261025_account_id_event_time_idx;


--
-- Name: employee_activity_events_20261025_employee_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_employee_time ATTACH PARTITION public.employee_activity_events_20261025_employee_id_event_time_idx;


--
-- Name: employee_activity_events_20261025_identity_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_identity_time ATTACH PARTITION public.employee_activity_events_20261025_identity_id_event_time_idx;


--
-- Name: employee_activity_events_20261025_pkey; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.employee_activity_events_pkey ATTACH PARTITION public.employee_activity_events_20261025_pkey;


--
-- Name: employee_activity_events_20261026_account_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_account_time ATTACH PARTITION public.employee_activity_events_20261026_account_id_event_time_idx;


--
-- Name: employee_activity_events_20261026_employee_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_employee_time ATTACH PARTITION public.employee_activity_events_20261026_employee_id_event_time_idx;


--
-- Name: employee_activity_events_20261026_identity_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_identity_time ATTACH PARTITION public.employee_activity_events_20261026_identity_id_event_time_idx;


--
-- Name: employee_activity_events_20261026_pkey; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.employee_activity_events_pkey ATTACH PARTITION public.employee_activity_events_20261026_pkey;


--
-- Name: employee_activity_events_20261027_account_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_account_time ATTACH PARTITION public.employee_activity_events_20261027_account_id_event_time_idx;


--
-- Name: employee_activity_events_20261027_employee_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_employee_time ATTACH PARTITION public.employee_activity_events_20261027_employee_id_event_time_idx;


--
-- Name: employee_activity_events_20261027_identity_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_identity_time ATTACH PARTITION public.employee_activity_events_20261027_identity_id_event_time_idx;


--
-- Name: employee_activity_events_20261027_pkey; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.employee_activity_events_pkey ATTACH PARTITION public.employee_activity_events_20261027_pkey;


--
-- Name: employee_activity_events_20261028_account_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_account_time ATTACH PARTITION public.employee_activity_events_20261028_account_id_event_time_idx;


--
-- Name: employee_activity_events_20261028_employee_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_employee_time ATTACH PARTITION public.employee_activity_events_20261028_employee_id_event_time_idx;


--
-- Name: employee_activity_events_20261028_identity_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_identity_time ATTACH PARTITION public.employee_activity_events_20261028_identity_id_event_time_idx;


--
-- Name: employee_activity_events_20261028_pkey; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.employee_activity_events_pkey ATTACH PARTITION public.employee_activity_events_20261028_pkey;


--
-- Name: employee_activity_events_20261029_account_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_account_time ATTACH PARTITION public.employee_activity_events_20261029_account_id_event_time_idx;


--
-- Name: employee_activity_events_20261029_employee_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_employee_time ATTACH PARTITION public.employee_activity_events_20261029_employee_id_event_time_idx;


--
-- Name: employee_activity_events_20261029_identity_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_identity_time ATTACH PARTITION public.employee_activity_events_20261029_identity_id_event_time_idx;


--
-- Name: employee_activity_events_20261029_pkey; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.employee_activity_events_pkey ATTACH PARTITION public.employee_activity_events_20261029_pkey;


--
-- Name: employee_activity_events_20261030_account_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_account_time ATTACH PARTITION public.employee_activity_events_20261030_account_id_event_time_idx;


--
-- Name: employee_activity_events_20261030_employee_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_employee_time ATTACH PARTITION public.employee_activity_events_20261030_employee_id_event_time_idx;


--
-- Name: employee_activity_events_20261030_identity_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_identity_time ATTACH PARTITION public.employee_activity_events_20261030_identity_id_event_time_idx;


--
-- Name: employee_activity_events_20261030_pkey; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.employee_activity_events_pkey ATTACH PARTITION public.employee_activity_events_20261030_pkey;


--
-- Name: employee_activity_events_20261031_account_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_account_time ATTACH PARTITION public.employee_activity_events_20261031_account_id_event_time_idx;


--
-- Name: employee_activity_events_20261031_employee_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_employee_time ATTACH PARTITION public.employee_activity_events_20261031_employee_id_event_time_idx;


--
-- Name: employee_activity_events_20261031_identity_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_identity_time ATTACH PARTITION public.employee_activity_events_20261031_identity_id_event_time_idx;


--
-- Name: employee_activity_events_20261031_pkey; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.employee_activity_events_pkey ATTACH PARTITION public.employee_activity_events_20261031_pkey;


--
-- Name: employee_activity_events_20261101_account_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_account_time ATTACH PARTITION public.employee_activity_events_20261101_account_id_event_time_idx;


--
-- Name: employee_activity_events_20261101_employee_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_employee_time ATTACH PARTITION public.employee_activity_events_20261101_employee_id_event_time_idx;


--
-- Name: employee_activity_events_20261101_identity_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_identity_time ATTACH PARTITION public.employee_activity_events_20261101_identity_id_event_time_idx;


--
-- Name: employee_activity_events_20261101_pkey; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.employee_activity_events_pkey ATTACH PARTITION public.employee_activity_events_20261101_pkey;


--
-- Name: employee_activity_events_20261102_account_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_account_time ATTACH PARTITION public.employee_activity_events_20261102_account_id_event_time_idx;


--
-- Name: employee_activity_events_20261102_employee_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_employee_time ATTACH PARTITION public.employee_activity_events_20261102_employee_id_event_time_idx;


--
-- Name: employee_activity_events_20261102_identity_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_identity_time ATTACH PARTITION public.employee_activity_events_20261102_identity_id_event_time_idx;


--
-- Name: employee_activity_events_20261102_pkey; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.employee_activity_events_pkey ATTACH PARTITION public.employee_activity_events_20261102_pkey;


--
-- Name: employee_activity_events_20261103_account_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_account_time ATTACH PARTITION public.employee_activity_events_20261103_account_id_event_time_idx;


--
-- Name: employee_activity_events_20261103_employee_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_employee_time ATTACH PARTITION public.employee_activity_events_20261103_employee_id_event_time_idx;


--
-- Name: employee_activity_events_20261103_identity_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_identity_time ATTACH PARTITION public.employee_activity_events_20261103_identity_id_event_time_idx;


--
-- Name: employee_activity_events_20261103_pkey; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.employee_activity_events_pkey ATTACH PARTITION public.employee_activity_events_20261103_pkey;


--
-- Name: employee_activity_events_20261104_account_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_account_time ATTACH PARTITION public.employee_activity_events_20261104_account_id_event_time_idx;


--
-- Name: employee_activity_events_20261104_employee_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_employee_time ATTACH PARTITION public.employee_activity_events_20261104_employee_id_event_time_idx;


--
-- Name: employee_activity_events_20261104_identity_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_identity_time ATTACH PARTITION public.employee_activity_events_20261104_identity_id_event_time_idx;


--
-- Name: employee_activity_events_20261104_pkey; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.employee_activity_events_pkey ATTACH PARTITION public.employee_activity_events_20261104_pkey;


--
-- Name: employee_activity_events_20261105_account_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_account_time ATTACH PARTITION public.employee_activity_events_20261105_account_id_event_time_idx;


--
-- Name: employee_activity_events_20261105_employee_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_employee_time ATTACH PARTITION public.employee_activity_events_20261105_employee_id_event_time_idx;


--
-- Name: employee_activity_events_20261105_identity_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_identity_time ATTACH PARTITION public.employee_activity_events_20261105_identity_id_event_time_idx;


--
-- Name: employee_activity_events_20261105_pkey; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.employee_activity_events_pkey ATTACH PARTITION public.employee_activity_events_20261105_pkey;


--
-- Name: employee_activity_events_20261106_account_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_account_time ATTACH PARTITION public.employee_activity_events_20261106_account_id_event_time_idx;


--
-- Name: employee_activity_events_20261106_employee_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_employee_time ATTACH PARTITION public.employee_activity_events_20261106_employee_id_event_time_idx;


--
-- Name: employee_activity_events_20261106_identity_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_identity_time ATTACH PARTITION public.employee_activity_events_20261106_identity_id_event_time_idx;


--
-- Name: employee_activity_events_20261106_pkey; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.employee_activity_events_pkey ATTACH PARTITION public.employee_activity_events_20261106_pkey;


--
-- Name: employee_activity_events_20261107_account_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_account_time ATTACH PARTITION public.employee_activity_events_20261107_account_id_event_time_idx;


--
-- Name: employee_activity_events_20261107_employee_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_employee_time ATTACH PARTITION public.employee_activity_events_20261107_employee_id_event_time_idx;


--
-- Name: employee_activity_events_20261107_identity_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_identity_time ATTACH PARTITION public.employee_activity_events_20261107_identity_id_event_time_idx;


--
-- Name: employee_activity_events_20261107_pkey; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.employee_activity_events_pkey ATTACH PARTITION public.employee_activity_events_20261107_pkey;


--
-- Name: employee_activity_events_20261108_account_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_account_time ATTACH PARTITION public.employee_activity_events_20261108_account_id_event_time_idx;


--
-- Name: employee_activity_events_20261108_employee_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_employee_time ATTACH PARTITION public.employee_activity_events_20261108_employee_id_event_time_idx;


--
-- Name: employee_activity_events_20261108_identity_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_identity_time ATTACH PARTITION public.employee_activity_events_20261108_identity_id_event_time_idx;


--
-- Name: employee_activity_events_20261108_pkey; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.employee_activity_events_pkey ATTACH PARTITION public.employee_activity_events_20261108_pkey;


--
-- Name: employee_activity_events_20261109_account_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_account_time ATTACH PARTITION public.employee_activity_events_20261109_account_id_event_time_idx;


--
-- Name: employee_activity_events_20261109_employee_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_employee_time ATTACH PARTITION public.employee_activity_events_20261109_employee_id_event_time_idx;


--
-- Name: employee_activity_events_20261109_identity_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_identity_time ATTACH PARTITION public.employee_activity_events_20261109_identity_id_event_time_idx;


--
-- Name: employee_activity_events_20261109_pkey; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.employee_activity_events_pkey ATTACH PARTITION public.employee_activity_events_20261109_pkey;


--
-- Name: employee_activity_events_20261110_account_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_account_time ATTACH PARTITION public.employee_activity_events_20261110_account_id_event_time_idx;


--
-- Name: employee_activity_events_20261110_employee_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_employee_time ATTACH PARTITION public.employee_activity_events_20261110_employee_id_event_time_idx;


--
-- Name: employee_activity_events_20261110_identity_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_identity_time ATTACH PARTITION public.employee_activity_events_20261110_identity_id_event_time_idx;


--
-- Name: employee_activity_events_20261110_pkey; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.employee_activity_events_pkey ATTACH PARTITION public.employee_activity_events_20261110_pkey;


--
-- Name: employee_activity_events_20261111_account_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_account_time ATTACH PARTITION public.employee_activity_events_20261111_account_id_event_time_idx;


--
-- Name: employee_activity_events_20261111_employee_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_employee_time ATTACH PARTITION public.employee_activity_events_20261111_employee_id_event_time_idx;


--
-- Name: employee_activity_events_20261111_identity_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_identity_time ATTACH PARTITION public.employee_activity_events_20261111_identity_id_event_time_idx;


--
-- Name: employee_activity_events_20261111_pkey; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.employee_activity_events_pkey ATTACH PARTITION public.employee_activity_events_20261111_pkey;


--
-- Name: employee_activity_events_20261112_account_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_account_time ATTACH PARTITION public.employee_activity_events_20261112_account_id_event_time_idx;


--
-- Name: employee_activity_events_20261112_employee_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_employee_time ATTACH PARTITION public.employee_activity_events_20261112_employee_id_event_time_idx;


--
-- Name: employee_activity_events_20261112_identity_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_identity_time ATTACH PARTITION public.employee_activity_events_20261112_identity_id_event_time_idx;


--
-- Name: employee_activity_events_20261112_pkey; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.employee_activity_events_pkey ATTACH PARTITION public.employee_activity_events_20261112_pkey;


--
-- Name: employee_activity_events_20261113_account_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_account_time ATTACH PARTITION public.employee_activity_events_20261113_account_id_event_time_idx;


--
-- Name: employee_activity_events_20261113_employee_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_employee_time ATTACH PARTITION public.employee_activity_events_20261113_employee_id_event_time_idx;


--
-- Name: employee_activity_events_20261113_identity_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_identity_time ATTACH PARTITION public.employee_activity_events_20261113_identity_id_event_time_idx;


--
-- Name: employee_activity_events_20261113_pkey; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.employee_activity_events_pkey ATTACH PARTITION public.employee_activity_events_20261113_pkey;


--
-- Name: employee_activity_events_20261114_account_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_account_time ATTACH PARTITION public.employee_activity_events_20261114_account_id_event_time_idx;


--
-- Name: employee_activity_events_20261114_employee_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_employee_time ATTACH PARTITION public.employee_activity_events_20261114_employee_id_event_time_idx;


--
-- Name: employee_activity_events_20261114_identity_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_identity_time ATTACH PARTITION public.employee_activity_events_20261114_identity_id_event_time_idx;


--
-- Name: employee_activity_events_20261114_pkey; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.employee_activity_events_pkey ATTACH PARTITION public.employee_activity_events_20261114_pkey;


--
-- Name: employee_activity_events_20261115_account_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_account_time ATTACH PARTITION public.employee_activity_events_20261115_account_id_event_time_idx;


--
-- Name: employee_activity_events_20261115_employee_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_employee_time ATTACH PARTITION public.employee_activity_events_20261115_employee_id_event_time_idx;


--
-- Name: employee_activity_events_20261115_identity_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_identity_time ATTACH PARTITION public.employee_activity_events_20261115_identity_id_event_time_idx;


--
-- Name: employee_activity_events_20261115_pkey; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.employee_activity_events_pkey ATTACH PARTITION public.employee_activity_events_20261115_pkey;


--
-- Name: employee_activity_events_20261116_account_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_account_time ATTACH PARTITION public.employee_activity_events_20261116_account_id_event_time_idx;


--
-- Name: employee_activity_events_20261116_employee_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_employee_time ATTACH PARTITION public.employee_activity_events_20261116_employee_id_event_time_idx;


--
-- Name: employee_activity_events_20261116_identity_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_identity_time ATTACH PARTITION public.employee_activity_events_20261116_identity_id_event_time_idx;


--
-- Name: employee_activity_events_20261116_pkey; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.employee_activity_events_pkey ATTACH PARTITION public.employee_activity_events_20261116_pkey;


--
-- Name: employee_activity_events_20261117_account_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_account_time ATTACH PARTITION public.employee_activity_events_20261117_account_id_event_time_idx;


--
-- Name: employee_activity_events_20261117_employee_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_employee_time ATTACH PARTITION public.employee_activity_events_20261117_employee_id_event_time_idx;


--
-- Name: employee_activity_events_20261117_identity_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_identity_time ATTACH PARTITION public.employee_activity_events_20261117_identity_id_event_time_idx;


--
-- Name: employee_activity_events_20261117_pkey; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.employee_activity_events_pkey ATTACH PARTITION public.employee_activity_events_20261117_pkey;


--
-- Name: employee_activity_events_20261118_account_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_account_time ATTACH PARTITION public.employee_activity_events_20261118_account_id_event_time_idx;


--
-- Name: employee_activity_events_20261118_employee_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_employee_time ATTACH PARTITION public.employee_activity_events_20261118_employee_id_event_time_idx;


--
-- Name: employee_activity_events_20261118_identity_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_identity_time ATTACH PARTITION public.employee_activity_events_20261118_identity_id_event_time_idx;


--
-- Name: employee_activity_events_20261118_pkey; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.employee_activity_events_pkey ATTACH PARTITION public.employee_activity_events_20261118_pkey;


--
-- Name: employee_activity_events_20261119_account_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_account_time ATTACH PARTITION public.employee_activity_events_20261119_account_id_event_time_idx;


--
-- Name: employee_activity_events_20261119_employee_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_employee_time ATTACH PARTITION public.employee_activity_events_20261119_employee_id_event_time_idx;


--
-- Name: employee_activity_events_20261119_identity_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_identity_time ATTACH PARTITION public.employee_activity_events_20261119_identity_id_event_time_idx;


--
-- Name: employee_activity_events_20261119_pkey; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.employee_activity_events_pkey ATTACH PARTITION public.employee_activity_events_20261119_pkey;


--
-- Name: employee_activity_events_20261120_account_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_account_time ATTACH PARTITION public.employee_activity_events_20261120_account_id_event_time_idx;


--
-- Name: employee_activity_events_20261120_employee_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_employee_time ATTACH PARTITION public.employee_activity_events_20261120_employee_id_event_time_idx;


--
-- Name: employee_activity_events_20261120_identity_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_identity_time ATTACH PARTITION public.employee_activity_events_20261120_identity_id_event_time_idx;


--
-- Name: employee_activity_events_20261120_pkey; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.employee_activity_events_pkey ATTACH PARTITION public.employee_activity_events_20261120_pkey;


--
-- Name: employee_activity_events_20261121_account_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_account_time ATTACH PARTITION public.employee_activity_events_20261121_account_id_event_time_idx;


--
-- Name: employee_activity_events_20261121_employee_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_employee_time ATTACH PARTITION public.employee_activity_events_20261121_employee_id_event_time_idx;


--
-- Name: employee_activity_events_20261121_identity_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_identity_time ATTACH PARTITION public.employee_activity_events_20261121_identity_id_event_time_idx;


--
-- Name: employee_activity_events_20261121_pkey; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.employee_activity_events_pkey ATTACH PARTITION public.employee_activity_events_20261121_pkey;


--
-- Name: employee_activity_events_20261122_account_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_account_time ATTACH PARTITION public.employee_activity_events_20261122_account_id_event_time_idx;


--
-- Name: employee_activity_events_20261122_employee_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_employee_time ATTACH PARTITION public.employee_activity_events_20261122_employee_id_event_time_idx;


--
-- Name: employee_activity_events_20261122_identity_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_identity_time ATTACH PARTITION public.employee_activity_events_20261122_identity_id_event_time_idx;


--
-- Name: employee_activity_events_20261122_pkey; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.employee_activity_events_pkey ATTACH PARTITION public.employee_activity_events_20261122_pkey;


--
-- Name: employee_activity_events_20261123_account_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_account_time ATTACH PARTITION public.employee_activity_events_20261123_account_id_event_time_idx;


--
-- Name: employee_activity_events_20261123_employee_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_employee_time ATTACH PARTITION public.employee_activity_events_20261123_employee_id_event_time_idx;


--
-- Name: employee_activity_events_20261123_identity_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_identity_time ATTACH PARTITION public.employee_activity_events_20261123_identity_id_event_time_idx;


--
-- Name: employee_activity_events_20261123_pkey; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.employee_activity_events_pkey ATTACH PARTITION public.employee_activity_events_20261123_pkey;


--
-- Name: employee_activity_events_20261124_account_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_account_time ATTACH PARTITION public.employee_activity_events_20261124_account_id_event_time_idx;


--
-- Name: employee_activity_events_20261124_employee_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_employee_time ATTACH PARTITION public.employee_activity_events_20261124_employee_id_event_time_idx;


--
-- Name: employee_activity_events_20261124_identity_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_identity_time ATTACH PARTITION public.employee_activity_events_20261124_identity_id_event_time_idx;


--
-- Name: employee_activity_events_20261124_pkey; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.employee_activity_events_pkey ATTACH PARTITION public.employee_activity_events_20261124_pkey;


--
-- Name: employee_activity_events_20261125_account_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_account_time ATTACH PARTITION public.employee_activity_events_20261125_account_id_event_time_idx;


--
-- Name: employee_activity_events_20261125_employee_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_employee_time ATTACH PARTITION public.employee_activity_events_20261125_employee_id_event_time_idx;


--
-- Name: employee_activity_events_20261125_identity_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_identity_time ATTACH PARTITION public.employee_activity_events_20261125_identity_id_event_time_idx;


--
-- Name: employee_activity_events_20261125_pkey; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.employee_activity_events_pkey ATTACH PARTITION public.employee_activity_events_20261125_pkey;


--
-- Name: employee_activity_events_20261126_account_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_account_time ATTACH PARTITION public.employee_activity_events_20261126_account_id_event_time_idx;


--
-- Name: employee_activity_events_20261126_employee_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_employee_time ATTACH PARTITION public.employee_activity_events_20261126_employee_id_event_time_idx;


--
-- Name: employee_activity_events_20261126_identity_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_identity_time ATTACH PARTITION public.employee_activity_events_20261126_identity_id_event_time_idx;


--
-- Name: employee_activity_events_20261126_pkey; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.employee_activity_events_pkey ATTACH PARTITION public.employee_activity_events_20261126_pkey;


--
-- Name: employee_activity_events_20261127_account_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_account_time ATTACH PARTITION public.employee_activity_events_20261127_account_id_event_time_idx;


--
-- Name: employee_activity_events_20261127_employee_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_employee_time ATTACH PARTITION public.employee_activity_events_20261127_employee_id_event_time_idx;


--
-- Name: employee_activity_events_20261127_identity_id_event_time_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_activity_identity_time ATTACH PARTITION public.employee_activity_events_20261127_identity_id_event_time_idx;


--
-- Name: employee_activity_events_20261127_pkey; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.employee_activity_events_pkey ATTACH PARTITION public.employee_activity_events_20261127_pkey;


--
-- PostgreSQL database dump complete
--

\unrestrict TjXaDMQ4Jdp9nkgwzolkyvXUAVYrTh2NCtTFrc9pkYRGqntZ7KTM83CfsXtCD4w

