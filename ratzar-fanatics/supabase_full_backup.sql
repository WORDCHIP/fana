--
-- PostgreSQL database dump
--

\restrict 2c7MXlp2A9loIAbkT7iiU87XAGSBITBSZ3xjOYOaHgZQBEfakE74Z7IPajmFY9h

-- Dumped from database version 17.6
-- Dumped by pg_dump version 17.7 (Debian 17.7-0+deb13u1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: auth; Type: SCHEMA; Schema: -; Owner: supabase_admin
--

CREATE SCHEMA auth;


ALTER SCHEMA auth OWNER TO supabase_admin;

--
-- Name: extensions; Type: SCHEMA; Schema: -; Owner: postgres
--

CREATE SCHEMA extensions;


ALTER SCHEMA extensions OWNER TO postgres;

--
-- Name: graphql; Type: SCHEMA; Schema: -; Owner: supabase_admin
--

CREATE SCHEMA graphql;


ALTER SCHEMA graphql OWNER TO supabase_admin;

--
-- Name: graphql_public; Type: SCHEMA; Schema: -; Owner: supabase_admin
--

CREATE SCHEMA graphql_public;


ALTER SCHEMA graphql_public OWNER TO supabase_admin;

--
-- Name: pgbouncer; Type: SCHEMA; Schema: -; Owner: pgbouncer
--

CREATE SCHEMA pgbouncer;


ALTER SCHEMA pgbouncer OWNER TO pgbouncer;

--
-- Name: realtime; Type: SCHEMA; Schema: -; Owner: supabase_admin
--

CREATE SCHEMA realtime;


ALTER SCHEMA realtime OWNER TO supabase_admin;

--
-- Name: storage; Type: SCHEMA; Schema: -; Owner: supabase_admin
--

CREATE SCHEMA storage;


ALTER SCHEMA storage OWNER TO supabase_admin;

--
-- Name: vault; Type: SCHEMA; Schema: -; Owner: supabase_admin
--

CREATE SCHEMA vault;


ALTER SCHEMA vault OWNER TO supabase_admin;

--
-- Name: pg_stat_statements; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS pg_stat_statements WITH SCHEMA extensions;


--
-- Name: EXTENSION pg_stat_statements; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION pg_stat_statements IS 'track planning and execution statistics of all SQL statements executed';


--
-- Name: pgcrypto; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS pgcrypto WITH SCHEMA extensions;


--
-- Name: EXTENSION pgcrypto; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION pgcrypto IS 'cryptographic functions';


--
-- Name: supabase_vault; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS supabase_vault WITH SCHEMA vault;


--
-- Name: EXTENSION supabase_vault; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION supabase_vault IS 'Supabase Vault Extension';


--
-- Name: uuid-ossp; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS "uuid-ossp" WITH SCHEMA extensions;


--
-- Name: EXTENSION "uuid-ossp"; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION "uuid-ossp" IS 'generate universally unique identifiers (UUIDs)';


--
-- Name: aal_level; Type: TYPE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TYPE auth.aal_level AS ENUM (
    'aal1',
    'aal2',
    'aal3'
);


ALTER TYPE auth.aal_level OWNER TO supabase_auth_admin;

--
-- Name: code_challenge_method; Type: TYPE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TYPE auth.code_challenge_method AS ENUM (
    's256',
    'plain'
);


ALTER TYPE auth.code_challenge_method OWNER TO supabase_auth_admin;

--
-- Name: factor_status; Type: TYPE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TYPE auth.factor_status AS ENUM (
    'unverified',
    'verified'
);


ALTER TYPE auth.factor_status OWNER TO supabase_auth_admin;

--
-- Name: factor_type; Type: TYPE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TYPE auth.factor_type AS ENUM (
    'totp',
    'webauthn',
    'phone'
);


ALTER TYPE auth.factor_type OWNER TO supabase_auth_admin;

--
-- Name: oauth_authorization_status; Type: TYPE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TYPE auth.oauth_authorization_status AS ENUM (
    'pending',
    'approved',
    'denied',
    'expired'
);


ALTER TYPE auth.oauth_authorization_status OWNER TO supabase_auth_admin;

--
-- Name: oauth_client_type; Type: TYPE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TYPE auth.oauth_client_type AS ENUM (
    'public',
    'confidential'
);


ALTER TYPE auth.oauth_client_type OWNER TO supabase_auth_admin;

--
-- Name: oauth_registration_type; Type: TYPE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TYPE auth.oauth_registration_type AS ENUM (
    'dynamic',
    'manual'
);


ALTER TYPE auth.oauth_registration_type OWNER TO supabase_auth_admin;

--
-- Name: oauth_response_type; Type: TYPE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TYPE auth.oauth_response_type AS ENUM (
    'code'
);


ALTER TYPE auth.oauth_response_type OWNER TO supabase_auth_admin;

--
-- Name: one_time_token_type; Type: TYPE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TYPE auth.one_time_token_type AS ENUM (
    'confirmation_token',
    'reauthentication_token',
    'recovery_token',
    'email_change_token_new',
    'email_change_token_current',
    'phone_change_token'
);


ALTER TYPE auth.one_time_token_type OWNER TO supabase_auth_admin;

--
-- Name: action; Type: TYPE; Schema: realtime; Owner: supabase_admin
--

CREATE TYPE realtime.action AS ENUM (
    'INSERT',
    'UPDATE',
    'DELETE',
    'TRUNCATE',
    'ERROR'
);


ALTER TYPE realtime.action OWNER TO supabase_admin;

--
-- Name: equality_op; Type: TYPE; Schema: realtime; Owner: supabase_admin
--

CREATE TYPE realtime.equality_op AS ENUM (
    'eq',
    'neq',
    'lt',
    'lte',
    'gt',
    'gte',
    'in'
);


ALTER TYPE realtime.equality_op OWNER TO supabase_admin;

--
-- Name: user_defined_filter; Type: TYPE; Schema: realtime; Owner: supabase_admin
--

CREATE TYPE realtime.user_defined_filter AS (
	column_name text,
	op realtime.equality_op,
	value text
);


ALTER TYPE realtime.user_defined_filter OWNER TO supabase_admin;

--
-- Name: wal_column; Type: TYPE; Schema: realtime; Owner: supabase_admin
--

CREATE TYPE realtime.wal_column AS (
	name text,
	type_name text,
	type_oid oid,
	value jsonb,
	is_pkey boolean,
	is_selectable boolean
);


ALTER TYPE realtime.wal_column OWNER TO supabase_admin;

--
-- Name: wal_rls; Type: TYPE; Schema: realtime; Owner: supabase_admin
--

CREATE TYPE realtime.wal_rls AS (
	wal jsonb,
	is_rls_enabled boolean,
	subscription_ids uuid[],
	errors text[]
);


ALTER TYPE realtime.wal_rls OWNER TO supabase_admin;

--
-- Name: buckettype; Type: TYPE; Schema: storage; Owner: supabase_storage_admin
--

CREATE TYPE storage.buckettype AS ENUM (
    'STANDARD',
    'ANALYTICS',
    'VECTOR'
);


ALTER TYPE storage.buckettype OWNER TO supabase_storage_admin;

--
-- Name: email(); Type: FUNCTION; Schema: auth; Owner: supabase_auth_admin
--

CREATE FUNCTION auth.email() RETURNS text
    LANGUAGE sql STABLE
    AS $$
  select 
  coalesce(
    nullif(current_setting('request.jwt.claim.email', true), ''),
    (nullif(current_setting('request.jwt.claims', true), '')::jsonb ->> 'email')
  )::text
$$;


ALTER FUNCTION auth.email() OWNER TO supabase_auth_admin;

--
-- Name: FUNCTION email(); Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON FUNCTION auth.email() IS 'Deprecated. Use auth.jwt() -> ''email'' instead.';


--
-- Name: jwt(); Type: FUNCTION; Schema: auth; Owner: supabase_auth_admin
--

CREATE FUNCTION auth.jwt() RETURNS jsonb
    LANGUAGE sql STABLE
    AS $$
  select 
    coalesce(
        nullif(current_setting('request.jwt.claim', true), ''),
        nullif(current_setting('request.jwt.claims', true), '')
    )::jsonb
$$;


ALTER FUNCTION auth.jwt() OWNER TO supabase_auth_admin;

--
-- Name: role(); Type: FUNCTION; Schema: auth; Owner: supabase_auth_admin
--

CREATE FUNCTION auth.role() RETURNS text
    LANGUAGE sql STABLE
    AS $$
  select 
  coalesce(
    nullif(current_setting('request.jwt.claim.role', true), ''),
    (nullif(current_setting('request.jwt.claims', true), '')::jsonb ->> 'role')
  )::text
$$;


ALTER FUNCTION auth.role() OWNER TO supabase_auth_admin;

--
-- Name: FUNCTION role(); Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON FUNCTION auth.role() IS 'Deprecated. Use auth.jwt() -> ''role'' instead.';


--
-- Name: uid(); Type: FUNCTION; Schema: auth; Owner: supabase_auth_admin
--

CREATE FUNCTION auth.uid() RETURNS uuid
    LANGUAGE sql STABLE
    AS $$
  select 
  coalesce(
    nullif(current_setting('request.jwt.claim.sub', true), ''),
    (nullif(current_setting('request.jwt.claims', true), '')::jsonb ->> 'sub')
  )::uuid
$$;


ALTER FUNCTION auth.uid() OWNER TO supabase_auth_admin;

--
-- Name: FUNCTION uid(); Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON FUNCTION auth.uid() IS 'Deprecated. Use auth.jwt() -> ''sub'' instead.';


--
-- Name: grant_pg_cron_access(); Type: FUNCTION; Schema: extensions; Owner: supabase_admin
--

CREATE FUNCTION extensions.grant_pg_cron_access() RETURNS event_trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
  IF EXISTS (
    SELECT
    FROM pg_event_trigger_ddl_commands() AS ev
    JOIN pg_extension AS ext
    ON ev.objid = ext.oid
    WHERE ext.extname = 'pg_cron'
  )
  THEN
    grant usage on schema cron to postgres with grant option;

    alter default privileges in schema cron grant all on tables to postgres with grant option;
    alter default privileges in schema cron grant all on functions to postgres with grant option;
    alter default privileges in schema cron grant all on sequences to postgres with grant option;

    alter default privileges for user supabase_admin in schema cron grant all
        on sequences to postgres with grant option;
    alter default privileges for user supabase_admin in schema cron grant all
        on tables to postgres with grant option;
    alter default privileges for user supabase_admin in schema cron grant all
        on functions to postgres with grant option;

    grant all privileges on all tables in schema cron to postgres with grant option;
    revoke all on table cron.job from postgres;
    grant select on table cron.job to postgres with grant option;
  END IF;
END;
$$;


ALTER FUNCTION extensions.grant_pg_cron_access() OWNER TO supabase_admin;

--
-- Name: FUNCTION grant_pg_cron_access(); Type: COMMENT; Schema: extensions; Owner: supabase_admin
--

COMMENT ON FUNCTION extensions.grant_pg_cron_access() IS 'Grants access to pg_cron';


--
-- Name: grant_pg_graphql_access(); Type: FUNCTION; Schema: extensions; Owner: supabase_admin
--

CREATE FUNCTION extensions.grant_pg_graphql_access() RETURNS event_trigger
    LANGUAGE plpgsql
    AS $_$
DECLARE
    func_is_graphql_resolve bool;
BEGIN
    func_is_graphql_resolve = (
        SELECT n.proname = 'resolve'
        FROM pg_event_trigger_ddl_commands() AS ev
        LEFT JOIN pg_catalog.pg_proc AS n
        ON ev.objid = n.oid
    );

    IF func_is_graphql_resolve
    THEN
        -- Update public wrapper to pass all arguments through to the pg_graphql resolve func
        DROP FUNCTION IF EXISTS graphql_public.graphql;
        create or replace function graphql_public.graphql(
            "operationName" text default null,
            query text default null,
            variables jsonb default null,
            extensions jsonb default null
        )
            returns jsonb
            language sql
        as $$
            select graphql.resolve(
                query := query,
                variables := coalesce(variables, '{}'),
                "operationName" := "operationName",
                extensions := extensions
            );
        $$;

        -- This hook executes when `graphql.resolve` is created. That is not necessarily the last
        -- function in the extension so we need to grant permissions on existing entities AND
        -- update default permissions to any others that are created after `graphql.resolve`
        grant usage on schema graphql to postgres, anon, authenticated, service_role;
        grant select on all tables in schema graphql to postgres, anon, authenticated, service_role;
        grant execute on all functions in schema graphql to postgres, anon, authenticated, service_role;
        grant all on all sequences in schema graphql to postgres, anon, authenticated, service_role;
        alter default privileges in schema graphql grant all on tables to postgres, anon, authenticated, service_role;
        alter default privileges in schema graphql grant all on functions to postgres, anon, authenticated, service_role;
        alter default privileges in schema graphql grant all on sequences to postgres, anon, authenticated, service_role;

        -- Allow postgres role to allow granting usage on graphql and graphql_public schemas to custom roles
        grant usage on schema graphql_public to postgres with grant option;
        grant usage on schema graphql to postgres with grant option;
    END IF;

END;
$_$;


ALTER FUNCTION extensions.grant_pg_graphql_access() OWNER TO supabase_admin;

--
-- Name: FUNCTION grant_pg_graphql_access(); Type: COMMENT; Schema: extensions; Owner: supabase_admin
--

COMMENT ON FUNCTION extensions.grant_pg_graphql_access() IS 'Grants access to pg_graphql';


--
-- Name: grant_pg_net_access(); Type: FUNCTION; Schema: extensions; Owner: supabase_admin
--

CREATE FUNCTION extensions.grant_pg_net_access() RETURNS event_trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
  IF EXISTS (
    SELECT 1
    FROM pg_event_trigger_ddl_commands() AS ev
    JOIN pg_extension AS ext
    ON ev.objid = ext.oid
    WHERE ext.extname = 'pg_net'
  )
  THEN
    IF NOT EXISTS (
      SELECT 1
      FROM pg_roles
      WHERE rolname = 'supabase_functions_admin'
    )
    THEN
      CREATE USER supabase_functions_admin NOINHERIT CREATEROLE LOGIN NOREPLICATION;
    END IF;

    GRANT USAGE ON SCHEMA net TO supabase_functions_admin, postgres, anon, authenticated, service_role;

    IF EXISTS (
      SELECT FROM pg_extension
      WHERE extname = 'pg_net'
      -- all versions in use on existing projects as of 2025-02-20
      -- version 0.12.0 onwards don't need these applied
      AND extversion IN ('0.2', '0.6', '0.7', '0.7.1', '0.8', '0.10.0', '0.11.0')
    ) THEN
      ALTER function net.http_get(url text, params jsonb, headers jsonb, timeout_milliseconds integer) SECURITY DEFINER;
      ALTER function net.http_post(url text, body jsonb, params jsonb, headers jsonb, timeout_milliseconds integer) SECURITY DEFINER;

      ALTER function net.http_get(url text, params jsonb, headers jsonb, timeout_milliseconds integer) SET search_path = net;
      ALTER function net.http_post(url text, body jsonb, params jsonb, headers jsonb, timeout_milliseconds integer) SET search_path = net;

      REVOKE ALL ON FUNCTION net.http_get(url text, params jsonb, headers jsonb, timeout_milliseconds integer) FROM PUBLIC;
      REVOKE ALL ON FUNCTION net.http_post(url text, body jsonb, params jsonb, headers jsonb, timeout_milliseconds integer) FROM PUBLIC;

      GRANT EXECUTE ON FUNCTION net.http_get(url text, params jsonb, headers jsonb, timeout_milliseconds integer) TO supabase_functions_admin, postgres, anon, authenticated, service_role;
      GRANT EXECUTE ON FUNCTION net.http_post(url text, body jsonb, params jsonb, headers jsonb, timeout_milliseconds integer) TO supabase_functions_admin, postgres, anon, authenticated, service_role;
    END IF;
  END IF;
END;
$$;


ALTER FUNCTION extensions.grant_pg_net_access() OWNER TO supabase_admin;

--
-- Name: FUNCTION grant_pg_net_access(); Type: COMMENT; Schema: extensions; Owner: supabase_admin
--

COMMENT ON FUNCTION extensions.grant_pg_net_access() IS 'Grants access to pg_net';


--
-- Name: pgrst_ddl_watch(); Type: FUNCTION; Schema: extensions; Owner: supabase_admin
--

CREATE FUNCTION extensions.pgrst_ddl_watch() RETURNS event_trigger
    LANGUAGE plpgsql
    AS $$
DECLARE
  cmd record;
BEGIN
  FOR cmd IN SELECT * FROM pg_event_trigger_ddl_commands()
  LOOP
    IF cmd.command_tag IN (
      'CREATE SCHEMA', 'ALTER SCHEMA'
    , 'CREATE TABLE', 'CREATE TABLE AS', 'SELECT INTO', 'ALTER TABLE'
    , 'CREATE FOREIGN TABLE', 'ALTER FOREIGN TABLE'
    , 'CREATE VIEW', 'ALTER VIEW'
    , 'CREATE MATERIALIZED VIEW', 'ALTER MATERIALIZED VIEW'
    , 'CREATE FUNCTION', 'ALTER FUNCTION'
    , 'CREATE TRIGGER'
    , 'CREATE TYPE', 'ALTER TYPE'
    , 'CREATE RULE'
    , 'COMMENT'
    )
    -- don't notify in case of CREATE TEMP table or other objects created on pg_temp
    AND cmd.schema_name is distinct from 'pg_temp'
    THEN
      NOTIFY pgrst, 'reload schema';
    END IF;
  END LOOP;
END; $$;


ALTER FUNCTION extensions.pgrst_ddl_watch() OWNER TO supabase_admin;

--
-- Name: pgrst_drop_watch(); Type: FUNCTION; Schema: extensions; Owner: supabase_admin
--

CREATE FUNCTION extensions.pgrst_drop_watch() RETURNS event_trigger
    LANGUAGE plpgsql
    AS $$
DECLARE
  obj record;
BEGIN
  FOR obj IN SELECT * FROM pg_event_trigger_dropped_objects()
  LOOP
    IF obj.object_type IN (
      'schema'
    , 'table'
    , 'foreign table'
    , 'view'
    , 'materialized view'
    , 'function'
    , 'trigger'
    , 'type'
    , 'rule'
    )
    AND obj.is_temporary IS false -- no pg_temp objects
    THEN
      NOTIFY pgrst, 'reload schema';
    END IF;
  END LOOP;
END; $$;


ALTER FUNCTION extensions.pgrst_drop_watch() OWNER TO supabase_admin;

--
-- Name: set_graphql_placeholder(); Type: FUNCTION; Schema: extensions; Owner: supabase_admin
--

CREATE FUNCTION extensions.set_graphql_placeholder() RETURNS event_trigger
    LANGUAGE plpgsql
    AS $_$
    DECLARE
    graphql_is_dropped bool;
    BEGIN
    graphql_is_dropped = (
        SELECT ev.schema_name = 'graphql_public'
        FROM pg_event_trigger_dropped_objects() AS ev
        WHERE ev.schema_name = 'graphql_public'
    );

    IF graphql_is_dropped
    THEN
        create or replace function graphql_public.graphql(
            "operationName" text default null,
            query text default null,
            variables jsonb default null,
            extensions jsonb default null
        )
            returns jsonb
            language plpgsql
        as $$
            DECLARE
                server_version float;
            BEGIN
                server_version = (SELECT (SPLIT_PART((select version()), ' ', 2))::float);

                IF server_version >= 14 THEN
                    RETURN jsonb_build_object(
                        'errors', jsonb_build_array(
                            jsonb_build_object(
                                'message', 'pg_graphql extension is not enabled.'
                            )
                        )
                    );
                ELSE
                    RETURN jsonb_build_object(
                        'errors', jsonb_build_array(
                            jsonb_build_object(
                                'message', 'pg_graphql is only available on projects running Postgres 14 onwards.'
                            )
                        )
                    );
                END IF;
            END;
        $$;
    END IF;

    END;
$_$;


ALTER FUNCTION extensions.set_graphql_placeholder() OWNER TO supabase_admin;

--
-- Name: FUNCTION set_graphql_placeholder(); Type: COMMENT; Schema: extensions; Owner: supabase_admin
--

COMMENT ON FUNCTION extensions.set_graphql_placeholder() IS 'Reintroduces placeholder function for graphql_public.graphql';


--
-- Name: graphql(text, text, jsonb, jsonb); Type: FUNCTION; Schema: graphql_public; Owner: supabase_admin
--

CREATE FUNCTION graphql_public.graphql("operationName" text DEFAULT NULL::text, query text DEFAULT NULL::text, variables jsonb DEFAULT NULL::jsonb, extensions jsonb DEFAULT NULL::jsonb) RETURNS jsonb
    LANGUAGE plpgsql
    AS $$
            DECLARE
                server_version float;
            BEGIN
                server_version = (SELECT (SPLIT_PART((select version()), ' ', 2))::float);

                IF server_version >= 14 THEN
                    RETURN jsonb_build_object(
                        'errors', jsonb_build_array(
                            jsonb_build_object(
                                'message', 'pg_graphql extension is not enabled.'
                            )
                        )
                    );
                ELSE
                    RETURN jsonb_build_object(
                        'errors', jsonb_build_array(
                            jsonb_build_object(
                                'message', 'pg_graphql is only available on projects running Postgres 14 onwards.'
                            )
                        )
                    );
                END IF;
            END;
        $$;


ALTER FUNCTION graphql_public.graphql("operationName" text, query text, variables jsonb, extensions jsonb) OWNER TO supabase_admin;

--
-- Name: get_auth(text); Type: FUNCTION; Schema: pgbouncer; Owner: supabase_admin
--

CREATE FUNCTION pgbouncer.get_auth(p_usename text) RETURNS TABLE(username text, password text)
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO ''
    AS $_$
  BEGIN
      RAISE DEBUG 'PgBouncer auth request: %', p_usename;

      RETURN QUERY
      SELECT
          rolname::text,
          CASE WHEN rolvaliduntil < now()
              THEN null
              ELSE rolpassword::text
          END
      FROM pg_authid
      WHERE rolname=$1 and rolcanlogin;
  END;
  $_$;


ALTER FUNCTION pgbouncer.get_auth(p_usename text) OWNER TO supabase_admin;

--
-- Name: rls_auto_enable(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.rls_auto_enable() RETURNS event_trigger
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'pg_catalog'
    AS $$
DECLARE
  cmd record;
BEGIN
  FOR cmd IN
    SELECT *
    FROM pg_event_trigger_ddl_commands()
    WHERE command_tag IN ('CREATE TABLE', 'CREATE TABLE AS', 'SELECT INTO')
      AND object_type IN ('table','partitioned table')
  LOOP
     IF cmd.schema_name IS NOT NULL AND cmd.schema_name IN ('public') AND cmd.schema_name NOT IN ('pg_catalog','information_schema') AND cmd.schema_name NOT LIKE 'pg_toast%' AND cmd.schema_name NOT LIKE 'pg_temp%' THEN
      BEGIN
        EXECUTE format('alter table if exists %s enable row level security', cmd.object_identity);
        RAISE LOG 'rls_auto_enable: enabled RLS on %', cmd.object_identity;
      EXCEPTION
        WHEN OTHERS THEN
          RAISE LOG 'rls_auto_enable: failed to enable RLS on %', cmd.object_identity;
      END;
     ELSE
        RAISE LOG 'rls_auto_enable: skip % (either system schema or not in enforced list: %.)', cmd.object_identity, cmd.schema_name;
     END IF;
  END LOOP;
END;
$$;


ALTER FUNCTION public.rls_auto_enable() OWNER TO postgres;

--
-- Name: update_product_likes_count(); Type: FUNCTION; Schema: public; Owner: postgres
--

CREATE FUNCTION public.update_product_likes_count() RETURNS trigger
    LANGUAGE plpgsql SECURITY DEFINER
    SET search_path TO 'public'
    AS $$
BEGIN
  IF (TG_OP = 'INSERT') THEN
    UPDATE public.products SET real_likes_count = real_likes_count + 1 WHERE id = NEW.product_id;
  ELSIF (TG_OP = 'DELETE') THEN
    UPDATE public.products SET real_likes_count = real_likes_count - 1 WHERE id = OLD.product_id;
  END IF;
  RETURN NULL;
END;
$$;


ALTER FUNCTION public.update_product_likes_count() OWNER TO postgres;

--
-- Name: apply_rls(jsonb, integer); Type: FUNCTION; Schema: realtime; Owner: supabase_admin
--

CREATE FUNCTION realtime.apply_rls(wal jsonb, max_record_bytes integer DEFAULT (1024 * 1024)) RETURNS SETOF realtime.wal_rls
    LANGUAGE plpgsql
    AS $$
declare
    -- Regclass of the table e.g. public.notes
    entity_ regclass = (quote_ident(wal ->> 'schema') || '.' || quote_ident(wal ->> 'table'))::regclass;

    -- I, U, D, T: insert, update ...
    action realtime.action = (
        case wal ->> 'action'
            when 'I' then 'INSERT'
            when 'U' then 'UPDATE'
            when 'D' then 'DELETE'
            else 'ERROR'
        end
    );

    -- Is row level security enabled for the table
    is_rls_enabled bool = relrowsecurity from pg_class where oid = entity_;

    subscriptions realtime.subscription[] = array_agg(subs)
        from
            realtime.subscription subs
        where
            subs.entity = entity_
            -- Filter by action early - only get subscriptions interested in this action
            -- action_filter column can be: '*' (all), 'INSERT', 'UPDATE', or 'DELETE'
            and (subs.action_filter = '*' or subs.action_filter = action::text);

    -- Subscription vars
    working_role regrole;
    working_selected_columns text[];
    claimed_role regrole;
    claims jsonb;

    subscription_id uuid;
    subscription_has_access bool;
    visible_to_subscription_ids uuid[] = '{}';

    -- structured info for wal's columns
    columns realtime.wal_column[];
    -- previous identity values for update/delete
    old_columns realtime.wal_column[];

    error_record_exceeds_max_size boolean = octet_length(wal::text) > max_record_bytes;

    -- Primary jsonb output for record
    output jsonb;

    -- Loop record for iterating unique roles (outer loop)
    role_record record;
    -- Loop record for iterating unique selected_columns within a role (inner loop)
    cols_record record;
    -- Subscription ids visible at the role level (before fanning out by selected_columns)
    visible_role_sub_ids uuid[] = '{}';

begin
    perform set_config('role', null, true);

    columns =
        array_agg(
            (
                x->>'name',
                x->>'type',
                x->>'typeoid',
                realtime.cast(
                    (x->'value') #>> '{}',
                    coalesce(
                        (x->>'typeoid')::regtype, -- null when wal2json version <= 2.4
                        (x->>'type')::regtype
                    )
                ),
                (pks ->> 'name') is not null,
                true
            )::realtime.wal_column
        )
        from
            jsonb_array_elements(wal -> 'columns') x
            left join jsonb_array_elements(wal -> 'pk') pks
                on (x ->> 'name') = (pks ->> 'name');

    old_columns =
        array_agg(
            (
                x->>'name',
                x->>'type',
                x->>'typeoid',
                realtime.cast(
                    (x->'value') #>> '{}',
                    coalesce(
                        (x->>'typeoid')::regtype, -- null when wal2json version <= 2.4
                        (x->>'type')::regtype
                    )
                ),
                (pks ->> 'name') is not null,
                true
            )::realtime.wal_column
        )
        from
            jsonb_array_elements(wal -> 'identity') x
            left join jsonb_array_elements(wal -> 'pk') pks
                on (x ->> 'name') = (pks ->> 'name');

    for role_record in
        select claims_role
        from (select distinct claims_role from unnest(subscriptions)) t
        order by claims_role::text
    loop
        working_role := role_record.claims_role;

        -- Update `is_selectable` for columns and old_columns (once per role)
        columns =
            array_agg(
                (
                    c.name,
                    c.type_name,
                    c.type_oid,
                    c.value,
                    c.is_pkey,
                    pg_catalog.has_column_privilege(working_role, entity_, c.name, 'SELECT')
                )::realtime.wal_column
            )
            from
                unnest(columns) c;

        old_columns =
                array_agg(
                    (
                        c.name,
                        c.type_name,
                        c.type_oid,
                        c.value,
                        c.is_pkey,
                        pg_catalog.has_column_privilege(working_role, entity_, c.name, 'SELECT')
                    )::realtime.wal_column
                )
                from
                    unnest(old_columns) c;

        if action <> 'DELETE' and count(1) = 0 from unnest(columns) c where c.is_pkey then
            -- Fan out 400 error per distinct selected_columns for this role
            for cols_record in
                select selected_columns
                from (select distinct selected_columns from unnest(subscriptions) s where s.claims_role = working_role) t
                order by coalesce(array_to_string(selected_columns, ','), '')
            loop
                working_selected_columns := cols_record.selected_columns;
                return next (
                    jsonb_build_object(
                        'schema', wal ->> 'schema',
                        'table', wal ->> 'table',
                        'type', action
                    ),
                    is_rls_enabled,
                    (select array_agg(s.subscription_id) from unnest(subscriptions) as s where s.claims_role = working_role and (s.selected_columns is not distinct from working_selected_columns)),
                    array['Error 400: Bad Request, no primary key']
                )::realtime.wal_rls;
            end loop;

        -- The claims role does not have SELECT permission to the primary key of entity
        elsif action <> 'DELETE' and sum(c.is_selectable::int) <> count(1) from unnest(columns) c where c.is_pkey then
            -- Fan out 401 error per distinct selected_columns for this role
            for cols_record in
                select selected_columns
                from (select distinct selected_columns from unnest(subscriptions) s where s.claims_role = working_role) t
                order by coalesce(array_to_string(selected_columns, ','), '')
            loop
                working_selected_columns := cols_record.selected_columns;
                return next (
                    jsonb_build_object(
                        'schema', wal ->> 'schema',
                        'table', wal ->> 'table',
                        'type', action
                    ),
                    is_rls_enabled,
                    (select array_agg(s.subscription_id) from unnest(subscriptions) as s where s.claims_role = working_role and (s.selected_columns is not distinct from working_selected_columns)),
                    array['Error 401: Unauthorized']
                )::realtime.wal_rls;
            end loop;

        else
            -- Create the prepared statement (once per role)
            if is_rls_enabled and action <> 'DELETE' then
                if (select 1 from pg_prepared_statements where name = 'walrus_rls_stmt' limit 1) > 0 then
                    deallocate walrus_rls_stmt;
                end if;
                execute realtime.build_prepared_statement_sql('walrus_rls_stmt', entity_, columns);
            end if;

            -- Collect all visible subscription IDs for this role (filter check + RLS check)
            visible_role_sub_ids = '{}';

            for subscription_id, claims in (
                    select
                        subs.subscription_id,
                        subs.claims
                    from
                        unnest(subscriptions) subs
                    where
                        subs.entity = entity_
                        and subs.claims_role = working_role
                        and (
                            realtime.is_visible_through_filters(columns, subs.filters)
                            or (
                              action = 'DELETE'
                              and realtime.is_visible_through_filters(old_columns, subs.filters)
                            )
                        )
            ) loop

                if not is_rls_enabled or action = 'DELETE' then
                    visible_role_sub_ids = visible_role_sub_ids || subscription_id;
                else
                    -- Check if RLS allows the role to see the record
                    perform
                        -- Trim leading and trailing quotes from working_role because set_config
                        -- doesn't recognize the role as valid if they are included
                        set_config('role', trim(both '"' from working_role::text), true),
                        set_config('request.jwt.claims', claims::text, true);

                    execute 'execute walrus_rls_stmt' into subscription_has_access;

                    if subscription_has_access then
                        visible_role_sub_ids = visible_role_sub_ids || subscription_id;
                    end if;
                end if;
            end loop;

            perform set_config('role', null, true);

            -- Inner loop: per distinct selected_columns for this role
            for cols_record in
                select selected_columns
                from (select distinct selected_columns from unnest(subscriptions) s where s.claims_role = working_role) t
                order by coalesce(array_to_string(selected_columns, ','), '')
            loop
                working_selected_columns := cols_record.selected_columns;

                output = jsonb_build_object(
                    'schema', wal ->> 'schema',
                    'table', wal ->> 'table',
                    'type', action,
                    'commit_timestamp', to_char(
                        ((wal ->> 'timestamp')::timestamptz at time zone 'utc'),
                        'YYYY-MM-DD"T"HH24:MI:SS.MS"Z"'
                    ),
                    'columns', (
                        select
                            jsonb_agg(
                                jsonb_build_object(
                                    'name', pa.attname,
                                    'type', pt.typname
                                )
                                order by pa.attnum asc
                            )
                        from
                            pg_attribute pa
                            join pg_type pt
                                on pa.atttypid = pt.oid
                            left join (
                                select unnest(conkey) as pkey_attnum
                                from pg_constraint
                                where conrelid = entity_ and contype = 'p'
                            ) pk on pk.pkey_attnum = pa.attnum
                        where
                            attrelid = entity_
                            and attnum > 0
                            and pg_catalog.has_column_privilege(working_role, entity_, pa.attname, 'SELECT')
                            and (working_selected_columns is null or pa.attname = any(working_selected_columns) or pk.pkey_attnum is not null)
                    )
                )
                -- Add "record" key for insert and update
                || case
                    when action in ('INSERT', 'UPDATE') then
                        jsonb_build_object(
                            'record',
                            (
                                select
                                    jsonb_object_agg(
                                        -- if unchanged toast, get column name and value from old record
                                        coalesce((c).name, (oc).name),
                                        case
                                            when (c).name is null then (oc).value
                                            else (c).value
                                        end
                                    )
                                from
                                    unnest(columns) c
                                    full outer join unnest(old_columns) oc
                                        on (c).name = (oc).name
                                where
                                    coalesce((c).is_selectable, (oc).is_selectable)
                                    and (working_selected_columns is null or coalesce((c).name, (oc).name) = any(working_selected_columns) or coalesce((c).is_pkey, (oc).is_pkey))
                                    and ( not error_record_exceeds_max_size or (octet_length((c).value::text) <= 64))
                            )
                        )
                    else '{}'::jsonb
                end
                -- Add "old_record" key for update and delete
                || case
                    when action = 'UPDATE' then
                        jsonb_build_object(
                                'old_record',
                                (
                                    select jsonb_object_agg((c).name, (c).value)
                                    from unnest(old_columns) c
                                    where
                                        (c).is_selectable
                                        and (working_selected_columns is null or (c).name = any(working_selected_columns) or (c).is_pkey)
                                        and ( not error_record_exceeds_max_size or (octet_length((c).value::text) <= 64))
                                )
                            )
                    when action = 'DELETE' then
                        jsonb_build_object(
                            'old_record',
                            (
                                select jsonb_object_agg((c).name, (c).value)
                                from unnest(old_columns) c
                                where
                                    (c).is_selectable
                                    and (working_selected_columns is null or (c).name = any(working_selected_columns) or (c).is_pkey)
                                    and ( not error_record_exceeds_max_size or (octet_length((c).value::text) <= 64))
                                    and ( not is_rls_enabled or (c).is_pkey ) -- if RLS enabled, we can't secure deletes so filter to pkey
                            )
                        )
                    else '{}'::jsonb
                end;

                -- Filter visible_role_sub_ids to those matching the current selected_columns group
                visible_to_subscription_ids = coalesce(
                    (
                        select array_agg(s.subscription_id)
                        from unnest(subscriptions) s
                        where s.claims_role = working_role
                          and (s.selected_columns is not distinct from working_selected_columns)
                          and s.subscription_id = any(visible_role_sub_ids)
                    ),
                    '{}'::uuid[]
                );

                return next (
                    output,
                    is_rls_enabled,
                    visible_to_subscription_ids,
                    case
                        when error_record_exceeds_max_size then array['Error 413: Payload Too Large']
                        else '{}'
                    end
                )::realtime.wal_rls;
            end loop;

        end if;
    end loop;

    perform set_config('role', null, true);
end;
$$;


ALTER FUNCTION realtime.apply_rls(wal jsonb, max_record_bytes integer) OWNER TO supabase_admin;

--
-- Name: broadcast_changes(text, text, text, text, text, record, record, text); Type: FUNCTION; Schema: realtime; Owner: supabase_admin
--

CREATE FUNCTION realtime.broadcast_changes(topic_name text, event_name text, operation text, table_name text, table_schema text, new record, old record, level text DEFAULT 'ROW'::text) RETURNS void
    LANGUAGE plpgsql
    AS $$
DECLARE
    -- Declare a variable to hold the JSONB representation of the row
    row_data jsonb := '{}'::jsonb;
BEGIN
    IF level = 'STATEMENT' THEN
        RAISE EXCEPTION 'function can only be triggered for each row, not for each statement';
    END IF;
    -- Check the operation type and handle accordingly
    IF operation = 'INSERT' OR operation = 'UPDATE' OR operation = 'DELETE' THEN
        row_data := jsonb_build_object('old_record', OLD, 'record', NEW, 'operation', operation, 'table', table_name, 'schema', table_schema);
        PERFORM realtime.send (row_data, event_name, topic_name);
    ELSE
        RAISE EXCEPTION 'Unexpected operation type: %', operation;
    END IF;
EXCEPTION
    WHEN OTHERS THEN
        RAISE EXCEPTION 'Failed to process the row: %', SQLERRM;
END;

$$;


ALTER FUNCTION realtime.broadcast_changes(topic_name text, event_name text, operation text, table_name text, table_schema text, new record, old record, level text) OWNER TO supabase_admin;

--
-- Name: build_prepared_statement_sql(text, regclass, realtime.wal_column[]); Type: FUNCTION; Schema: realtime; Owner: supabase_admin
--

CREATE FUNCTION realtime.build_prepared_statement_sql(prepared_statement_name text, entity regclass, columns realtime.wal_column[]) RETURNS text
    LANGUAGE sql
    AS $$
      /*
      Builds a sql string that, if executed, creates a prepared statement to
      tests retrive a row from *entity* by its primary key columns.
      Example
          select realtime.build_prepared_statement_sql('public.notes', '{"id"}'::text[], '{"bigint"}'::text[])
      */
          select
      'prepare ' || prepared_statement_name || ' as
          select
              exists(
                  select
                      1
                  from
                      ' || entity || '
                  where
                      ' || string_agg(quote_ident(pkc.name) || '=' || quote_nullable(pkc.value #>> '{}') , ' and ') || '
              )'
          from
              unnest(columns) pkc
          where
              pkc.is_pkey
          group by
              entity
      $$;


ALTER FUNCTION realtime.build_prepared_statement_sql(prepared_statement_name text, entity regclass, columns realtime.wal_column[]) OWNER TO supabase_admin;

--
-- Name: cast(text, regtype); Type: FUNCTION; Schema: realtime; Owner: supabase_admin
--

CREATE FUNCTION realtime."cast"(val text, type_ regtype) RETURNS jsonb
    LANGUAGE plpgsql IMMUTABLE
    AS $$
declare
  res jsonb;
begin
  if type_::text = 'bytea' then
    return to_jsonb(val);
  end if;
  execute format('select to_jsonb(%L::'|| type_::text || ')', val) into res;
  return res;
end
$$;


ALTER FUNCTION realtime."cast"(val text, type_ regtype) OWNER TO supabase_admin;

--
-- Name: check_equality_op(realtime.equality_op, regtype, text, text); Type: FUNCTION; Schema: realtime; Owner: supabase_admin
--

CREATE FUNCTION realtime.check_equality_op(op realtime.equality_op, type_ regtype, val_1 text, val_2 text) RETURNS boolean
    LANGUAGE plpgsql IMMUTABLE
    AS $$
      /*
      Casts *val_1* and *val_2* as type *type_* and check the *op* condition for truthiness
      */
      declare
          op_symbol text = (
              case
                  when op = 'eq' then '='
                  when op = 'neq' then '!='
                  when op = 'lt' then '<'
                  when op = 'lte' then '<='
                  when op = 'gt' then '>'
                  when op = 'gte' then '>='
                  when op = 'in' then '= any'
                  else 'UNKNOWN OP'
              end
          );
          res boolean;
      begin
          execute format(
              'select %L::'|| type_::text || ' ' || op_symbol
              || ' ( %L::'
              || (
                  case
                      when op = 'in' then type_::text || '[]'
                      else type_::text end
              )
              || ')', val_1, val_2) into res;
          return res;
      end;
      $$;


ALTER FUNCTION realtime.check_equality_op(op realtime.equality_op, type_ regtype, val_1 text, val_2 text) OWNER TO supabase_admin;

--
-- Name: is_visible_through_filters(realtime.wal_column[], realtime.user_defined_filter[]); Type: FUNCTION; Schema: realtime; Owner: supabase_admin
--

CREATE FUNCTION realtime.is_visible_through_filters(columns realtime.wal_column[], filters realtime.user_defined_filter[]) RETURNS boolean
    LANGUAGE sql IMMUTABLE
    AS $_$
    /*
    Should the record be visible (true) or filtered out (false) after *filters* are applied
    */
        select
            -- Default to allowed when no filters present
            $2 is null -- no filters. this should not happen because subscriptions has a default
            or array_length($2, 1) is null -- array length of an empty array is null
            or bool_and(
                coalesce(
                    realtime.check_equality_op(
                        op:=f.op,
                        type_:=coalesce(
                            col.type_oid::regtype, -- null when wal2json version <= 2.4
                            col.type_name::regtype
                        ),
                        -- cast jsonb to text
                        val_1:=col.value #>> '{}',
                        val_2:=f.value
                    ),
                    false -- if null, filter does not match
                )
            )
        from
            unnest(filters) f
            join unnest(columns) col
                on f.column_name = col.name;
    $_$;


ALTER FUNCTION realtime.is_visible_through_filters(columns realtime.wal_column[], filters realtime.user_defined_filter[]) OWNER TO supabase_admin;

--
-- Name: list_changes(name, name, integer, integer); Type: FUNCTION; Schema: realtime; Owner: supabase_admin
--

CREATE FUNCTION realtime.list_changes(publication name, slot_name name, max_changes integer, max_record_bytes integer) RETURNS TABLE(wal jsonb, is_rls_enabled boolean, subscription_ids uuid[], errors text[], slot_changes_count bigint)
    LANGUAGE sql
    SET log_min_messages TO 'fatal'
    AS $$
  WITH pub AS (
    SELECT
      concat_ws(
        ',',
        CASE WHEN bool_or(pubinsert) THEN 'insert' ELSE NULL END,
        CASE WHEN bool_or(pubupdate) THEN 'update' ELSE NULL END,
        CASE WHEN bool_or(pubdelete) THEN 'delete' ELSE NULL END
      ) AS w2j_actions,
      coalesce(
        string_agg(
          realtime.quote_wal2json(format('%I.%I', schemaname, tablename)::regclass),
          ','
        ) filter (WHERE ppt.tablename IS NOT NULL),
        ''
      ) AS w2j_add_tables
    FROM pg_publication pp
    LEFT JOIN pg_publication_tables ppt ON pp.pubname = ppt.pubname
    WHERE pp.pubname = publication
    GROUP BY pp.pubname
    LIMIT 1
  ),
  -- MATERIALIZED ensures pg_logical_slot_get_changes is called exactly once
  w2j AS MATERIALIZED (
    SELECT x.*, pub.w2j_add_tables
    FROM pub,
         pg_logical_slot_get_changes(
           slot_name, null, max_changes,
           'include-pk', 'true',
           'include-transaction', 'false',
           'include-timestamp', 'true',
           'include-type-oids', 'true',
           'format-version', '2',
           'actions', pub.w2j_actions,
           'add-tables', pub.w2j_add_tables
         ) x
  ),
  slot_count AS (
    SELECT count(*)::bigint AS cnt
    FROM w2j
    WHERE w2j.w2j_add_tables <> ''
  ),
  rls_filtered AS (
    SELECT xyz.wal, xyz.is_rls_enabled, xyz.subscription_ids, xyz.errors
    FROM w2j,
         realtime.apply_rls(
           wal := w2j.data::jsonb,
           max_record_bytes := max_record_bytes
         ) xyz(wal, is_rls_enabled, subscription_ids, errors)
    WHERE w2j.w2j_add_tables <> ''
      AND xyz.subscription_ids[1] IS NOT NULL
  )
  SELECT rf.wal, rf.is_rls_enabled, rf.subscription_ids, rf.errors, sc.cnt
  FROM rls_filtered rf, slot_count sc

  UNION ALL

  SELECT null, null, null, null, sc.cnt
  FROM slot_count sc
  WHERE NOT EXISTS (SELECT 1 FROM rls_filtered)
$$;


ALTER FUNCTION realtime.list_changes(publication name, slot_name name, max_changes integer, max_record_bytes integer) OWNER TO supabase_admin;

--
-- Name: quote_wal2json(regclass); Type: FUNCTION; Schema: realtime; Owner: supabase_admin
--

CREATE FUNCTION realtime.quote_wal2json(entity regclass) RETURNS text
    LANGUAGE sql IMMUTABLE STRICT
    AS $$
  SELECT
    realtime.wal2json_escape_identifier(nsp.nspname::text)
    || '.'
    || realtime.wal2json_escape_identifier(pc.relname::text)
  FROM pg_class pc
  JOIN pg_namespace nsp ON pc.relnamespace = nsp.oid
  WHERE pc.oid = entity
$$;


ALTER FUNCTION realtime.quote_wal2json(entity regclass) OWNER TO supabase_admin;

--
-- Name: send(jsonb, text, text, boolean); Type: FUNCTION; Schema: realtime; Owner: supabase_admin
--

CREATE FUNCTION realtime.send(payload jsonb, event text, topic text, private boolean DEFAULT true) RETURNS void
    LANGUAGE plpgsql
    AS $$
DECLARE
  generated_id uuid;
  final_payload jsonb;
BEGIN
  BEGIN
    generated_id := gen_random_uuid();

    -- Check if payload has an 'id' key, if not, add the generated UUID
    IF payload ? 'id' THEN
      final_payload := payload;
    ELSE
      final_payload := jsonb_set(payload, '{id}', to_jsonb(generated_id));
    END IF;

    -- Set the topic configuration
    EXECUTE format('SET LOCAL realtime.topic TO %L', topic);

    INSERT INTO realtime.messages (id, payload, event, topic, private, extension)
    VALUES (generated_id, final_payload, event, topic, private, 'broadcast');
  EXCEPTION
    WHEN OTHERS THEN
      RAISE WARNING 'WarnSendingBroadcastMessage: %', SQLERRM;
  END;
END;
$$;


ALTER FUNCTION realtime.send(payload jsonb, event text, topic text, private boolean) OWNER TO supabase_admin;

--
-- Name: send_binary(bytea, text, text, boolean); Type: FUNCTION; Schema: realtime; Owner: supabase_admin
--

CREATE FUNCTION realtime.send_binary(payload bytea, event text, topic text, private boolean DEFAULT true) RETURNS void
    LANGUAGE plpgsql
    AS $$
DECLARE
  generated_id uuid;
BEGIN
  BEGIN
    generated_id := gen_random_uuid();

    EXECUTE format('SET LOCAL realtime.topic TO %L', topic);

    INSERT INTO realtime.messages (id, binary_payload, event, topic, private, extension)
    VALUES (generated_id, payload, event, topic, private, 'broadcast');
  EXCEPTION
    WHEN OTHERS THEN
      RAISE WARNING 'WarnSendingBroadcastMessage: %', SQLERRM;
  END;
END;
$$;


ALTER FUNCTION realtime.send_binary(payload bytea, event text, topic text, private boolean) OWNER TO supabase_admin;

--
-- Name: subscription_check_filters(); Type: FUNCTION; Schema: realtime; Owner: supabase_admin
--

CREATE FUNCTION realtime.subscription_check_filters() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
declare
    col_names text[] = coalesce(
            array_agg(a.attname order by a.attnum),
            '{}'::text[]
        )
        from
            pg_catalog.pg_attribute a
        where
            a.attrelid = new.entity
            and a.attnum > 0
            and not a.attisdropped
            and pg_catalog.has_column_privilege(
                (new.claims ->> 'role'),
                a.attrelid,
                a.attnum,
                'SELECT'
            );
    filter realtime.user_defined_filter;
    col_type regtype;
    in_val jsonb;
    selected_col text;
begin
    for filter in select * from unnest(new.filters) loop
        if not filter.column_name = any(col_names) then
            raise exception 'invalid column for filter %', filter.column_name;
        end if;

        col_type = (
            select atttypid::regtype
            from pg_catalog.pg_attribute
            where attrelid = new.entity
                  and attname = filter.column_name
        );
        if col_type is null then
            raise exception 'failed to lookup type for column %', filter.column_name;
        end if;

        if filter.op = 'in'::realtime.equality_op then
            in_val = realtime.cast(filter.value, (col_type::text || '[]')::regtype);
            if coalesce(jsonb_array_length(in_val), 0) > 100 then
                raise exception 'too many values for `in` filter. Maximum 100';
            end if;
        else
            perform realtime.cast(filter.value, col_type);
        end if;
    end loop;

    if new.selected_columns is not null then
        for selected_col in select * from unnest(new.selected_columns) loop
            if not selected_col = any(col_names) then
                raise exception 'invalid column for select %', selected_col;
            end if;
        end loop;
    end if;

    new.filters = coalesce(
        array_agg(f order by f.column_name, f.op, f.value),
        '{}'
    ) from unnest(new.filters) f;

    new.selected_columns = (
        select array_agg(c order by c)
        from unnest(new.selected_columns) c
    );

    return new;
end;
$$;


ALTER FUNCTION realtime.subscription_check_filters() OWNER TO supabase_admin;

--
-- Name: to_regrole(text); Type: FUNCTION; Schema: realtime; Owner: supabase_admin
--

CREATE FUNCTION realtime.to_regrole(role_name text) RETURNS regrole
    LANGUAGE sql IMMUTABLE
    AS $$ select role_name::regrole $$;


ALTER FUNCTION realtime.to_regrole(role_name text) OWNER TO supabase_admin;

--
-- Name: topic(); Type: FUNCTION; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE FUNCTION realtime.topic() RETURNS text
    LANGUAGE sql STABLE
    AS $$
select nullif(current_setting('realtime.topic', true), '')::text;
$$;


ALTER FUNCTION realtime.topic() OWNER TO supabase_realtime_admin;

--
-- Name: wal2json_escape_identifier(text); Type: FUNCTION; Schema: realtime; Owner: supabase_admin
--

CREATE FUNCTION realtime.wal2json_escape_identifier(name text) RETURNS text
    LANGUAGE sql IMMUTABLE STRICT
    AS $$
  -- Prefix `\`, `,`, `.`, and any whitespace with `\`
  SELECT regexp_replace(name, '([\\,.[:space:]])', '\\\1', 'g')
$$;


ALTER FUNCTION realtime.wal2json_escape_identifier(name text) OWNER TO supabase_admin;

--
-- Name: allow_any_operation(text[]); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.allow_any_operation(expected_operations text[]) RETURNS boolean
    LANGUAGE sql STABLE
    AS $$
  WITH current_operation AS (
    SELECT storage.operation() AS raw_operation
  ),
  normalized AS (
    SELECT CASE
      WHEN raw_operation LIKE 'storage.%' THEN substr(raw_operation, 9)
      ELSE raw_operation
    END AS current_operation
    FROM current_operation
  )
  SELECT EXISTS (
    SELECT 1
    FROM normalized n
    CROSS JOIN LATERAL unnest(expected_operations) AS expected_operation
    WHERE expected_operation IS NOT NULL
      AND expected_operation <> ''
      AND n.current_operation = CASE
        WHEN expected_operation LIKE 'storage.%' THEN substr(expected_operation, 9)
        ELSE expected_operation
      END
  );
$$;


ALTER FUNCTION storage.allow_any_operation(expected_operations text[]) OWNER TO supabase_storage_admin;

--
-- Name: allow_only_operation(text); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.allow_only_operation(expected_operation text) RETURNS boolean
    LANGUAGE sql STABLE
    AS $$
  WITH current_operation AS (
    SELECT storage.operation() AS raw_operation
  ),
  normalized AS (
    SELECT
      CASE
        WHEN raw_operation LIKE 'storage.%' THEN substr(raw_operation, 9)
        ELSE raw_operation
      END AS current_operation,
      CASE
        WHEN expected_operation LIKE 'storage.%' THEN substr(expected_operation, 9)
        ELSE expected_operation
      END AS requested_operation
    FROM current_operation
  )
  SELECT CASE
    WHEN requested_operation IS NULL OR requested_operation = '' THEN FALSE
    ELSE COALESCE(current_operation = requested_operation, FALSE)
  END
  FROM normalized;
$$;


ALTER FUNCTION storage.allow_only_operation(expected_operation text) OWNER TO supabase_storage_admin;

--
-- Name: can_insert_object(text, text, uuid, jsonb); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.can_insert_object(bucketid text, name text, owner uuid, metadata jsonb) RETURNS void
    LANGUAGE plpgsql
    AS $$
BEGIN
  INSERT INTO "storage"."objects" ("bucket_id", "name", "owner", "metadata") VALUES (bucketid, name, owner, metadata);
  -- hack to rollback the successful insert
  RAISE sqlstate 'PT200' using
  message = 'ROLLBACK',
  detail = 'rollback successful insert';
END
$$;


ALTER FUNCTION storage.can_insert_object(bucketid text, name text, owner uuid, metadata jsonb) OWNER TO supabase_storage_admin;

--
-- Name: enforce_bucket_name_length(); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.enforce_bucket_name_length() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
begin
    if length(new.name) > 100 then
        raise exception 'bucket name "%" is too long (% characters). Max is 100.', new.name, length(new.name);
    end if;
    return new;
end;
$$;


ALTER FUNCTION storage.enforce_bucket_name_length() OWNER TO supabase_storage_admin;

--
-- Name: extension(text); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.extension(name text) RETURNS text
    LANGUAGE plpgsql IMMUTABLE
    AS $$
DECLARE
    _parts text[];
    _filename text;
BEGIN
    -- Split on "/" to get path segments
    SELECT string_to_array(name, '/') INTO _parts;
    -- Get the last path segment (the actual filename)
    SELECT _parts[array_length(_parts, 1)] INTO _filename;
    -- Extract extension: reverse, split on '.', then reverse again
    RETURN reverse(split_part(reverse(_filename), '.', 1));
END
$$;


ALTER FUNCTION storage.extension(name text) OWNER TO supabase_storage_admin;

--
-- Name: filename(text); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.filename(name text) RETURNS text
    LANGUAGE plpgsql
    AS $$
DECLARE
_parts text[];
BEGIN
	select string_to_array(name, '/') into _parts;
	return _parts[array_length(_parts,1)];
END
$$;


ALTER FUNCTION storage.filename(name text) OWNER TO supabase_storage_admin;

--
-- Name: foldername(text); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.foldername(name text) RETURNS text[]
    LANGUAGE plpgsql IMMUTABLE
    AS $$
DECLARE
    _parts text[];
BEGIN
    -- Split on "/" to get path segments
    SELECT string_to_array(name, '/') INTO _parts;
    -- Return everything except the last segment
    RETURN _parts[1 : array_length(_parts,1) - 1];
END
$$;


ALTER FUNCTION storage.foldername(name text) OWNER TO supabase_storage_admin;

--
-- Name: get_common_prefix(text, text, text); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.get_common_prefix(p_key text, p_prefix text, p_delimiter text) RETURNS text
    LANGUAGE sql IMMUTABLE
    AS $$
SELECT CASE
    WHEN position(p_delimiter IN substring(p_key FROM length(p_prefix) + 1)) > 0
    THEN left(p_key, length(p_prefix) + position(p_delimiter IN substring(p_key FROM length(p_prefix) + 1)))
    ELSE NULL
END;
$$;


ALTER FUNCTION storage.get_common_prefix(p_key text, p_prefix text, p_delimiter text) OWNER TO supabase_storage_admin;

--
-- Name: get_size_by_bucket(); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.get_size_by_bucket() RETURNS TABLE(size bigint, bucket_id text)
    LANGUAGE plpgsql STABLE
    AS $$
BEGIN
    return query
        select sum((metadata->>'size')::bigint)::bigint as size, obj.bucket_id
        from "storage".objects as obj
        group by obj.bucket_id;
END
$$;


ALTER FUNCTION storage.get_size_by_bucket() OWNER TO supabase_storage_admin;

--
-- Name: list_multipart_uploads_with_delimiter(text, text, text, integer, text, text); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.list_multipart_uploads_with_delimiter(bucket_id text, prefix_param text, delimiter_param text, max_keys integer DEFAULT 100, next_key_token text DEFAULT ''::text, next_upload_token text DEFAULT ''::text) RETURNS TABLE(key text, id text, created_at timestamp with time zone)
    LANGUAGE plpgsql
    AS $_$
BEGIN
    RETURN QUERY EXECUTE
        'SELECT DISTINCT ON(key COLLATE "C") * from (
            SELECT
                CASE
                    WHEN position($2 IN substring(key from length($1) + 1)) > 0 THEN
                        substring(key from 1 for length($1) + position($2 IN substring(key from length($1) + 1)))
                    ELSE
                        key
                END AS key, id, created_at
            FROM
                storage.s3_multipart_uploads
            WHERE
                bucket_id = $5 AND
                key ILIKE $1 || ''%'' AND
                CASE
                    WHEN $4 != '''' AND $6 = '''' THEN
                        CASE
                            WHEN position($2 IN substring(key from length($1) + 1)) > 0 THEN
                                substring(key from 1 for length($1) + position($2 IN substring(key from length($1) + 1))) COLLATE "C" > $4
                            ELSE
                                key COLLATE "C" > $4
                            END
                    ELSE
                        true
                END AND
                CASE
                    WHEN $6 != '''' THEN
                        id COLLATE "C" > $6
                    ELSE
                        true
                    END
            ORDER BY
                key COLLATE "C" ASC, created_at ASC) as e order by key COLLATE "C" LIMIT $3'
        USING prefix_param, delimiter_param, max_keys, next_key_token, bucket_id, next_upload_token;
END;
$_$;


ALTER FUNCTION storage.list_multipart_uploads_with_delimiter(bucket_id text, prefix_param text, delimiter_param text, max_keys integer, next_key_token text, next_upload_token text) OWNER TO supabase_storage_admin;

--
-- Name: list_objects_with_delimiter(text, text, text, integer, text, text, text); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.list_objects_with_delimiter(_bucket_id text, prefix_param text, delimiter_param text, max_keys integer DEFAULT 100, start_after text DEFAULT ''::text, next_token text DEFAULT ''::text, sort_order text DEFAULT 'asc'::text) RETURNS TABLE(name text, id uuid, metadata jsonb, updated_at timestamp with time zone, created_at timestamp with time zone, last_accessed_at timestamp with time zone)
    LANGUAGE plpgsql STABLE
    AS $_$
DECLARE
    v_peek_name TEXT;
    v_current RECORD;
    v_common_prefix TEXT;

    -- Configuration
    v_is_asc BOOLEAN;
    v_prefix TEXT;
    v_start TEXT;
    v_upper_bound TEXT;
    v_file_batch_size INT;

    -- Seek state
    v_next_seek TEXT;
    v_count INT := 0;

    -- Dynamic SQL for batch query only
    v_batch_query TEXT;

BEGIN
    -- ========================================================================
    -- INITIALIZATION
    -- ========================================================================
    v_is_asc := lower(coalesce(sort_order, 'asc')) = 'asc';
    v_prefix := coalesce(prefix_param, '');
    v_start := CASE WHEN coalesce(next_token, '') <> '' THEN next_token ELSE coalesce(start_after, '') END;
    v_file_batch_size := LEAST(GREATEST(max_keys * 2, 100), 1000);

    -- Calculate upper bound for prefix filtering (bytewise, using COLLATE "C")
    IF v_prefix = '' THEN
        v_upper_bound := NULL;
    ELSIF right(v_prefix, 1) = delimiter_param THEN
        v_upper_bound := left(v_prefix, -1) || chr(ascii(delimiter_param) + 1);
    ELSE
        v_upper_bound := left(v_prefix, -1) || chr(ascii(right(v_prefix, 1)) + 1);
    END IF;

    -- Build batch query (dynamic SQL - called infrequently, amortized over many rows)
    IF v_is_asc THEN
        IF v_upper_bound IS NOT NULL THEN
            v_batch_query := 'SELECT o.name, o.id, o.updated_at, o.created_at, o.last_accessed_at, o.metadata ' ||
                'FROM storage.objects o WHERE o.bucket_id = $1 AND o.name COLLATE "C" >= $2 ' ||
                'AND o.name COLLATE "C" < $3 ORDER BY o.name COLLATE "C" ASC LIMIT $4';
        ELSE
            v_batch_query := 'SELECT o.name, o.id, o.updated_at, o.created_at, o.last_accessed_at, o.metadata ' ||
                'FROM storage.objects o WHERE o.bucket_id = $1 AND o.name COLLATE "C" >= $2 ' ||
                'ORDER BY o.name COLLATE "C" ASC LIMIT $4';
        END IF;
    ELSE
        IF v_upper_bound IS NOT NULL THEN
            v_batch_query := 'SELECT o.name, o.id, o.updated_at, o.created_at, o.last_accessed_at, o.metadata ' ||
                'FROM storage.objects o WHERE o.bucket_id = $1 AND o.name COLLATE "C" < $2 ' ||
                'AND o.name COLLATE "C" >= $3 ORDER BY o.name COLLATE "C" DESC LIMIT $4';
        ELSE
            v_batch_query := 'SELECT o.name, o.id, o.updated_at, o.created_at, o.last_accessed_at, o.metadata ' ||
                'FROM storage.objects o WHERE o.bucket_id = $1 AND o.name COLLATE "C" < $2 ' ||
                'ORDER BY o.name COLLATE "C" DESC LIMIT $4';
        END IF;
    END IF;

    -- ========================================================================
    -- SEEK INITIALIZATION: Determine starting position
    -- ========================================================================
    IF v_start = '' THEN
        IF v_is_asc THEN
            v_next_seek := v_prefix;
        ELSE
            -- DESC without cursor: find the last item in range
            IF v_upper_bound IS NOT NULL THEN
                SELECT o.name INTO v_next_seek FROM storage.objects o
                WHERE o.bucket_id = _bucket_id AND o.name COLLATE "C" >= v_prefix AND o.name COLLATE "C" < v_upper_bound
                ORDER BY o.name COLLATE "C" DESC LIMIT 1;
            ELSIF v_prefix <> '' THEN
                SELECT o.name INTO v_next_seek FROM storage.objects o
                WHERE o.bucket_id = _bucket_id AND o.name COLLATE "C" >= v_prefix
                ORDER BY o.name COLLATE "C" DESC LIMIT 1;
            ELSE
                SELECT o.name INTO v_next_seek FROM storage.objects o
                WHERE o.bucket_id = _bucket_id
                ORDER BY o.name COLLATE "C" DESC LIMIT 1;
            END IF;

            IF v_next_seek IS NOT NULL THEN
                v_next_seek := v_next_seek || delimiter_param;
            ELSE
                RETURN;
            END IF;
        END IF;
    ELSE
        -- Cursor provided: determine if it refers to a folder or leaf
        IF EXISTS (
            SELECT 1 FROM storage.objects o
            WHERE o.bucket_id = _bucket_id
              AND o.name COLLATE "C" LIKE v_start || delimiter_param || '%'
            LIMIT 1
        ) THEN
            -- Cursor refers to a folder
            IF v_is_asc THEN
                v_next_seek := v_start || chr(ascii(delimiter_param) + 1);
            ELSE
                v_next_seek := v_start || delimiter_param;
            END IF;
        ELSE
            -- Cursor refers to a leaf object
            IF v_is_asc THEN
                v_next_seek := v_start || delimiter_param;
            ELSE
                v_next_seek := v_start;
            END IF;
        END IF;
    END IF;

    -- ========================================================================
    -- MAIN LOOP: Hybrid peek-then-batch algorithm
    -- Uses STATIC SQL for peek (hot path) and DYNAMIC SQL for batch
    -- ========================================================================
    LOOP
        EXIT WHEN v_count >= max_keys;

        -- STEP 1: PEEK using STATIC SQL (plan cached, very fast)
        IF v_is_asc THEN
            IF v_upper_bound IS NOT NULL THEN
                SELECT o.name INTO v_peek_name FROM storage.objects o
                WHERE o.bucket_id = _bucket_id AND o.name COLLATE "C" >= v_next_seek AND o.name COLLATE "C" < v_upper_bound
                ORDER BY o.name COLLATE "C" ASC LIMIT 1;
            ELSE
                SELECT o.name INTO v_peek_name FROM storage.objects o
                WHERE o.bucket_id = _bucket_id AND o.name COLLATE "C" >= v_next_seek
                ORDER BY o.name COLLATE "C" ASC LIMIT 1;
            END IF;
        ELSE
            IF v_upper_bound IS NOT NULL THEN
                SELECT o.name INTO v_peek_name FROM storage.objects o
                WHERE o.bucket_id = _bucket_id AND o.name COLLATE "C" < v_next_seek AND o.name COLLATE "C" >= v_prefix
                ORDER BY o.name COLLATE "C" DESC LIMIT 1;
            ELSIF v_prefix <> '' THEN
                SELECT o.name INTO v_peek_name FROM storage.objects o
                WHERE o.bucket_id = _bucket_id AND o.name COLLATE "C" < v_next_seek AND o.name COLLATE "C" >= v_prefix
                ORDER BY o.name COLLATE "C" DESC LIMIT 1;
            ELSE
                SELECT o.name INTO v_peek_name FROM storage.objects o
                WHERE o.bucket_id = _bucket_id AND o.name COLLATE "C" < v_next_seek
                ORDER BY o.name COLLATE "C" DESC LIMIT 1;
            END IF;
        END IF;

        EXIT WHEN v_peek_name IS NULL;

        -- STEP 2: Check if this is a FOLDER or FILE
        v_common_prefix := storage.get_common_prefix(v_peek_name, v_prefix, delimiter_param);

        IF v_common_prefix IS NOT NULL THEN
            -- FOLDER: Emit and skip to next folder (no heap access needed)
            name := rtrim(v_common_prefix, delimiter_param);
            id := NULL;
            updated_at := NULL;
            created_at := NULL;
            last_accessed_at := NULL;
            metadata := NULL;
            RETURN NEXT;
            v_count := v_count + 1;

            -- Advance seek past the folder range
            IF v_is_asc THEN
                v_next_seek := left(v_common_prefix, -1) || chr(ascii(delimiter_param) + 1);
            ELSE
                v_next_seek := v_common_prefix;
            END IF;
        ELSE
            -- FILE: Batch fetch using DYNAMIC SQL (overhead amortized over many rows)
            -- For ASC: upper_bound is the exclusive upper limit (< condition)
            -- For DESC: prefix is the inclusive lower limit (>= condition)
            FOR v_current IN EXECUTE v_batch_query USING _bucket_id, v_next_seek,
                CASE WHEN v_is_asc THEN COALESCE(v_upper_bound, v_prefix) ELSE v_prefix END, v_file_batch_size
            LOOP
                v_common_prefix := storage.get_common_prefix(v_current.name, v_prefix, delimiter_param);

                IF v_common_prefix IS NOT NULL THEN
                    -- Hit a folder: exit batch, let peek handle it
                    v_next_seek := v_current.name;
                    EXIT;
                END IF;

                -- Emit file
                name := v_current.name;
                id := v_current.id;
                updated_at := v_current.updated_at;
                created_at := v_current.created_at;
                last_accessed_at := v_current.last_accessed_at;
                metadata := v_current.metadata;
                RETURN NEXT;
                v_count := v_count + 1;

                -- Advance seek past this file
                IF v_is_asc THEN
                    v_next_seek := v_current.name || delimiter_param;
                ELSE
                    v_next_seek := v_current.name;
                END IF;

                EXIT WHEN v_count >= max_keys;
            END LOOP;
        END IF;
    END LOOP;
END;
$_$;


ALTER FUNCTION storage.list_objects_with_delimiter(_bucket_id text, prefix_param text, delimiter_param text, max_keys integer, start_after text, next_token text, sort_order text) OWNER TO supabase_storage_admin;

--
-- Name: operation(); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.operation() RETURNS text
    LANGUAGE plpgsql STABLE
    AS $$
BEGIN
    RETURN current_setting('storage.operation', true);
END;
$$;


ALTER FUNCTION storage.operation() OWNER TO supabase_storage_admin;

--
-- Name: protect_delete(); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.protect_delete() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
    -- Check if storage.allow_delete_query is set to 'true'
    IF COALESCE(current_setting('storage.allow_delete_query', true), 'false') != 'true' THEN
        RAISE EXCEPTION 'Direct deletion from storage tables is not allowed. Use the Storage API instead.'
            USING HINT = 'This prevents accidental data loss from orphaned objects.',
                  ERRCODE = '42501';
    END IF;
    RETURN NULL;
END;
$$;


ALTER FUNCTION storage.protect_delete() OWNER TO supabase_storage_admin;

--
-- Name: search(text, text, integer, integer, integer, text, text, text); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.search(prefix text, bucketname text, limits integer DEFAULT 100, levels integer DEFAULT 1, offsets integer DEFAULT 0, search text DEFAULT ''::text, sortcolumn text DEFAULT 'name'::text, sortorder text DEFAULT 'asc'::text) RETURNS TABLE(name text, id uuid, updated_at timestamp with time zone, created_at timestamp with time zone, last_accessed_at timestamp with time zone, metadata jsonb)
    LANGUAGE plpgsql STABLE
    AS $_$
DECLARE
    v_peek_name TEXT;
    v_current RECORD;
    v_common_prefix TEXT;
    v_delimiter CONSTANT TEXT := '/';

    -- Configuration
    v_limit INT;
    v_prefix TEXT;
    v_prefix_lower TEXT;
    v_is_asc BOOLEAN;
    v_order_by TEXT;
    v_sort_order TEXT;
    v_upper_bound TEXT;
    v_file_batch_size INT;

    -- Dynamic SQL for batch query only
    v_batch_query TEXT;

    -- Seek state
    v_next_seek TEXT;
    v_count INT := 0;
    v_skipped INT := 0;
BEGIN
    -- ========================================================================
    -- INITIALIZATION
    -- ========================================================================
    v_limit := LEAST(coalesce(limits, 100), 1500);
    v_prefix := coalesce(prefix, '') || coalesce(search, '');
    v_prefix_lower := lower(v_prefix);
    v_is_asc := lower(coalesce(sortorder, 'asc')) = 'asc';
    v_file_batch_size := LEAST(GREATEST(v_limit * 2, 100), 1000);

    -- Validate sort column
    CASE lower(coalesce(sortcolumn, 'name'))
        WHEN 'name' THEN v_order_by := 'name';
        WHEN 'updated_at' THEN v_order_by := 'updated_at';
        WHEN 'created_at' THEN v_order_by := 'created_at';
        WHEN 'last_accessed_at' THEN v_order_by := 'last_accessed_at';
        ELSE v_order_by := 'name';
    END CASE;

    v_sort_order := CASE WHEN v_is_asc THEN 'asc' ELSE 'desc' END;

    -- ========================================================================
    -- NON-NAME SORTING: Use path_tokens approach (unchanged)
    -- ========================================================================
    IF v_order_by != 'name' THEN
        RETURN QUERY EXECUTE format(
            $sql$
            WITH folders AS (
                SELECT path_tokens[$1] AS folder
                FROM storage.objects
                WHERE objects.name ILIKE $2 || '%%'
                  AND bucket_id = $3
                  AND array_length(objects.path_tokens, 1) <> $1
                GROUP BY folder
                ORDER BY folder %s
            )
            (SELECT folder AS "name",
                   NULL::uuid AS id,
                   NULL::timestamptz AS updated_at,
                   NULL::timestamptz AS created_at,
                   NULL::timestamptz AS last_accessed_at,
                   NULL::jsonb AS metadata FROM folders)
            UNION ALL
            (SELECT path_tokens[$1] AS "name",
                   id, updated_at, created_at, last_accessed_at, metadata
             FROM storage.objects
             WHERE objects.name ILIKE $2 || '%%'
               AND bucket_id = $3
               AND array_length(objects.path_tokens, 1) = $1
             ORDER BY %I %s)
            LIMIT $4 OFFSET $5
            $sql$, v_sort_order, v_order_by, v_sort_order
        ) USING levels, v_prefix, bucketname, v_limit, offsets;
        RETURN;
    END IF;

    -- ========================================================================
    -- NAME SORTING: Hybrid skip-scan with batch optimization
    -- ========================================================================

    -- Calculate upper bound for prefix filtering
    IF v_prefix_lower = '' THEN
        v_upper_bound := NULL;
    ELSIF right(v_prefix_lower, 1) = v_delimiter THEN
        v_upper_bound := left(v_prefix_lower, -1) || chr(ascii(v_delimiter) + 1);
    ELSE
        v_upper_bound := left(v_prefix_lower, -1) || chr(ascii(right(v_prefix_lower, 1)) + 1);
    END IF;

    -- Build batch query (dynamic SQL - called infrequently, amortized over many rows)
    IF v_is_asc THEN
        IF v_upper_bound IS NOT NULL THEN
            v_batch_query := 'SELECT o.name, o.id, o.updated_at, o.created_at, o.last_accessed_at, o.metadata ' ||
                'FROM storage.objects o WHERE o.bucket_id = $1 AND lower(o.name) COLLATE "C" >= $2 ' ||
                'AND lower(o.name) COLLATE "C" < $3 ORDER BY lower(o.name) COLLATE "C" ASC LIMIT $4';
        ELSE
            v_batch_query := 'SELECT o.name, o.id, o.updated_at, o.created_at, o.last_accessed_at, o.metadata ' ||
                'FROM storage.objects o WHERE o.bucket_id = $1 AND lower(o.name) COLLATE "C" >= $2 ' ||
                'ORDER BY lower(o.name) COLLATE "C" ASC LIMIT $4';
        END IF;
    ELSE
        IF v_upper_bound IS NOT NULL THEN
            v_batch_query := 'SELECT o.name, o.id, o.updated_at, o.created_at, o.last_accessed_at, o.metadata ' ||
                'FROM storage.objects o WHERE o.bucket_id = $1 AND lower(o.name) COLLATE "C" < $2 ' ||
                'AND lower(o.name) COLLATE "C" >= $3 ORDER BY lower(o.name) COLLATE "C" DESC LIMIT $4';
        ELSE
            v_batch_query := 'SELECT o.name, o.id, o.updated_at, o.created_at, o.last_accessed_at, o.metadata ' ||
                'FROM storage.objects o WHERE o.bucket_id = $1 AND lower(o.name) COLLATE "C" < $2 ' ||
                'ORDER BY lower(o.name) COLLATE "C" DESC LIMIT $4';
        END IF;
    END IF;

    -- Initialize seek position
    IF v_is_asc THEN
        v_next_seek := v_prefix_lower;
    ELSE
        -- DESC: find the last item in range first (static SQL)
        IF v_upper_bound IS NOT NULL THEN
            SELECT o.name INTO v_peek_name FROM storage.objects o
            WHERE o.bucket_id = bucketname AND lower(o.name) COLLATE "C" >= v_prefix_lower AND lower(o.name) COLLATE "C" < v_upper_bound
            ORDER BY lower(o.name) COLLATE "C" DESC LIMIT 1;
        ELSIF v_prefix_lower <> '' THEN
            SELECT o.name INTO v_peek_name FROM storage.objects o
            WHERE o.bucket_id = bucketname AND lower(o.name) COLLATE "C" >= v_prefix_lower
            ORDER BY lower(o.name) COLLATE "C" DESC LIMIT 1;
        ELSE
            SELECT o.name INTO v_peek_name FROM storage.objects o
            WHERE o.bucket_id = bucketname
            ORDER BY lower(o.name) COLLATE "C" DESC LIMIT 1;
        END IF;

        IF v_peek_name IS NOT NULL THEN
            v_next_seek := lower(v_peek_name) || v_delimiter;
        ELSE
            RETURN;
        END IF;
    END IF;

    -- ========================================================================
    -- MAIN LOOP: Hybrid peek-then-batch algorithm
    -- Uses STATIC SQL for peek (hot path) and DYNAMIC SQL for batch
    -- ========================================================================
    LOOP
        EXIT WHEN v_count >= v_limit;

        -- STEP 1: PEEK using STATIC SQL (plan cached, very fast)
        IF v_is_asc THEN
            IF v_upper_bound IS NOT NULL THEN
                SELECT o.name INTO v_peek_name FROM storage.objects o
                WHERE o.bucket_id = bucketname AND lower(o.name) COLLATE "C" >= v_next_seek AND lower(o.name) COLLATE "C" < v_upper_bound
                ORDER BY lower(o.name) COLLATE "C" ASC LIMIT 1;
            ELSE
                SELECT o.name INTO v_peek_name FROM storage.objects o
                WHERE o.bucket_id = bucketname AND lower(o.name) COLLATE "C" >= v_next_seek
                ORDER BY lower(o.name) COLLATE "C" ASC LIMIT 1;
            END IF;
        ELSE
            IF v_upper_bound IS NOT NULL THEN
                SELECT o.name INTO v_peek_name FROM storage.objects o
                WHERE o.bucket_id = bucketname AND lower(o.name) COLLATE "C" < v_next_seek AND lower(o.name) COLLATE "C" >= v_prefix_lower
                ORDER BY lower(o.name) COLLATE "C" DESC LIMIT 1;
            ELSIF v_prefix_lower <> '' THEN
                SELECT o.name INTO v_peek_name FROM storage.objects o
                WHERE o.bucket_id = bucketname AND lower(o.name) COLLATE "C" < v_next_seek AND lower(o.name) COLLATE "C" >= v_prefix_lower
                ORDER BY lower(o.name) COLLATE "C" DESC LIMIT 1;
            ELSE
                SELECT o.name INTO v_peek_name FROM storage.objects o
                WHERE o.bucket_id = bucketname AND lower(o.name) COLLATE "C" < v_next_seek
                ORDER BY lower(o.name) COLLATE "C" DESC LIMIT 1;
            END IF;
        END IF;

        EXIT WHEN v_peek_name IS NULL;

        -- STEP 2: Check if this is a FOLDER or FILE
        v_common_prefix := storage.get_common_prefix(lower(v_peek_name), v_prefix_lower, v_delimiter);

        IF v_common_prefix IS NOT NULL THEN
            -- FOLDER: Handle offset, emit if needed, skip to next folder
            IF v_skipped < offsets THEN
                v_skipped := v_skipped + 1;
            ELSE
                name := split_part(rtrim(storage.get_common_prefix(v_peek_name, v_prefix, v_delimiter), v_delimiter), v_delimiter, levels);
                id := NULL;
                updated_at := NULL;
                created_at := NULL;
                last_accessed_at := NULL;
                metadata := NULL;
                RETURN NEXT;
                v_count := v_count + 1;
            END IF;

            -- Advance seek past the folder range
            IF v_is_asc THEN
                v_next_seek := lower(left(v_common_prefix, -1)) || chr(ascii(v_delimiter) + 1);
            ELSE
                v_next_seek := lower(v_common_prefix);
            END IF;
        ELSE
            -- FILE: Batch fetch using DYNAMIC SQL (overhead amortized over many rows)
            -- For ASC: upper_bound is the exclusive upper limit (< condition)
            -- For DESC: prefix_lower is the inclusive lower limit (>= condition)
            FOR v_current IN EXECUTE v_batch_query
                USING bucketname, v_next_seek,
                    CASE WHEN v_is_asc THEN COALESCE(v_upper_bound, v_prefix_lower) ELSE v_prefix_lower END, v_file_batch_size
            LOOP
                v_common_prefix := storage.get_common_prefix(lower(v_current.name), v_prefix_lower, v_delimiter);

                IF v_common_prefix IS NOT NULL THEN
                    -- Hit a folder: exit batch, let peek handle it
                    v_next_seek := lower(v_current.name);
                    EXIT;
                END IF;

                -- Handle offset skipping
                IF v_skipped < offsets THEN
                    v_skipped := v_skipped + 1;
                ELSE
                    -- Emit file
                    name := split_part(v_current.name, v_delimiter, levels);
                    id := v_current.id;
                    updated_at := v_current.updated_at;
                    created_at := v_current.created_at;
                    last_accessed_at := v_current.last_accessed_at;
                    metadata := v_current.metadata;
                    RETURN NEXT;
                    v_count := v_count + 1;
                END IF;

                -- Advance seek past this file
                IF v_is_asc THEN
                    v_next_seek := lower(v_current.name) || v_delimiter;
                ELSE
                    v_next_seek := lower(v_current.name);
                END IF;

                EXIT WHEN v_count >= v_limit;
            END LOOP;
        END IF;
    END LOOP;
END;
$_$;


ALTER FUNCTION storage.search(prefix text, bucketname text, limits integer, levels integer, offsets integer, search text, sortcolumn text, sortorder text) OWNER TO supabase_storage_admin;

--
-- Name: search_by_timestamp(text, text, integer, integer, text, text, text, text); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.search_by_timestamp(p_prefix text, p_bucket_id text, p_limit integer, p_level integer, p_start_after text, p_sort_order text, p_sort_column text, p_sort_column_after text) RETURNS TABLE(key text, name text, id uuid, updated_at timestamp with time zone, created_at timestamp with time zone, last_accessed_at timestamp with time zone, metadata jsonb)
    LANGUAGE plpgsql STABLE
    AS $_$
DECLARE
    v_cursor_op text;
    v_query text;
    v_prefix text;
BEGIN
    v_prefix := coalesce(p_prefix, '');

    IF p_sort_order = 'asc' THEN
        v_cursor_op := '>';
    ELSE
        v_cursor_op := '<';
    END IF;

    v_query := format($sql$
        WITH raw_objects AS (
            SELECT
                o.name AS obj_name,
                o.id AS obj_id,
                o.updated_at AS obj_updated_at,
                o.created_at AS obj_created_at,
                o.last_accessed_at AS obj_last_accessed_at,
                o.metadata AS obj_metadata,
                storage.get_common_prefix(o.name, $1, '/') AS common_prefix
            FROM storage.objects o
            WHERE o.bucket_id = $2
              AND o.name COLLATE "C" LIKE $1 || '%%'
        ),
        -- Aggregate common prefixes (folders)
        -- Both created_at and updated_at use MIN(obj_created_at) to match the old prefixes table behavior
        aggregated_prefixes AS (
            SELECT
                rtrim(common_prefix, '/') AS name,
                NULL::uuid AS id,
                MIN(obj_created_at) AS updated_at,
                MIN(obj_created_at) AS created_at,
                NULL::timestamptz AS last_accessed_at,
                NULL::jsonb AS metadata,
                TRUE AS is_prefix
            FROM raw_objects
            WHERE common_prefix IS NOT NULL
            GROUP BY common_prefix
        ),
        leaf_objects AS (
            SELECT
                obj_name AS name,
                obj_id AS id,
                obj_updated_at AS updated_at,
                obj_created_at AS created_at,
                obj_last_accessed_at AS last_accessed_at,
                obj_metadata AS metadata,
                FALSE AS is_prefix
            FROM raw_objects
            WHERE common_prefix IS NULL
        ),
        combined AS (
            SELECT * FROM aggregated_prefixes
            UNION ALL
            SELECT * FROM leaf_objects
        ),
        filtered AS (
            SELECT *
            FROM combined
            WHERE (
                $5 = ''
                OR ROW(
                    date_trunc('milliseconds', %I),
                    name COLLATE "C"
                ) %s ROW(
                    COALESCE(NULLIF($6, '')::timestamptz, 'epoch'::timestamptz),
                    $5
                )
            )
        )
        SELECT
            split_part(name, '/', $3) AS key,
            name,
            id,
            updated_at,
            created_at,
            last_accessed_at,
            metadata
        FROM filtered
        ORDER BY
            COALESCE(date_trunc('milliseconds', %I), 'epoch'::timestamptz) %s,
            name COLLATE "C" %s
        LIMIT $4
    $sql$,
        p_sort_column,
        v_cursor_op,
        p_sort_column,
        p_sort_order,
        p_sort_order
    );

    RETURN QUERY EXECUTE v_query
    USING v_prefix, p_bucket_id, p_level, p_limit, p_start_after, p_sort_column_after;
END;
$_$;


ALTER FUNCTION storage.search_by_timestamp(p_prefix text, p_bucket_id text, p_limit integer, p_level integer, p_start_after text, p_sort_order text, p_sort_column text, p_sort_column_after text) OWNER TO supabase_storage_admin;

--
-- Name: search_v2(text, text, integer, integer, text, text, text, text); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.search_v2(prefix text, bucket_name text, limits integer DEFAULT 100, levels integer DEFAULT 1, start_after text DEFAULT ''::text, sort_order text DEFAULT 'asc'::text, sort_column text DEFAULT 'name'::text, sort_column_after text DEFAULT ''::text) RETURNS TABLE(key text, name text, id uuid, updated_at timestamp with time zone, created_at timestamp with time zone, last_accessed_at timestamp with time zone, metadata jsonb)
    LANGUAGE plpgsql STABLE
    AS $$
DECLARE
    v_sort_col text;
    v_sort_ord text;
    v_limit int;
BEGIN
    -- Cap limit to maximum of 1500 records
    v_limit := LEAST(coalesce(limits, 100), 1500);

    -- Validate and normalize sort_order
    v_sort_ord := lower(coalesce(sort_order, 'asc'));
    IF v_sort_ord NOT IN ('asc', 'desc') THEN
        v_sort_ord := 'asc';
    END IF;

    -- Validate and normalize sort_column
    v_sort_col := lower(coalesce(sort_column, 'name'));
    IF v_sort_col NOT IN ('name', 'updated_at', 'created_at') THEN
        v_sort_col := 'name';
    END IF;

    -- Route to appropriate implementation
    IF v_sort_col = 'name' THEN
        -- Use list_objects_with_delimiter for name sorting (most efficient: O(k * log n))
        RETURN QUERY
        SELECT
            split_part(l.name, '/', levels) AS key,
            l.name AS name,
            l.id,
            l.updated_at,
            l.created_at,
            l.last_accessed_at,
            l.metadata
        FROM storage.list_objects_with_delimiter(
            bucket_name,
            coalesce(prefix, ''),
            '/',
            v_limit,
            start_after,
            '',
            v_sort_ord
        ) l;
    ELSE
        -- Use aggregation approach for timestamp sorting
        -- Not efficient for large datasets but supports correct pagination
        RETURN QUERY SELECT * FROM storage.search_by_timestamp(
            prefix, bucket_name, v_limit, levels, start_after,
            v_sort_ord, v_sort_col, sort_column_after
        );
    END IF;
END;
$$;


ALTER FUNCTION storage.search_v2(prefix text, bucket_name text, limits integer, levels integer, start_after text, sort_order text, sort_column text, sort_column_after text) OWNER TO supabase_storage_admin;

--
-- Name: update_updated_at_column(); Type: FUNCTION; Schema: storage; Owner: supabase_storage_admin
--

CREATE FUNCTION storage.update_updated_at_column() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
    NEW.updated_at = now();
    RETURN NEW; 
END;
$$;


ALTER FUNCTION storage.update_updated_at_column() OWNER TO supabase_storage_admin;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: audit_log_entries; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.audit_log_entries (
    instance_id uuid,
    id uuid NOT NULL,
    payload json,
    created_at timestamp with time zone,
    ip_address character varying(64) DEFAULT ''::character varying NOT NULL
);


ALTER TABLE auth.audit_log_entries OWNER TO supabase_auth_admin;

--
-- Name: TABLE audit_log_entries; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.audit_log_entries IS 'Auth: Audit trail for user actions.';


--
-- Name: custom_oauth_providers; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.custom_oauth_providers (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    provider_type text NOT NULL,
    identifier text NOT NULL,
    name text NOT NULL,
    client_id text NOT NULL,
    client_secret text NOT NULL,
    acceptable_client_ids text[] DEFAULT '{}'::text[] NOT NULL,
    scopes text[] DEFAULT '{}'::text[] NOT NULL,
    pkce_enabled boolean DEFAULT true NOT NULL,
    attribute_mapping jsonb DEFAULT '{}'::jsonb NOT NULL,
    authorization_params jsonb DEFAULT '{}'::jsonb NOT NULL,
    enabled boolean DEFAULT true NOT NULL,
    email_optional boolean DEFAULT false NOT NULL,
    issuer text,
    discovery_url text,
    skip_nonce_check boolean DEFAULT false NOT NULL,
    cached_discovery jsonb,
    discovery_cached_at timestamp with time zone,
    authorization_url text,
    token_url text,
    userinfo_url text,
    jwks_uri text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT custom_oauth_providers_authorization_url_https CHECK (((authorization_url IS NULL) OR (authorization_url ~~ 'https://%'::text))),
    CONSTRAINT custom_oauth_providers_authorization_url_length CHECK (((authorization_url IS NULL) OR (char_length(authorization_url) <= 2048))),
    CONSTRAINT custom_oauth_providers_client_id_length CHECK (((char_length(client_id) >= 1) AND (char_length(client_id) <= 512))),
    CONSTRAINT custom_oauth_providers_discovery_url_length CHECK (((discovery_url IS NULL) OR (char_length(discovery_url) <= 2048))),
    CONSTRAINT custom_oauth_providers_identifier_format CHECK ((identifier ~ '^[a-z0-9][a-z0-9:-]{0,48}[a-z0-9]$'::text)),
    CONSTRAINT custom_oauth_providers_issuer_length CHECK (((issuer IS NULL) OR ((char_length(issuer) >= 1) AND (char_length(issuer) <= 2048)))),
    CONSTRAINT custom_oauth_providers_jwks_uri_https CHECK (((jwks_uri IS NULL) OR (jwks_uri ~~ 'https://%'::text))),
    CONSTRAINT custom_oauth_providers_jwks_uri_length CHECK (((jwks_uri IS NULL) OR (char_length(jwks_uri) <= 2048))),
    CONSTRAINT custom_oauth_providers_name_length CHECK (((char_length(name) >= 1) AND (char_length(name) <= 100))),
    CONSTRAINT custom_oauth_providers_oauth2_requires_endpoints CHECK (((provider_type <> 'oauth2'::text) OR ((authorization_url IS NOT NULL) AND (token_url IS NOT NULL) AND (userinfo_url IS NOT NULL)))),
    CONSTRAINT custom_oauth_providers_oidc_discovery_url_https CHECK (((provider_type <> 'oidc'::text) OR (discovery_url IS NULL) OR (discovery_url ~~ 'https://%'::text))),
    CONSTRAINT custom_oauth_providers_oidc_issuer_https CHECK (((provider_type <> 'oidc'::text) OR (issuer IS NULL) OR (issuer ~~ 'https://%'::text))),
    CONSTRAINT custom_oauth_providers_oidc_requires_issuer CHECK (((provider_type <> 'oidc'::text) OR (issuer IS NOT NULL))),
    CONSTRAINT custom_oauth_providers_provider_type_check CHECK ((provider_type = ANY (ARRAY['oauth2'::text, 'oidc'::text]))),
    CONSTRAINT custom_oauth_providers_token_url_https CHECK (((token_url IS NULL) OR (token_url ~~ 'https://%'::text))),
    CONSTRAINT custom_oauth_providers_token_url_length CHECK (((token_url IS NULL) OR (char_length(token_url) <= 2048))),
    CONSTRAINT custom_oauth_providers_userinfo_url_https CHECK (((userinfo_url IS NULL) OR (userinfo_url ~~ 'https://%'::text))),
    CONSTRAINT custom_oauth_providers_userinfo_url_length CHECK (((userinfo_url IS NULL) OR (char_length(userinfo_url) <= 2048)))
);


ALTER TABLE auth.custom_oauth_providers OWNER TO supabase_auth_admin;

--
-- Name: flow_state; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.flow_state (
    id uuid NOT NULL,
    user_id uuid,
    auth_code text,
    code_challenge_method auth.code_challenge_method,
    code_challenge text,
    provider_type text NOT NULL,
    provider_access_token text,
    provider_refresh_token text,
    created_at timestamp with time zone,
    updated_at timestamp with time zone,
    authentication_method text NOT NULL,
    auth_code_issued_at timestamp with time zone,
    invite_token text,
    referrer text,
    oauth_client_state_id uuid,
    linking_target_id uuid,
    email_optional boolean DEFAULT false NOT NULL
);


ALTER TABLE auth.flow_state OWNER TO supabase_auth_admin;

--
-- Name: TABLE flow_state; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.flow_state IS 'Stores metadata for all OAuth/SSO login flows';


--
-- Name: identities; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.identities (
    provider_id text NOT NULL,
    user_id uuid NOT NULL,
    identity_data jsonb NOT NULL,
    provider text NOT NULL,
    last_sign_in_at timestamp with time zone,
    created_at timestamp with time zone,
    updated_at timestamp with time zone,
    email text GENERATED ALWAYS AS (lower((identity_data ->> 'email'::text))) STORED,
    id uuid DEFAULT gen_random_uuid() NOT NULL
);


ALTER TABLE auth.identities OWNER TO supabase_auth_admin;

--
-- Name: TABLE identities; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.identities IS 'Auth: Stores identities associated to a user.';


--
-- Name: COLUMN identities.email; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON COLUMN auth.identities.email IS 'Auth: Email is a generated column that references the optional email property in the identity_data';


--
-- Name: instances; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.instances (
    id uuid NOT NULL,
    uuid uuid,
    raw_base_config text,
    created_at timestamp with time zone,
    updated_at timestamp with time zone
);


ALTER TABLE auth.instances OWNER TO supabase_auth_admin;

--
-- Name: TABLE instances; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.instances IS 'Auth: Manages users across multiple sites.';


--
-- Name: mfa_amr_claims; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.mfa_amr_claims (
    session_id uuid NOT NULL,
    created_at timestamp with time zone NOT NULL,
    updated_at timestamp with time zone NOT NULL,
    authentication_method text NOT NULL,
    id uuid NOT NULL
);


ALTER TABLE auth.mfa_amr_claims OWNER TO supabase_auth_admin;

--
-- Name: TABLE mfa_amr_claims; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.mfa_amr_claims IS 'auth: stores authenticator method reference claims for multi factor authentication';


--
-- Name: mfa_challenges; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.mfa_challenges (
    id uuid NOT NULL,
    factor_id uuid NOT NULL,
    created_at timestamp with time zone NOT NULL,
    verified_at timestamp with time zone,
    ip_address inet NOT NULL,
    otp_code text,
    web_authn_session_data jsonb
);


ALTER TABLE auth.mfa_challenges OWNER TO supabase_auth_admin;

--
-- Name: TABLE mfa_challenges; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.mfa_challenges IS 'auth: stores metadata about challenge requests made';


--
-- Name: mfa_factors; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.mfa_factors (
    id uuid NOT NULL,
    user_id uuid NOT NULL,
    friendly_name text,
    factor_type auth.factor_type NOT NULL,
    status auth.factor_status NOT NULL,
    created_at timestamp with time zone NOT NULL,
    updated_at timestamp with time zone NOT NULL,
    secret text,
    phone text,
    last_challenged_at timestamp with time zone,
    web_authn_credential jsonb,
    web_authn_aaguid uuid,
    last_webauthn_challenge_data jsonb
);


ALTER TABLE auth.mfa_factors OWNER TO supabase_auth_admin;

--
-- Name: TABLE mfa_factors; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.mfa_factors IS 'auth: stores metadata about factors';


--
-- Name: COLUMN mfa_factors.last_webauthn_challenge_data; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON COLUMN auth.mfa_factors.last_webauthn_challenge_data IS 'Stores the latest WebAuthn challenge data including attestation/assertion for customer verification';


--
-- Name: oauth_authorizations; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.oauth_authorizations (
    id uuid NOT NULL,
    authorization_id text NOT NULL,
    client_id uuid NOT NULL,
    user_id uuid,
    redirect_uri text NOT NULL,
    scope text NOT NULL,
    state text,
    resource text,
    code_challenge text,
    code_challenge_method auth.code_challenge_method,
    response_type auth.oauth_response_type DEFAULT 'code'::auth.oauth_response_type NOT NULL,
    status auth.oauth_authorization_status DEFAULT 'pending'::auth.oauth_authorization_status NOT NULL,
    authorization_code text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    expires_at timestamp with time zone DEFAULT (now() + '00:03:00'::interval) NOT NULL,
    approved_at timestamp with time zone,
    nonce text,
    CONSTRAINT oauth_authorizations_authorization_code_length CHECK ((char_length(authorization_code) <= 255)),
    CONSTRAINT oauth_authorizations_code_challenge_length CHECK ((char_length(code_challenge) <= 128)),
    CONSTRAINT oauth_authorizations_expires_at_future CHECK ((expires_at > created_at)),
    CONSTRAINT oauth_authorizations_nonce_length CHECK ((char_length(nonce) <= 255)),
    CONSTRAINT oauth_authorizations_redirect_uri_length CHECK ((char_length(redirect_uri) <= 2048)),
    CONSTRAINT oauth_authorizations_resource_length CHECK ((char_length(resource) <= 2048)),
    CONSTRAINT oauth_authorizations_scope_length CHECK ((char_length(scope) <= 4096)),
    CONSTRAINT oauth_authorizations_state_length CHECK ((char_length(state) <= 4096))
);


ALTER TABLE auth.oauth_authorizations OWNER TO supabase_auth_admin;

--
-- Name: oauth_client_states; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.oauth_client_states (
    id uuid NOT NULL,
    provider_type text NOT NULL,
    code_verifier text,
    created_at timestamp with time zone NOT NULL
);


ALTER TABLE auth.oauth_client_states OWNER TO supabase_auth_admin;

--
-- Name: TABLE oauth_client_states; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.oauth_client_states IS 'Stores OAuth states for third-party provider authentication flows where Supabase acts as the OAuth client.';


--
-- Name: oauth_clients; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.oauth_clients (
    id uuid NOT NULL,
    client_secret_hash text,
    registration_type auth.oauth_registration_type NOT NULL,
    redirect_uris text NOT NULL,
    grant_types text NOT NULL,
    client_name text,
    client_uri text,
    logo_uri text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    deleted_at timestamp with time zone,
    client_type auth.oauth_client_type DEFAULT 'confidential'::auth.oauth_client_type NOT NULL,
    token_endpoint_auth_method text NOT NULL,
    CONSTRAINT oauth_clients_client_name_length CHECK ((char_length(client_name) <= 1024)),
    CONSTRAINT oauth_clients_client_uri_length CHECK ((char_length(client_uri) <= 2048)),
    CONSTRAINT oauth_clients_logo_uri_length CHECK ((char_length(logo_uri) <= 2048)),
    CONSTRAINT oauth_clients_token_endpoint_auth_method_check CHECK ((token_endpoint_auth_method = ANY (ARRAY['client_secret_basic'::text, 'client_secret_post'::text, 'none'::text])))
);


ALTER TABLE auth.oauth_clients OWNER TO supabase_auth_admin;

--
-- Name: oauth_consents; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.oauth_consents (
    id uuid NOT NULL,
    user_id uuid NOT NULL,
    client_id uuid NOT NULL,
    scopes text NOT NULL,
    granted_at timestamp with time zone DEFAULT now() NOT NULL,
    revoked_at timestamp with time zone,
    CONSTRAINT oauth_consents_revoked_after_granted CHECK (((revoked_at IS NULL) OR (revoked_at >= granted_at))),
    CONSTRAINT oauth_consents_scopes_length CHECK ((char_length(scopes) <= 2048)),
    CONSTRAINT oauth_consents_scopes_not_empty CHECK ((char_length(TRIM(BOTH FROM scopes)) > 0))
);


ALTER TABLE auth.oauth_consents OWNER TO supabase_auth_admin;

--
-- Name: one_time_tokens; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.one_time_tokens (
    id uuid NOT NULL,
    user_id uuid NOT NULL,
    token_type auth.one_time_token_type NOT NULL,
    token_hash text NOT NULL,
    relates_to text NOT NULL,
    created_at timestamp without time zone DEFAULT now() NOT NULL,
    updated_at timestamp without time zone DEFAULT now() NOT NULL,
    CONSTRAINT one_time_tokens_token_hash_check CHECK ((char_length(token_hash) > 0))
);


ALTER TABLE auth.one_time_tokens OWNER TO supabase_auth_admin;

--
-- Name: refresh_tokens; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.refresh_tokens (
    instance_id uuid,
    id bigint NOT NULL,
    token character varying(255),
    user_id character varying(255),
    revoked boolean,
    created_at timestamp with time zone,
    updated_at timestamp with time zone,
    parent character varying(255),
    session_id uuid
);


ALTER TABLE auth.refresh_tokens OWNER TO supabase_auth_admin;

--
-- Name: TABLE refresh_tokens; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.refresh_tokens IS 'Auth: Store of tokens used to refresh JWT tokens once they expire.';


--
-- Name: refresh_tokens_id_seq; Type: SEQUENCE; Schema: auth; Owner: supabase_auth_admin
--

CREATE SEQUENCE auth.refresh_tokens_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE auth.refresh_tokens_id_seq OWNER TO supabase_auth_admin;

--
-- Name: refresh_tokens_id_seq; Type: SEQUENCE OWNED BY; Schema: auth; Owner: supabase_auth_admin
--

ALTER SEQUENCE auth.refresh_tokens_id_seq OWNED BY auth.refresh_tokens.id;


--
-- Name: saml_providers; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.saml_providers (
    id uuid NOT NULL,
    sso_provider_id uuid NOT NULL,
    entity_id text NOT NULL,
    metadata_xml text NOT NULL,
    metadata_url text,
    attribute_mapping jsonb,
    created_at timestamp with time zone,
    updated_at timestamp with time zone,
    name_id_format text,
    CONSTRAINT "entity_id not empty" CHECK ((char_length(entity_id) > 0)),
    CONSTRAINT "metadata_url not empty" CHECK (((metadata_url = NULL::text) OR (char_length(metadata_url) > 0))),
    CONSTRAINT "metadata_xml not empty" CHECK ((char_length(metadata_xml) > 0))
);


ALTER TABLE auth.saml_providers OWNER TO supabase_auth_admin;

--
-- Name: TABLE saml_providers; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.saml_providers IS 'Auth: Manages SAML Identity Provider connections.';


--
-- Name: saml_relay_states; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.saml_relay_states (
    id uuid NOT NULL,
    sso_provider_id uuid NOT NULL,
    request_id text NOT NULL,
    for_email text,
    redirect_to text,
    created_at timestamp with time zone,
    updated_at timestamp with time zone,
    flow_state_id uuid,
    CONSTRAINT "request_id not empty" CHECK ((char_length(request_id) > 0))
);


ALTER TABLE auth.saml_relay_states OWNER TO supabase_auth_admin;

--
-- Name: TABLE saml_relay_states; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.saml_relay_states IS 'Auth: Contains SAML Relay State information for each Service Provider initiated login.';


--
-- Name: schema_migrations; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.schema_migrations (
    version character varying(255) NOT NULL
);


ALTER TABLE auth.schema_migrations OWNER TO supabase_auth_admin;

--
-- Name: TABLE schema_migrations; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.schema_migrations IS 'Auth: Manages updates to the auth system.';


--
-- Name: sessions; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.sessions (
    id uuid NOT NULL,
    user_id uuid NOT NULL,
    created_at timestamp with time zone,
    updated_at timestamp with time zone,
    factor_id uuid,
    aal auth.aal_level,
    not_after timestamp with time zone,
    refreshed_at timestamp without time zone,
    user_agent text,
    ip inet,
    tag text,
    oauth_client_id uuid,
    refresh_token_hmac_key text,
    refresh_token_counter bigint,
    scopes text,
    CONSTRAINT sessions_scopes_length CHECK ((char_length(scopes) <= 4096))
);


ALTER TABLE auth.sessions OWNER TO supabase_auth_admin;

--
-- Name: TABLE sessions; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.sessions IS 'Auth: Stores session data associated to a user.';


--
-- Name: COLUMN sessions.not_after; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON COLUMN auth.sessions.not_after IS 'Auth: Not after is a nullable column that contains a timestamp after which the session should be regarded as expired.';


--
-- Name: COLUMN sessions.refresh_token_hmac_key; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON COLUMN auth.sessions.refresh_token_hmac_key IS 'Holds a HMAC-SHA256 key used to sign refresh tokens for this session.';


--
-- Name: COLUMN sessions.refresh_token_counter; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON COLUMN auth.sessions.refresh_token_counter IS 'Holds the ID (counter) of the last issued refresh token.';


--
-- Name: sso_domains; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.sso_domains (
    id uuid NOT NULL,
    sso_provider_id uuid NOT NULL,
    domain text NOT NULL,
    created_at timestamp with time zone,
    updated_at timestamp with time zone,
    CONSTRAINT "domain not empty" CHECK ((char_length(domain) > 0))
);


ALTER TABLE auth.sso_domains OWNER TO supabase_auth_admin;

--
-- Name: TABLE sso_domains; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.sso_domains IS 'Auth: Manages SSO email address domain mapping to an SSO Identity Provider.';


--
-- Name: sso_providers; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.sso_providers (
    id uuid NOT NULL,
    resource_id text,
    created_at timestamp with time zone,
    updated_at timestamp with time zone,
    disabled boolean,
    CONSTRAINT "resource_id not empty" CHECK (((resource_id = NULL::text) OR (char_length(resource_id) > 0)))
);


ALTER TABLE auth.sso_providers OWNER TO supabase_auth_admin;

--
-- Name: TABLE sso_providers; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.sso_providers IS 'Auth: Manages SSO identity provider information; see saml_providers for SAML.';


--
-- Name: COLUMN sso_providers.resource_id; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON COLUMN auth.sso_providers.resource_id IS 'Auth: Uniquely identifies a SSO provider according to a user-chosen resource ID (case insensitive), useful in infrastructure as code.';


--
-- Name: users; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.users (
    instance_id uuid,
    id uuid NOT NULL,
    aud character varying(255),
    role character varying(255),
    email character varying(255),
    encrypted_password character varying(255),
    email_confirmed_at timestamp with time zone,
    invited_at timestamp with time zone,
    confirmation_token character varying(255),
    confirmation_sent_at timestamp with time zone,
    recovery_token character varying(255),
    recovery_sent_at timestamp with time zone,
    email_change_token_new character varying(255),
    email_change character varying(255),
    email_change_sent_at timestamp with time zone,
    last_sign_in_at timestamp with time zone,
    raw_app_meta_data jsonb,
    raw_user_meta_data jsonb,
    is_super_admin boolean,
    created_at timestamp with time zone,
    updated_at timestamp with time zone,
    phone text DEFAULT NULL::character varying,
    phone_confirmed_at timestamp with time zone,
    phone_change text DEFAULT ''::character varying,
    phone_change_token character varying(255) DEFAULT ''::character varying,
    phone_change_sent_at timestamp with time zone,
    confirmed_at timestamp with time zone GENERATED ALWAYS AS (LEAST(email_confirmed_at, phone_confirmed_at)) STORED,
    email_change_token_current character varying(255) DEFAULT ''::character varying,
    email_change_confirm_status smallint DEFAULT 0,
    banned_until timestamp with time zone,
    reauthentication_token character varying(255) DEFAULT ''::character varying,
    reauthentication_sent_at timestamp with time zone,
    is_sso_user boolean DEFAULT false NOT NULL,
    deleted_at timestamp with time zone,
    is_anonymous boolean DEFAULT false NOT NULL,
    CONSTRAINT users_email_change_confirm_status_check CHECK (((email_change_confirm_status >= 0) AND (email_change_confirm_status <= 2)))
);


ALTER TABLE auth.users OWNER TO supabase_auth_admin;

--
-- Name: TABLE users; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON TABLE auth.users IS 'Auth: Stores user login data within a secure schema.';


--
-- Name: COLUMN users.is_sso_user; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON COLUMN auth.users.is_sso_user IS 'Auth: Set this column to true when the account comes from SSO. These accounts can have duplicate emails.';


--
-- Name: webauthn_challenges; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.webauthn_challenges (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    user_id uuid,
    challenge_type text NOT NULL,
    session_data jsonb NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    expires_at timestamp with time zone NOT NULL,
    CONSTRAINT webauthn_challenges_challenge_type_check CHECK ((challenge_type = ANY (ARRAY['signup'::text, 'registration'::text, 'authentication'::text])))
);


ALTER TABLE auth.webauthn_challenges OWNER TO supabase_auth_admin;

--
-- Name: webauthn_credentials; Type: TABLE; Schema: auth; Owner: supabase_auth_admin
--

CREATE TABLE auth.webauthn_credentials (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    user_id uuid NOT NULL,
    credential_id bytea NOT NULL,
    public_key bytea NOT NULL,
    attestation_type text DEFAULT ''::text NOT NULL,
    aaguid uuid,
    sign_count bigint DEFAULT 0 NOT NULL,
    transports jsonb DEFAULT '[]'::jsonb NOT NULL,
    backup_eligible boolean DEFAULT false NOT NULL,
    backed_up boolean DEFAULT false NOT NULL,
    friendly_name text DEFAULT ''::text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    last_used_at timestamp with time zone
);


ALTER TABLE auth.webauthn_credentials OWNER TO supabase_auth_admin;

--
-- Name: bot_users; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.bot_users (
    id bigint NOT NULL,
    telegram_id text NOT NULL,
    username text,
    first_name text,
    phone text,
    is_verified boolean DEFAULT false,
    verification_status text DEFAULT 'none'::text,
    referral_info text,
    last_seen timestamp with time zone DEFAULT now(),
    created_at timestamp with time zone DEFAULT now()
);


ALTER TABLE public.bot_users OWNER TO postgres;

--
-- Name: bot_users_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.bot_users ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.bot_users_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: brands; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.brands (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    name text NOT NULL,
    created_at timestamp with time zone DEFAULT now()
);


ALTER TABLE public.brands OWNER TO postgres;

--
-- Name: categories; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.categories (
    id uuid DEFAULT extensions.uuid_generate_v4() NOT NULL,
    name text NOT NULL,
    type text DEFAULT 'delivery'::text,
    created_at timestamp with time zone DEFAULT now(),
    display_order integer DEFAULT 0
);


ALTER TABLE public.categories OWNER TO postgres;

--
-- Name: drivers; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.drivers (
    id uuid DEFAULT extensions.uuid_generate_v4() NOT NULL,
    telegram_id text NOT NULL,
    username text,
    first_name text,
    created_at timestamp with time zone DEFAULT now()
);


ALTER TABLE public.drivers OWNER TO postgres;

--
-- Name: integrated_chats; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.integrated_chats (
    id uuid DEFAULT extensions.uuid_generate_v4() NOT NULL,
    chat_id text NOT NULL,
    chat_title text,
    chat_type text,
    added_at timestamp with time zone DEFAULT now()
);


ALTER TABLE public.integrated_chats OWNER TO postgres;

--
-- Name: meetup_workers; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.meetup_workers (
    id uuid DEFAULT extensions.uuid_generate_v4() NOT NULL,
    telegram_id text NOT NULL,
    username text,
    first_name text,
    created_at timestamp with time zone DEFAULT now()
);


ALTER TABLE public.meetup_workers OWNER TO postgres;

--
-- Name: order_notifications; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.order_notifications (
    id uuid DEFAULT extensions.uuid_generate_v4() NOT NULL,
    order_id uuid,
    driver_id text,
    message_id integer,
    created_at timestamp with time zone DEFAULT now()
);


ALTER TABLE public.order_notifications OWNER TO postgres;

--
-- Name: orders; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.orders (
    id uuid DEFAULT extensions.uuid_generate_v4() NOT NULL,
    client_telegram_id text,
    client_name text,
    total numeric,
    address text,
    items jsonb,
    status text DEFAULT 'pending'::text,
    type text DEFAULT 'delivery'::text,
    driver_id text,
    completed_by_name text,
    collected_amount numeric,
    created_at timestamp with time zone DEFAULT now()
);


ALTER TABLE public.orders OWNER TO postgres;

--
-- Name: product_likes; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.product_likes (
    id uuid DEFAULT extensions.uuid_generate_v4() NOT NULL,
    product_id uuid,
    user_telegram_id text NOT NULL,
    created_at timestamp with time zone DEFAULT now()
);


ALTER TABLE public.product_likes OWNER TO postgres;

--
-- Name: product_prices; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.product_prices (
    id uuid DEFAULT extensions.uuid_generate_v4() NOT NULL,
    product_id uuid,
    quantity text NOT NULL,
    price numeric NOT NULL,
    created_at timestamp with time zone DEFAULT now()
);


ALTER TABLE public.product_prices OWNER TO postgres;

--
-- Name: products; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.products (
    id uuid DEFAULT extensions.uuid_generate_v4() NOT NULL,
    category_id uuid,
    name text NOT NULL,
    description text,
    image_url text,
    is_in_stock boolean DEFAULT true,
    type text DEFAULT 'delivery'::text,
    created_at timestamp with time zone DEFAULT now(),
    display_order integer DEFAULT 0,
    fictitious_likes integer DEFAULT 0,
    real_likes_count integer DEFAULT 0,
    brand_id uuid
);


ALTER TABLE public.products OWNER TO postgres;

--
-- Name: shop_settings; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.shop_settings (
    id integer NOT NULL,
    name text DEFAULT 'Ma Boutique'::text,
    description text DEFAULT ''::text,
    logo_url text DEFAULT ''::text,
    banner_url text DEFAULT ''::text,
    order_manager text DEFAULT ''::text,
    channel_url text DEFAULT 'https://t.me/hftfrance'::text,
    manager_chat_id text DEFAULT ''::text,
    is_open boolean DEFAULT true,
    is_meetup_enabled boolean DEFAULT false,
    is_verification_enabled boolean DEFAULT false,
    is_auto_broadcast_enabled boolean DEFAULT true,
    order_dispatch_mode text DEFAULT 'private'::text,
    delivery_group_id text DEFAULT ''::text,
    meetup_group_id text DEFAULT ''::text,
    last_opened_at timestamp with time zone DEFAULT now(),
    welcome_message text DEFAULT ''::text,
    info_text text DEFAULT ''::text,
    accent_color text DEFAULT '#10B981'::text,
    admin_id text DEFAULT ''::text,
    background_image text,
    private_channel_id text
);


ALTER TABLE public.shop_settings OWNER TO postgres;

--
-- Name: messages; Type: TABLE; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE TABLE realtime.messages (
    topic text NOT NULL,
    extension text NOT NULL,
    payload jsonb,
    event text,
    private boolean DEFAULT false,
    updated_at timestamp without time zone DEFAULT now() NOT NULL,
    inserted_at timestamp without time zone DEFAULT now() NOT NULL,
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    binary_payload bytea
)
PARTITION BY RANGE (inserted_at);


ALTER TABLE realtime.messages OWNER TO supabase_realtime_admin;

--
-- Name: messages_2026_06_20; Type: TABLE; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE TABLE realtime.messages_2026_06_20 (
    topic text NOT NULL,
    extension text NOT NULL,
    payload jsonb,
    event text,
    private boolean DEFAULT false,
    updated_at timestamp without time zone DEFAULT now() NOT NULL,
    inserted_at timestamp without time zone DEFAULT now() NOT NULL,
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    binary_payload bytea,
    CONSTRAINT messages_payload_exclusive CHECK (((payload IS NULL) OR (binary_payload IS NULL)))
);


ALTER TABLE realtime.messages_2026_06_20 OWNER TO supabase_realtime_admin;

--
-- Name: messages_2026_06_21; Type: TABLE; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE TABLE realtime.messages_2026_06_21 (
    topic text NOT NULL,
    extension text NOT NULL,
    payload jsonb,
    event text,
    private boolean DEFAULT false,
    updated_at timestamp without time zone DEFAULT now() NOT NULL,
    inserted_at timestamp without time zone DEFAULT now() NOT NULL,
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    binary_payload bytea,
    CONSTRAINT messages_payload_exclusive CHECK (((payload IS NULL) OR (binary_payload IS NULL)))
);


ALTER TABLE realtime.messages_2026_06_21 OWNER TO supabase_realtime_admin;

--
-- Name: messages_2026_06_22; Type: TABLE; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE TABLE realtime.messages_2026_06_22 (
    topic text NOT NULL,
    extension text NOT NULL,
    payload jsonb,
    event text,
    private boolean DEFAULT false,
    updated_at timestamp without time zone DEFAULT now() NOT NULL,
    inserted_at timestamp without time zone DEFAULT now() NOT NULL,
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    binary_payload bytea,
    CONSTRAINT messages_payload_exclusive CHECK (((payload IS NULL) OR (binary_payload IS NULL)))
);


ALTER TABLE realtime.messages_2026_06_22 OWNER TO supabase_realtime_admin;

--
-- Name: messages_2026_06_23; Type: TABLE; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE TABLE realtime.messages_2026_06_23 (
    topic text NOT NULL,
    extension text NOT NULL,
    payload jsonb,
    event text,
    private boolean DEFAULT false,
    updated_at timestamp without time zone DEFAULT now() NOT NULL,
    inserted_at timestamp without time zone DEFAULT now() NOT NULL,
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    binary_payload bytea,
    CONSTRAINT messages_payload_exclusive CHECK (((payload IS NULL) OR (binary_payload IS NULL)))
);


ALTER TABLE realtime.messages_2026_06_23 OWNER TO supabase_realtime_admin;

--
-- Name: messages_2026_06_24; Type: TABLE; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE TABLE realtime.messages_2026_06_24 (
    topic text NOT NULL,
    extension text NOT NULL,
    payload jsonb,
    event text,
    private boolean DEFAULT false,
    updated_at timestamp without time zone DEFAULT now() NOT NULL,
    inserted_at timestamp without time zone DEFAULT now() NOT NULL,
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    binary_payload bytea,
    CONSTRAINT messages_payload_exclusive CHECK (((payload IS NULL) OR (binary_payload IS NULL)))
);


ALTER TABLE realtime.messages_2026_06_24 OWNER TO supabase_realtime_admin;

--
-- Name: messages_2026_06_25; Type: TABLE; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE TABLE realtime.messages_2026_06_25 (
    topic text NOT NULL,
    extension text NOT NULL,
    payload jsonb,
    event text,
    private boolean DEFAULT false,
    updated_at timestamp without time zone DEFAULT now() NOT NULL,
    inserted_at timestamp without time zone DEFAULT now() NOT NULL,
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    binary_payload bytea,
    CONSTRAINT messages_payload_exclusive CHECK (((payload IS NULL) OR (binary_payload IS NULL)))
);


ALTER TABLE realtime.messages_2026_06_25 OWNER TO supabase_realtime_admin;

--
-- Name: messages_2026_06_26; Type: TABLE; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE TABLE realtime.messages_2026_06_26 (
    topic text NOT NULL,
    extension text NOT NULL,
    payload jsonb,
    event text,
    private boolean DEFAULT false,
    updated_at timestamp without time zone DEFAULT now() NOT NULL,
    inserted_at timestamp without time zone DEFAULT now() NOT NULL,
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    binary_payload bytea,
    CONSTRAINT messages_payload_exclusive CHECK (((payload IS NULL) OR (binary_payload IS NULL)))
);


ALTER TABLE realtime.messages_2026_06_26 OWNER TO supabase_realtime_admin;

--
-- Name: schema_migrations; Type: TABLE; Schema: realtime; Owner: supabase_admin
--

CREATE TABLE realtime.schema_migrations (
    version bigint NOT NULL,
    inserted_at timestamp(0) without time zone
);


ALTER TABLE realtime.schema_migrations OWNER TO supabase_admin;

--
-- Name: subscription; Type: TABLE; Schema: realtime; Owner: supabase_admin
--

CREATE TABLE realtime.subscription (
    id bigint NOT NULL,
    subscription_id uuid NOT NULL,
    entity regclass NOT NULL,
    filters realtime.user_defined_filter[] DEFAULT '{}'::realtime.user_defined_filter[] NOT NULL,
    claims jsonb NOT NULL,
    claims_role regrole GENERATED ALWAYS AS (realtime.to_regrole((claims ->> 'role'::text))) STORED NOT NULL,
    created_at timestamp without time zone DEFAULT timezone('utc'::text, now()) NOT NULL,
    action_filter text DEFAULT '*'::text,
    selected_columns text[],
    CONSTRAINT subscription_action_filter_check CHECK ((action_filter = ANY (ARRAY['*'::text, 'INSERT'::text, 'UPDATE'::text, 'DELETE'::text])))
);


ALTER TABLE realtime.subscription OWNER TO supabase_admin;

--
-- Name: subscription_id_seq; Type: SEQUENCE; Schema: realtime; Owner: supabase_admin
--

ALTER TABLE realtime.subscription ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME realtime.subscription_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: buckets; Type: TABLE; Schema: storage; Owner: supabase_storage_admin
--

CREATE TABLE storage.buckets (
    id text NOT NULL,
    name text NOT NULL,
    owner uuid,
    created_at timestamp with time zone DEFAULT now(),
    updated_at timestamp with time zone DEFAULT now(),
    public boolean DEFAULT false,
    avif_autodetection boolean DEFAULT false,
    file_size_limit bigint,
    allowed_mime_types text[],
    owner_id text,
    type storage.buckettype DEFAULT 'STANDARD'::storage.buckettype NOT NULL
);


ALTER TABLE storage.buckets OWNER TO supabase_storage_admin;

--
-- Name: COLUMN buckets.owner; Type: COMMENT; Schema: storage; Owner: supabase_storage_admin
--

COMMENT ON COLUMN storage.buckets.owner IS 'Field is deprecated, use owner_id instead';


--
-- Name: buckets_analytics; Type: TABLE; Schema: storage; Owner: supabase_storage_admin
--

CREATE TABLE storage.buckets_analytics (
    name text NOT NULL,
    type storage.buckettype DEFAULT 'ANALYTICS'::storage.buckettype NOT NULL,
    format text DEFAULT 'ICEBERG'::text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    deleted_at timestamp with time zone
);


ALTER TABLE storage.buckets_analytics OWNER TO supabase_storage_admin;

--
-- Name: buckets_vectors; Type: TABLE; Schema: storage; Owner: supabase_storage_admin
--

CREATE TABLE storage.buckets_vectors (
    id text NOT NULL,
    type storage.buckettype DEFAULT 'VECTOR'::storage.buckettype NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);


ALTER TABLE storage.buckets_vectors OWNER TO supabase_storage_admin;

--
-- Name: migrations; Type: TABLE; Schema: storage; Owner: supabase_storage_admin
--

CREATE TABLE storage.migrations (
    id integer NOT NULL,
    name character varying(100) NOT NULL,
    hash character varying(40) NOT NULL,
    executed_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE storage.migrations OWNER TO supabase_storage_admin;

--
-- Name: objects; Type: TABLE; Schema: storage; Owner: supabase_storage_admin
--

CREATE TABLE storage.objects (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    bucket_id text,
    name text,
    owner uuid,
    created_at timestamp with time zone DEFAULT now(),
    updated_at timestamp with time zone DEFAULT now(),
    last_accessed_at timestamp with time zone DEFAULT now(),
    metadata jsonb,
    path_tokens text[] GENERATED ALWAYS AS (string_to_array(name, '/'::text)) STORED,
    version text,
    owner_id text,
    user_metadata jsonb
);


ALTER TABLE storage.objects OWNER TO supabase_storage_admin;

--
-- Name: COLUMN objects.owner; Type: COMMENT; Schema: storage; Owner: supabase_storage_admin
--

COMMENT ON COLUMN storage.objects.owner IS 'Field is deprecated, use owner_id instead';


--
-- Name: s3_multipart_uploads; Type: TABLE; Schema: storage; Owner: supabase_storage_admin
--

CREATE TABLE storage.s3_multipart_uploads (
    id text NOT NULL,
    in_progress_size bigint DEFAULT 0 NOT NULL,
    upload_signature text NOT NULL,
    bucket_id text NOT NULL,
    key text NOT NULL COLLATE pg_catalog."C",
    version text NOT NULL,
    owner_id text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    user_metadata jsonb,
    metadata jsonb
);


ALTER TABLE storage.s3_multipart_uploads OWNER TO supabase_storage_admin;

--
-- Name: s3_multipart_uploads_parts; Type: TABLE; Schema: storage; Owner: supabase_storage_admin
--

CREATE TABLE storage.s3_multipart_uploads_parts (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    upload_id text NOT NULL,
    size bigint DEFAULT 0 NOT NULL,
    part_number integer NOT NULL,
    bucket_id text NOT NULL,
    key text NOT NULL COLLATE pg_catalog."C",
    etag text NOT NULL,
    owner_id text,
    version text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


ALTER TABLE storage.s3_multipart_uploads_parts OWNER TO supabase_storage_admin;

--
-- Name: vector_indexes; Type: TABLE; Schema: storage; Owner: supabase_storage_admin
--

CREATE TABLE storage.vector_indexes (
    id text DEFAULT gen_random_uuid() NOT NULL,
    name text NOT NULL COLLATE pg_catalog."C",
    bucket_id text NOT NULL,
    data_type text NOT NULL,
    dimension integer NOT NULL,
    distance_metric text NOT NULL,
    metadata_configuration jsonb,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);


ALTER TABLE storage.vector_indexes OWNER TO supabase_storage_admin;

--
-- Name: messages_2026_06_20; Type: TABLE ATTACH; Schema: realtime; Owner: supabase_realtime_admin
--

ALTER TABLE ONLY realtime.messages ATTACH PARTITION realtime.messages_2026_06_20 FOR VALUES FROM ('2026-06-20 00:00:00') TO ('2026-06-21 00:00:00');


--
-- Name: messages_2026_06_21; Type: TABLE ATTACH; Schema: realtime; Owner: supabase_realtime_admin
--

ALTER TABLE ONLY realtime.messages ATTACH PARTITION realtime.messages_2026_06_21 FOR VALUES FROM ('2026-06-21 00:00:00') TO ('2026-06-22 00:00:00');


--
-- Name: messages_2026_06_22; Type: TABLE ATTACH; Schema: realtime; Owner: supabase_realtime_admin
--

ALTER TABLE ONLY realtime.messages ATTACH PARTITION realtime.messages_2026_06_22 FOR VALUES FROM ('2026-06-22 00:00:00') TO ('2026-06-23 00:00:00');


--
-- Name: messages_2026_06_23; Type: TABLE ATTACH; Schema: realtime; Owner: supabase_realtime_admin
--

ALTER TABLE ONLY realtime.messages ATTACH PARTITION realtime.messages_2026_06_23 FOR VALUES FROM ('2026-06-23 00:00:00') TO ('2026-06-24 00:00:00');


--
-- Name: messages_2026_06_24; Type: TABLE ATTACH; Schema: realtime; Owner: supabase_realtime_admin
--

ALTER TABLE ONLY realtime.messages ATTACH PARTITION realtime.messages_2026_06_24 FOR VALUES FROM ('2026-06-24 00:00:00') TO ('2026-06-25 00:00:00');


--
-- Name: messages_2026_06_25; Type: TABLE ATTACH; Schema: realtime; Owner: supabase_realtime_admin
--

ALTER TABLE ONLY realtime.messages ATTACH PARTITION realtime.messages_2026_06_25 FOR VALUES FROM ('2026-06-25 00:00:00') TO ('2026-06-26 00:00:00');


--
-- Name: messages_2026_06_26; Type: TABLE ATTACH; Schema: realtime; Owner: supabase_realtime_admin
--

ALTER TABLE ONLY realtime.messages ATTACH PARTITION realtime.messages_2026_06_26 FOR VALUES FROM ('2026-06-26 00:00:00') TO ('2026-06-27 00:00:00');


--
-- Name: refresh_tokens id; Type: DEFAULT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.refresh_tokens ALTER COLUMN id SET DEFAULT nextval('auth.refresh_tokens_id_seq'::regclass);


--
-- Data for Name: audit_log_entries; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.audit_log_entries (instance_id, id, payload, created_at, ip_address) FROM stdin;
\.


--
-- Data for Name: custom_oauth_providers; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.custom_oauth_providers (id, provider_type, identifier, name, client_id, client_secret, acceptable_client_ids, scopes, pkce_enabled, attribute_mapping, authorization_params, enabled, email_optional, issuer, discovery_url, skip_nonce_check, cached_discovery, discovery_cached_at, authorization_url, token_url, userinfo_url, jwks_uri, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: flow_state; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.flow_state (id, user_id, auth_code, code_challenge_method, code_challenge, provider_type, provider_access_token, provider_refresh_token, created_at, updated_at, authentication_method, auth_code_issued_at, invite_token, referrer, oauth_client_state_id, linking_target_id, email_optional) FROM stdin;
\.


--
-- Data for Name: identities; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.identities (provider_id, user_id, identity_data, provider, last_sign_in_at, created_at, updated_at, id) FROM stdin;
\.


--
-- Data for Name: instances; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.instances (id, uuid, raw_base_config, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: mfa_amr_claims; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.mfa_amr_claims (session_id, created_at, updated_at, authentication_method, id) FROM stdin;
\.


--
-- Data for Name: mfa_challenges; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.mfa_challenges (id, factor_id, created_at, verified_at, ip_address, otp_code, web_authn_session_data) FROM stdin;
\.


--
-- Data for Name: mfa_factors; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.mfa_factors (id, user_id, friendly_name, factor_type, status, created_at, updated_at, secret, phone, last_challenged_at, web_authn_credential, web_authn_aaguid, last_webauthn_challenge_data) FROM stdin;
\.


--
-- Data for Name: oauth_authorizations; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.oauth_authorizations (id, authorization_id, client_id, user_id, redirect_uri, scope, state, resource, code_challenge, code_challenge_method, response_type, status, authorization_code, created_at, expires_at, approved_at, nonce) FROM stdin;
\.


--
-- Data for Name: oauth_client_states; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.oauth_client_states (id, provider_type, code_verifier, created_at) FROM stdin;
\.


--
-- Data for Name: oauth_clients; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.oauth_clients (id, client_secret_hash, registration_type, redirect_uris, grant_types, client_name, client_uri, logo_uri, created_at, updated_at, deleted_at, client_type, token_endpoint_auth_method) FROM stdin;
\.


--
-- Data for Name: oauth_consents; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.oauth_consents (id, user_id, client_id, scopes, granted_at, revoked_at) FROM stdin;
\.


--
-- Data for Name: one_time_tokens; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.one_time_tokens (id, user_id, token_type, token_hash, relates_to, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: refresh_tokens; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.refresh_tokens (instance_id, id, token, user_id, revoked, created_at, updated_at, parent, session_id) FROM stdin;
\.


--
-- Data for Name: saml_providers; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.saml_providers (id, sso_provider_id, entity_id, metadata_xml, metadata_url, attribute_mapping, created_at, updated_at, name_id_format) FROM stdin;
\.


--
-- Data for Name: saml_relay_states; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.saml_relay_states (id, sso_provider_id, request_id, for_email, redirect_to, created_at, updated_at, flow_state_id) FROM stdin;
\.


--
-- Data for Name: schema_migrations; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.schema_migrations (version) FROM stdin;
20171026211738
20171026211808
20171026211834
20180103212743
20180108183307
20180119214651
20180125194653
00
20210710035447
20210722035447
20210730183235
20210909172000
20210927181326
20211122151130
20211124214934
20211202183645
20220114185221
20220114185340
20220224000811
20220323170000
20220429102000
20220531120530
20220614074223
20220811173540
20221003041349
20221003041400
20221011041400
20221020193600
20221021073300
20221021082433
20221027105023
20221114143122
20221114143410
20221125140132
20221208132122
20221215195500
20221215195800
20221215195900
20230116124310
20230116124412
20230131181311
20230322519590
20230402418590
20230411005111
20230508135423
20230523124323
20230818113222
20230914180801
20231027141322
20231114161723
20231117164230
20240115144230
20240214120130
20240306115329
20240314092811
20240427152123
20240612123726
20240729123726
20240802193726
20240806073726
20241009103726
20250717082212
20250731150234
20250804100000
20250901200500
20250903112500
20250904133000
20250925093508
20251007112900
20251104100000
20251111201300
20251201000000
20260115000000
20260121000000
20260219120000
20260302000000
\.


--
-- Data for Name: sessions; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.sessions (id, user_id, created_at, updated_at, factor_id, aal, not_after, refreshed_at, user_agent, ip, tag, oauth_client_id, refresh_token_hmac_key, refresh_token_counter, scopes) FROM stdin;
\.


--
-- Data for Name: sso_domains; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.sso_domains (id, sso_provider_id, domain, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: sso_providers; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.sso_providers (id, resource_id, created_at, updated_at, disabled) FROM stdin;
\.


--
-- Data for Name: users; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.users (instance_id, id, aud, role, email, encrypted_password, email_confirmed_at, invited_at, confirmation_token, confirmation_sent_at, recovery_token, recovery_sent_at, email_change_token_new, email_change, email_change_sent_at, last_sign_in_at, raw_app_meta_data, raw_user_meta_data, is_super_admin, created_at, updated_at, phone, phone_confirmed_at, phone_change, phone_change_token, phone_change_sent_at, email_change_token_current, email_change_confirm_status, banned_until, reauthentication_token, reauthentication_sent_at, is_sso_user, deleted_at, is_anonymous) FROM stdin;
\.


--
-- Data for Name: webauthn_challenges; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.webauthn_challenges (id, user_id, challenge_type, session_data, created_at, expires_at) FROM stdin;
\.


--
-- Data for Name: webauthn_credentials; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY auth.webauthn_credentials (id, user_id, credential_id, public_key, attestation_type, aaguid, sign_count, transports, backup_eligible, backed_up, friendly_name, created_at, updated_at, last_used_at) FROM stdin;
\.


--
-- Data for Name: bot_users; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.bot_users (id, telegram_id, username, first_name, phone, is_verified, verification_status, referral_info, last_seen, created_at) FROM stdin;
276	930620560	nounours922	Nounourssss	\N	f	none	\N	2026-04-26 11:29:14.67+00	2026-04-26 11:29:14.531062+00
224	8108828550	tiPOTEE	Mitch	\N	t	none	\N	2026-05-12 12:11:38.5+00	2026-04-26 08:21:00.007111+00
247	7840879163	\N	Pabilito	\N	t	none	\N	2026-04-26 09:36:58.134+00	2026-04-26 09:36:09.610745+00
29	6174750735	\N	no	\N	t	none	\N	2026-05-18 20:54:55.995+00	2026-04-25 22:45:23.169362+00
54	6256155834	delessonne	Nimous91	\N	t	none	\N	2026-04-27 15:03:04.814+00	2026-04-26 00:05:22.02719+00
370	5252608621	\N	le parisien 91	\N	f	none	\N	2026-04-26 21:44:26.266+00	2026-04-26 21:44:26.151228+00
21	7935818989	MIRO_SOL	Miro	\N	t	none	\N	2026-05-09 19:10:31.978+00	2026-04-16 13:14:59.113724+00
40	1970462413	gregrouen	Greg	\N	t	none	\N	2026-05-20 07:53:26.886+00	2026-04-25 23:40:37.174984+00
42	7169924053	\N	Maotse	\N	t	none	\N	2026-04-28 05:05:37.919+00	2026-04-25 23:43:38.290545+00
37	7506463421	packmina	Mina 💞	\N	f	none	\N	2026-04-25 23:30:44.8+00	2026-04-25 23:30:40.591141+00
23	1181272777	zolerat	E	\N	t	none	\N	2026-05-18 20:56:26.668+00	2026-04-25 22:44:24.790079+00
204	1315322018	\N	Fuori	\N	f	none	\N	2026-04-26 07:23:35.842+00	2026-04-26 07:23:35.709517+00
31	1014910640	Bob_Jcf	Bob JCF	\N	t	none	\N	2026-05-18 20:54:58.12+00	2026-04-25 22:52:12.213921+00
98	8183946657	sirgoombagreen	SirgoombaGreen 2	\N	t	none	\N	2026-05-07 08:28:59.004+00	2026-04-26 02:01:17.058828+00
46	5635246123	WuGnz469	Wu	\N	f	none	\N	2026-04-25 23:47:29.444+00	2026-04-25 23:47:29.354993+00
233	8764985212	\N	CPASMOI9560	\N	t	none	\N	2026-05-18 20:55:44.052+00	2026-04-26 08:37:01.315297+00
170	1569403852	\N	Nicolas	\N	f	none	\N	2026-04-26 09:45:18.858+00	2026-04-26 04:45:53.180677+00
231	6259330439	zeekaoii	Zi	\N	f	none	\N	2026-04-27 17:54:17.5+00	2026-04-26 08:32:18.254881+00
207	8184402472	\N	R	\N	f	none	\N	2026-04-26 07:30:22.317+00	2026-04-26 07:30:14.182481+00
322	7340008098	Thracide	JeanTh	\N	t	none	\N	2026-05-18 22:01:12.472+00	2026-04-26 16:31:14.763707+00
16	7205213121	aramien284	Opération	\N	t	none	\N	2026-05-31 15:32:38.296+00	2026-04-16 02:40:19.263261+00
252	1252846697	ovdzxlee	Stanlee	\N	t	none	\N	2026-05-30 09:48:10.959+00	2026-04-26 09:56:21.598371+00
212	5041148837	serUux	👽	\N	t	none	\N	2026-05-19 06:46:28.879+00	2026-04-26 07:51:07.416279+00
215	1622906538	\N	Nlw	\N	t	none	\N	2026-05-19 10:26:20.547+00	2026-04-26 07:51:24.102289+00
278	7847098305	\N	Rony	\N	t	none	\N	2026-04-26 11:30:56.34+00	2026-04-26 11:30:25.671108+00
235	1154593221	romand94	Roman	\N	t	none	\N	2026-05-18 21:09:25.81+00	2026-04-26 08:46:32.844142+00
108	1296675655	moys22	Moys	\N	t	none	\N	2026-06-01 10:29:35.889+00	2026-04-26 02:24:33.475137+00
14	8356835357	ORIMCORP	Miro	\N	t	none	\N	2026-05-18 20:59:28.279+00	2026-04-16 02:36:21.918917+00
219	1199763586	Chab91	FULL HUNDRED	\N	t	none	\N	2026-05-19 07:27:28.639+00	2026-04-26 07:53:00.827842+00
33	6008969023	kevlu25	Kev	\N	t	none	\N	2026-05-18 23:39:16.823+00	2026-04-25 23:11:22.89442+00
210	5040231095	Winniethepoox	winnie	\N	t	none	\N	2026-05-19 11:59:04.869+00	2026-04-26 07:36:39.301737+00
255	5233738069	HPw2M	OP	\N	t	none	\N	2026-05-18 21:23:21.783+00	2026-04-26 10:02:06.69896+00
174	1062817319	GencivesSanglantes75	YayaRef	\N	t	none	\N	2026-05-31 22:56:09.004+00	2026-04-26 04:53:21.554696+00
81	5120168859	Marzlc	Mrz	\N	t	none	\N	2026-05-26 21:58:10.351+00	2026-04-26 01:45:57.323413+00
127	1087968824	GroupAnonymousBot	Group	\N	f	none	\N	2026-04-26 02:41:01.086+00	2026-04-26 02:41:01.208215+00
298	992056729	Casquette_bleue	Ok	\N	t	none	\N	2026-05-19 10:21:15.23+00	2026-04-26 14:15:06.463463+00
300	6576576199	\N	Orel	\N	t	none	\N	2026-05-20 16:23:51.959+00	2026-04-26 14:15:23.168029+00
228	1855759212	yngsoap	js	\N	t	none	\N	2026-04-26 08:24:50.345+00	2026-04-26 08:24:32.524297+00
183	1359007040	ltc100moins8	LTC	\N	t	none	\N	2026-05-27 12:36:10.148+00	2026-04-26 05:14:10.849335+00
35	5272278298	Zetlandx	🇵🇱	\N	t	none	\N	2026-05-25 16:32:18.711+00	2026-04-25 23:13:45.394153+00
281	7555295073	\N	Ap	\N	t	none	\N	2026-04-26 15:29:09.055+00	2026-04-26 12:42:05.717234+00
27	5127016107	nemesis_931	Nemesis	\N	t	none	\N	2026-05-31 15:53:30.745+00	2026-04-25 22:44:47.974608+00
191	5065769930	tofutofe	Tofutof	\N	t	none	\N	2026-05-19 12:33:33.615+00	2026-04-26 05:52:03.649354+00
357	7409986921	\N	n	\N	t	none	\N	2026-05-31 12:55:16.488+00	2026-04-26 19:30:42.097965+00
177	5161644270	ValZest	Val	\N	t	none	\N	2026-06-01 12:06:46.321+00	2026-04-26 04:56:46.961123+00
258	5084702902	Mitaine_couille	Mitaine Couille	\N	t	none	\N	2026-04-26 10:14:58.821+00	2026-04-26 10:14:03.821633+00
237	1182239972	Fdb77t	FrenchDeBank	\N	t	none	\N	2026-05-19 14:40:00.269+00	2026-04-26 08:56:04.360621+00
197	8678747377	hglille59	Hg	\N	t	none	\N	2026-04-26 07:09:30.625+00	2026-04-26 07:08:58.90814+00
262	5865997111	Mathedinho	Khabatmobile	\N	t	none	\N	2026-04-26 10:24:44.362+00	2026-04-26 10:24:08.381741+00
240	5849765527	\N	Dsastr	\N	f	none	\N	2026-04-26 09:25:51.121+00	2026-04-26 09:25:42.204486+00
244	6355029823	seb602	Seb60	\N	t	none	\N	2026-05-24 09:55:53.939+00	2026-04-26 09:29:36.566221+00
50	8540191740	DFanaticsSAV1	DRY FANATICS	\N	t	none	\N	2026-05-18 22:30:48.19+00	2026-04-26 00:05:02.439794+00
267	1059992592	Lazzzonz	La skiz🥋	\N	t	none	\N	2026-05-27 15:21:37.037+00	2026-04-26 10:38:17.714779+00
270	1209121986	Thomas100carats	Thomas	\N	t	none	\N	2026-05-21 06:12:46.614+00	2026-04-26 11:11:01.499391+00
273	1823248879	\N	Le J	\N	t	none	\N	2026-05-19 05:47:22.564+00	2026-04-26 11:19:25.005767+00
286	7501215496	mexpress93350	simon	\N	t	none	\N	2026-04-26 13:26:22.848+00	2026-04-26 13:26:00.737769+00
111	609517172	MissRose_bot	Rose	\N	f	none	\N	2026-04-26 13:26:46+00	2026-04-26 02:25:47.602648+00
317	8673707275	\N	Paul	\N	f	none	\N	2026-04-26 16:11:07.195+00	2026-04-26 16:11:07.081991+00
290	6941895019	Picolo93	Lht93	\N	t	none	\N	2026-04-26 13:33:57.058+00	2026-04-26 13:28:18.047123+00
18	8244113860	velvet3389	Velvet	\N	t	none	\N	2026-05-23 01:42:47.726+00	2026-04-16 11:28:08.883594+00
48	925499619	Fckpd0	Fckped0	\N	t	none	\N	2026-05-18 21:49:11.694+00	2026-04-25 23:48:19.068844+00
295	5511901179	\N	prokli	\N	t	none	\N	2026-04-26 13:39:00.185+00	2026-04-26 13:38:02.490059+00
329	1043575416	\N	Polak	\N	f	none	\N	2026-04-26 17:10:00.446+00	2026-04-26 17:10:00.335162+00
372	6559954064	\N	Alexis_rtrn	\N	t	none	\N	2026-05-10 15:28:54.012+00	2026-04-26 21:51:15.075628+00
304	8757689713	laks937	Laks	\N	t	none	\N	2026-05-18 21:08:00.121+00	2026-04-26 14:16:39.934807+00
327	1445849998	\N	Rsail	\N	t	none	\N	2026-04-26 17:10:09.022+00	2026-04-26 17:09:07.224136+00
324	6680362781	Tiego167	Tiego	\N	t	none	\N	2026-05-21 20:28:49.875+00	2026-04-26 16:34:01.184756+00
341	1141491525	\N	Le	\N	t	none	\N	2026-05-21 03:47:51.844+00	2026-04-26 18:13:21.36655+00
332	5642384502	Moowglli21	Mowwgli	\N	t	none	\N	2026-04-26 17:24:16.152+00	2026-04-26 17:22:13.179726+00
265	8278865425	Falcone1002	Falcone	\N	t	none	\N	2026-05-22 21:15:48.785+00	2026-04-26 10:37:08.996564+00
340	5491532712	\N	\N	\N	t	none	\N	2026-04-26 18:05:36.235+00	2026-04-26 18:05:36.342335+00
344	8701953198	GreenHoperator	Green	\N	f	none	\N	2026-04-26 18:16:53.598+00	2026-04-26 18:16:53.448216+00
346	7661939410	TTARR113	TT	\N	t	none	\N	2026-04-26 18:39:26.75+00	2026-04-26 18:38:57.208817+00
351	1547632946	els931	eliass	\N	t	none	\N	2026-05-26 21:19:12.037+00	2026-04-26 19:11:11.990945+00
354	999412644	Lechat270	Sdk la zone	\N	t	none	\N	2026-05-24 23:28:19.212+00	2026-04-26 19:27:24.860854+00
194	6019777867	pr0sTEK	exo	\N	t	none	\N	2026-05-20 10:23:43.377+00	2026-04-26 06:16:23.887297+00
362	5331596674	Maxitox92	Max	\N	t	none	\N	2026-05-19 13:48:42.525+00	2026-04-26 19:39:35.038157+00
25	1504708380	aaaassshhhhs	ash	\N	t	none	\N	2026-05-20 20:11:39.163+00	2026-04-25 22:44:40.786457+00
366	1069198668	xptdr936	Quacky	\N	t	none	\N	2026-05-19 00:27:21.719+00	2026-04-26 21:12:56.663104+00
375	8441222784	\N	Gyros	\N	f	none	\N	2026-04-26 22:02:37.606+00	2026-04-26 22:02:37.431429+00
319	6519273854	Fantomqs	Fantome	\N	t	none	\N	2026-05-29 23:42:14.579+00	2026-04-26 16:19:10.606244+00
71	5344723884	MVMVMVTT	M.V	\N	f	none	\N	2026-05-07 05:21:11.94+00	2026-04-26 01:28:17.590799+00
377	5076855286	TMSHLAG	T	\N	t	none	\N	2026-04-26 22:12:40.492+00	2026-04-26 22:12:12.688466+00
551	5543840495	lllllllmjn	M	\N	t	none	\N	2026-05-23 09:54:40.639+00	2026-04-28 19:03:12.689139+00
381	1089216231	le100dlaveine	Le 100	\N	t	none	\N	2026-05-18 20:58:07.075+00	2026-04-26 23:14:54.750342+00
510	7250995245	\N	BlueNa	\N	t	none	\N	2026-05-22 23:15:17.181+00	2026-04-28 07:34:48.639878+00
385	5560947651	Htea808	58587	\N	t	none	\N	2026-04-27 01:30:38.876+00	2026-04-27 01:29:18.972276+00
530	6906279334	Narko605	Narko605	\N	t	none	\N	2026-05-30 16:10:07.458+00	2026-04-28 17:32:58.03271+00
566	1867916670	\N	Nico	\N	t	none	\N	2026-04-28 21:35:05.847+00	2026-04-28 21:34:47.605698+00
392	1091845523	winnie4413	Winnie	\N	t	none	\N	2026-04-27 05:57:07.628+00	2026-04-27 05:56:39.548926+00
638	1168365743	disreaaaf	Mouhahah	\N	t	none	\N	2026-05-28 15:07:41.887+00	2026-04-29 01:30:47.730736+00
397	5847191697	\N	Druss77	\N	f	none	\N	2026-04-27 08:12:56.959+00	2026-04-27 08:12:56.83819+00
471	8399085633	sav7575	SAV 7️⃣5️⃣ 24H/24H	\N	t	none	\N	2026-05-25 02:08:34.586+00	2026-04-27 18:17:59.778006+00
568	6746377393	r3deyes05	red	\N	t	none	\N	2026-05-20 08:30:37.521+00	2026-04-28 21:35:02.933672+00
402	1600493215	warpomi	Omi	\N	t	none	\N	2026-04-27 09:48:22.796+00	2026-04-27 09:47:52.269981+00
474	6946762629	dilauroscampia	Paolo	\N	t	none	\N	2026-04-27 19:53:08.166+00	2026-04-27 19:52:43.838399+00
399	1431875511	Tooo778	Tooooo	\N	t	none	\N	2026-05-20 00:26:53.017+00	2026-04-27 09:45:44.500751+00
477	6000501184	mezzanine_13	mezzanine	\N	t	none	\N	2026-04-27 20:21:56.642+00	2026-04-27 20:21:25.933181+00
411	7245036418	Beussei	Beussei	\N	t	none	\N	2026-05-19 11:36:32.031+00	2026-04-27 10:13:23.626913+00
414	8294330157	\N	Socheh	\N	t	none	\N	2026-05-18 21:16:48.512+00	2026-04-27 10:36:18.167202+00
417	8716039533	dada13003	Dada	\N	t	none	\N	2026-05-31 03:52:07.023+00	2026-04-27 10:43:40.831909+00
480	7251497273	cotehvarlem	😶‍🌫️	\N	t	none	\N	2026-05-21 12:14:40.829+00	2026-04-27 20:33:52.293058+00
420	1293416150	zbuis	zeerk 💤	\N	t	none	\N	2026-04-27 10:52:10.577+00	2026-04-27 10:51:46.592696+00
423	1894418013	rockettt11	Rcktt	\N	t	none	\N	2026-05-30 18:43:51.995+00	2026-04-27 11:43:39.191008+00
389	6263344252	jucartier9	Le J	\N	t	none	\N	2026-05-30 11:07:58.892+00	2026-04-27 05:44:22.881679+00
574	6945424682	larstistebebzy	Demioniakspartak	\N	t	none	\N	2026-05-18 21:07:10.184+00	2026-04-28 21:43:28.068076+00
429	8074224444	\N	Drew	\N	t	none	\N	2026-05-28 11:35:54.659+00	2026-04-27 12:35:43.473476+00
483	7651314564	Wmaitre	Mini	\N	f	none	\N	2026-04-27 22:04:57.792+00	2026-04-27 22:04:20.271819+00
525	8569513459	french_sav1	☎️ French	\N	t	none	\N	2026-05-31 13:02:03.833+00	2026-04-28 17:14:08.366967+00
435	1178462191	benze_lewe	Benze	\N	t	none	\N	2026-05-19 00:36:03.574+00	2026-04-27 14:03:04.547083+00
539	725841886	DosJaay	Dossantos	\N	t	none	\N	2026-04-28 18:42:02.328+00	2026-04-28 18:41:37.861492+00
438	1557955206	CaptainAvoine	Walter	\N	t	none	\N	2026-05-26 12:45:01.452+00	2026-04-27 14:08:34.598361+00
445	5619877663	kodein07	K	\N	t	none	\N	2026-05-31 19:20:49.16+00	2026-04-27 14:16:38.470652+00
451	6300210087	atlani_mi_milano	Mi Milano	\N	t	none	\N	2026-05-21 10:05:01.703+00	2026-04-27 14:32:48.464061+00
645	1121024360	axelB78	Axem	\N	t	none	\N	2026-05-31 21:30:49.456+00	2026-04-29 02:11:43.706502+00
455	5475239384	hhh13008	Architecte	\N	t	none	\N	2026-05-18 20:54:49.727+00	2026-04-27 14:46:48.471058+00
543	5847321368	Mysso93	Mysso	\N	t	none	\N	2026-04-28 18:53:04.049+00	2026-04-28 18:50:57.748487+00
459	6532689093	\N	Alex	\N	t	none	\N	2026-04-27 15:32:41.465+00	2026-04-27 15:28:46.852186+00
492	1296759958	Nk9327h	Nk	\N	t	none	\N	2026-05-19 10:41:07.433+00	2026-04-28 02:18:15.869374+00
499	6949746562	yonilivee	Yanooli	\N	t	none	\N	2026-04-28 02:55:22.317+00	2026-04-28 02:54:57.078921+00
563	5642432971	terpythaiboy	Que	\N	t	none	\N	2026-05-29 11:20:07.525+00	2026-04-28 21:08:30.519343+00
577	7970992316	\N	Benzeee	\N	t	none	\N	2026-06-01 15:26:00.22+00	2026-04-28 21:49:06.349139+00
548	7715180377	renard88	123456789	\N	t	none	\N	2026-05-23 00:20:32.958+00	2026-04-28 18:56:58.447079+00
594	1378218089	Boulett97	Parabellum	\N	f	none	\N	2026-05-12 12:59:46.901+00	2026-04-28 22:04:25.878613+00
426	6179422594	\N	Cnst	\N	t	none	\N	2026-05-21 18:57:16.569+00	2026-04-27 11:58:14.564648+00
388	8310891728	LeProfesseur5962	Le Professeur 59-62	\N	t	none	\N	2026-04-28 16:26:13.659+00	2026-04-27 01:59:17.100513+00
507	1137782304	Le_Routeh	Le Routeh	\N	t	none	\N	2026-05-19 08:42:27.025+00	2026-04-28 07:16:20.380606+00
609	8468042211	BABYLONEFARM75OFF	BABYLONEFARM75OFF	\N	t	none	\N	2026-05-08 00:30:08.856+00	2026-04-28 22:40:39.698275+00
395	8413985645	\N	nadz	\N	t	none	\N	2026-05-13 19:05:10.734+00	2026-04-27 07:37:34.309782+00
527	7596403778	nanardelyon69	BERNARD	\N	t	none	\N	2026-04-28 17:19:06.783+00	2026-04-28 17:18:44.560293+00
597	8448062715	thefrencho	FrenchCo	\N	t	none	\N	2026-04-28 22:14:01.637+00	2026-04-28 22:13:35.975546+00
554	6613924104	tictac197	…	\N	t	none	\N	2026-04-30 15:54:45.248+00	2026-04-28 20:03:29.08774+00
580	5716230549	\N	STEPPA	\N	t	none	\N	2026-04-28 21:54:13.274+00	2026-04-28 21:53:42.131966+00
614	1034661784	Mahyemzzz	Mayhemzzz	\N	t	none	\N	2026-05-20 10:40:19.655+00	2026-04-28 22:46:13.33429+00
557	1349097196	Maoulatana	Max	\N	t	none	\N	2026-05-18 22:46:46.003+00	2026-04-28 20:52:08.046452+00
432	5680715915	napster2017	EnnemyWhysper	\N	t	none	\N	2026-05-20 18:36:27.146+00	2026-04-27 12:37:14.973534+00
600	1437226319	mahmzaoui78	M	\N	t	none	\N	2026-05-30 09:44:06.195+00	2026-04-28 22:15:25.980769+00
586	1551456485	K1R4_zbz	kira	\N	f	none	\N	2026-04-28 22:02:20.648+00	2026-04-28 22:02:06.812092+00
590	5081461442	canaryplug	TENERIFE	\N	t	none	\N	2026-04-28 22:02:53.422+00	2026-04-28 22:02:28.685342+00
583	5092377279	\N	Theo	\N	t	none	\N	2026-04-28 22:04:01.221+00	2026-04-28 22:00:54.603235+00
617	6233498881	P4tag	Oz	\N	t	none	\N	2026-05-19 11:45:40.905+00	2026-04-28 22:57:00.292849+00
603	1242292272	zikkkx	Zikkx	\N	t	none	\N	2026-05-25 20:38:06.465+00	2026-04-28 22:36:55.028267+00
605	953593601	Arnow_92	Arnow	\N	t	none	\N	2026-04-29 06:03:41.903+00	2026-04-28 22:37:03.200437+00
642	2061251782	\N	El grande	\N	t	none	\N	2026-05-21 12:20:57.072+00	2026-04-29 02:00:24.169669+00
620	2106453251	Zarzisezz	Marbg	\N	t	none	\N	2026-05-06 21:53:27.863+00	2026-04-28 23:19:15.028037+00
635	2089426124	alessandrooo54	🚗🛌TO	\N	t	none	\N	2026-05-18 21:02:01.148+00	2026-04-29 01:24:44.792132+00
626	1881986650	Mrgreen73173	///	\N	t	none	\N	2026-04-28 23:36:25.393+00	2026-04-28 23:36:00.126019+00
632	8513183148	\N	Brick	\N	t	none	\N	2026-04-29 00:24:20.685+00	2026-04-29 00:24:04.428285+00
629	941559052	Gxi24	Gxi24😶‍🌫️	\N	f	none	\N	2026-04-28 23:57:40.889+00	2026-04-28 23:57:23.20163+00
623	5577314519	zandy_93	ZANDY_93	\N	t	none	\N	2026-05-20 13:17:23.482+00	2026-04-28 23:24:58.531513+00
489	1080983847	testrunner40	zooumia04	\N	t	none	\N	2026-05-19 08:54:40.847+00	2026-04-27 23:13:02.439451+00
468	1350462069	\N	Triple	\N	t	none	\N	2026-05-20 07:34:36.187+00	2026-04-27 18:14:06.413812+00
407	5755020884	Gonzii34	Goncalo	\N	t	none	\N	2026-06-01 06:59:32.639+00	2026-04-27 10:12:47.831455+00
654	1304411133	ayoubmom	AyoubMom	\N	t	none	\N	2026-05-19 23:12:42.233+00	2026-04-29 03:06:29.281027+00
649	5691397822	malti610	Rien à voir	\N	t	none	\N	2026-04-29 02:41:59.753+00	2026-04-29 02:41:42.996487+00
652	5662218899	azerty1235	.	\N	t	none	\N	2026-04-29 03:06:55.415+00	2026-04-29 03:06:27.605031+00
661	7344010881	\N	We	\N	t	none	\N	2026-04-29 04:22:31.83+00	2026-04-29 04:21:59.881275+00
664	849680872	doug023	doug	\N	f	none	\N	2026-04-29 04:41:28.013+00	2026-04-29 04:41:03.503697+00
667	6001217115	elreydelranch	GuZz🇲🇽	\N	t	none	\N	2026-05-19 06:09:01.284+00	2026-04-29 04:53:10.97097+00
502	709052223	idroturbo	Idro	\N	t	none	\N	2026-06-01 10:52:59.293+00	2026-04-28 04:01:33.451683+00
542	5061590532	prpjokk	Prpjok	\N	t	none	\N	2026-05-20 16:12:47.035+00	2026-04-28 18:46:30.301483+00
547	1062625989	JamesD9278	James	\N	t	none	\N	2026-05-26 12:48:11.13+00	2026-04-28 18:55:55.47434+00
670	1496038756	Funnehman_972	Yunglord!	\N	t	none	\N	2026-04-29 05:20:47.3+00	2026-04-29 05:20:23.561082+00
760	5735534522	slayme99	🧟‍♂️🩸	\N	f	none	\N	2026-04-29 10:10:17.483+00	2026-04-29 10:10:17.356541+00
673	7849969781	\N	Mick	\N	t	none	\N	2026-05-19 14:36:07.408+00	2026-04-29 05:30:05.515749+00
677	2080498632	\N	Lioju	\N	t	none	\N	2026-04-29 05:58:17.553+00	2026-04-29 05:57:48.914456+00
680	992533068	Kinggg_saucee11	Kinggg_saucee11	\N	t	none	\N	2026-04-29 05:59:15.231+00	2026-04-29 05:58:47.975441+00
733	614862261	djonasss	jonass	\N	f	none	\N	2026-05-06 22:47:59.015+00	2026-04-29 07:59:36.691698+00
687	1925548466	rez7o	o7	\N	t	none	\N	2026-04-29 06:20:12.88+00	2026-04-29 06:19:49.972729+00
762	8050260455	Topcryyy	Topcryyy888	\N	t	none	\N	2026-04-29 10:23:15.269+00	2026-04-29 10:16:41.514092+00
690	7854282814	asttchd	Ambroise	\N	t	none	\N	2026-04-29 06:30:40.35+00	2026-04-29 06:30:13.45554+00
693	5205125339	Pokus1984	Pokus	\N	t	none	\N	2026-05-19 21:28:32.717+00	2026-04-29 06:30:47.05839+00
852	1483445612	PassssseD	Z2	\N	t	none	\N	2026-05-22 08:27:07.807+00	2026-04-29 17:18:27.158491+00
786	6014738335	jamesk75	james	\N	t	none	\N	2026-05-30 09:40:17.521+00	2026-04-29 12:36:00.855043+00
699	5236252373	\N	Lio	\N	f	none	\N	2026-04-29 06:37:50.478+00	2026-04-29 06:37:50.361686+00
865	1798120404	LeFumoirParisien	La fumerie	\N	t	none	\N	2026-05-20 16:37:42.738+00	2026-04-29 18:39:33.437622+00
766	5057124789	Pasvuepaspris97	Bills🏴‍☠️	\N	t	none	\N	2026-04-29 10:26:18.656+00	2026-04-29 10:25:05.232171+00
706	1430185040	\N	Perdo	\N	t	none	\N	2026-05-19 04:47:36.937+00	2026-04-29 07:09:12.140071+00
824	1683114341	yahzaii	yahzaï	\N	f	none	\N	2026-04-29 15:44:45.445+00	2026-04-29 15:44:45.35575+00
898	1339607065	Yoyoyayahi	Ama	\N	t	none	\N	2026-05-20 23:45:16.631+00	2026-04-29 23:58:43.791659+00
703	7109924212	\N	Esc@flowne	\N	t	none	\N	2026-05-20 16:44:21.027+00	2026-04-29 07:04:33.13559+00
819	1309169434	max_antp	Max	\N	t	none	\N	2026-05-27 13:58:27.728+00	2026-04-29 15:22:40.434309+00
773	744031946	tedgelato3	Ted	\N	t	none	\N	2026-04-29 10:42:21.719+00	2026-04-29 10:41:55.180962+00
713	6589542574	dango92	Dango	\N	t	none	\N	2026-04-29 07:16:26.522+00	2026-04-29 07:15:50.051522+00
776	5656024076	LoLo430	Lolo	\N	f	none	\N	2026-04-29 10:47:33.179+00	2026-04-29 10:47:33.081081+00
722	1677921926	\N	B06	\N	f	none	\N	2026-04-29 07:33:58.802+00	2026-04-29 07:33:41.655149+00
725	5814724096	TopaZz19	TopaZz_	\N	t	none	\N	2026-05-18 20:55:09.748+00	2026-04-29 07:39:01.394615+00
827	1095257007	anonymeone	Anonymeone	\N	t	none	\N	2026-04-29 16:11:33.813+00	2026-04-29 16:08:48.833306+00
730	5835410239	gatofil	J	\N	t	none	\N	2026-04-29 07:50:37.648+00	2026-04-29 07:49:34.490201+00
954	1246342721	Mawei3	Marin	\N	t	none	\N	2026-05-28 10:24:57.971+00	2026-04-30 12:37:57.149552+00
878	7366615855	Paritit6	Yoyo	\N	t	none	\N	2026-05-20 15:45:24.428+00	2026-04-29 19:59:50.495943+00
735	1857319298	Ali754883	Ali	\N	t	none	\N	2026-04-29 08:16:53.625+00	2026-04-29 08:16:02.670146+00
738	5071359414	woups7	Woups_7	\N	f	none	\N	2026-04-29 08:18:43.721+00	2026-04-29 08:18:43.617658+00
745	1012772575	Elmano03	el	\N	f	none	\N	2026-04-29 08:45:30.869+00	2026-04-29 08:45:30.748763+00
781	6183994447	BenDalio	Ben	\N	t	none	\N	2026-05-27 16:34:39.141+00	2026-04-29 12:24:17.085557+00
719	1214814272	bigzy77	Bigzy	\N	t	none	\N	2026-05-19 07:33:48.424+00	2026-04-29 07:25:08.815205+00
709	459295389	\N	Fabien	\N	t	none	\N	2026-04-29 12:32:26.158+00	2026-04-29 07:15:17.587546+00
750	1258651121	cz_venom	gazz_cz	\N	t	none	\N	2026-04-29 09:07:36.548+00	2026-04-29 09:07:05.809795+00
753	5238042581	carmelo933	Carmelo	\N	t	none	\N	2026-05-16 10:34:17.858+00	2026-04-29 09:33:22.853061+00
849	650624761	Larchitekte	Yo	\N	t	none	\N	2026-05-29 12:53:54.276+00	2026-04-29 17:11:45.67309+00
756	1628093798	laf2424	.	\N	t	none	\N	2026-04-29 09:43:11.554+00	2026-04-29 09:42:50.108883+00
830	888287022	\N	LilD	\N	t	none	\N	2026-06-02 00:34:59.649+00	2026-04-29 16:34:05.700246+00
791	1913616644	Karliterps	Karl	\N	f	none	\N	2026-04-29 12:54:42.097+00	2026-04-29 12:54:41.97634+00
856	1231264238	draculin91	Draculin	\N	f	none	\N	2026-04-29 17:33:20.815+00	2026-04-29 17:33:07.485162+00
795	646490552	Paolitoo	Paolito	\N	t	none	\N	2026-05-18 20:54:52.641+00	2026-04-29 13:08:21.782072+00
798	991183064	mkkexe7	Mkk	\N	t	none	\N	2026-05-21 15:00:19.403+00	2026-04-29 13:15:15.501818+00
728	5850457844	\N	Yusuf	\N	t	none	\N	2026-05-20 07:05:48.506+00	2026-04-29 07:42:07.772032+00
804	1053346373	Laskizz972	Laskizz	\N	t	none	\N	2026-04-29 14:25:55.514+00	2026-04-29 14:25:27.708618+00
807	1024778081	LucaTonyyy	Luca	\N	t	none	\N	2026-05-28 23:53:04.752+00	2026-04-29 14:32:10.341828+00
810	5790071361	CTUS_1	CTUS	\N	f	none	\N	2026-04-29 14:45:33.598+00	2026-04-29 14:45:33.384599+00
812	7603466275	Lekta6	Le	\N	f	none	\N	2026-04-29 14:47:10.82+00	2026-04-29 14:47:10.723043+00
835	1170807086	MyDoctor4	L	\N	t	none	\N	2026-04-29 16:55:42.75+00	2026-04-29 16:55:09.350757+00
815	5047715430	WhiteeBoutique	Whitee Shop	\N	t	none	\N	2026-04-29 15:09:50.914+00	2026-04-29 15:07:38.495358+00
860	1746203102	polak786	Polak	\N	t	none	\N	2026-05-23 15:33:30.258+00	2026-04-29 17:50:35.338505+00
863	2143124238	Saucydh	Saucydh	\N	f	none	\N	2026-04-29 18:06:49.607+00	2026-04-29 18:06:49.499478+00
841	5416813920	casparo95	Casparo	\N	t	none	\N	2026-05-20 09:50:34.348+00	2026-04-29 17:00:13.767862+00
838	8020394155	Crocrod1le	Crocrodile	\N	t	none	\N	2026-04-29 17:00:59.693+00	2026-04-29 16:59:49.43485+00
846	750599180	pas2shalom	Monsieur Pump	\N	t	none	\N	2026-04-29 17:10:56.301+00	2026-04-29 17:10:36.121539+00
882	8798860635	Blwsmk14000	Blowsmoke14	\N	f	none	\N	2026-04-29 20:14:49.962+00	2026-04-29 20:14:49.84839+00
894	8763585615	\N	Axel	\N	t	none	\N	2026-04-29 23:40:15.63+00	2026-04-29 23:38:54.201439+00
912	7696775202	\N	Fume ton j	\N	t	none	\N	2026-05-27 17:49:05.915+00	2026-04-30 00:34:25.310151+00
871	5505333586	Viko_Kz	Viko	\N	t	none	\N	2026-05-18 22:24:27.901+00	2026-04-29 19:14:02.221718+00
701	1336901089	FRITZ_THE_CAT	Fritz	\N	t	none	\N	2026-05-19 07:20:32.793+00	2026-04-29 06:56:45.944815+00
875	666753456	Lux_Cali999	LuxCLI999	\N	t	none	\N	2026-04-29 19:51:10.717+00	2026-04-29 19:50:54.119855+00
886	1967463580	g765480	Z	\N	t	none	\N	2026-04-29 20:46:22.131+00	2026-04-29 20:44:53.684135+00
890	5136445352	\N	Birk	\N	t	none	\N	2026-04-29 23:25:10.31+00	2026-04-29 23:12:16.185692+00
909	5159935787	kushmania75	Kush mania	\N	t	none	\N	2026-04-30 00:25:20.888+00	2026-04-30 00:24:18.104518+00
900	7033000723	looping1722	Looping17	\N	f	none	\N	2026-04-30 00:01:06.979+00	2026-04-30 00:00:38.981432+00
916	1785995865	BATMANdeuspi	BATMAN BLM	\N	t	none	\N	2026-04-30 00:50:19.74+00	2026-04-30 00:50:04.896899+00
919	5076852936	XC420W	XC420W	\N	t	none	\N	2026-05-18 23:37:15.907+00	2026-04-30 00:51:11.109555+00
922	7710731785	\N	Fiz	\N	t	none	\N	2026-05-19 05:25:05.946+00	2026-04-30 02:40:54.375779+00
927	1973550585	lahsba91	🙏🇩🇿	\N	t	none	\N	2026-04-30 03:47:46.151+00	2026-04-30 03:47:27.941518+00
930	1172081803	anonymous_jonh_doe	V	\N	t	none	\N	2026-05-19 18:59:33.762+00	2026-04-30 07:07:35.786891+00
933	1099795314	xbrtoiv	Yeet	\N	t	none	\N	2026-04-30 08:51:50.635+00	2026-04-30 08:15:31.4451+00
940	2078332183	\N	Sssss	\N	t	none	\N	2026-04-30 09:23:14.275+00	2026-04-30 09:22:42.328593+00
943	6468535329	\N	Kawa	\N	t	none	\N	2026-05-20 01:12:33.665+00	2026-04-30 09:29:34.751426+00
946	5575891421	elmoino	Quentin	\N	t	none	\N	2026-05-01 13:53:31.829+00	2026-04-30 10:44:27.972212+00
769	8579973631	\N	Tm	\N	t	none	\N	2026-05-10 06:09:30.834+00	2026-04-29 10:27:42.300309+00
952	1981876622	Shinobi1506	Shinobi	\N	t	none	\N	2026-04-30 12:38:02.215+00	2026-04-30 12:37:42.656754+00
906	7917055673	secretaireh2g	MaisonDuTerps33 🔥	\N	t	none	\N	2026-05-20 04:31:05.026+00	2026-04-30 00:21:36.819146+00
874	1322354332	krevette78	VitamineR	\N	t	none	\N	2026-05-18 20:54:55.006+00	2026-04-29 19:29:33.663733+00
686	7238801529	\N	Makha Ismael	\N	t	none	\N	2026-05-21 08:26:48.041+00	2026-04-29 06:19:10.615122+00
957	6525300212	Jaffar9395	Jaffar	\N	t	none	\N	2026-05-19 22:03:21.35+00	2026-04-30 12:57:12.51999+00
961	7166650492	picsou75x	Picxou75x	\N	t	none	\N	2026-05-19 20:12:13.646+00	2026-04-30 13:16:23.487344+00
1050	6720161012	\N	G.78	\N	f	none	\N	2026-04-30 22:03:05.343+00	2026-04-30 22:03:05.194502+00
964	6677700642	MYSHOPBZH	MYSHOPBZH🥇	\N	t	none	\N	2026-05-25 08:00:32.991+00	2026-04-30 13:26:14.792517+00
967	1397868034	darto956	darto956	\N	t	none	\N	2026-04-30 13:35:44.827+00	2026-04-30 13:33:50.488735+00
976	1334593538	guaava710	guavaa	\N	t	none	\N	2026-05-22 06:29:54.656+00	2026-04-30 13:43:33.474779+00
974	5758258328	\N	Mmaql'dndnfn	\N	t	none	\N	2026-04-30 13:44:43.067+00	2026-04-30 13:43:02.381161+00
981	1040182668	Jesusgerto	Vahalla2france	\N	t	none	\N	2026-05-23 10:52:09.023+00	2026-04-30 14:14:27.626723+00
1175	7591719330	Soma_LR	Soma	\N	t	none	\N	2026-05-02 16:56:24.895+00	2026-05-02 16:54:03.859929+00
988	5562381249	kiky1E1z	Kiyan	\N	t	none	\N	2026-04-30 15:03:24.799+00	2026-04-30 15:02:50.817071+00
991	2003190410	MrYu1929	Yu	\N	t	none	\N	2026-05-27 15:26:30.977+00	2026-04-30 15:08:34.747011+00
1229	8428037222	LejcleSs	Le J	\N	t	none	\N	2026-06-01 09:13:46.691+00	2026-05-07 06:38:18.437754+00
995	5138453360	eliaspvc	Elias	\N	t	none	\N	2026-04-30 15:34:30.595+00	2026-04-30 15:33:59.937051+00
1057	789610911	flo91p	Flo	\N	t	none	\N	2026-05-26 12:12:47.295+00	2026-04-30 23:56:58.050926+00
1180	1304610219	luffy0420	Luffy	\N	t	none	\N	2026-05-19 00:03:56.93+00	2026-05-02 17:25:34.614604+00
1002	8474694443	\N	Ahmed	\N	t	none	\N	2026-05-23 16:32:53.158+00	2026-04-30 15:59:37.068505+00
1060	5843242325	mess_zz	Mess_zzz	\N	t	none	\N	2026-06-01 01:08:28.239+00	2026-05-01 00:07:51.715026+00
1010	1073747806	so_bekka	B	\N	t	none	\N	2026-04-30 16:22:55.48+00	2026-04-30 16:22:35.90301+00
1105	967838823	matteog9	Matteo	\N	t	none	\N	2026-05-01 13:08:28.42+00	2026-05-01 13:03:45.427046+00
1016	8108713322	pazmoney59	paz	\N	t	none	\N	2026-05-31 11:45:59.708+00	2026-04-30 16:41:01.134852+00
1063	1468729037	\N	Z	\N	t	none	\N	2026-05-24 10:02:20.389+00	2026-05-01 00:12:44.907438+00
1019	1055744032	Aria_of_Sorrow	Type O	\N	t	none	\N	2026-04-30 16:42:50.018+00	2026-04-30 16:42:23.210285+00
1022	8601455632	\N	Ba	\N	t	none	\N	2026-04-30 16:56:41.428+00	2026-04-30 16:56:19.491668+00
1234	7823095141	\N	123	\N	t	none	\N	2026-05-23 12:52:35.188+00	2026-05-07 08:39:50.522308+00
1066	8284329150	\N	Future	\N	t	none	\N	2026-05-01 02:25:11.434+00	2026-05-01 02:24:51.507156+00
1288	1394072673	voel22	leov	\N	t	none	\N	2026-05-18 20:54:49.427+00	2026-05-08 03:49:42.491108+00
1032	777747749	malro_icc	Malro	\N	t	none	\N	2026-05-19 03:58:48.911+00	2026-04-30 19:45:29.491173+00
1071	8523852504	\N	Fonmalle	\N	t	none	\N	2026-06-01 05:02:15.53+00	2026-05-01 05:21:33.707731+00
1274	1448270230	UncleJunior75	UncleJunior75	\N	t	none	\N	2026-05-19 14:53:37.743+00	2026-05-07 18:35:50.166469+00
1074	6816838608	Alexsb27	Alex27	\N	t	none	\N	2026-05-26 22:16:05.432+00	2026-05-01 05:49:19.706215+00
1035	1001181789	slg3187	Oeoe	\N	t	none	\N	2026-05-24 16:06:32.905+00	2026-04-30 20:52:52.634816+00
1042	5876428481	Mk77telegram	Mk	\N	t	none	\N	2026-04-30 21:18:33.037+00	2026-04-30 21:17:44.529361+00
1025	8710912198	nhkhknkhn	nhk	\N	t	none	\N	2026-05-12 21:19:19.671+00	2026-04-30 18:02:08.701517+00
1249	1824345981	vz74ge	V	\N	t	none	\N	2026-06-01 14:07:02.455+00	2026-05-07 10:17:29.759731+00
1080	1439275088	Lucvzy	Lucvzy	\N	t	none	\N	2026-05-01 09:52:13.584+00	2026-05-01 09:42:56.328863+00
1118	1632949021	rico_mara	Ricoooo	\N	t	none	\N	2026-05-20 04:57:08.275+00	2026-05-01 16:56:07.63603+00
1083	1232666119	shakaluss	Shak	\N	t	none	\N	2026-05-19 19:14:01.97+00	2026-05-01 10:00:51.740452+00
1246	1490314358	\N	X	33766344701	t	none	\N	2026-05-31 09:56:53.355+00	2026-05-07 09:14:26.092655+00
1121	1111806109	Tocque	Tocqueville	\N	t	none	\N	2026-05-01 18:02:25.185+00	2026-05-01 18:02:07.623966+00
1086	1349873308	PSpeedman	P.Speedman	\N	t	none	\N	2026-05-20 22:12:42.983+00	2026-05-01 10:09:55.153122+00
1091	8538865918	\N	Le	\N	t	none	\N	2026-05-01 11:02:10.869+00	2026-05-01 11:01:48.570369+00
1196	5124330041	AkYra_87	TN	\N	t	none	\N	2026-05-18 22:47:08.205+00	2026-05-02 20:35:58.493919+00
1155	7615122828	\N	Toan	\N	t	none	\N	2026-05-01 23:54:36.205+00	2026-05-01 23:54:06.202063+00
1289	6388065370	\N	TB🍞	\N	t	none	\N	2026-05-31 01:05:39.091+00	2026-05-08 04:13:36.256287+00
1126	2134403430	\N	Anipoul	\N	t	none	\N	2026-05-01 19:33:01.444+00	2026-05-01 19:32:40.617807+00
1099	8311629779	\N	trojanpluggg	\N	t	none	\N	2026-05-01 11:42:45.12+00	2026-05-01 11:42:02.459821+00
1045	7080098662	Pizzato91	Malik	\N	t	none	\N	2026-05-19 15:44:12.903+00	2026-04-30 21:34:11.319121+00
986	6619631477	weeeey9227	We	\N	t	none	\N	2026-05-27 23:05:00.559+00	2026-04-30 14:54:33.641358+00
993	2020651388	erwyoda	Erw	\N	t	none	\N	2026-05-02 08:58:37.408+00	2026-04-30 15:12:14.916689+00
1102	1999964592	Fufuu420	Fufu	\N	t	none	\N	2026-05-01 20:20:27.391+00	2026-05-01 12:19:57.416808+00
1134	991846594	opp121212	Oppppp	\N	t	none	\N	2026-05-24 20:25:44.134+00	2026-05-01 21:11:17.353456+00
1183	1668495482	rs676	Dz	\N	t	none	\N	2026-05-24 00:01:05.419+00	2026-05-02 17:40:27.241182+00
1137	976260585	Theo0123	Theo	\N	t	none	\N	2026-05-24 21:12:33.333+00	2026-05-01 21:15:13.920615+00
1164	8527549071	ml2k57600	ML2K🦅💨	\N	t	none	\N	2026-05-20 21:05:15.226+00	2026-05-02 16:15:07.93+00
1146	5664999949	valoouupe	Valoouupe	\N	t	none	\N	2026-05-24 07:47:19.974+00	2026-05-01 23:05:39.067617+00
1143	1914595103	DTW_111	DTW	\N	t	none	\N	2026-05-21 15:40:20.017+00	2026-05-01 23:01:49.061387+00
1167	7884490632	\N	HMD	\N	f	none	\N	2026-05-02 16:39:06.858+00	2026-05-02 16:39:06.734742+00
1140	919708429	Will93100	Wil	\N	f	none	\N	2026-05-06 23:07:03.083+00	2026-05-01 21:53:27.156691+00
1169	5255767032	\N	E	\N	t	none	\N	2026-05-02 16:48:01.138+00	2026-05-02 16:47:22.78703+00
1188	7932179646	Dltnt7	.	\N	t	none	\N	2026-05-02 18:14:57.746+00	2026-05-02 18:14:14.180894+00
1013	7754463420	bobydeliveroo	BobyLaCali	\N	t	none	\N	2026-05-02 16:48:08.249+00	2026-04-30 16:35:22.30983+00
1194	8680966091	lfmedoc33	LUFFY 33 🏴‍☠️	\N	f	none	\N	2026-05-02 19:06:52.048+00	2026-05-02 19:06:51.911634+00
1077	8277557152	okkkmanny	Manny	\N	t	none	\N	2026-05-12 17:00:37.427+00	2026-05-01 09:21:15.902492+00
1052	505630355	\N	@RaiccaOff	\N	t	none	\N	2026-05-31 13:16:59.074+00	2026-04-30 22:13:46.863693+00
1257	5988305288	donfelicino	Donfelice93	\N	t	none	\N	2026-05-20 04:46:15.542+00	2026-05-07 11:03:59.822735+00
1220	8526478161	arnaud12355	Arnaud	\N	t	none	\N	2026-05-07 01:07:24.945+00	2026-05-07 01:04:19.235769+00
1262	8746023965	Furiefarm	Furie	\N	t	none	\N	2026-05-07 12:12:38.581+00	2026-05-07 12:12:00.238716+00
1266	1034558978	\N	B	\N	t	none	\N	2026-06-01 18:18:19.12+00	2026-05-07 13:26:40.472182+00
1273	1217448360	\N	\N	\N	t	none	\N	2026-05-07 15:54:17.815+00	2026-05-07 15:54:17.955069+00
1237	6846210060	Zzz00Zzz00Zzz00	E	\N	t	none	\N	2026-05-10 03:13:39.454+00	2026-05-07 08:57:21.433376+00
1281	1902623925	terps_addict	Terpz	\N	t	none	\N	2026-05-19 10:54:14.129+00	2026-05-07 23:27:36.592105+00
1284	8239478260	\N	yamine	\N	t	none	\N	2026-05-30 18:22:41.271+00	2026-05-08 00:08:55.60237+00
1291	8402898639	beubeu944	Benji	\N	t	none	\N	2026-05-21 14:52:14.722+00	2026-05-08 06:11:11.627796+00
1094	1804668211	Dr_Curt	Hugo	\N	t	none	\N	2026-05-29 14:25:37.317+00	2026-05-01 11:23:17.04947+00
970	8678696696	\N	Tario	\N	t	none	\N	2026-05-22 04:08:38.122+00	2026-04-30 13:41:48.913806+00
1296	7005029646	\N	Elisabeth	\N	t	none	\N	2026-05-20 14:06:00.279+00	2026-05-08 07:35:12.981103+00
1228	1344588666	Fatjunt20	fatjunt20	\N	t	none	\N	2026-05-18 21:32:31.311+00	2026-05-07 05:32:14.617481+00
1271	5206731768	ilexa35	Alex	\N	t	none	\N	2026-05-19 04:01:34.047+00	2026-05-07 14:31:44.129877+00
1280	993137941	\N	jamel transport	\N	f	none	\N	2026-05-22 20:20:22.622+00	2026-05-07 21:34:51.439615+00
1009	6879132535	pierro_fcp	PL	\N	t	none	\N	2026-05-27 03:22:10.145+00	2026-04-30 16:17:50.841709+00
1270	1110908314	kzmi21	OGPhx	\N	t	none	\N	2026-05-31 07:16:38.068+00	2026-05-07 14:06:40.110818+00
1299	5840607403	clebert44	Clement	\N	t	none	\N	2026-05-25 14:00:31.991+00	2026-05-08 11:17:53.10143+00
1531	6354361789	nino2811	Faz3	\N	f	none	\N	2026-05-13 00:15:44.059+00	2026-05-13 00:15:43.955476+00
1311	5310546556	\N	Tertuss	\N	t	none	\N	2026-05-19 17:13:15.601+00	2026-05-08 19:38:14.745018+00
1533	8328951430	leb7501	B Paris 🐻	\N	f	none	\N	2026-05-13 07:17:23.283+00	2026-05-13 07:17:23.16266+00
1320	8138258397	\N	Loki346	\N	f	none	\N	2026-05-09 10:28:41.661+00	2026-05-09 10:28:41.535567+00
1313	1419375538	Narelfire	Narelfire	\N	t	none	\N	2026-05-09 11:35:06.241+00	2026-05-08 21:38:33.902484+00
1414	6521986853	\N	Toto	\N	t	none	\N	2026-05-19 07:34:00.028+00	2026-05-11 15:16:29.342391+00
1522	826721439	keuspy	Keuspy	\N	t	none	\N	2026-05-19 17:17:57.801+00	2026-05-12 20:59:01.827141+00
1323	6850978993	\N	Palo	\N	t	none	\N	2026-05-09 11:36:26.453+00	2026-05-09 11:35:46.037275+00
1328	1105893135	freeslime222	Licy	\N	t	none	\N	2026-05-09 13:01:35.061+00	2026-05-09 13:00:44.23545+00
1332	5089345199	WakaFlockaFla	Waka	\N	f	none	\N	2026-05-09 15:11:01.835+00	2026-05-09 15:10:56.847082+00
1419	1211280290	Manif93	Manif	\N	t	none	\N	2026-05-19 23:09:11.822+00	2026-05-11 17:14:54.58534+00
1424	414994201	KissaSA4	KissaSA	\N	f	none	\N	2026-05-11 18:36:44.243+00	2026-05-11 18:36:44.065603+00
1335	1688397275	azerty01234567	Bubz	\N	t	none	\N	2026-05-09 15:25:12.729+00	2026-05-09 15:16:23.137+00
1426	807885966	kanetterd94	@Kanetterd94	\N	t	none	\N	2026-05-19 18:16:21.353+00	2026-05-11 19:41:56.661443+00
1427	8449186221	\N	Pista	\N	t	none	\N	2026-05-11 19:47:38.197+00	2026-05-11 19:47:06.086184+00
1345	8019584377	RAVENexeContact	Raven	\N	t	none	\N	2026-05-09 19:11:19.481+00	2026-05-09 19:10:40.152615+00
1350	7535420271	\N	CHaMPiGNØN	\N	f	none	\N	2026-05-09 23:25:16.18+00	2026-05-09 23:25:16.05781+00
1352	8377175942	\N	Mark	\N	f	none	\N	2026-05-10 00:12:51.589+00	2026-05-10 00:12:51.476021+00
1354	1109721836	anonymousift75	Daviso	\N	t	none	\N	2026-05-18 22:39:55.946+00	2026-05-10 00:14:09.397523+00
1365	5366781329	\N	\N	\N	t	none	\N	2026-05-10 12:03:24.681+00	2026-05-10 12:03:24.781071+00
1366	6332887016	\N	Fencer	\N	f	none	\N	2026-05-10 12:20:28.251+00	2026-05-10 12:20:28.115233+00
1303	7194109248	Aupif221	Aupif	\N	t	none	\N	2026-05-12 13:30:34.153+00	2026-05-08 13:38:52.143836+00
1368	6705963798	\N	Pistache	\N	t	none	\N	2026-05-30 10:12:11.97+00	2026-05-10 13:09:25.025917+00
1430	1191793054	Zeu6999	Loyyyy	\N	t	none	\N	2026-05-11 20:12:03.515+00	2026-05-11 20:11:47.056165+00
1371	1097317703	phasm0	Phasmo	\N	t	none	\N	2026-05-10 13:42:34.791+00	2026-05-10 13:42:14.63755+00
1654	6756843211	\N	Goat	\N	t	none	\N	2026-05-31 21:13:33.562+00	2026-05-15 09:23:33.143593+00
1384	8589837333	bluemagic1300	Blue	\N	f	none	\N	2026-05-10 17:31:13.618+00	2026-05-10 17:31:13.500864+00
1388	986156782	ermando99	Rnine	\N	t	none	\N	2026-05-27 19:24:15.698+00	2026-05-10 21:42:26.744889+00
1433	7835868332	leZmagrii212	Zmagrii212	\N	f	none	\N	2026-05-11 20:16:00.76+00	2026-05-11 20:16:00.613536+00
1392	1223892125	ben2sss	Ben	\N	t	none	\N	2026-05-18 21:00:45.493+00	2026-05-11 01:37:21.424722+00
1395	813527717	Rekta_Kozak	Rekta	\N	t	none	\N	2026-05-23 13:32:33.93+00	2026-05-11 09:41:13.799717+00
1398	998029933	blakrunt	Runt	\N	t	none	\N	2026-05-18 21:19:45.828+00	2026-05-11 10:11:46.193003+00
1401	5592215721	Hryhryyy	Hry	\N	t	none	\N	2026-05-19 07:38:35.332+00	2026-05-11 11:49:52.091158+00
1404	785710044	Mr_livre75	Mr.📥🧬	\N	t	none	\N	2026-05-11 11:53:45.085+00	2026-05-11 11:53:29.113545+00
1487	6920625981	Callmespace	BIG ONE	\N	t	none	\N	2026-05-29 01:46:58.208+00	2026-05-12 14:24:07.951978+00
1438	5240681207	\N	arthur	\N	t	none	\N	2026-05-11 21:03:55.853+00	2026-05-11 21:03:07.41844+00
1451	6528550359	\N	Lighter	\N	f	none	\N	2026-05-12 08:59:15.275+00	2026-05-12 08:59:15.093096+00
1457	1171382976	\N	NZ	\N	t	none	\N	2026-05-20 10:43:13.444+00	2026-05-12 11:04:23.32186+00
1610	791450782	Makatoussepas	Tymo	\N	t	none	\N	2026-05-31 08:46:58.486+00	2026-05-14 11:05:49.825783+00
1607	1586738409	elsmoky33	A	\N	t	none	\N	2026-05-19 20:14:19.768+00	2026-05-14 09:15:42.508464+00
1462	5186636685	loeuflateuf	Wan	\N	t	none	\N	2026-05-20 23:18:56.285+00	2026-05-12 12:07:24.703336+00
1465	5235947902	ia3131	Ian	\N	t	none	\N	2026-06-01 08:57:12.899+00	2026-05-12 12:07:34.563755+00
1569	7260510429	\N	Edgar 🧞‍♀️	\N	t	none	\N	2026-05-25 01:40:11.661+00	2026-05-13 16:00:44.600802+00
1501	998988679	mreznikm	m	\N	t	none	\N	2026-05-20 12:08:38.685+00	2026-05-12 14:38:50.477692+00
1482	5093458846	JustAx78	JustAx78	\N	t	none	\N	2026-05-28 16:33:23.613+00	2026-05-12 13:07:14.709067+00
1471	7917245551	plovdovxuli	F	\N	t	none	\N	2026-05-18 20:54:49.889+00	2026-05-12 12:30:44.105851+00
1476	5704497727	lowgrau	low	\N	f	none	\N	2026-05-12 12:45:06.696+00	2026-05-12 12:45:06.545149+00
1505	5372469097	Costenos60	Costeños	\N	t	none	\N	2026-05-20 21:52:43.388+00	2026-05-12 14:49:22.563276+00
1479	5096611572	\N	PARABELLUM	\N	t	none	\N	2026-05-12 13:03:01.712+00	2026-05-12 13:00:09.816324+00
1514	782393596	\N	\N	\N	t	none	\N	2026-05-12 16:46:01.162+00	2026-05-12 16:46:01.261918+00
1516	936239700	\N	K	\N	f	none	\N	2026-05-12 17:56:15.577+00	2026-05-12 17:54:52.457672+00
1567	1133177301	attrapemoi75	The GodF	\N	t	none	\N	2026-05-28 06:43:53.361+00	2026-05-13 15:19:58.995302+00
1309	556641974	lordtink	LordTink	\N	t	none	\N	2026-05-18 20:58:02.454+00	2026-05-08 18:59:16.122202+00
1545	5187084101	ouibnojour	Bonjour	\N	t	none	\N	2026-05-18 23:58:48.743+00	2026-05-13 11:45:24.343021+00
1497	6322771952	\N	Joe	\N	t	none	\N	2026-05-16 13:59:32.453+00	2026-05-12 14:37:56.083441+00
1540	5095971544	axlair5	Ax	\N	t	none	\N	2026-05-26 10:48:19.604+00	2026-05-13 10:31:39.280793+00
1527	7626514755	mat_you8	Mat	\N	t	none	\N	2026-05-12 21:03:16.383+00	2026-05-12 21:01:49.365296+00
1519	8555655217	\N	Pill	33630667865	t	none	\N	2026-06-02 00:15:32.98+00	2026-05-12 19:22:45.783595+00
1417	5753797878	V1w94	V1v	\N	t	none	\N	2026-05-26 07:35:26.657+00	2026-05-11 16:14:03.139926+00
1573	8367644361	st_christophe	Saint	\N	t	none	\N	2026-06-01 15:49:16.914+00	2026-05-13 20:34:59.039541+00
1559	7967902361	livraison13i	EL CHAPO 1️⃣3️⃣ OUVERT H24 ️	\N	t	none	\N	2026-05-19 00:53:24.356+00	2026-05-13 14:59:33.287053+00
1591	8271940840	unconu33	Vatos Locos	\N	t	none	\N	2026-05-14 04:14:21.408+00	2026-05-14 03:07:06.659894+00
1584	6779541191	\N	Amine	\N	t	none	\N	2026-05-13 22:55:08.737+00	2026-05-13 22:50:29.725973+00
1575	1601578963	ElDracoL	ElDrac	\N	t	none	\N	2026-05-13 20:38:23.432+00	2026-05-13 20:35:29.309395+00
1595	1983909253	JohnSnow244	John snow	\N	t	none	\N	2026-05-14 08:31:17.569+00	2026-05-14 05:54:40.926509+00
1587	831721247	BioGuera24	Bio	\N	t	none	\N	2026-05-21 15:26:23.738+00	2026-05-14 00:03:04.898419+00
1411	7718884170	bernersr	Bernie	\N	t	none	\N	2026-05-20 11:06:21.487+00	2026-05-11 14:49:33.837989+00
1622	8327952533	silliora	SILLIORA	\N	t	none	\N	2026-05-14 13:22:08.482+00	2026-05-14 13:21:51.708349+00
1628	6144408290	\N	Fpvs	\N	t	none	\N	2026-05-14 16:23:57.555+00	2026-05-14 16:23:14.212252+00
1632	5084628754	\N	Karim	33750054769	t	none	\N	2026-05-14 16:48:19.824+00	2026-05-14 16:47:27.730807+00
1636	1880699509	willykitoko	Willy	\N	t	none	\N	2026-05-14 17:52:37.069+00	2026-05-14 17:50:59.534436+00
1642	8368794730	standard_sovereign	☎️ Contact - Sᴏᴠᴇʀᴇɪɢɴ	\N	f	none	\N	2026-05-14 22:08:29.008+00	2026-05-14 21:22:08.655866+00
1640	5738030374	\N	Yu	\N	t	none	\N	2026-05-14 22:08:22.384+00	2026-05-14 21:16:54.8883+00
1649	5953308221	insanegrassconsumer	Insanegrassconsumer	\N	f	none	\N	2026-05-15 07:48:16.196+00	2026-05-15 07:48:16.083275+00
1651	8442169401	dino76s	DINO 7	\N	t	none	\N	2026-05-15 09:18:47.117+00	2026-05-15 09:18:20.193937+00
1435	8217413311	djnggggg	Djngggg	\N	t	none	\N	2026-06-01 13:45:06.865+00	2026-05-11 20:24:27.511002+00
1657	6926693709	lapolosh	Polosh	\N	t	none	\N	2026-05-28 10:51:32.068+00	2026-05-15 09:26:23.554848+00
1374	1318402244	Requin_lv	Lev	\N	t	none	\N	2026-05-25 18:52:15.575+00	2026-05-10 14:03:05.802896+00
1391	5765599943	\N	هواري	\N	t	none	\N	2026-05-19 10:42:04.98+00	2026-05-10 23:39:13.52964+00
1564	6154833691	sds75g	AA	\N	t	none	\N	2026-05-19 19:49:27.225+00	2026-05-13 15:13:38.050557+00
1660	1768044687	Niiasko	Niasko	\N	f	none	\N	2026-05-15 11:12:41.399+00	2026-05-15 11:11:59.583594+00
2086	7295209983	lancien92600	L'ancien Du 92	\N	t	none	\N	2026-05-19 19:08:34.229+00	2026-05-19 19:06:08.516998+00
1666	1258486113	\N	Nicolas	\N	f	none	\N	2026-05-15 11:53:59.458+00	2026-05-15 11:51:57.637857+00
2055	1573707634	Baba_Oreo	Popo	\N	t	none	\N	2026-05-19 18:12:04.187+00	2026-05-19 18:10:19.981993+00
1672	1478647663	wakenbake923	Bernard Tamis	\N	t	none	\N	2026-05-21 00:19:18.529+00	2026-05-15 14:01:35.651155+00
1681	6058476939	lz59991	59	\N	t	none	\N	2026-05-16 09:45:52.695+00	2026-05-16 09:45:34.537418+00
2230	5982248573	Max_Gabuzo	Max Gab	\N	t	none	\N	2026-05-30 10:50:49.476+00	2026-05-20 22:25:39.873281+00
1687	5017737104	\N	Koko 🤙🏿	\N	t	none	\N	2026-05-16 10:39:34.65+00	2026-05-16 10:38:28.480073+00
1761	5850802833	Redpropaganda	🐺	\N	t	none	\N	2026-05-17 07:45:19.695+00	2026-05-17 07:44:55.239116+00
2060	5289011649	\N	Lishon	\N	f	none	\N	2026-05-19 18:14:13.732+00	2026-05-19 18:14:13.618802+00
1697	1118075311	leoducra	Léo	\N	t	none	\N	2026-05-23 18:54:58.328+00	2026-05-16 14:38:25.171546+00
1694	6169218791	\N	Nouf	\N	t	none	\N	2026-05-16 14:24:33.685+00	2026-05-16 14:23:56.57299+00
1807	8014951381	\N	Tretor	\N	t	none	\N	2026-05-17 12:27:53.072+00	2026-05-17 12:26:57.734615+00
1737	5603628717	sagadouklesilesrpz	sagadouk	\N	t	none	\N	2026-05-21 08:07:19.359+00	2026-05-17 05:39:04.156383+00
1701	5940591160	JuggIt00	Gustavo	\N	f	none	\N	2026-05-16 14:52:04.717+00	2026-05-16 14:52:04.611975+00
1765	1402861688	Aloua06	Madeleine 06	\N	t	none	\N	2026-05-30 18:25:45.387+00	2026-05-17 08:12:05.959703+00
1707	5062595587	OuiniLourson	Le big E	\N	t	none	\N	2026-05-16 23:34:52.65+00	2026-05-16 23:34:07.613563+00
1710	5146846565	\N	Jean	\N	f	none	\N	2026-05-16 23:56:55.093+00	2026-05-16 23:56:54.966948+00
1712	5049240817	LebronJames3	Lebron james✌🏼	\N	f	none	\N	2026-05-17 00:01:12.586+00	2026-05-17 00:01:12.48078+00
1714	908405208	neliel_smk	Neliel	\N	t	none	\N	2026-05-17 00:20:43.331+00	2026-05-17 00:20:12.788806+00
1768	7781742532	WinnieThePooh64	M	\N	f	none	\N	2026-05-17 08:13:57.71+00	2026-05-17 08:13:57.607808+00
1718	8314699706	WikiContact	CONTACT	\N	f	none	\N	2026-05-17 00:47:13.411+00	2026-05-17 00:47:13.290121+00
1721	1252063155	Skorp9G	Skorp	\N	t	none	\N	2026-05-17 00:51:05.75+00	2026-05-17 00:50:29.399778+00
1724	6537023213	\N	Mstreize	\N	f	none	\N	2026-05-17 01:18:48.81+00	2026-05-17 01:18:48.698069+00
2145	1377385894	kyky2bond	Wewe	\N	t	none	\N	2026-05-21 20:45:55.93+00	2026-05-20 08:09:23.53705+00
1732	6012429776	amene_baqi	Amene	\N	f	none	\N	2026-05-17 02:20:10.112+00	2026-05-17 02:20:09.96105+00
1819	1069819869	Guirri143	WUHAAAN	\N	t	none	\N	2026-05-19 05:37:54.603+00	2026-05-17 13:58:46.596834+00
1770	7658455755	atmoss420	ATMOS.420	\N	t	none	\N	2026-05-23 12:07:27.579+00	2026-05-17 08:39:46.001165+00
1738	6289010870	\N	JustR	\N	t	none	\N	2026-05-20 18:58:27.497+00	2026-05-17 05:56:23.196457+00
2178	7059287721	\N	Fllk	\N	t	none	\N	2026-05-23 17:50:20.536+00	2026-05-20 12:17:22.410419+00
2189	6296677947	Effixd	Effix	\N	t	none	\N	2026-06-01 14:39:04.69+00	2026-05-20 15:13:48.931519+00
1746	8707864025	Jibzbread	Jibz	\N	t	none	\N	2026-05-17 06:26:10.286+00	2026-05-17 06:25:39.648469+00
1749	1458851567	Ghoostz	Ghoost	\N	t	none	\N	2026-05-24 10:29:55.165+00	2026-05-17 06:35:31.899394+00
1753	1058285599	\N	kb	\N	f	none	\N	2026-05-17 07:31:21.43+00	2026-05-17 07:31:21.268478+00
1815	1793301080	Nishy420	Nishy	\N	f	none	\N	2026-05-17 13:28:13.186+00	2026-05-17 13:27:34.755098+00
1755	5201868442	\N	Dox	\N	t	none	\N	2026-05-17 07:34:00.449+00	2026-05-17 07:33:43.599688+00
2068	6225854948	\N	Toto	\N	t	none	\N	2026-05-19 18:32:25.915+00	2026-05-19 18:31:35.204724+00
1781	1202067974	saza1993	Saz	\N	t	none	\N	2026-05-17 09:06:12.182+00	2026-05-17 09:05:55.00106+00
1784	7011230175	Heyrichou	HeyRichou	\N	t	none	\N	2026-05-17 09:24:10.508+00	2026-05-17 09:22:55.247282+00
2077	1818292729	formyzazaa	4MYZAZA	\N	f	none	\N	2026-05-19 18:37:20.317+00	2026-05-19 18:37:20.218227+00
1789	7845977383	the_king22222	o	\N	t	none	\N	2026-05-17 09:43:05.492+00	2026-05-17 09:42:36.213689+00
2079	7168033790	Kik7405	Kik	\N	f	none	\N	2026-05-19 18:39:50.225+00	2026-05-19 18:39:50.116267+00
1795	8326669248	\N	Mm	\N	t	none	\N	2026-05-17 10:47:08.885+00	2026-05-17 10:46:32.148187+00
1825	8562339588	Jmesia	J	\N	t	none	\N	2026-05-17 14:13:42.597+00	2026-05-17 14:13:18.050374+00
1801	7035184160	ittttts	It0	\N	f	none	\N	2026-05-17 11:16:48.471+00	2026-05-17 11:16:48.299861+00
1804	5532299093	LXlusive	L	\N	t	none	\N	2026-05-17 12:19:08.595+00	2026-05-17 12:18:53.966115+00
1787	6242725022	Tom_resval	Tom	\N	t	none	\N	2026-05-19 10:42:24.022+00	2026-05-17 09:28:09.864099+00
1758	1160417368	\N	Chris	\N	t	none	\N	2026-05-19 14:31:46.914+00	2026-05-17 07:39:51.556698+00
1734	5849658543	Piskorette_laboulette	Piskorette_laboulette	\N	t	none	\N	2026-05-17 15:16:43.791+00	2026-05-17 03:48:00.478339+00
1834	881949530	AON66X	noxii	\N	f	none	\N	2026-05-17 15:23:10.288+00	2026-05-17 15:23:10.13437+00
2081	2020028096	\N	Jojox	\N	t	none	\N	2026-05-19 18:53:00.308+00	2026-05-19 18:52:16.890073+00
1679	1389049886	franco_93	Franco	\N	t	none	\N	2026-05-18 21:41:08.368+00	2026-05-16 05:23:16.066724+00
1798	6972952103	H4RDLUCK	~H4RDLUCKKKKKKK	\N	t	none	\N	2026-05-19 14:56:27.194+00	2026-05-17 10:51:37.21308+00
1773	6890805126	pejics	Soajcs	\N	t	none	\N	2026-05-18 22:16:45.175+00	2026-05-17 08:58:31.357822+00
1828	1101419465	DenzelRaphy945	Denzel	\N	t	none	\N	2026-05-18 22:46:32.173+00	2026-05-17 14:26:38.880763+00
1690	8712703749	amiralbahr	AMIRAL	\N	t	none	\N	2026-05-19 16:52:57.261+00	2026-05-16 10:59:38.322742+00
1776	5679569535	TITO94290	Tito	\N	t	none	\N	2026-05-21 17:02:51.659+00	2026-05-17 09:00:24.622735+00
2097	1792779856	\N	flashpedro	\N	f	none	\N	2026-05-19 19:24:44.492+00	2026-05-19 19:24:44.325406+00
2052	5812568381	GraciebarraR	Royce	\N	t	none	\N	2026-05-19 18:06:53.695+00	2026-05-19 18:05:37.910237+00
2147	1031181882	zzlaa9	Amne91pi	\N	f	none	\N	2026-05-20 08:11:29.218+00	2026-05-20 08:11:29.073769+00
1792	8122153745	\N	Djo	\N	t	none	\N	2026-05-19 21:14:17.929+00	2026-05-17 09:53:22.95201+00
2169	8760730188	ImZeub	ImZeub	\N	t	none	\N	2026-05-20 11:51:26.867+00	2026-05-20 11:46:34.347862+00
2065	8387408964	Zzz0101101	Gg	\N	t	none	\N	2026-05-21 14:17:26.491+00	2026-05-19 18:26:10.358232+00
2125	7736998265	que_le_gas420	🎖️CAPTAINE🎖️	\N	t	none	\N	2026-05-20 03:42:28.266+00	2026-05-20 03:42:01.569056+00
2136	1220145076	sitch2307	sitch	\N	t	none	\N	2026-05-22 06:04:50.036+00	2026-05-20 07:20:05.109098+00
2143	6697783643	\N	Kingkok	\N	f	none	\N	2026-05-20 08:00:50.324+00	2026-05-20 08:00:50.144338+00
1730	8029200168	Users_dry	Users	\N	t	none	\N	2026-05-25 15:15:05.685+00	2026-05-17 02:12:34.004249+00
2182	6705798185	declinate	C.	\N	t	none	\N	2026-05-20 21:18:08.625+00	2026-05-20 14:01:31.644225+00
2191	5647451258	kutz911	CleK🍫🌳🥬🌿	\N	t	none	\N	2026-05-20 15:14:15.941+00	2026-05-20 15:13:58.37177+00
1741	5790020666	zegtoon	gtoon	\N	t	none	\N	2026-06-01 14:08:50.551+00	2026-05-17 06:04:47.127941+00
2161	5505439131	Beyonceyy	Moustacho	\N	t	none	\N	2026-05-20 18:48:10.162+00	2026-05-20 10:33:31.27391+00
2201	5077128941	nesko972	Nesko	\N	t	none	\N	2026-05-20 16:14:39.636+00	2026-05-20 15:50:50.116521+00
2195	8797150152	\N	Igor	\N	t	none	\N	2026-05-30 15:43:48.579+00	2026-05-20 15:15:51.62335+00
2239	973892380	Ladouille16	La Douille	\N	f	none	\N	2026-05-20 23:56:43.006+00	2026-05-20 23:56:42.841303+00
2224	7478636656	\N	Lolo	\N	t	none	\N	2026-05-21 00:17:12.288+00	2026-05-20 21:32:46.57938+00
2248	1973944130	h_o_n_d_aa	Moi	\N	t	none	\N	2026-05-21 07:39:58.573+00	2026-05-21 07:39:47.345981+00
2259	1683416698	vigilipere	Vigilipegere	\N	t	none	\N	2026-05-21 10:10:11.176+00	2026-05-21 10:09:22.434222+00
2271	8073598934	\N	K	\N	t	none	\N	2026-05-21 12:25:55.461+00	2026-05-21 12:24:40.951144+00
1728	7305001136	MichelCatapoulpe	Michel🐙	\N	t	none	\N	2026-05-21 13:14:44.099+00	2026-05-17 01:37:12.495518+00
2275	8730469083	\N	CPASMOI9560	\N	f	none	\N	2026-05-25 10:57:06.891+00	2026-05-21 12:38:43.375898+00
1833	1173263264	Mwan_tele	🦴 mwan🦴	\N	t	none	\N	2026-05-28 21:05:37.368+00	2026-05-17 15:17:26.2841+00
2432	1031553325	scakne92	Scakne	\N	t	none	\N	2026-05-24 10:41:42.566+00	2026-05-24 10:39:59.630058+00
2278	1164317476	TapeTonCrane	Zlf	\N	t	none	\N	2026-05-21 12:54:06.874+00	2026-05-21 12:53:42.330543+00
2465	5283368982	caliVtn	a	\N	t	none	\N	2026-05-25 20:19:45.552+00	2026-05-24 17:47:11.648095+00
2427	6029511609	\N	Brunei	\N	t	none	\N	2026-05-24 10:57:03.872+00	2026-05-24 10:29:16.361255+00
2289	5000113049	CG_1808	G	\N	t	none	\N	2026-05-21 14:17:51.358+00	2026-05-21 14:17:14.563469+00
2729	5435230800	moustichou_kh	Moustichou	\N	t	none	\N	2026-05-29 12:42:36.187+00	2026-05-29 12:42:08.847023+00
2596	5828905155	code974	Plastic	\N	t	none	\N	2026-05-27 10:25:33.14+00	2026-05-27 10:19:22.873812+00
2439	1185409585	\N	Anto	\N	t	none	\N	2026-05-24 13:50:44.579+00	2026-05-24 13:50:29.294146+00
2317	7967444570	Mister_o_o_75	Mister	\N	t	none	\N	2026-05-21 20:06:27.01+00	2026-05-21 20:05:36.882404+00
2539	1111894802	cool0210	ALE	\N	t	none	\N	2026-05-25 23:20:33.014+00	2026-05-25 23:20:06.049932+00
2444	1663312134	SmartMovesOnly	Lu	\N	t	none	\N	2026-05-24 14:44:43.622+00	2026-05-24 14:43:50.456681+00
2706	6581185570	pepito_19	Loris	\N	t	none	\N	2026-05-28 20:41:23.509+00	2026-05-28 19:58:07.370087+00
2332	5154650662	EssenceDeFoutre	Thomas	\N	t	none	\N	2026-05-22 04:01:06.194+00	2026-05-22 04:00:02.842874+00
2447	7847649476	isidoremn	Isidore	\N	t	none	\N	2026-05-24 14:48:23.562+00	2026-05-24 14:47:54.569602+00
2345	8541807866	logme_bozo	notme	\N	t	none	\N	2026-05-22 08:11:21.16+00	2026-05-22 08:10:37.038426+00
2697	1231148876	jabzoo	Jabzoo	\N	t	none	\N	2026-05-28 22:10:48.725+00	2026-05-28 16:58:49.228098+00
2350	8594265725	\N	Robinson	\N	t	none	\N	2026-05-22 08:42:01.126+00	2026-05-22 08:41:18.172117+00
2600	1075382416	Massimo77778	Mvssim0	\N	t	none	\N	2026-05-27 10:56:18.623+00	2026-05-27 10:55:48.407811+00
2354	2143461208	\N	lucius	\N	t	none	\N	2026-05-22 10:33:18.982+00	2026-05-22 10:25:26.820024+00
2675	5030973533	QGTPL	なまさ	\N	t	none	\N	2026-05-28 12:05:59.599+00	2026-05-28 12:05:20.327329+00
2360	5048515200	\N	noah	\N	t	none	\N	2026-05-22 12:19:16.365+00	2026-05-22 12:18:55.272416+00
2363	8639979267	LeJackal	Le Jackal	\N	f	none	\N	2026-05-22 12:54:56.098+00	2026-05-22 12:54:55.883604+00
2323	1389793271	noto139	Kibana	\N	t	none	\N	2026-05-22 13:10:14.41+00	2026-05-21 21:59:01.957835+00
2454	8174014671	\N	Thedoctor	393336885592	t	none	\N	2026-05-24 17:16:24.061+00	2026-05-24 17:14:32.194514+00
2295	8824987733	\N	Mélanie	\N	f	none	\N	2026-05-29 10:23:22.741+00	2026-05-21 14:28:20.381287+00
2542	1132027216	laazy_xix	Amr	\N	t	none	\N	2026-05-26 00:25:23.407+00	2026-05-26 00:21:19.359263+00
2366	1816709928	Dumbooooooo	Dumbo	\N	t	none	\N	2026-05-22 14:04:28.997+00	2026-05-22 13:55:02.533131+00
2603	6675164771	AlexRebstock	B	\N	t	none	\N	2026-05-27 11:23:00.954+00	2026-05-27 11:20:57.207136+00
2373	767698410	venum_7	Venum	\N	t	none	\N	2026-05-22 20:02:09.342+00	2026-05-22 19:49:39.621412+00
696	1959828159	wakeupslaya	shelikesbottega	\N	t	none	\N	2026-05-24 19:25:27.571+00	2026-04-29 06:36:40.989408+00
2471	7930011620	\N	G8	\N	f	none	\N	2026-05-24 20:04:20.036+00	2026-05-24 20:04:19.91731+00
2548	1200423209	Judgedred	Judge	\N	t	none	\N	2026-05-29 13:34:50.232+00	2026-05-26 00:30:12.435339+00
2396	393622137	Melonade75	Cyril	\N	t	none	\N	2026-05-23 10:35:59.936+00	2026-05-23 10:29:10.006113+00
2403	5012897833	Raoze44	Raoze	\N	f	none	\N	2026-05-23 11:42:20.462+00	2026-05-23 11:42:20.350089+00
2473	6978140001	\N	🐉	\N	t	none	\N	2026-05-24 20:16:22.283+00	2026-05-24 20:16:05.190931+00
2414	1267733457	nadnad677	Nad	\N	t	none	\N	2026-05-23 17:22:59.113+00	2026-05-23 17:22:01.936274+00
2553	5379385926	RaphoU444	Moussqueteh 🤺😶‍🌫️	\N	t	none	\N	2026-05-26 08:51:27.37+00	2026-05-26 08:50:44.308658+00
2606	8172292734	fpleen	🕷️	\N	t	none	\N	2026-05-27 11:53:32.138+00	2026-05-27 11:27:09.19588+00
2482	5027700400	pred93	Pred60	\N	t	none	\N	2026-05-25 01:26:08.036+00	2026-05-25 01:24:54.128684+00
2565	2038183233	dprorsum	Lucas	\N	t	none	\N	2026-05-26 12:53:33.349+00	2026-05-26 12:49:50.500931+00
2499	6416614719	\N	AK78	\N	t	none	\N	2026-05-25 11:11:18.968+00	2026-05-25 11:03:35.200368+00
2568	6626982827	\N	S	\N	f	none	\N	2026-05-26 16:36:21.026+00	2026-05-26 16:35:18.855358+00
2504	7249734534	\N	Kayas	\N	t	none	\N	2026-05-25 12:41:45.843+00	2026-05-25 12:41:15.61651+00
2301	6230708754	\N	Buildozerre	\N	t	none	\N	2026-05-26 17:11:01.996+00	2026-05-21 15:22:31.599273+00
2507	6165869843	ggwhole	Tuck$	\N	t	none	\N	2026-05-25 13:38:35.718+00	2026-05-25 13:38:13.498173+00
2512	8776692924	\N	Zerzer	\N	t	none	\N	2026-05-25 15:08:34.142+00	2026-05-25 14:50:04.761101+00
2572	1903491296	Raphael_djlg	Rd sous zaza	\N	t	none	\N	2026-05-26 18:05:00.247+00	2026-05-26 18:04:17.921595+00
2526	1327289245	Naruto0710	Naruto	\N	t	none	\N	2026-05-25 18:57:18.774+00	2026-05-25 18:55:42.085712+00
2575	8065853340	\N	Kadhafils	\N	f	none	\N	2026-05-26 20:03:41.925+00	2026-05-26 20:03:41.801923+00
2610	1318240714	\N	Mt	\N	t	none	\N	2026-05-27 12:21:30.119+00	2026-05-27 12:21:13.080254+00
2463	840481523	Tom9422	Tom	\N	t	none	\N	2026-05-28 17:50:19.982+00	2026-05-24 17:42:43.296752+00
2583	8893185377	\N	Sambro	\N	f	none	\N	2026-06-01 13:54:04.966+00	2026-05-27 03:12:48.072716+00
2615	1054469477	DR22DT	D	\N	t	none	\N	2026-05-27 13:01:47.591+00	2026-05-27 13:00:57.483033+00
2387	6024402872	\N	erwann	\N	t	none	\N	2026-05-27 04:25:06.792+00	2026-05-23 09:26:13.486738+00
2592	1110861005	TiMaLR	Timal	\N	f	none	\N	2026-05-27 06:36:05.294+00	2026-05-27 06:36:05.171207+00
2329	7826195401	DDshop8z	DD Shop 80	\N	t	none	\N	2026-05-28 18:23:32.811+00	2026-05-22 02:32:55.449027+00
2622	1425280712	Pocpocus	Pocpoc	\N	t	none	\N	2026-05-27 14:33:33.832+00	2026-05-27 14:33:03.434636+00
2625	1203760713	\N	Zap	\N	f	none	\N	2026-05-27 14:51:29.762+00	2026-05-27 14:51:29.633762+00
2633	535322249	Lozanzaro	Massimo Decimo Meridio	\N	f	none	\N	2026-05-27 15:55:36.222+00	2026-05-27 15:55:36.039674+00
2646	5412255120	Mehdz75	Mehdi	\N	t	none	\N	2026-05-27 22:06:33.438+00	2026-05-27 21:38:56.617613+00
2683	8574915930	\N	Ludo	\N	t	none	\N	2026-05-28 13:22:13.342+00	2026-05-28 13:21:02.501484+00
2655	7792828861	jp538915	Jean	\N	t	none	\N	2026-05-27 23:26:32.761+00	2026-05-27 23:26:18.997739+00
2679	871709703	Jbroda85	Jbroda	\N	t	none	\N	2026-05-28 13:51:36.416+00	2026-05-28 13:13:44.63489+00
2644	1175359618	\N	Karim	\N	t	none	\N	2026-05-27 23:57:34.743+00	2026-05-27 21:34:40.990621+00
2641	8037854441	\N	Karim	\N	t	none	\N	2026-05-28 02:02:34.276+00	2026-05-27 21:27:07.149819+00
2724	1446020596	paulettezerr	paulette	\N	t	none	\N	2026-05-29 11:53:07.213+00	2026-05-29 11:52:26.353292+00
2703	6657193482	maychu08	Mayur	\N	t	none	\N	2026-05-28 19:55:13.787+00	2026-05-28 19:54:53.686447+00
2690	2072215671	kayxil	Kayxil	\N	t	none	\N	2026-05-28 14:11:30.733+00	2026-05-28 14:11:07.602179+00
2630	1523207813	lezarmann5	Servietsky	\N	t	none	\N	2026-05-28 16:49:45.314+00	2026-05-27 15:44:37.098094+00
2719	1190457624	Spatov	Spatov	\N	t	none	\N	2026-05-29 10:36:27.023+00	2026-05-29 10:36:11.189505+00
2745	8382167843	\N	ladeb	\N	f	none	\N	2026-05-29 16:04:30.75+00	2026-05-29 16:04:30.62432+00
2732	5093207562	huskypapi	yn	\N	t	none	\N	2026-05-29 12:43:12.011+00	2026-05-29 12:42:49.533945+00
2747	1486491924	\N	Dylan	\N	f	none	\N	2026-05-29 19:41:48.965+00	2026-05-29 19:41:48.82937+00
2749	5332638485	tobertoile	GG	\N	t	none	\N	2026-05-30 15:35:22.292+00	2026-05-29 20:04:46.945826+00
2805	7022615227	Twiter13	Hakimi13	\N	f	none	\N	2026-05-31 12:31:11.358+00	2026-05-31 12:31:11.175506+00
2776	6045395911	\N	Poopo17	\N	t	none	\N	2026-05-30 16:50:48.473+00	2026-05-30 16:50:17.044867+00
2817	7884420400	\N	Gazz	33745164313	t	none	\N	2026-05-31 13:23:44.532+00	2026-05-31 13:22:44.280366+00
2822	359098242	yznek	Yznek	\N	t	none	\N	2026-05-31 13:44:52.802+00	2026-05-31 13:41:58.227438+00
2768	8785284438	\N	CPASMOI	\N	t	none	\N	2026-05-31 15:55:14.172+00	2026-05-30 14:02:34.427376+00
2827	7049084197	shoplifter911	ShopLiftingEveryday	\N	t	none	\N	2026-05-31 13:59:30.099+00	2026-05-31 13:59:07.98888+00
2837	6882634311	Pikenfer	Pilenfer	\N	t	none	\N	2026-05-31 16:52:22.667+00	2026-05-31 16:50:09.872708+00
2286	402192328	Lelouppp	Lelouppp	\N	t	none	\N	2026-06-01 02:13:43.189+00	2026-05-21 14:13:39.510947+00
2841	7232342109	\N	Amsterdam	\N	t	none	\N	2026-05-31 17:55:23.949+00	2026-05-31 17:54:43.977754+00
2869	1439839671	mabrvi	Mathis	\N	t	none	\N	2026-06-01 13:17:40.238+00	2026-06-01 13:16:56.421373+00
2866	5660923437	muadib19	19muadib	\N	t	none	\N	2026-06-01 13:26:10.841+00	2026-06-01 13:15:43.870791+00
2885	6504465751	\N	Jad	\N	t	none	\N	2026-06-01 14:45:11.253+00	2026-06-01 14:44:16.422982+00
2888	5702634053	pp913	P	\N	t	none	\N	2026-06-01 14:55:47.996+00	2026-06-01 14:55:27.397089+00
1114	6915378444	RealQualityControl	😶‍🌫️	\N	t	none	\N	2026-06-01 23:52:33.723+00	2026-05-01 16:00:57.604021+00
2906	5546469103	\N	Rod	\N	t	none	\N	2026-06-02 03:02:49.48+00	2026-06-02 02:57:57.029766+00
2910	123456789	\N	\N	\N	f	none	\N	2026-06-22 14:30:47.585+00	2026-06-22 14:30:47.846448+00
2911	8762784967	richard91a	Riri	\N	f	none	\N	2026-06-23 15:01:47.812+00	2026-06-22 15:06:24.883263+00
\.


--
-- Data for Name: brands; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.brands (id, name, created_at) FROM stdin;
8beefa63-ffcd-418a-ba17-0151f24b2f27	DOJA	2026-05-06 21:55:35.657969+00
864bfd0f-39c2-4dc2-8e74-f9decd4157b9	ELEMENTRA LABS 🇺🇸	2026-05-13 00:05:16.852974+00
fa924f0c-744a-4195-b854-8c6af972c58f	DRYTECH X GOLDEN FARM 	2026-05-13 00:05:23.795512+00
d12eac2a-b0ac-4c65-9daa-6fc3fffc90c0	CONCRET FARM 	2026-05-13 00:05:33.023046+00
8ef00cdb-c664-418b-b77c-8d86961b719b	SAVASTANO FARM 	2026-05-13 00:05:41.126927+00
cf24d158-08f8-4845-832a-5535aabd1176	MELTING FARM 	2026-05-13 00:05:46.423633+00
d606bbcf-660e-4cd6-bf35-7a75194b830c	FRUTATECH FARM	2026-05-13 00:05:56.929674+00
d025b59c-e9d9-4891-b184-7ec657e0ad16	CALI USA 🇺🇸 	2026-05-13 00:06:09.650413+00
32a837ab-07da-4d2b-a6ef-dd5f5a6d5554	CALISPAIN 🇺🇸🇪🇸	2026-05-13 00:06:25.317703+00
3187af9e-382c-4eac-ad18-762084a14f31	ESPAGNOL 🇪🇸	2026-05-13 00:06:42.348315+00
047ed873-0ad0-4620-900e-9c54ebdf6199	HOLLANDAISE 🇳🇱	2026-05-13 00:06:51.47337+00
af3fcc87-c6e8-40ea-8fe5-f85800278b03	POCHETTE SUPRISES 	2026-05-13 00:06:58.566+00
ce7ba923-b0bd-4217-982d-32497ddd34a6	NO FARM 	2026-05-13 00:07:05.183109+00
8fcdfde5-03e8-43de-af4a-93edb11ffbea	HASH FORCE ONE 🇺🇸	2026-05-13 00:09:18.25931+00
161fae8a-4884-47de-a9e4-415301d30eb6	VAPE PEN 	2026-05-13 00:09:57.499644+00
1a38ff25-5283-4748-a71a-e6aab38e370a	VAPE PACKWOOD 	2026-05-13 00:10:02.469448+00
36febc48-4908-4681-8c4f-6a9712a1cb1f	SERINGUE THC 	2026-05-13 00:10:07.317423+00
d01dcc33-ef20-458c-afe9-938f3b209891	DOCTOR FRENCH X VENOM 	2026-05-13 00:10:34.122144+00
b29fabfc-40cd-42e5-b0ed-a486dae943e6	BAD BERRED FARM 	2026-05-13 00:10:40.111213+00
70b4e0c2-d0d2-4b48-ac5b-39d4b699bf41	MELT MANIAC BY DOCTOR FRENCH 	2026-05-13 00:10:48.869394+00
37ab21d0-38b4-400a-85ce-3cfb5cf6f167	THE HIDDEN FARM 	2026-05-13 00:11:39.669737+00
8955dcfe-bbc6-48f4-a811-6fca03e4866e	RECHARGE VAPE 	2026-05-13 00:11:48.729095+00
e1358a45-d1ea-4c6a-a691-21a45c8a6ea5	RESIN WAX 🇺🇸	2026-05-13 00:12:43.960203+00
42edfc06-e1fa-4893-8a9b-d5fd82b05124	LIVE ROSIN 1ST WASH 	2026-05-13 00:12:51.081007+00
0862c9c0-fe00-49b3-9ccf-fa18a5b68666	xlax	2026-06-23 13:09:49.823058+00
\.


--
-- Data for Name: categories; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.categories (id, name, type, created_at, display_order) FROM stdin;
c2f37a71-039f-4cf0-8fdf-4ba0f8542e62	STATIC USA 🇺🇸 	delivery	2026-04-16 13:16:56.709391+00	0
06f4b8f9-1643-4444-a57f-233ad2f67e62	WPFF USA 🇺🇸 	delivery	2026-04-16 13:16:47.659048+00	1
6039659c-a0fd-476f-9fd5-b159518c0e1b	STATIC SIFT 🇲🇦	delivery	2026-04-16 13:18:25.123769+00	2
e6200d34-5234-44db-a5be-c9f1dff3a05b	FRESH FROZEN PREMIUM 🇲🇦	delivery	2026-04-16 13:19:34.244932+00	3
2b6c81a7-9106-47ec-89d9-67aa7d7e268a	FROZEN SIFT 🇲🇦	delivery	2026-04-16 13:18:31.929503+00	4
6a2d21cf-310f-411d-be61-ec6d23417e3f	DRYSIFT 120U 🇲🇦	delivery	2026-04-16 13:19:08.211205+00	5
e200050b-4e0b-4864-8e44-a731e716019a	DRYSIFT 90U 🇲🇦	delivery	2026-04-16 13:25:01.352482+00	6
155d2c4b-0eed-44fe-bd0e-29a70d954fdc	DRYSIFT 45U 🇲🇦	delivery	2026-04-16 13:22:44.655732+00	7
022fd9dc-6e24-418e-a3ab-7c02a4e36923	LA MOUSSE 🇲🇦	delivery	2026-04-16 13:23:02.569537+00	8
a1d0ae89-2151-4aa5-a0af-38040acce941	VAPE PEN PACKWOOD 	delivery	2026-04-16 13:23:44.193641+00	9
e1c3ea04-bcef-4466-b9d4-d2d7b5471d31	VAPE PEN 1G 	delivery	2026-04-16 13:23:34.286425+00	10
3a045d92-96c0-4a14-bbdf-d51c6fe1ec6b	SERINGUE THC 1G 	delivery	2026-04-16 13:24:52.248497+00	11
4acb3aca-f383-4bbc-93e0-5421428c2fd5	RESIN WAX 🇺🇸	delivery	2026-04-16 13:24:43.398287+00	12
363962e8-0790-4828-9721-dd52c69fc1a7	LIVE ROSIN 1ST PRESS 🇪🇸	delivery	2026-04-16 13:24:34.177463+00	13
df421757-0572-4c9b-9830-09cb15f0a94c	CALI USA 🇺🇸 	delivery	2026-04-16 13:24:03.548507+00	14
81616928-641b-4246-93f4-bbe655f0ad79	CALI BRANDED 🇺🇸	delivery	2026-04-16 13:25:54.822839+00	15
42f9ec27-8c72-4b81-b81f-2fd14d7eb155	FLEURS HOLLANDAISE 🇳🇱	delivery	2026-04-16 13:25:21.192297+00	16
ff6f9dc2-3193-4492-91c9-b720dc155149	FLEURS CALISPAIN 🇺🇸🇪🇸	delivery	2026-04-16 13:26:08.170466+00	17
df390888-908f-4ed6-9af4-76685b51c90c	FLEURS ESPAGNOL 🇪🇸	delivery	2026-04-16 13:25:09.562384+00	18
4e0d566e-cd8e-4911-8071-678bbf114a03	POCHETTE SUPRISE 3.5G 🇪🇸🇺🇸	delivery	2026-04-16 13:25:45.16231+00	19
65b6adca-dbfb-4eb6-9ea7-2b9b8bc93f29	RECHARGE VAPE 1G	delivery	2026-04-27 21:00:57.747597+00	20
a433507d-82ce-44fa-8c29-8db9a645241b	xilx,	delivery	2026-06-23 13:09:41.56113+00	21
\.


--
-- Data for Name: drivers; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.drivers (id, telegram_id, username, first_name, created_at) FROM stdin;
45c44097-8bf9-4159-bf5d-e8d49547e7e6	8762784967	\N	jka	2026-06-23 13:09:33.666359+00
\.


--
-- Data for Name: integrated_chats; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.integrated_chats (id, chat_id, chat_title, chat_type, added_at) FROM stdin;
90ae1f89-4237-4506-9925-a6219fdfc37e	8037854441	Chat	private	2026-05-28 02:02:34.971+00
6d601a39-6cab-4066-8e06-75359cb95887	8785284438	Chat	private	2026-05-31 15:55:13.261+00
ff8e0355-97a8-4a6b-8bf7-021cf7b2ec2f	-1003993006014	DR* FANATICS	channel	2026-06-02 02:24:51.433+00
af9536be-e94b-4ed4-bc07-a2ca24e47b0d	1296675655	Chat	private	2026-04-26 02:25:50.993+00
01f13091-4f9d-4467-b978-118bb3a77772	-1003936281216	Miro et Fanatics	supergroup	2026-04-26 02:41:01.297+00
bf1d9ed8-d30b-400e-b092-c7a2b488765d	-5091615207	Miro et Fanatics	group	2026-04-26 02:41:01.601+00
b3ec6144-dda4-408f-b858-e6888de58a7e	8746023965	Chat	private	2026-05-07 12:12:00.442+00
58f4f198-aafe-4d22-997a-64fe52f9a2fd	6846210060	Chat	private	2026-05-10 03:13:40.025+00
7eae5b2e-e720-4912-b300-4511f771b0b8	1350462069	Chat	private	2026-05-10 03:39:18.823+00
2a790936-ae18-42a8-95d6-6a6ecc549d37	5603628717	Chat	private	2026-05-17 05:39:04.27+00
\.


--
-- Data for Name: meetup_workers; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.meetup_workers (id, telegram_id, username, first_name, created_at) FROM stdin;
7dfaea80-2129-4e22-a5b3-ce75dc23e4b4	8762784967	\N	hosu	2026-06-23 13:09:25.350059+00
\.


--
-- Data for Name: order_notifications; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.order_notifications (id, order_id, driver_id, message_id, created_at) FROM stdin;
\.


--
-- Data for Name: orders; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.orders (id, client_telegram_id, client_name, total, address, items, status, type, driver_id, completed_by_name, collected_amount, created_at) FROM stdin;
\.


--
-- Data for Name: product_likes; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.product_likes (id, product_id, user_telegram_id, created_at) FROM stdin;
2a180a0a-be6a-4869-ad52-e6c8eef39549	b9bdf186-93b6-4561-8337-fa385f71e137	8244113860	2026-04-25 23:11:33.058226+00
\.


--
-- Data for Name: product_prices; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.product_prices (id, product_id, quantity, price, created_at) FROM stdin;
a8889968-eaec-4a98-84ab-4fae8eb0beab	55adf4e0-968f-4c1e-b71c-0be93b7df654	10G 	100	2026-04-27 20:17:51.405412+00
0dcd481c-a69d-4d13-bdf5-b57bd2cb359b	2a94ac0d-46bf-4f9a-bfd1-fcc179712d2f	100G	600	2026-04-27 20:21:57.485134+00
f10a73c5-fcad-4fd0-abac-111d2440ccd7	4d085f92-ab4a-430d-92cb-ea3fd3fe5010	20	600	2026-04-27 20:25:24.857392+00
5fe1a3e9-4dce-4bb6-b967-4900adf05922	f5b82f01-71c4-47d3-ab0a-035ba80c51ab	1	50	2026-04-27 20:29:30.34928+00
8a32fbb8-5a77-4b78-af92-087f317f20b6	f989eebf-5e4e-4013-a854-72200d6f5635	2G	50	2026-04-16 13:33:14.480134+00
4f2b2ca8-0e02-466a-adf7-3b78936dfbe2	f989eebf-5e4e-4013-a854-72200d6f5635	5G	90	2026-04-16 13:33:19.258505+00
c6a7404e-003c-460c-ae3e-c78044e11b8d	f989eebf-5e4e-4013-a854-72200d6f5635	10G	170	2026-04-16 13:33:28.61566+00
381d10d5-6a44-4b26-b6e7-3df30dcf4230	f989eebf-5e4e-4013-a854-72200d6f5635	20G 	300	2026-04-16 13:33:35.029977+00
d6f5321e-0c5c-41a5-b42e-892deb173aed	f989eebf-5e4e-4013-a854-72200d6f5635	50G	650	2026-04-16 13:33:41.274966+00
c461bd06-ca52-4fcd-bf52-e99aa0b26e59	f989eebf-5e4e-4013-a854-72200d6f5635	100G	1250	2026-04-16 13:33:50.316284+00
0708520a-d7e4-4276-80ca-1d0ee59c1475	f989eebf-5e4e-4013-a854-72200d6f5635	500G	4500	2026-04-16 13:34:02.900284+00
54d18263-bc1a-48f6-9219-b6577465ebb8	f989eebf-5e4e-4013-a854-72200d6f5635	1000G	8500	2026-04-16 13:34:10.277968+00
8e138808-d9b8-48c2-b78a-9f74cfcd9929	f5b82f01-71c4-47d3-ab0a-035ba80c51ab	50	1300	2026-04-27 20:29:56.646307+00
75169064-2427-4bc1-ab68-ea7298c0653a	6970f71f-e8ef-4249-942e-25ed614839d7	5	200	2026-04-27 20:31:36.172348+00
6fe55d0c-11f8-4980-9a12-80740d480403	a1dccea8-4839-4efd-992c-df9b525e7076	20	600	2026-04-27 20:33:51.923824+00
643e742b-f7be-47f5-93a2-6f0027d7be28	31132b9c-8d7a-445f-a66a-7f561ac7d248	20	600	2026-04-27 20:35:25.760094+00
4cfd3342-60b9-48fc-b456-667f4f370ff0	06dffea5-e042-4740-9e6d-4f33bacd1e78	10	350	2026-04-27 20:36:48.577006+00
46884807-3c78-4fb2-9b09-f8ce38d99d8c	bf183c93-2be6-4cdb-a496-045f76dd91ad	50	1300	2026-04-27 20:38:50.877458+00
e4cff625-fcf2-46f7-afc5-7ac577418bd5	5b9f08d7-eef9-4bdf-97b8-46a5e34a5b6d	1	50	2026-04-27 20:39:57.442266+00
795938d9-c95c-41bc-aef6-921d98bec454	5b9f08d7-eef9-4bdf-97b8-46a5e34a5b6d	50	1300	2026-04-27 20:40:19.459494+00
c0086aa6-21aa-479a-beb4-7f8c20c37ac7	7ee02ba5-e351-469a-8389-d6313ea1b610	5	200	2026-04-27 20:41:52.915249+00
d991af64-2f3b-44c6-aae3-0ade6406d831	18678b8c-6210-4c41-bc7b-cd60c50bc5df	112G	960	2026-04-27 20:44:11.183699+00
00fef66c-2a10-4afd-b994-953595aaac00	6d29f468-0c41-4f10-8737-aad000b9c270	7G	110	2026-04-27 20:47:52.061989+00
aab155df-fde3-4c37-8eb7-dfb2b814079f	bebc4934-8f34-42f6-a735-4d3057a93dae	28G	300	2026-04-27 20:49:50.937024+00
3892019b-5cf4-4b42-b7a4-3299581ce0cd	a9101d96-da35-4f87-9ab4-8f9f963c621b	5	190	2026-04-27 20:57:38.151399+00
05c885e6-192c-4b67-9990-1955e9c7363b	f73122ee-aa8c-4dfa-995c-347b3f71796c	2	50	2026-04-27 21:02:06.824059+00
2903e147-99a0-4896-a78c-8c4c338b02dd	4d6218be-d010-452d-a4da-4ce13168ee7f	7G	110	2026-04-27 21:15:59.596885+00
593c4c87-777a-4506-8ef0-f0476f906f81	db748bbb-e016-466f-87fa-eae5f45d140e	10G	120	2026-04-16 14:11:08.213665+00
efbbe3e2-ed19-48c9-aa46-9a898921850c	099c6037-ab4c-45ae-89a4-41c8be7a1053	5G	30	2026-04-16 14:34:47.524114+00
19a34a29-3c2d-4552-bbc9-8b84483abec6	099c6037-ab4c-45ae-89a4-41c8be7a1053	10G	50	2026-04-16 14:34:53.248543+00
ccd45763-564c-435f-b729-b082f94dd75e	099c6037-ab4c-45ae-89a4-41c8be7a1053	20G	90	2026-04-16 14:34:59.45271+00
42a5f15b-e8a0-47bb-b38b-f21ef88535aa	099c6037-ab4c-45ae-89a4-41c8be7a1053	50G	200	2026-04-16 14:35:08.022398+00
855c34f7-7f33-410a-a7ed-277fe6cd0cf5	099c6037-ab4c-45ae-89a4-41c8be7a1053	100G	370	2026-04-16 14:35:14.34483+00
a2340533-efd6-4063-b813-66d815e1274e	099c6037-ab4c-45ae-89a4-41c8be7a1053	200G	700	2026-04-16 14:35:20.322635+00
cf70a82e-6ed9-4e8c-b526-42c228bc7e64	099c6037-ab4c-45ae-89a4-41c8be7a1053	1000G	3100	2026-04-16 14:35:29.913768+00
80cb9e92-18f9-450f-861f-a31a70e2b3ef	8341c970-aa63-479e-9465-0b52f97654cf	12G 	50	2026-04-16 14:36:34.52793+00
577e4c23-968a-47aa-bcfb-6d30606d15bc	8341c970-aa63-479e-9465-0b52f97654cf	20G	70	2026-04-16 14:36:44.78206+00
ff56fd19-5734-43fa-9741-b9560c8972e0	8341c970-aa63-479e-9465-0b52f97654cf	50G	140	2026-04-16 14:36:51.656628+00
5bc7aa77-4325-4f1b-8abb-9e73ac3dafee	8341c970-aa63-479e-9465-0b52f97654cf	100G	260	2026-04-16 14:37:20.448255+00
ca842fb8-b6f5-4921-873c-a9592e15b58f	8341c970-aa63-479e-9465-0b52f97654cf	1000G	2100	2026-04-16 14:37:32.231354+00
277a7437-eeda-4b51-acb0-79dde67f9f9e	55adf4e0-968f-4c1e-b71c-0be93b7df654	20G	180	2026-04-27 20:17:56.165026+00
545040ba-f5f8-465d-9625-d3d39554b7c3	2a94ac0d-46bf-4f9a-bfd1-fcc179712d2f	200G	1100	2026-04-27 20:22:01.852454+00
7f53e52b-8528-46a2-93b4-81fa75a09235	4d085f92-ab4a-430d-92cb-ea3fd3fe5010	50	1300	2026-04-27 20:25:30.974262+00
4b0fedbb-9469-42ef-b078-3e99d2718fbd	f5b82f01-71c4-47d3-ab0a-035ba80c51ab	2	80	2026-04-27 20:29:35.917086+00
1e478f91-b4ae-49e0-9352-489f60d430fc	f5b82f01-71c4-47d3-ab0a-035ba80c51ab	100 	2400	2026-04-27 20:30:01.294724+00
f9ab8122-fd26-4e7b-bd70-72f31a22df2b	6970f71f-e8ef-4249-942e-25ed614839d7	10	350	2026-04-27 20:31:41.706835+00
bf302265-a079-4fec-b62f-9a3ef1500723	a1dccea8-4839-4efd-992c-df9b525e7076	100	2400	2026-04-27 20:34:01.364492+00
07d34df0-f57d-4f10-9d7e-9d61a4910b2c	31132b9c-8d7a-445f-a66a-7f561ac7d248	1	50	2026-04-27 20:35:09.656043+00
a4c3cd91-99a5-417b-877f-fe47f3d9391c	06dffea5-e042-4740-9e6d-4f33bacd1e78	5	200	2026-04-27 20:36:44.802343+00
27143dfd-35f2-4fd6-9947-9358186725d6	06dffea5-e042-4740-9e6d-4f33bacd1e78	20	600	2026-04-27 20:36:53.297857+00
0d35e15b-a85e-400f-8824-e75a62032025	06dffea5-e042-4740-9e6d-4f33bacd1e78	100	2400	2026-04-27 20:37:03.159677+00
405e2869-b315-4adb-81e8-c745f07bd96b	bf183c93-2be6-4cdb-a496-045f76dd91ad	100	2400	2026-04-27 20:38:54.422826+00
6a800618-10f0-42c7-bb41-744c7cda6e0d	7ee02ba5-e351-469a-8389-d6313ea1b610	10	350	2026-04-27 20:41:58.162162+00
c70049d7-5d58-4258-ab35-0fbdb34b9ef0	dbb02ca8-8af8-4b2b-be4f-da605784064b	3.5G	60	2026-04-27 20:45:41.509666+00
925d6585-9c4c-45ec-8617-0f597ca89697	dbb02ca8-8af8-4b2b-be4f-da605784064b	28G	300	2026-04-27 20:46:06.949909+00
74907f35-dbdd-4b9b-b516-8d90efe670ed	6d29f468-0c41-4f10-8737-aad000b9c270	10.5G	140	2026-04-27 20:47:56.975224+00
a9bbdb21-ce26-45a9-bdcc-6268cbeda527	f73122ee-aa8c-4dfa-995c-347b3f71796c	5	120	2026-04-27 21:02:12.284837+00
4fa956c3-fc2a-48c8-aeac-f31088dd49b1	4d6218be-d010-452d-a4da-4ce13168ee7f	10.5G	140	2026-04-27 21:16:26.548935+00
c78cd253-347f-43f8-be67-0d99435a81cc	55adf4e0-968f-4c1e-b71c-0be93b7df654	50G	350	2026-04-27 20:18:00.953959+00
5865d42d-82ae-462a-a060-02c66f3fec40	4d085f92-ab4a-430d-92cb-ea3fd3fe5010	100 	2400	2026-04-27 20:25:37.575407+00
a63a9136-861d-452d-b845-0f3d37a45867	b54825c6-3811-4dc5-af26-c62009e165b1	1	50	2026-04-27 20:27:47.534051+00
14dd7312-1e61-44f3-9f6e-d9fb68401555	b54825c6-3811-4dc5-af26-c62009e165b1	50	1300	2026-04-27 20:28:14.427436+00
f7aed05e-6548-4235-be9b-7ee4e7cb6b9a	f5b82f01-71c4-47d3-ab0a-035ba80c51ab	5	200	2026-04-27 20:29:41.656718+00
0319fcc7-b397-4afb-a404-650a910ef383	6970f71f-e8ef-4249-942e-25ed614839d7	20	600	2026-04-27 20:31:46.419715+00
ab28d29d-9e12-4943-b57d-a9bae49f682b	31132b9c-8d7a-445f-a66a-7f561ac7d248	2	80	2026-04-27 20:35:13.400804+00
d3b95fba-7433-456a-a360-3da7cfcfdb52	bf183c93-2be6-4cdb-a496-045f76dd91ad	1	50	2026-04-27 20:38:25.694483+00
280be7ff-97ea-4291-8703-6197e473aa5f	5b9f08d7-eef9-4bdf-97b8-46a5e34a5b6d	2	80	2026-04-27 20:40:01.244699+00
719a82d0-d40c-4036-adf0-45d22b17bc20	5b9f08d7-eef9-4bdf-97b8-46a5e34a5b6d	100	2400	2026-04-27 20:40:25.225353+00
8a6f4ba1-dfc2-4625-8748-0b6b6a1d046a	7ee02ba5-e351-469a-8389-d6313ea1b610	20	600	2026-04-27 20:42:03.014234+00
b72af8e5-35ab-4c21-a336-780e92d2ec0f	dbb02ca8-8af8-4b2b-be4f-da605784064b	7G	110	2026-04-27 20:45:46.185951+00
af68e5ef-d3ae-49c2-9268-eb9e640e6e80	6d29f468-0c41-4f10-8737-aad000b9c270	28G	300	2026-04-27 20:48:00.947501+00
822676c7-829a-49a3-973d-4b3d0d530691	bebc4934-8f34-42f6-a735-4d3057a93dae	112G	960	2026-04-27 20:50:04.614712+00
381caddd-8578-4b34-90ba-fa73cc6bf4de	613f0add-be12-4dff-920f-56d1a0572cd6	1	50	2026-04-27 20:59:32.065075+00
75374bbd-cab5-460e-a3ae-e063f92823d1	e01c7e35-64f0-467a-b257-c9f2735df376	1	50	2026-04-27 21:08:17.967618+00
a3cf278f-48d3-44e1-82fb-bdb07dec5c83	de8dfb0f-fa0e-4b33-baba-8a684f2fd6d4	5G 	40	2026-04-25 21:34:47.378774+00
23d4fee4-b253-4473-8540-fb685e9e9060	de8dfb0f-fa0e-4b33-baba-8a684f2fd6d4	10G	60	2026-04-25 21:34:54.394546+00
324c1a48-f8cf-4fe0-93a8-605542edb4e6	de8dfb0f-fa0e-4b33-baba-8a684f2fd6d4	20G	100	2026-04-25 21:35:03.596975+00
81c9543b-c73b-46cc-a300-04c48d2be596	de8dfb0f-fa0e-4b33-baba-8a684f2fd6d4	50G	240	2026-04-25 21:35:15.238088+00
942144d4-2e82-40c3-b4ea-0337dee59a29	de8dfb0f-fa0e-4b33-baba-8a684f2fd6d4	100G 	420	2026-04-25 21:35:22.464005+00
1eb42db8-df30-4fca-bd76-5814f005a765	3828ce83-e69a-4820-ae06-c66dda8dc723	2G	30	2026-04-25 21:40:07.191084+00
48bd824d-cd3f-40c5-aa26-abf6265c057d	3828ce83-e69a-4820-ae06-c66dda8dc723	5G	70	2026-04-25 21:40:16.407317+00
07e427ec-3f38-46fd-8be6-47440f652602	3828ce83-e69a-4820-ae06-c66dda8dc723	10G	120	2026-04-25 21:40:21.597724+00
ee2ec923-7f02-4e1f-8007-e98d93c20994	3828ce83-e69a-4820-ae06-c66dda8dc723	20G	220	2026-04-25 21:40:26.881026+00
524700ff-7ee2-49a7-a64b-a9db2f47d5b6	3828ce83-e69a-4820-ae06-c66dda8dc723	50G 	350	2026-04-25 21:40:36.026499+00
3d4afd8e-2fc6-44be-92b4-3f0c5be895bb	3828ce83-e69a-4820-ae06-c66dda8dc723	100G 	680	2026-04-25 21:40:42.340481+00
4524f57f-ce7c-4114-9e63-9e42cf8fbef2	bce9d10d-c6fc-4f3c-9bcb-676e69100416	2G	30	2026-04-25 21:41:25.741092+00
9f518356-45e1-4cd4-822c-23e3d0a22359	bce9d10d-c6fc-4f3c-9bcb-676e69100416	5G	70	2026-04-25 21:41:31.371859+00
890ebac4-5e7e-4268-a7c0-0b6d1f152d2b	bce9d10d-c6fc-4f3c-9bcb-676e69100416	10G	120	2026-04-25 21:41:37.117707+00
7932fe06-9052-4dda-9272-e952a557c695	bce9d10d-c6fc-4f3c-9bcb-676e69100416	20G 	220	2026-04-25 21:41:43.519123+00
ec588300-d9b5-401f-9ce4-fd9b22639dcb	a3a00b31-f0fd-4b16-8181-c5c7d67a2f42	2G	30	2026-04-25 21:44:40.566304+00
999d9189-fb0e-410c-8fe6-4762c392ee0b	a3a00b31-f0fd-4b16-8181-c5c7d67a2f42	5G	70	2026-04-25 21:44:47.779949+00
06ec6456-4d9e-45ed-83e2-29515dd44afa	a3a00b31-f0fd-4b16-8181-c5c7d67a2f42	10G	120	2026-04-25 21:44:56.467182+00
3f7a8060-027b-4cf1-9cd3-711508f1a18c	a3a00b31-f0fd-4b16-8181-c5c7d67a2f42	20G	220	2026-04-25 21:45:01.152326+00
d5395346-f313-42f8-81c5-c5ea5c94310f	df5e4e2a-6e7a-42a3-bb35-db591780f12b	5G 	50	2026-04-25 21:46:36.690225+00
d4bb7ca2-b261-4560-81da-4b92b37338f4	df5e4e2a-6e7a-42a3-bb35-db591780f12b	10G 	80	2026-04-25 21:46:41.045528+00
e10df102-a47a-41c8-a050-3d0ed6d0a43e	df5e4e2a-6e7a-42a3-bb35-db591780f12b	20G 	140	2026-04-25 21:46:44.998196+00
746bc65a-449e-4d1b-8bfc-201f030e81ce	df5e4e2a-6e7a-42a3-bb35-db591780f12b	50G	300	2026-04-25 21:46:49.636571+00
3dd119af-4a89-4f6f-962e-e39be48d4761	df5e4e2a-6e7a-42a3-bb35-db591780f12b	100G 	580	2026-04-25 21:46:54.148736+00
550ec98a-199b-4383-987d-45b8d64ff1a1	df5e4e2a-6e7a-42a3-bb35-db591780f12b	200G 	1100	2026-04-25 21:47:00.860337+00
c7502604-d2c2-4b49-adc3-dc9ff3b3299a	6a6055d3-19d1-4a2b-af5e-e081e03e7148	5G	50	2026-04-25 21:54:21.551138+00
3fe37b33-c643-4c22-bff2-be810484600c	6a6055d3-19d1-4a2b-af5e-e081e03e7148	10G	80	2026-04-25 21:54:28.42805+00
c3f6999d-5522-49f1-b51b-fe5c937fdb72	6a6055d3-19d1-4a2b-af5e-e081e03e7148	20G	140	2026-04-25 21:54:32.982698+00
b0b30f1b-c50c-459a-b3e2-dfbcd110d548	6a6055d3-19d1-4a2b-af5e-e081e03e7148	50G	300	2026-04-25 21:54:39.530408+00
02446a67-a413-48d4-b46e-75820fe2249d	6a6055d3-19d1-4a2b-af5e-e081e03e7148	100G	580	2026-04-25 21:54:44.854013+00
49eabcf8-003d-4bdb-b9cb-0391c0c902ec	6a6055d3-19d1-4a2b-af5e-e081e03e7148	200G 	1100	2026-04-25 21:54:51.056647+00
1c7182b8-69bf-4aed-ab9b-c3090904d23f	4d6218be-d010-452d-a4da-4ce13168ee7f	28G	300	2026-04-27 21:16:30.893394+00
d304d043-8a3a-42f5-bce6-9fcaf7635e3f	822d037e-378e-42fd-8bdc-9a86cd19e51d	5G	60	2026-04-25 21:57:07.531125+00
13f8b3aa-e98c-44fd-abaf-009b244d8934	822d037e-378e-42fd-8bdc-9a86cd19e51d	10G	100	2026-04-25 21:57:13.150457+00
878893b7-59ff-404c-a81d-3d8d6899ce3d	822d037e-378e-42fd-8bdc-9a86cd19e51d	20G	180	2026-04-25 21:57:17.703037+00
15dfcd44-92c0-4373-8040-deff2b99b041	822d037e-378e-42fd-8bdc-9a86cd19e51d	50G 	330	2026-04-25 21:57:25.699888+00
b3db9eb9-4c00-4da0-94db-cd21d4b58ef5	822d037e-378e-42fd-8bdc-9a86cd19e51d	100G 	600	2026-04-25 21:57:41.968852+00
ab5193af-dd6c-4962-a1b9-2debd027f4cf	3f385ea8-7544-4acc-b998-3ebbc971fc16	5G	60	2026-04-25 21:58:19.429946+00
1263ba48-8a20-473c-8455-75983650341d	3f385ea8-7544-4acc-b998-3ebbc971fc16	10G 	100	2026-04-25 21:58:28.404605+00
57327f3f-7bbb-4fc6-a063-cafa6a9cb221	3f385ea8-7544-4acc-b998-3ebbc971fc16	20G	180	2026-04-25 21:58:33.532389+00
31a25c14-0929-48e9-af3b-6184ee6f20ef	3f385ea8-7544-4acc-b998-3ebbc971fc16	50G 	320	2026-04-25 21:58:41.648373+00
c618cf6e-9779-4188-af6c-a73be9dd9ad7	3f385ea8-7544-4acc-b998-3ebbc971fc16	100G	600	2026-04-25 21:58:47.718493+00
397bd964-4706-4453-bebe-86be580f553e	0eb69c74-48a3-4a5d-a2b5-37a5284d663f	5G 	60	2026-04-25 21:59:18.548371+00
c8cf134a-01c8-4b84-91fe-0d272c8aec77	0eb69c74-48a3-4a5d-a2b5-37a5284d663f	10G 	100	2026-04-25 21:59:23.58448+00
fbbe75f0-0f19-46eb-b235-edb92f0af38c	0eb69c74-48a3-4a5d-a2b5-37a5284d663f	20G 	180	2026-04-25 21:59:31.013343+00
311fcbb6-8014-4036-b378-ed9be8ac9aab	0eb69c74-48a3-4a5d-a2b5-37a5284d663f	50G 	320	2026-04-25 21:59:36.100528+00
fd6def6b-0707-4003-99b4-307803441988	0eb69c74-48a3-4a5d-a2b5-37a5284d663f	100G 	600	2026-04-25 21:59:41.230131+00
2475fcf7-f2f3-4b95-b6c6-47c471595d02	b6d7627b-9f2a-4621-81ed-156547e8df43	5G	60	2026-04-25 22:01:07.667762+00
1168f6e7-7d45-4bb8-a4e3-fea8733c6231	b6d7627b-9f2a-4621-81ed-156547e8df43	10G	100	2026-04-25 22:01:12.06272+00
87e614ab-3ace-410f-8338-ea6287d25945	b6d7627b-9f2a-4621-81ed-156547e8df43	20G	180	2026-04-25 22:01:19.205772+00
2c496b26-0947-486a-b380-4adfde230718	b6d7627b-9f2a-4621-81ed-156547e8df43	50G	320	2026-04-25 22:01:36.454311+00
d67a1717-6dad-47b7-895b-baa8a8df9ca3	b6d7627b-9f2a-4621-81ed-156547e8df43	100G	600	2026-04-25 22:01:41.996102+00
75a61155-fc81-4f37-95ca-e93e0e6a637f	69bec769-4782-48c0-8707-987c22ac15f7	10G 	60	2026-04-25 22:04:28.071721+00
3bcd9faf-e010-41c0-a921-a92d9f41cdb3	69bec769-4782-48c0-8707-987c22ac15f7	20G	100	2026-04-25 22:04:32.418108+00
ab01aa00-4551-4391-9b35-6f470c9b407f	69bec769-4782-48c0-8707-987c22ac15f7	50G	200	2026-04-25 22:04:39.465208+00
77596dac-8b78-49dd-b2ae-f76d9b6fe409	69bec769-4782-48c0-8707-987c22ac15f7	100G	380	2026-04-25 22:05:03.707757+00
34b70428-6657-41d5-b524-9590fda917d5	4495a4b9-66dc-4736-8e7d-44720bf9e3f0	5G 	50	2026-04-25 22:10:36.252657+00
836eb58d-725d-41ee-a84e-71f37c178aa9	4495a4b9-66dc-4736-8e7d-44720bf9e3f0	10G	80	2026-04-25 22:10:43.33506+00
d98a90fe-d328-4322-bdc0-8bda00f5a447	4495a4b9-66dc-4736-8e7d-44720bf9e3f0	20G	140	2026-04-25 22:10:50.70857+00
432bd8f5-659f-45ab-b44e-d492c4b5c562	4495a4b9-66dc-4736-8e7d-44720bf9e3f0	50G 	260	2026-04-25 22:11:15.868416+00
b7ac9ffa-7bd2-4675-858d-1f9423d1e11f	4495a4b9-66dc-4736-8e7d-44720bf9e3f0	100G 	480	2026-04-25 22:11:22.309909+00
705cb6c3-64ab-44c8-87db-2b78c02754df	4495a4b9-66dc-4736-8e7d-44720bf9e3f0	200G	900	2026-04-25 22:11:30.781714+00
52c598ef-2a0d-483e-9e9e-cfc3b8dc9b8c	4495a4b9-66dc-4736-8e7d-44720bf9e3f0	500G 	1800	2026-04-25 22:11:37.548687+00
e52dcc7d-b452-4e2c-8bd8-79246b77b9a3	4495a4b9-66dc-4736-8e7d-44720bf9e3f0	1000G	3500	2026-04-25 22:11:46.840165+00
eb9abfad-abd4-43a6-80ae-afc3b8192c6b	5177a83f-acee-46ce-83e5-6866ee8b2cb6	10G	60	2026-04-25 22:13:07.648262+00
8579b231-2460-4aff-bcaf-92ef74bd7f9c	5177a83f-acee-46ce-83e5-6866ee8b2cb6	20G	100	2026-04-25 22:13:13.212854+00
bfef0333-e8b3-4702-bfc5-3ea91bf30817	5177a83f-acee-46ce-83e5-6866ee8b2cb6	50G	200	2026-04-25 22:13:20.26515+00
3399c8da-85aa-4f6c-8a1f-e189ebfc945c	5177a83f-acee-46ce-83e5-6866ee8b2cb6	100G 	380	2026-04-25 22:13:38.866113+00
076dbad0-21b1-471d-9573-c056c135edf5	0f3ac45d-9a35-43e8-937b-8fe983ca9bba	10G 	60	2026-04-25 22:15:02.509273+00
cc906dce-bf06-40cf-b9e5-0d6ce671659e	0f3ac45d-9a35-43e8-937b-8fe983ca9bba	20G 	100	2026-04-25 22:15:07.76248+00
e224c38b-49f6-4e5d-8833-9a9fd49d5863	0f3ac45d-9a35-43e8-937b-8fe983ca9bba	50G	200	2026-04-25 22:15:14.191294+00
60fbebb6-aa18-4612-b334-414108206dbb	0f3ac45d-9a35-43e8-937b-8fe983ca9bba	100G 	380	2026-04-25 22:15:19.998908+00
1fc9b196-d24f-4cf8-8747-5519b7d6cd9b	645ebacb-d683-4b58-8fc6-715f373075ea	10G 	60	2026-04-25 22:16:59.115567+00
8599f42e-a123-411b-a779-8e4e9b8a8b29	645ebacb-d683-4b58-8fc6-715f373075ea	20G	100	2026-04-25 22:17:04.572039+00
d838f3df-ec7b-449d-8fa7-3a268ec12679	645ebacb-d683-4b58-8fc6-715f373075ea	50G	200	2026-04-25 22:17:11.485498+00
f54866a6-d110-4eb7-a87a-e961452eb385	645ebacb-d683-4b58-8fc6-715f373075ea	100G 	380	2026-04-25 22:17:19.622834+00
a7759309-1db7-4967-ad45-11e4472319db	fdb1c6c2-b6c6-483c-8184-ac5c5f29ce44	5G 	40	2026-04-25 22:19:38.85986+00
49db235d-c6ca-4ccf-a21d-db777ebe824f	fdb1c6c2-b6c6-483c-8184-ac5c5f29ce44	10G	70	2026-04-25 22:19:45.329309+00
dd6b8612-bfe4-4690-a3ac-909932acc34e	fdb1c6c2-b6c6-483c-8184-ac5c5f29ce44	20G	130	2026-04-25 22:19:53.723192+00
94be6e6f-ecb4-4a43-95c4-0f0044a7e2cf	fdb1c6c2-b6c6-483c-8184-ac5c5f29ce44	50G	250	2026-04-25 22:20:03.011897+00
9cdd4295-2fe2-4e4b-a936-8cf96685820a	fdb1c6c2-b6c6-483c-8184-ac5c5f29ce44	100G	450	2026-04-25 22:20:08.398496+00
36dc3573-53f3-40af-914a-96bd1f4355ec	55adf4e0-968f-4c1e-b71c-0be93b7df654	100G	600	2026-04-27 20:18:05.427408+00
ae7f5aed-8a13-432f-b6ae-bd3f89311ab8	4d085f92-ab4a-430d-92cb-ea3fd3fe5010	1	50	2026-04-27 20:25:06.035949+00
0cf95ec8-46d6-4175-ad7a-61bd7c0b45da	b54825c6-3811-4dc5-af26-c62009e165b1	2	80	2026-04-27 20:27:51.340634+00
4a7be9a4-3548-4cb1-8c87-0a1768fc6694	b54825c6-3811-4dc5-af26-c62009e165b1	100	2400	2026-04-27 20:28:19.459622+00
e5c21602-ee01-40bb-881b-6562c911d62d	f5b82f01-71c4-47d3-ab0a-035ba80c51ab	10	350	2026-04-27 20:29:46.927961+00
7362e871-8bc6-4abd-b762-711ab8e39f7c	a71d15ef-c67b-4475-a6a3-c248debdeac9	50G 	130	2026-04-25 22:31:16.386054+00
073699d4-b6d1-416e-8703-7d8d67cc4a2c	a71d15ef-c67b-4475-a6a3-c248debdeac9	100G	240	2026-04-25 22:31:23.556772+00
d194f03f-9e9c-49c4-9782-cf09f92c8a29	a1dccea8-4839-4efd-992c-df9b525e7076	1	50	2026-04-27 20:33:35.559564+00
67bdc909-8dcd-47b8-a72f-9d6d9d5d8e31	a1dccea8-4839-4efd-992c-df9b525e7076	50	1300	2026-04-27 20:33:56.75367+00
6acdc941-1bb9-4df5-89c9-0c5bf0e69328	31132b9c-8d7a-445f-a66a-7f561ac7d248	5	200	2026-04-27 20:35:17.808109+00
fd8ee2a7-6cb4-47d8-84c5-fec2a12f2be3	bf183c93-2be6-4cdb-a496-045f76dd91ad	2	80	2026-04-27 20:38:30.853106+00
f848eceb-f122-4f6d-9604-4c79950a3730	5b9f08d7-eef9-4bdf-97b8-46a5e34a5b6d	5	200	2026-04-27 20:40:05.252983+00
484b83b0-70d2-477a-bb21-b542f4ae8eac	5b9f08d7-eef9-4bdf-97b8-46a5e34a5b6d	20	600	2026-04-27 20:40:13.737825+00
d1afdf9f-02fb-46ef-af6c-c798230c9cb8	18678b8c-6210-4c41-bc7b-cd60c50bc5df	3.5G	60	2026-04-27 20:43:49.728459+00
42fab4b2-426e-481a-ac7a-14c5052bc03b	b9bdf186-93b6-4561-8337-fa385f71e137	1G 	40	2026-04-25 22:56:04.148085+00
b9d89cc1-cb7f-4a95-bf95-1149d93111dc	b9bdf186-93b6-4561-8337-fa385f71e137	2G 	70	2026-04-25 22:56:09.768834+00
7bd41097-5d14-4b91-ac44-96dc1a473976	b9bdf186-93b6-4561-8337-fa385f71e137	5G 	150	2026-04-25 22:56:17.676924+00
ff2114ce-dc02-499f-84da-e160ae04fb98	b9bdf186-93b6-4561-8337-fa385f71e137	10G 	260	2026-04-25 22:56:23.1707+00
9b40b565-04ba-424a-90c9-5db055fb717e	dbb02ca8-8af8-4b2b-be4f-da605784064b	10.5G	140	2026-04-27 20:45:53.669729+00
41099de7-5303-4432-826f-7d096d923924	6d29f468-0c41-4f10-8737-aad000b9c270	112G	960	2026-04-27 20:48:06.685784+00
665f1e26-097c-498f-9b44-c78f34327d61	90f83692-60d5-4b8f-bf39-5de2ac890f75	3.5G	90	2026-04-27 20:52:13.324184+00
b20f82c9-dcc4-4f15-92f3-ea266e8f7fc4	613f0add-be12-4dff-920f-56d1a0572cd6	2	80	2026-04-27 20:59:35.792606+00
a87c406b-f71b-4856-a915-999faa9e5eed	a16a0b56-4b93-423c-ac41-2ccb6a7fb96f	7G 	200	2026-04-25 23:02:50.979838+00
a9c3f691-c58c-4132-a5c9-6ee59e9be71e	e01c7e35-64f0-467a-b257-c9f2735df376	2	80	2026-04-27 21:08:22.314035+00
54e6fae3-a1d5-49ad-822e-f180387551b1	4d6218be-d010-452d-a4da-4ce13168ee7f	112G	960	2026-04-27 21:16:35.868135+00
e93511cf-30c5-401f-8b64-0f23d26e1b89	764013c9-b434-4287-ab17-3401ca9228f1	2G 	50	2026-04-27 17:08:51.402184+00
586f6176-95ce-45be-98e7-7b373833e8a7	764013c9-b434-4287-ab17-3401ca9228f1	5G 	90	2026-04-27 17:09:03.407481+00
428e17ae-a7dd-4dab-be3e-753f21623976	764013c9-b434-4287-ab17-3401ca9228f1	10G	170	2026-04-27 17:09:28.473594+00
89e9cefb-0f67-4031-a476-984afb22ddb6	764013c9-b434-4287-ab17-3401ca9228f1	20G 	350	2026-04-27 17:09:33.805446+00
4d474698-8b60-46c2-8111-126a9019b31f	764013c9-b434-4287-ab17-3401ca9228f1	50G 	650	2026-04-27 17:09:38.80444+00
f833fc26-de2a-4396-be5c-af67b6d753b5	764013c9-b434-4287-ab17-3401ca9228f1	100G	1250	2026-04-27 17:09:43.834343+00
5719ab83-bfa6-44fc-b0fe-7f0e3821cacc	764013c9-b434-4287-ab17-3401ca9228f1	500G	4500	2026-04-27 17:09:53.723414+00
505f1ada-a09e-445b-b92e-699871ef749d	764013c9-b434-4287-ab17-3401ca9228f1	1000G	8500	2026-04-27 17:09:59.16737+00
fa1c089c-ecd8-4580-95e8-c1746d3a3b43	8e6a3db1-d3df-4721-a8ef-eafbee26faab	2G	50	2026-04-27 17:11:52.303012+00
293c9ff3-23c2-47b1-b70b-d172f7bc8bfa	8e6a3db1-d3df-4721-a8ef-eafbee26faab	5G 	90	2026-04-27 17:11:59.412721+00
cb7c2eb5-23c3-4d4d-9634-60228ab6e7a6	8e6a3db1-d3df-4721-a8ef-eafbee26faab	10G	170	2026-04-27 17:12:06.18904+00
012b81cc-01bc-42b5-a377-8a92f1fa112c	8e6a3db1-d3df-4721-a8ef-eafbee26faab	20G	350	2026-04-27 17:12:12.709105+00
e32e21d7-35d0-4907-af3d-326062610a58	8e6a3db1-d3df-4721-a8ef-eafbee26faab	50G	650	2026-04-27 17:12:20.557494+00
3014acc6-a4b1-4efc-935b-6d5ed1f021a4	8e6a3db1-d3df-4721-a8ef-eafbee26faab	100G	1250	2026-04-27 17:12:28.820527+00
bed29947-a322-413a-b7a8-8c9cb129fc25	8e6a3db1-d3df-4721-a8ef-eafbee26faab	500G	4500	2026-04-27 17:12:34.771686+00
48e67787-66d8-4574-a2e1-f716cf64bec5	8e6a3db1-d3df-4721-a8ef-eafbee26faab	1000G	8500	2026-04-27 17:12:41.159946+00
786c1f5d-dabc-4e1f-a66d-d7fa81b99ce6	d3242b43-0136-40d6-b706-cc5ef26fefed	2G	50	2026-04-27 17:15:24.143724+00
09576718-87f5-4e94-890e-b82e83483726	d3242b43-0136-40d6-b706-cc5ef26fefed	5G	90	2026-04-27 17:15:28.953931+00
b18b14a6-1c2b-4eaa-86e7-9f62a1225d15	d3242b43-0136-40d6-b706-cc5ef26fefed	10G	170	2026-04-27 17:15:34.484023+00
4b196f3d-56ce-40ef-b5de-c5db2b01393a	d3242b43-0136-40d6-b706-cc5ef26fefed	20G	350	2026-04-27 17:15:39.972461+00
f1c73ed3-7fc3-458e-ba3c-221ca37cf2fa	d3242b43-0136-40d6-b706-cc5ef26fefed	50G	650	2026-04-27 17:15:45.470857+00
23b25420-80b2-4928-9763-88d3db8bcebe	d3242b43-0136-40d6-b706-cc5ef26fefed	100G	1250	2026-04-27 17:15:50.569006+00
0de6dc28-2158-4ed6-9fa6-c6efd0de14bb	d3242b43-0136-40d6-b706-cc5ef26fefed	500G	4500	2026-04-27 17:15:56.055202+00
0932c5c3-8216-4020-b412-1683367f9d4d	d3242b43-0136-40d6-b706-cc5ef26fefed	1000G	8500	2026-04-27 17:16:03.013732+00
26bc13f6-d27a-4b29-b5d4-bf2bd64f6c56	84845f12-d514-4f40-a32f-3fe42cbf899d	2G	50	2026-04-27 17:18:00.15252+00
6490be3a-6e4a-4b11-860e-ae1f3d77621a	84845f12-d514-4f40-a32f-3fe42cbf899d	5G	90	2026-04-27 17:18:05.201953+00
648b6ea1-e9cd-4a30-b489-6c93caa1c8d0	84845f12-d514-4f40-a32f-3fe42cbf899d	10G	170	2026-04-27 17:18:09.922395+00
eed333d5-51d9-4867-a590-78bbe990bd24	84845f12-d514-4f40-a32f-3fe42cbf899d	20G	350	2026-04-27 17:18:15.481224+00
5a377ec6-46d0-4698-ba21-5493f14694f0	84845f12-d514-4f40-a32f-3fe42cbf899d	50G	650	2026-04-27 17:18:20.76451+00
6e5c217d-dc70-4f9a-9387-94a0362d859e	84845f12-d514-4f40-a32f-3fe42cbf899d	100G	1250	2026-04-27 17:18:25.697351+00
10fe28f6-9b07-47f9-b6dd-783f6c243a26	84845f12-d514-4f40-a32f-3fe42cbf899d	500G	4500	2026-04-27 17:18:32.278382+00
539eccc1-c9be-4ceb-bbc9-e8c45ab26371	84845f12-d514-4f40-a32f-3fe42cbf899d	1000G	8500	2026-04-27 17:18:37.374256+00
97b2f1c7-7731-4a1f-8ae1-75b2ba5f226a	9898ccf8-f240-43e1-8c73-a6d5221f6e32	2G	30	2026-04-27 17:22:19.334661+00
6a591845-f191-4a72-b9d4-a89f0cb3a381	9898ccf8-f240-43e1-8c73-a6d5221f6e32	5G	60	2026-04-27 17:22:25.272694+00
22ab4e72-8ad8-4f4c-a782-13720cac7220	9898ccf8-f240-43e1-8c73-a6d5221f6e32	10G	100	2026-04-27 17:22:30.058305+00
4bc4b3af-8b5d-49ff-b70b-2df29476a405	9898ccf8-f240-43e1-8c73-a6d5221f6e32	20G	180	2026-04-27 17:22:39.423184+00
365bfc2f-0556-4e0e-afd1-9761c2a557db	9898ccf8-f240-43e1-8c73-a6d5221f6e32	50G	350	2026-04-27 17:22:48.541971+00
6f26daf3-1d34-4804-b219-06eb150696d1	9898ccf8-f240-43e1-8c73-a6d5221f6e32	100G	650	2026-04-27 17:22:53.35904+00
fcd3873c-7f83-417c-a060-8638cabbb138	9898ccf8-f240-43e1-8c73-a6d5221f6e32	200G	1200	2026-04-27 17:23:00.781499+00
b851981b-140d-486b-b202-6a57f574948d	77238a61-0be2-4d3b-8c0c-ba911d101046	2G	30	2026-04-27 17:24:27.95155+00
7e069244-bc24-4f11-a7a1-11d6ce4b894c	77238a61-0be2-4d3b-8c0c-ba911d101046	5G	60	2026-04-27 17:24:33.040674+00
31fad6d6-2e69-4b5a-9c37-e655b84d4ece	77238a61-0be2-4d3b-8c0c-ba911d101046	10G	100	2026-04-27 17:24:39.973355+00
396def46-b842-469c-b477-28cd3dc4e0f1	77238a61-0be2-4d3b-8c0c-ba911d101046	20G	180	2026-04-27 17:24:44.663305+00
7c6ef492-867b-435c-9ab3-d4a839bb513c	77238a61-0be2-4d3b-8c0c-ba911d101046	50G	350	2026-04-27 17:24:52.271081+00
44bc494a-0bdb-4de1-bd28-3d5d4e1d070d	77238a61-0be2-4d3b-8c0c-ba911d101046	100G	650	2026-04-27 17:24:57.558262+00
1dcd207c-39aa-48bf-95c8-1f58b091330f	77238a61-0be2-4d3b-8c0c-ba911d101046	200G	1200	2026-04-27 17:25:05.051747+00
d836f3ce-e98c-4ffe-a5ef-1447823280c7	258e1f7d-35a1-4605-8fa1-3ce2bfdf78a9	2G	30	2026-04-27 17:26:27.669195+00
ae714d8b-c3c6-4bc3-ac3f-a62ae245617f	258e1f7d-35a1-4605-8fa1-3ce2bfdf78a9	5G	60	2026-04-27 17:26:35.842277+00
14b6fad5-c307-495c-86a8-b6153438a4ad	258e1f7d-35a1-4605-8fa1-3ce2bfdf78a9	10G	100	2026-04-27 17:26:40.808943+00
1239d756-8694-4525-862f-3b97cc6efc46	258e1f7d-35a1-4605-8fa1-3ce2bfdf78a9	20G	180	2026-04-27 17:26:46.121283+00
1290c00f-d4a3-4f3b-a2d9-78a2d47dd893	258e1f7d-35a1-4605-8fa1-3ce2bfdf78a9	50G	350	2026-04-27 17:26:50.945629+00
da39e828-7cb5-416f-84ad-bc58841daab0	258e1f7d-35a1-4605-8fa1-3ce2bfdf78a9	100G	650	2026-04-27 17:26:56.045252+00
ac7ee096-8d13-427e-b6f2-e4540a5e9a90	258e1f7d-35a1-4605-8fa1-3ce2bfdf78a9	200G	1200	2026-04-27 17:27:01.45857+00
caa04f5e-88f8-4b0b-b726-85778ae055dc	2d86fe23-1f05-406f-a506-7ac36e5d78af	2G	30	2026-04-27 17:28:22.180488+00
f3ca9e10-f587-458c-84f2-de3b62c33034	2d86fe23-1f05-406f-a506-7ac36e5d78af	5G	60	2026-04-27 17:28:27.845093+00
4853a59f-5484-43d2-b62b-bcef3333790c	2d86fe23-1f05-406f-a506-7ac36e5d78af	10G	100	2026-04-27 17:28:32.584819+00
cd801497-1e21-4b26-8e16-5ac6bd94e275	2d86fe23-1f05-406f-a506-7ac36e5d78af	20G	180	2026-04-27 17:28:37.105884+00
c39dbcb4-aac9-4fe9-bda6-448dc6d8b955	2d86fe23-1f05-406f-a506-7ac36e5d78af	50G	350	2026-04-27 17:28:41.796759+00
e5d11989-d672-4a9d-b744-84f6a64d8c24	2d86fe23-1f05-406f-a506-7ac36e5d78af	100G	650	2026-04-27 17:28:46.084959+00
9a552cb2-35ae-4cf6-9c00-167162391316	2d86fe23-1f05-406f-a506-7ac36e5d78af	200G	1200	2026-04-27 17:28:51.532163+00
519f7965-38b1-42e0-b4d5-84e58b6bf654	9cb7e09b-c47f-484a-a214-66d10ded483b	2G	30	2026-04-27 17:30:18.010593+00
5da9ba8b-c86f-43fe-9e24-b003a82d03f6	9cb7e09b-c47f-484a-a214-66d10ded483b	5G	60	2026-04-27 17:30:22.273499+00
021ea325-4960-4d09-9a3c-cbc9c42ce1d3	9cb7e09b-c47f-484a-a214-66d10ded483b	10G	100	2026-04-27 17:30:26.798671+00
b4dae8a6-e41f-4e2c-8321-ebdb698dae90	9cb7e09b-c47f-484a-a214-66d10ded483b	20G	180	2026-04-27 17:30:31.922906+00
548e41f9-f178-4244-9859-cfacb33897c4	9cb7e09b-c47f-484a-a214-66d10ded483b	50G	350	2026-04-27 17:30:37.444813+00
63d727f3-517a-4da3-a9f7-e66ab2ae0897	9cb7e09b-c47f-484a-a214-66d10ded483b	100G	650	2026-04-27 17:30:43.140792+00
855a2fe1-b1bd-4eca-9e57-a0d21f72cdf0	9cb7e09b-c47f-484a-a214-66d10ded483b	200G	1200	2026-04-27 17:30:47.472599+00
ddf303fc-52ff-4841-ace5-20231b00f664	b62c9baa-9006-40e8-b582-7a8af0d8d6c6	2G	40	2026-04-27 17:32:51.449183+00
d147d56f-aaca-421f-a0f3-a2fb87ffc47a	b62c9baa-9006-40e8-b582-7a8af0d8d6c6	5G 	70	2026-04-27 17:32:56.278031+00
febfdced-34f8-4b27-af41-9c783dd86591	b62c9baa-9006-40e8-b582-7a8af0d8d6c6	10G	130	2026-04-27 17:33:00.644486+00
1012477f-2de7-4b24-8795-f5e13fc7e484	b62c9baa-9006-40e8-b582-7a8af0d8d6c6	20G	240	2026-04-27 17:33:05.585769+00
58a4b457-abd5-403b-b0d5-94d4e2ff7549	b62c9baa-9006-40e8-b582-7a8af0d8d6c6	50G	500	2026-04-27 17:33:15.849416+00
3ccfbda9-5d3c-40ce-8d14-61a8b8e326f3	dd0a395b-3e62-4a99-95dd-7170deeae68b	2G	40	2026-04-27 17:34:31.500765+00
5f635b84-0311-42c2-b5b4-83ca7c4ff597	dd0a395b-3e62-4a99-95dd-7170deeae68b	5G	70	2026-04-27 17:34:36.705677+00
e7e89927-2310-4650-8626-cf0f263b63f6	dd0a395b-3e62-4a99-95dd-7170deeae68b	10G	130	2026-04-27 17:34:41.406448+00
ba53abf5-e2cc-48b0-8504-1845ba346dbf	325d15c0-7902-4d8d-93f8-8619575db5ea	20G	240	2026-04-27 17:36:56.038617+00
c60522d8-3392-48fa-9e0e-4a36d98ba797	d0fbc38f-a9da-4a07-876c-aab34b1827b2	10G	130	2026-04-27 17:38:22.517629+00
d1b0b9b1-2d98-4121-bd5b-0c7e60d25e47	8bff33c3-0f68-49f3-9535-bded4b99d629	10G	130	2026-04-27 17:39:58.400917+00
973e40d8-565b-45cb-b60b-d54224d87cd3	55adf4e0-968f-4c1e-b71c-0be93b7df654	200G	1100	2026-04-27 20:18:16.288445+00
78da347e-b13b-4e25-ac2d-3f422a2e6978	4d085f92-ab4a-430d-92cb-ea3fd3fe5010	2	80	2026-04-27 20:25:10.410768+00
f21326a3-3ff5-4f2c-866d-8fe97061039b	b54825c6-3811-4dc5-af26-c62009e165b1	5	200	2026-04-27 20:27:57.887109+00
ff99fda7-49a9-4122-819f-3b2ea89cbb4b	f5b82f01-71c4-47d3-ab0a-035ba80c51ab	20	600	2026-04-27 20:29:51.625787+00
fe8d84f8-1110-4cac-9316-728bb2d57486	a1dccea8-4839-4efd-992c-df9b525e7076	2	80	2026-04-27 20:33:39.491724+00
cc826255-0cc5-4550-883a-191748e80a3d	31132b9c-8d7a-445f-a66a-7f561ac7d248	10	350	2026-04-27 20:35:21.814146+00
5820f5d2-0cd8-42ae-b6f5-7e87a0489dc4	31132b9c-8d7a-445f-a66a-7f561ac7d248	100	2400	2026-04-27 20:35:34.847718+00
cdb7af8e-b795-4aae-b2c8-593b86519510	bf183c93-2be6-4cdb-a496-045f76dd91ad	5	200	2026-04-27 20:38:34.438754+00
f4585f65-0c0b-447a-9e14-d46ca6ca12dc	5b9f08d7-eef9-4bdf-97b8-46a5e34a5b6d	10	350	2026-04-27 20:40:09.142477+00
aba151b3-9a5b-4b93-8afd-b9e0e95bb878	18678b8c-6210-4c41-bc7b-cd60c50bc5df	7G	110	2026-04-27 20:43:53.81709+00
cb4fa255-5822-4c2c-9291-32b8ccf1ff51	bebc4934-8f34-42f6-a735-4d3057a93dae	3.5G	60	2026-04-27 20:49:36.283219+00
edb5be4c-5297-434b-a95e-44ca619fa3c2	00942c89-501e-40b2-bb40-4e331c7af94d	3.5G 	90	2026-04-27 20:53:04.046785+00
98431983-f9ba-4167-857e-85b4cfb5f1a9	613f0add-be12-4dff-920f-56d1a0572cd6	5	190	2026-04-27 20:59:42.41488+00
9c20cd40-67ac-4a1f-86b5-36de50622c8e	e01c7e35-64f0-467a-b257-c9f2735df376	5	190	2026-04-27 21:08:26.45738+00
eab954e7-712c-4daf-9ce5-a0472176c447	dd0a395b-3e62-4a99-95dd-7170deeae68b	20G	240	2026-04-27 17:34:47.487984+00
f63ae5b6-7276-4384-b9d8-6bd25020c357	2a94ac0d-46bf-4f9a-bfd1-fcc179712d2f	10G	100	2026-04-27 20:21:42.928555+00
ef5dc7d5-6c6d-4663-a753-6b46c12d9550	4d085f92-ab4a-430d-92cb-ea3fd3fe5010	5 	200	2026-04-27 20:25:14.506602+00
9bfa8d90-6ee8-479a-9b3d-b51008fa6da3	b54825c6-3811-4dc5-af26-c62009e165b1	10	350	2026-04-27 20:28:02.02399+00
8a0d70e0-4a2f-4c03-a025-d80b767e510c	6970f71f-e8ef-4249-942e-25ed614839d7	1	50	2026-04-27 20:31:26.175776+00
4c238b30-3de4-4721-b495-6adea42374c9	6970f71f-e8ef-4249-942e-25ed614839d7	50	1300	2026-04-27 20:31:50.785033+00
f3d5ca94-fc3b-452d-8c28-b488e0265b81	a1dccea8-4839-4efd-992c-df9b525e7076	5	200	2026-04-27 20:33:43.574458+00
261f4739-0dc8-497b-9af1-237863ba9fef	31132b9c-8d7a-445f-a66a-7f561ac7d248	50	1300	2026-04-27 20:35:30.631056+00
e5841ce9-2db7-4d0e-a7f6-fbfc86d469e0	bf183c93-2be6-4cdb-a496-045f76dd91ad	10	350	2026-04-27 20:38:39.720669+00
2938112d-3b69-4d62-9b33-5ac45890d5f9	7ee02ba5-e351-469a-8389-d6313ea1b610	1	50	2026-04-27 20:41:42.797546+00
a482292f-1917-4fa5-a856-790533ffc317	7ee02ba5-e351-469a-8389-d6313ea1b610	50	1300	2026-04-27 20:42:08.274947+00
0add2859-8cf8-4c03-a503-8b6eabc54af9	18678b8c-6210-4c41-bc7b-cd60c50bc5df	10.5G	140	2026-04-27 20:43:59.810299+00
afda8852-97ae-4513-87a2-c28ccb05402a	dbb02ca8-8af8-4b2b-be4f-da605784064b	112G	960	2026-04-27 20:46:12.20062+00
9c1b4cd2-767e-4bd9-b986-82f494a94545	bebc4934-8f34-42f6-a735-4d3057a93dae	7G	110	2026-04-27 20:49:41.273239+00
5ea9fbff-1fed-44c9-9b12-2cd6ecc47af2	a9101d96-da35-4f87-9ab4-8f9f963c621b	1	50	2026-04-27 20:57:28.268242+00
1471391d-9c11-47c7-8654-53a5a9443409	a9101d96-da35-4f87-9ab4-8f9f963c621b	10	330	2026-04-27 20:57:49.881339+00
a600730e-a374-4c53-9ee9-3a29e6708989	613f0add-be12-4dff-920f-56d1a0572cd6	10	330	2026-04-27 20:59:46.460666+00
bc9e3fcf-2e01-456a-b278-b5ea275854ef	e01c7e35-64f0-467a-b257-c9f2735df376	10	330	2026-04-27 21:08:30.819814+00
3fd0edc5-a91d-4439-b1f1-2c56f8e5f40c	dd0a395b-3e62-4a99-95dd-7170deeae68b	50G	500	2026-04-27 17:34:51.823702+00
552d947e-34b7-4d24-9bba-16bcfd41666d	2a94ac0d-46bf-4f9a-bfd1-fcc179712d2f	20G	180	2026-04-27 20:21:48.284215+00
8dfdd750-9131-4d3c-bf35-2314962aba1b	325d15c0-7902-4d8d-93f8-8619575db5ea	2G	40	2026-04-27 17:36:35.82767+00
0a16c32b-d850-4d33-9729-744d9d5a7783	325d15c0-7902-4d8d-93f8-8619575db5ea	5G	70	2026-04-27 17:36:44.877971+00
90f9492d-e871-40df-951d-4a0054ddef7a	325d15c0-7902-4d8d-93f8-8619575db5ea	10G	130	2026-04-27 17:36:48.917625+00
ae6ae0d4-2d18-46f9-bb4e-b0d6e5d54106	325d15c0-7902-4d8d-93f8-8619575db5ea	50G	500	2026-04-27 17:37:00.277488+00
0a03e18c-9dca-4633-8ee5-d7758df57418	d0fbc38f-a9da-4a07-876c-aab34b1827b2	2G	40	2026-04-27 17:38:07.619021+00
a610bd36-2f92-4b9b-98d5-3d218beb386a	d0fbc38f-a9da-4a07-876c-aab34b1827b2	5G	70	2026-04-27 17:38:15.12721+00
81169f16-b056-4a26-af8c-969bf0b7749d	d0fbc38f-a9da-4a07-876c-aab34b1827b2	20G	240	2026-04-27 17:38:32.202461+00
d0c0c4d8-4d58-467c-9803-a0b0f45d8a64	d0fbc38f-a9da-4a07-876c-aab34b1827b2	50G	500	2026-04-27 17:38:37.767971+00
dd475dd6-733c-4279-891c-41772b895e00	8bff33c3-0f68-49f3-9535-bded4b99d629	2G	40	2026-04-27 17:39:49.450206+00
7a1a4777-9d83-4aed-9116-87f274820418	8bff33c3-0f68-49f3-9535-bded4b99d629	5G	70	2026-04-27 17:39:54.212988+00
d4bbc2e9-3484-425c-8294-f64836f5528b	8bff33c3-0f68-49f3-9535-bded4b99d629	20G	240	2026-04-27 17:40:05.614008+00
26a543e8-7518-4116-9b1b-311a05eeb14b	8bff33c3-0f68-49f3-9535-bded4b99d629	50G	500	2026-04-27 17:40:10.047356+00
59e221e5-4711-4573-8695-75109ba83315	354e8659-ef4f-4a29-bfd7-f02f2f90d2a0	2G	50	2026-04-27 17:54:50.53745+00
28768954-d683-4c48-a2ba-a93ceea98945	354e8659-ef4f-4a29-bfd7-f02f2f90d2a0	5G	100	2026-04-27 17:54:55.024682+00
35b7ca19-dc65-4785-8737-d1711422a1ee	354e8659-ef4f-4a29-bfd7-f02f2f90d2a0	10G	190	2026-04-27 17:54:59.851106+00
aed0f4ab-e7f3-4edc-a2a0-63ac9a43abc5	354e8659-ef4f-4a29-bfd7-f02f2f90d2a0	20G	350	2026-04-27 17:55:05.41023+00
0a948926-14d6-4d2c-8cae-3ebe3d29f7fb	fe6c820d-a4a2-49b3-9031-c884f760259d	2G	40	2026-04-27 17:56:50.042882+00
00a97713-982a-4355-9e50-f56b3ca9951d	fe6c820d-a4a2-49b3-9031-c884f760259d	5G	80	2026-04-27 17:56:54.869139+00
23cc3b75-ff28-4fe4-86a7-00f92de6a587	fe6c820d-a4a2-49b3-9031-c884f760259d	10G	150	2026-04-27 17:56:59.604802+00
615a2bd6-c153-4881-b067-2ed59533eb7c	fe6c820d-a4a2-49b3-9031-c884f760259d	20G	280	2026-04-27 17:57:04.96124+00
7fcddc09-29a1-4d05-859f-ef1dafb2ddc6	fe6c820d-a4a2-49b3-9031-c884f760259d	50G	550	2026-04-27 17:57:11.246807+00
d1b6c0da-1a34-4009-89b1-40de56c92351	1d395f77-0b75-4637-861c-4ae6880e7aa0	2G	40	2026-04-27 17:59:32.935986+00
18c19d69-26ae-4c43-b25b-7ed3b164b6dc	1d395f77-0b75-4637-861c-4ae6880e7aa0	5G	80	2026-04-27 17:59:37.101554+00
9bb6c197-0fff-4efd-87bc-775d89369a3d	1d395f77-0b75-4637-861c-4ae6880e7aa0	10G	150	2026-04-27 17:59:42.698785+00
9badb1d0-8439-499c-b56c-68d907dda00d	1d395f77-0b75-4637-861c-4ae6880e7aa0	20G	280	2026-04-27 17:59:47.139696+00
82115088-2d0c-4f73-9a8f-d66c1ada0492	1d395f77-0b75-4637-861c-4ae6880e7aa0	50G	550	2026-04-27 17:59:51.636378+00
0917b485-6f40-4820-9398-0e3959790a2c	89e6ee91-73bc-4f6e-9dc3-423722bc2ca7	2G	30	2026-04-27 18:02:15.801316+00
a1a2cf46-391e-4a83-a322-0809909b33cd	89e6ee91-73bc-4f6e-9dc3-423722bc2ca7	5G	70	2026-04-27 18:02:20.554917+00
17ed48f4-2bd1-4591-baab-e85efee7298f	89e6ee91-73bc-4f6e-9dc3-423722bc2ca7	10G	120	2026-04-27 18:02:24.83272+00
6e038c42-3827-481f-bb78-5cd997d54cd7	89e6ee91-73bc-4f6e-9dc3-423722bc2ca7	20G	220	2026-04-27 18:02:30.44499+00
3770c480-6774-420c-914a-6558eaf13ab8	89e6ee91-73bc-4f6e-9dc3-423722bc2ca7	50G	400	2026-04-27 18:02:35.096108+00
df9825e8-9b1b-4e0d-ace7-2502f9386c6e	89e6ee91-73bc-4f6e-9dc3-423722bc2ca7	100G	750	2026-04-27 18:02:40.596407+00
4e09bc86-9c97-40d6-ba33-7f7728afda2b	89e6ee91-73bc-4f6e-9dc3-423722bc2ca7	500G	3500	2026-04-27 18:02:53.728686+00
1f1e12df-3c51-436e-b0bd-565497576e76	89e6ee91-73bc-4f6e-9dc3-423722bc2ca7	1000G	6750	2026-04-27 18:02:59.722353+00
bd14aeac-37da-4f12-99f8-fc94cd1b8029	7edc673a-d200-4318-9c32-c27acea8414d	2G	30	2026-04-27 18:05:15.346311+00
800f70c3-9472-4f18-babc-695c732b64b0	7edc673a-d200-4318-9c32-c27acea8414d	5G	70	2026-04-27 18:05:19.647834+00
3a72d1e8-eb2d-451e-a980-02e50975d572	7edc673a-d200-4318-9c32-c27acea8414d	10G	120	2026-04-27 18:05:24.130567+00
8084fa48-4d78-44a6-aa74-4c75cb851eba	7edc673a-d200-4318-9c32-c27acea8414d	20G	220	2026-04-27 18:05:29.472561+00
b2f4c632-4246-43ac-8b47-f6aef2f7b462	7edc673a-d200-4318-9c32-c27acea8414d	50G	400	2026-04-27 18:05:34.84398+00
85ad4f99-79f8-4b80-8968-eea53c139929	7edc673a-d200-4318-9c32-c27acea8414d	100G	750	2026-04-27 18:05:39.758472+00
cdeef41d-dcb2-4eb9-bf45-a22e9a0be15c	7edc673a-d200-4318-9c32-c27acea8414d	500G	3500	2026-04-27 18:05:44.459676+00
96c643c4-aeb1-4861-8ba9-75ebda949e24	7edc673a-d200-4318-9c32-c27acea8414d	1000G	6750	2026-04-27 18:05:50.465873+00
8a7e4888-611a-4640-bc54-905ecd9f3e38	877a5021-c6e6-4d87-a44c-3172ca28d438	2G	40	2026-04-27 18:07:56.732145+00
829633ea-24cf-4df2-86ba-84617d95deb9	877a5021-c6e6-4d87-a44c-3172ca28d438	5G	80	2026-04-27 18:08:01.219619+00
861b6644-b785-45d7-8573-5f2432276645	877a5021-c6e6-4d87-a44c-3172ca28d438	10G	150	2026-04-27 18:08:16.701619+00
339a1d95-12bc-4a6a-921f-888903081c00	218382f0-dbb6-4b29-98a2-cf05466a7726	2G	30	2026-04-27 18:09:51.781965+00
cc604195-611d-448b-b7e1-c69ad67b4c1f	218382f0-dbb6-4b29-98a2-cf05466a7726	5G	70	2026-04-27 18:09:56.815723+00
6496b2e1-460a-49dc-bde1-d92803960699	218382f0-dbb6-4b29-98a2-cf05466a7726	10G	120	2026-04-27 18:10:02.96832+00
594a2532-2511-4c96-99a3-4182c52d04b6	218382f0-dbb6-4b29-98a2-cf05466a7726	20G	220	2026-04-27 18:10:09.665296+00
e7089ad3-9573-48b0-8d6c-41000b1d4e60	25c7d0cb-58a6-43d5-92fc-7fbe160b59c6	2G	40	2026-04-27 18:11:51.666716+00
2a22e932-41e7-43a8-a7b3-ae54d5eb8a72	25c7d0cb-58a6-43d5-92fc-7fbe160b59c6	5G	80	2026-04-27 18:11:57.451636+00
12f056b9-0363-44d6-9bb5-76be17c2932f	25c7d0cb-58a6-43d5-92fc-7fbe160b59c6	10G	150	2026-04-27 18:12:01.956908+00
fa56df2c-21af-4530-bc0d-486fb271c110	2c3acab7-5a15-4acd-a1ab-d29ead4b0ad5	2G	40	2026-04-27 18:13:17.444521+00
be237dd8-8894-4691-99b7-60dde02c11e4	2c3acab7-5a15-4acd-a1ab-d29ead4b0ad5	5G	80	2026-04-27 18:13:22.001044+00
c617d7f3-d56a-4cc9-9c57-1553bc32df50	2c3acab7-5a15-4acd-a1ab-d29ead4b0ad5	10G	150	2026-04-27 18:13:26.275327+00
ba1d3477-71c4-4e78-8e2d-02d2c34198cd	2c3acab7-5a15-4acd-a1ab-d29ead4b0ad5	20G	280	2026-04-27 18:13:52.08131+00
9bd8f756-33c2-4387-a362-10497c2c142a	2c3acab7-5a15-4acd-a1ab-d29ead4b0ad5	50G	600	2026-04-27 18:13:57.20878+00
80dc9e5f-5781-4798-8320-65243e527a1a	2c3acab7-5a15-4acd-a1ab-d29ead4b0ad5	100G	1050	2026-04-27 18:14:02.989809+00
39d76eb8-6133-460c-9231-21cb1d109917	25c7d0cb-58a6-43d5-92fc-7fbe160b59c6	20G	280	2026-04-27 18:14:38.28023+00
55e8715d-16b2-482e-ae84-6629b47257ee	25c7d0cb-58a6-43d5-92fc-7fbe160b59c6	50G	600	2026-04-27 18:14:43.502679+00
631e1344-24ff-4da9-8e90-042e37209fc1	25c7d0cb-58a6-43d5-92fc-7fbe160b59c6	100G	1050	2026-04-27 18:14:47.730414+00
d60a1c21-ce80-41c6-98e8-0eb25a7ad1bb	0ccd373e-04ad-49cc-8838-8f0fcadb7214	2G	40	2026-04-27 18:16:10.42518+00
cc588d30-90c4-467c-af53-b6b024f20be0	0ccd373e-04ad-49cc-8838-8f0fcadb7214	5G	80	2026-04-27 18:16:16.74917+00
2b67a9b4-6840-491b-a8ef-f43a7620eeeb	0ccd373e-04ad-49cc-8838-8f0fcadb7214	10G	150	2026-04-27 18:16:21.164817+00
07b3e488-5806-4f25-bfed-caae69b6d11b	0ccd373e-04ad-49cc-8838-8f0fcadb7214	20G	280	2026-04-27 18:16:27.478843+00
fe860d1e-c5ad-40db-b085-03febc3a1624	0ccd373e-04ad-49cc-8838-8f0fcadb7214	50G	600	2026-04-27 18:16:42.44028+00
0061732f-8630-4cef-92b8-5e71b0b9355f	0ccd373e-04ad-49cc-8838-8f0fcadb7214	100G	1050	2026-04-27 18:16:47.422986+00
44f44883-1e74-4b49-b1dd-6a4c1e6ccdaf	b61f75fa-85ea-454a-89d1-6f8fb260b7d4	2G	40	2026-04-27 18:18:44.829816+00
892a18ae-81f6-4cdd-a56b-18338ae174f5	b61f75fa-85ea-454a-89d1-6f8fb260b7d4	5G	80	2026-04-27 18:18:49.037905+00
fc2ef2e5-ccbb-4421-bf2f-1a650df2a936	b61f75fa-85ea-454a-89d1-6f8fb260b7d4	10G	150	2026-04-27 18:18:53.136877+00
f8212e5f-64dc-40f7-bb64-1a451c3dc5f2	b61f75fa-85ea-454a-89d1-6f8fb260b7d4	20G	280	2026-04-27 18:18:57.855505+00
578b4132-7e11-4193-a6d1-d97e75a72898	b61f75fa-85ea-454a-89d1-6f8fb260b7d4	50G	600	2026-04-27 18:19:03.718621+00
74f0cf00-3d60-46bc-ba9f-d53fce5aa950	b61f75fa-85ea-454a-89d1-6f8fb260b7d4	100G	1050	2026-04-27 18:19:08.823769+00
dd609abc-cfc0-493a-bf45-f7a41de610e2	260b0243-494c-4207-a54a-c557ef132599	2G	40	2026-04-27 18:20:31.132024+00
6ac91b54-14d4-4e38-a5fc-c1b9574d1a2d	260b0243-494c-4207-a54a-c557ef132599	5G	80	2026-04-27 18:20:38.524028+00
a8bcf318-d68e-4f01-acaa-c2034a8ff054	260b0243-494c-4207-a54a-c557ef132599	10G	150	2026-04-27 18:20:43.171062+00
8b86adc9-97d5-473a-8eb3-16b5133dbdcb	260b0243-494c-4207-a54a-c557ef132599	20G	280	2026-04-27 18:20:51.642495+00
b700dd0f-e9fb-4c8a-8693-532c84b5c9a3	260b0243-494c-4207-a54a-c557ef132599	50G	600	2026-04-27 18:21:00.543181+00
f15393b0-2402-4133-a0dc-2a9e2003c740	260b0243-494c-4207-a54a-c557ef132599	100G	1050	2026-04-27 18:21:05.801628+00
c04b1feb-80a3-414a-95c5-9829702624ad	42df53a5-5fa0-427b-a3c5-21979c39bb38	2G	40	2026-04-27 18:22:43.706722+00
e94dc2f2-d900-438f-8444-adb05ec14077	42df53a5-5fa0-427b-a3c5-21979c39bb38	5G	80	2026-04-27 18:22:58.75268+00
1a9e51f6-8775-4bbe-af3a-a20a7ab67ef1	42df53a5-5fa0-427b-a3c5-21979c39bb38	10G	150	2026-04-27 18:23:04.17704+00
8f664495-0d32-4f52-b339-28b8fac717d5	42df53a5-5fa0-427b-a3c5-21979c39bb38	20G	280	2026-04-27 18:23:10.268084+00
fb507d98-4c50-40b9-8fd1-3644d26305af	42df53a5-5fa0-427b-a3c5-21979c39bb38	50G	600	2026-04-27 18:23:14.06969+00
d8d1e900-da45-4127-88c4-913cbe86fe5f	42df53a5-5fa0-427b-a3c5-21979c39bb38	100G	1050	2026-04-27 18:23:18.473339+00
322348fd-2e12-4aea-9967-191531275fab	46980584-75e2-43dc-a96f-f505579b97c3	1G	50	2026-04-27 18:28:57.84473+00
8abc87c7-62b7-4e31-897b-6ff42058d20c	46980584-75e2-43dc-a96f-f505579b97c3	2G	80	2026-04-27 18:29:02.472552+00
0b6d017d-f3e8-453b-9799-8d08bbc789f8	46980584-75e2-43dc-a96f-f505579b97c3	5G	160	2026-04-27 18:29:07.611731+00
c610706d-6a5d-4c07-8938-cddc19d88074	46980584-75e2-43dc-a96f-f505579b97c3	10G	300	2026-04-27 18:29:12.628224+00
ab2cb298-7d4b-47d4-8d04-63e0a1cc3486	46980584-75e2-43dc-a96f-f505579b97c3	20G	560	2026-04-27 18:29:17.402003+00
95db8098-4da9-4963-aa72-7a0a94a5d16e	99cd1547-c0f1-47b9-985a-250bc37f2118	1G	50	2026-04-27 18:30:29.780216+00
11127abd-1076-41fc-9e60-87623c906978	99cd1547-c0f1-47b9-985a-250bc37f2118	2G	80	2026-04-27 18:30:34.124031+00
a27bea4a-7c12-4074-a79e-95b827b78a58	99cd1547-c0f1-47b9-985a-250bc37f2118	5G	160	2026-04-27 18:30:38.266732+00
b1d1651e-9df4-472a-8047-f7ff44e6a783	99cd1547-c0f1-47b9-985a-250bc37f2118	10G	300	2026-04-27 18:30:42.571827+00
765d5be2-f103-4ca8-8a50-58337bfdcc88	99cd1547-c0f1-47b9-985a-250bc37f2118	20G	560	2026-04-27 18:30:46.811108+00
3b8060ef-9fa1-40a3-82f1-b493acd0ce5a	3d4323da-4c2b-4585-aaa0-db614989855f	1G	50	2026-04-27 18:33:10.298603+00
67dfd9cf-2aa0-4fdc-86e9-549a21b3fd7b	3d4323da-4c2b-4585-aaa0-db614989855f	2G	80	2026-04-27 18:33:14.816638+00
632ae6fb-4942-44a5-bdd5-efa95942ddbc	3d4323da-4c2b-4585-aaa0-db614989855f	5G	160	2026-04-27 18:33:19.80546+00
89447b4f-08ca-4719-bc03-9877d86646ff	3d4323da-4c2b-4585-aaa0-db614989855f	10G	300	2026-04-27 18:33:25.125058+00
00e165d6-c790-4cc9-8a02-d191d21bcb67	3d4323da-4c2b-4585-aaa0-db614989855f	20G	560	2026-04-27 18:33:29.384723+00
78046548-7971-4c0b-9880-fe661928fe9c	2a94ac0d-46bf-4f9a-bfd1-fcc179712d2f	50G	350	2026-04-27 20:21:52.88899+00
5f3049c9-85fe-4142-8898-2ae0339c5e3d	08cfcde6-527c-4c5a-bdf2-d19d64d7a4dd	1G	50	2026-04-27 18:35:23.662456+00
3a1c2e64-9036-4072-a04c-a5aa08e44772	08cfcde6-527c-4c5a-bdf2-d19d64d7a4dd	2G	80	2026-04-27 18:35:29.249653+00
0053062e-7dcc-4bc5-b4bf-814831efb280	08cfcde6-527c-4c5a-bdf2-d19d64d7a4dd	5G	160	2026-04-27 18:35:35.968022+00
692cbabd-ef56-4dca-8583-a674a48e5495	08cfcde6-527c-4c5a-bdf2-d19d64d7a4dd	10G	300	2026-04-27 18:35:39.926217+00
503e8767-dbb8-4faf-b738-966d44ca626c	08cfcde6-527c-4c5a-bdf2-d19d64d7a4dd	20G	560	2026-04-27 18:35:44.246314+00
5a943149-4af4-45fd-ba26-c24314bd6c02	2ca7f8e3-cd76-4bcb-b3d9-b1e64621e783	1G	50	2026-04-27 18:37:24.619211+00
e63a42da-a819-45ae-856e-d4b5b7ef9cc7	2ca7f8e3-cd76-4bcb-b3d9-b1e64621e783	2G	80	2026-04-27 18:37:30.269424+00
37d56996-7e8e-404d-8ddf-4e8f1eab1930	2ca7f8e3-cd76-4bcb-b3d9-b1e64621e783	5G	160	2026-04-27 18:37:35.0482+00
8b3f1545-ff9a-41f4-9eff-ca9ac0d337c1	2ca7f8e3-cd76-4bcb-b3d9-b1e64621e783	10G	300	2026-04-27 18:37:40.216327+00
30aec6af-547a-4a67-a745-c42b0f76bf4a	2ca7f8e3-cd76-4bcb-b3d9-b1e64621e783	20G	560	2026-04-27 18:37:45.508137+00
1c16f2f2-63e1-42da-bbcb-8266e83447cd	9852911e-e820-401b-b18a-fe09538f4aa5	1G	50	2026-04-27 18:39:51.146328+00
bc12e0e5-22d8-4608-9d29-58295306132f	9852911e-e820-401b-b18a-fe09538f4aa5	2G	80	2026-04-27 18:39:55.990212+00
b9a6a918-370f-44f5-b8d7-e07c620b5217	9852911e-e820-401b-b18a-fe09538f4aa5	5G	160	2026-04-27 18:40:00.456989+00
5994fad0-1ebf-409e-8492-f95c5aed0813	9852911e-e820-401b-b18a-fe09538f4aa5	10G	300	2026-04-27 18:40:05.16094+00
10160989-2a4e-4e69-9fdc-47c6b9f35efc	9852911e-e820-401b-b18a-fe09538f4aa5	20G	560	2026-04-27 18:40:09.306904+00
e8a0bd24-6264-4450-bbbc-aef98e28e248	e04a9f2e-ef13-4d5e-a4b5-9a429c955653	2G	40	2026-04-27 18:42:02.093424+00
494cf16a-cd3e-43e3-a33a-17aad2427e30	e04a9f2e-ef13-4d5e-a4b5-9a429c955653	5G	80	2026-04-27 18:42:09.144782+00
7382db35-c980-46fe-afdd-b79906da9ae9	e04a9f2e-ef13-4d5e-a4b5-9a429c955653	10G	150	2026-04-27 18:42:14.382562+00
92469836-a208-4e66-9533-bb1c6e317d90	e04a9f2e-ef13-4d5e-a4b5-9a429c955653	20G	280	2026-04-27 18:42:20.521713+00
36132053-3c9b-4597-a557-67059b507e53	9bf8082c-1edf-40e0-8093-3a5c8c686e81	2G	40	2026-04-27 18:44:59.277275+00
586fddd6-700d-4321-9c26-e130b7f91766	9bf8082c-1edf-40e0-8093-3a5c8c686e81	5G	80	2026-04-27 18:45:04.182393+00
0f1d997b-7ca0-4d6c-ba9f-cc28957ed408	9bf8082c-1edf-40e0-8093-3a5c8c686e81	10G	150	2026-04-27 18:45:08.362403+00
e88598fb-fa20-4c54-a191-a5c4719af6f1	4d085f92-ab4a-430d-92cb-ea3fd3fe5010	10	350	2026-04-27 20:25:18.668101+00
cf01def1-640d-43bc-ba5d-7ac9e1438f30	9bf8082c-1edf-40e0-8093-3a5c8c686e81	20G	280	2026-04-27 18:45:23.745697+00
e15e19b2-9879-40d5-9841-e8dd2ac28d97	02114c96-ba7a-44ad-b704-ac344eb719f0	2G	40	2026-04-27 18:46:57.48571+00
a05bd70a-284b-4b32-b692-d2ac037c7967	02114c96-ba7a-44ad-b704-ac344eb719f0	5G	80	2026-04-27 18:47:01.416891+00
708ad566-dc99-4e60-8e9f-dcade15dfd27	02114c96-ba7a-44ad-b704-ac344eb719f0	10G	150	2026-04-27 18:47:05.66656+00
9596aebd-47f1-4524-b3f3-82633f047e0e	02114c96-ba7a-44ad-b704-ac344eb719f0	20G	280	2026-04-27 18:47:09.852971+00
45f8bbfd-47ae-4f1f-b6c1-4573bbbe192a	832fc8a1-cd9f-442a-8640-31229b1d211a	2G	50	2026-04-27 18:49:06.510937+00
98ba4c88-f0be-4fd4-af1c-2c75c1a7e0cc	832fc8a1-cd9f-442a-8640-31229b1d211a	5G	90	2026-04-27 18:49:11.01899+00
d230b2ce-f9ae-4533-a380-debd01e061ac	b54825c6-3811-4dc5-af26-c62009e165b1	20	600	2026-04-27 20:28:08.948485+00
67477c4e-a985-4024-b21e-90577e612c67	832fc8a1-cd9f-442a-8640-31229b1d211a	10G	170	2026-04-27 18:49:29.017275+00
2be4e1d3-c68c-498e-abe2-35cfad17a1af	832fc8a1-cd9f-442a-8640-31229b1d211a	20G	350	2026-04-27 18:49:33.545425+00
d6b8ffcd-55ac-4710-b54d-093fb9513807	88aca951-3649-4e41-b7b9-b620b23c360a	2G	50	2026-04-27 18:54:13.379859+00
4e20a062-8a82-4fc1-90c3-9fb227ffc761	88aca951-3649-4e41-b7b9-b620b23c360a	5G	100	2026-04-27 18:54:22.259077+00
b081bdd6-b639-483f-b581-f32931da61a8	88aca951-3649-4e41-b7b9-b620b23c360a	10G	190	2026-04-27 18:54:27.163165+00
108cf249-1371-4f0b-82ed-bbf3d7ae021d	88aca951-3649-4e41-b7b9-b620b23c360a	20G	360	2026-04-27 18:54:38.11993+00
b8616566-dc04-42e0-afcc-58c62a0fc8ec	c596b9a5-1500-48f5-9f00-8e63f0785afd	2G	50	2026-04-27 18:56:33.934276+00
11611819-92a5-4012-a99a-fd118238093c	c596b9a5-1500-48f5-9f00-8e63f0785afd	5G	100	2026-04-27 18:56:39.671705+00
f41d25a8-8eb7-4841-a5e6-d0cb5c55543b	c596b9a5-1500-48f5-9f00-8e63f0785afd	10G	190	2026-04-27 18:56:44.60182+00
38af5f2e-8872-4e81-a62a-ad74641ddcb6	c596b9a5-1500-48f5-9f00-8e63f0785afd	20G	360	2026-04-27 18:56:50.017689+00
d09391c8-e9b3-4668-970e-8ef74000b6e3	74bccc93-e772-4f31-a5cd-c57f426ed883	2G	50	2026-04-27 18:58:25.1386+00
d97c14d4-8f96-4316-9ee0-9166938ec44b	74bccc93-e772-4f31-a5cd-c57f426ed883	5G	100	2026-04-27 18:58:29.410988+00
81258bf8-4328-4d0c-ae88-01c25ec18ad9	74bccc93-e772-4f31-a5cd-c57f426ed883	10G	190	2026-04-27 18:58:33.967216+00
be103c11-d489-4250-8a32-ef76e2c24a35	74bccc93-e772-4f31-a5cd-c57f426ed883	20G	360	2026-04-27 18:58:38.490745+00
9350f634-b940-49f3-b41c-48fc6eebb886	6a32a24d-ce8b-415c-8c38-109b6e0ae9f0	2G	30	2026-04-27 19:00:49.81895+00
fe7ef3fd-7608-48b7-b8ec-b885d8f2634c	6a32a24d-ce8b-415c-8c38-109b6e0ae9f0	5G	60	2026-04-27 19:00:55.874255+00
ac83c74f-f7e2-4091-9317-05574153de00	6a32a24d-ce8b-415c-8c38-109b6e0ae9f0	10G	110	2026-04-27 19:01:01.69246+00
389872c2-125e-4a2f-870d-95c49195c6e7	6a32a24d-ce8b-415c-8c38-109b6e0ae9f0	20G	200	2026-04-27 19:01:07.340868+00
d6dcdecd-b919-4644-b077-fd33beab3bbc	6a32a24d-ce8b-415c-8c38-109b6e0ae9f0	50G	350	2026-04-27 19:01:12.020227+00
23a03cff-223d-4815-b4c0-f7ce25b65d03	6a32a24d-ce8b-415c-8c38-109b6e0ae9f0	100G	650	2026-04-27 19:01:17.785316+00
3273598f-b9e8-4e19-af92-11285cfe3779	bd30a69c-4367-4ac7-81c9-c4bc3191a1a2	2G	30	2026-04-27 19:06:12.096908+00
faeecdd7-e096-44e6-b12c-86b160ca3a69	bd30a69c-4367-4ac7-81c9-c4bc3191a1a2	5G	60	2026-04-27 19:06:17.788408+00
c0888c31-15a6-455d-aebe-5005fab21fea	bd30a69c-4367-4ac7-81c9-c4bc3191a1a2	10G	110	2026-04-27 19:06:23.078699+00
f470bc56-7d21-4f5b-ac79-31ee2209d207	bd30a69c-4367-4ac7-81c9-c4bc3191a1a2	20G	200	2026-04-27 19:06:28.602248+00
509314be-d515-46bf-a612-7b66d5cf0cac	bd30a69c-4367-4ac7-81c9-c4bc3191a1a2	50G	350	2026-04-27 19:06:33.683127+00
897a0b92-c768-485e-a360-3e4e567c57c1	bd30a69c-4367-4ac7-81c9-c4bc3191a1a2	100G	650	2026-04-27 19:06:39.375193+00
bd2d7e75-3b04-4824-b316-4f75b24fcb8c	e4e3634c-300a-4bb4-a5e1-55eed6450786	2G	30	2026-04-27 19:08:16.456982+00
721f63cb-ed3b-4ef4-aea4-d40f860938e9	6970f71f-e8ef-4249-942e-25ed614839d7	2	80	2026-04-27 20:31:31.683018+00
1947bcc8-3f3e-4b65-a5d0-cc31283a980f	e4e3634c-300a-4bb4-a5e1-55eed6450786	5G	60	2026-04-27 19:08:56.30105+00
f9747d17-f95e-484b-98e2-5e9125080c65	6970f71f-e8ef-4249-942e-25ed614839d7	100	2400	2026-04-27 20:31:57.913464+00
be76dd40-7928-4d95-8a39-5bdf9268f448	e4e3634c-300a-4bb4-a5e1-55eed6450786	10G	110	2026-04-27 19:09:12.593107+00
2f55f2ef-c28c-4ed2-91ed-6f537d7b181d	e4e3634c-300a-4bb4-a5e1-55eed6450786	20G	200	2026-04-27 19:09:19.892135+00
245303c1-ca68-4b9f-b6a2-a1dd6f7e1f8a	e4e3634c-300a-4bb4-a5e1-55eed6450786	50G	350	2026-04-27 19:09:25.078104+00
8f2442d5-1e08-4cee-ab0c-a7521f43d87b	e4e3634c-300a-4bb4-a5e1-55eed6450786	100G	650	2026-04-27 19:09:31.043186+00
8b9112a5-184d-4d84-9ca2-8821a53ba2ed	a1dccea8-4839-4efd-992c-df9b525e7076	10	350	2026-04-27 20:33:47.69781+00
19a4cce9-49a7-4060-8f44-b3698d746d63	4e4dcd88-533f-423d-9dc5-26344a86f65c	1G	40	2026-04-27 19:17:06.352183+00
327334ea-2fa5-43ad-b2cf-b874065511c6	4e4dcd88-533f-423d-9dc5-26344a86f65c	2G	60	2026-04-27 19:17:11.19287+00
4b28f7e0-35d3-4d57-9731-89dbea3483d9	4e4dcd88-533f-423d-9dc5-26344a86f65c	5G	160	2026-04-27 19:17:15.421984+00
f76e8725-30af-43f9-b25c-c00b23c6d068	4e4dcd88-533f-423d-9dc5-26344a86f65c	10G	280	2026-04-27 19:17:21.230991+00
f1320f41-45da-4044-994a-b2174465aae7	4e4dcd88-533f-423d-9dc5-26344a86f65c	20G	500	2026-04-27 19:17:26.474395+00
b524a029-2422-4bcd-a85c-0fda651b3974	8dc47481-f8b7-45e3-88c3-4847ad112a74	1G	40	2026-04-27 19:19:06.15167+00
2347a28e-ddb3-4c3a-914d-a5d52fa138e7	8dc47481-f8b7-45e3-88c3-4847ad112a74	2G	60	2026-04-27 19:19:14.25692+00
9cf60a80-b6f1-4c26-9fc8-fcc7e2c0ca77	8dc47481-f8b7-45e3-88c3-4847ad112a74	5G	160	2026-04-27 19:19:18.973268+00
a213bac6-17ff-4f2a-815b-270f983c7af9	8dc47481-f8b7-45e3-88c3-4847ad112a74	10G	280	2026-04-27 19:19:26.304475+00
9b637290-8109-4cb3-84ae-2f30717b0643	8dc47481-f8b7-45e3-88c3-4847ad112a74	20G	500	2026-04-27 19:19:30.630235+00
c9687ad2-bb87-43f4-9715-e5a6e0477ba4	94efbb23-ca8c-404f-909d-59d1b4d35bf3	1G	40	2026-04-27 19:20:44.242431+00
3c3f78a6-8302-4768-9142-715ed34d9ee8	94efbb23-ca8c-404f-909d-59d1b4d35bf3	2G	60	2026-04-27 19:20:50.091134+00
43fb055f-45e4-4d02-b11c-1173770a7e05	94efbb23-ca8c-404f-909d-59d1b4d35bf3	5G	160	2026-04-27 19:20:54.269528+00
2b3b162c-1541-4580-9f80-ef4ff44bd927	94efbb23-ca8c-404f-909d-59d1b4d35bf3	10G	280	2026-04-27 19:20:59.147836+00
71bcd215-bd4a-4e00-8765-03c9a794b529	94efbb23-ca8c-404f-909d-59d1b4d35bf3	20G	500	2026-04-27 19:21:03.34572+00
f5a0da51-ed77-4f09-b1b5-a0d749c66b1e	c7f174bc-3b9c-4779-ae8c-159b59dab98c	2G	160	2026-04-27 19:22:43.06562+00
582735d3-b1f6-4f89-96e1-89f185ac4960	c7f174bc-3b9c-4779-ae8c-159b59dab98c	4G	300	2026-04-27 19:22:48.441103+00
586e57cd-13a7-45c9-acfa-c61ba19ef089	06dffea5-e042-4740-9e6d-4f33bacd1e78	1	50	2026-04-27 20:36:36.902876+00
7af3a49e-46d0-4a93-b0ed-a6648d72cc40	c7f174bc-3b9c-4779-ae8c-159b59dab98c	6G 	400	2026-04-27 19:23:07.198675+00
3ec32eda-865d-4406-8ba1-4d56df914c14	c7f174bc-3b9c-4779-ae8c-159b59dab98c	10G	600	2026-04-27 19:23:21.048705+00
fc092565-ca4b-4d40-b578-928fd6a3657e	06dffea5-e042-4740-9e6d-4f33bacd1e78	2	80	2026-04-27 20:36:41.121368+00
f4dc4f2d-71d6-4d13-9908-de386af5e19b	06dffea5-e042-4740-9e6d-4f33bacd1e78	50	1300	2026-04-27 20:36:57.515221+00
61243ec8-950f-4480-b879-aa92889cc76c	bf183c93-2be6-4cdb-a496-045f76dd91ad	20	600	2026-04-27 20:38:44.324929+00
ea788a7c-c9dd-416f-9880-18618edaa5b0	7ee02ba5-e351-469a-8389-d6313ea1b610	2	80	2026-04-27 20:41:47.701009+00
cf1b5880-5f51-44a5-97b8-a670538f4d28	7ee02ba5-e351-469a-8389-d6313ea1b610	100	2400	2026-04-27 20:42:12.158926+00
31e32824-44ff-4ee9-b6a1-21cef111950b	18678b8c-6210-4c41-bc7b-cd60c50bc5df	28G	300	2026-04-27 20:44:05.296935+00
d64448e3-6f56-480e-8e8d-93a58e1cdea1	6d29f468-0c41-4f10-8737-aad000b9c270	3.5G	60	2026-04-27 20:47:46.278472+00
ae592703-809f-4b2a-9ed8-bea1beb98c49	bebc4934-8f34-42f6-a735-4d3057a93dae	10.5G	140	2026-04-27 20:49:46.402782+00
58fce1dd-f76c-42e3-9804-f644414e38ad	a9101d96-da35-4f87-9ab4-8f9f963c621b	2	80	2026-04-27 20:57:33.099756+00
88a169f7-4306-4c04-a2e0-cc0e1b03ffb5	f73122ee-aa8c-4dfa-995c-347b3f71796c	1	30	2026-04-27 21:02:02.197335+00
c0eeaf78-1084-48ac-9d70-d21ab088e031	4d6218be-d010-452d-a4da-4ce13168ee7f	3.5G 	60	2026-04-27 21:15:55.391559+00
\.


--
-- Data for Name: products; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.products (id, category_id, name, description, image_url, is_in_stock, type, created_at, display_order, fictitious_likes, real_likes_count, brand_id) FROM stdin;
822d037e-378e-42fd-8bdc-9a86cd19e51d	ff6f9dc2-3193-4492-91c9-b720dc155149	ORANGE GROOVY 🍊	Orange douce et juteuse\nNotes mandarine / zeste frais\nTouche bonbon agrumes (type soda orange)\nLéger fond tropical (mangue ou fruits doux\nParfois une base herbacée légère	[{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-kl7z8c.jpeg","type":"image"}]	t	delivery	2026-04-25 21:56:22.194913+00	13	98	0	32a837ab-07da-4d2b-a6ef-dd5f5a6d5554
f989eebf-5e4e-4013-a854-72200d6f5635	6039659c-a0fd-476f-9fd5-b159518c0e1b	BLUE CALYPSO 139/73 🫐🧃	DOCTOR FRENCH X VENOM \ntrès fruité tropical\nnotes “blue” (myrtille / baies)\nun côté sucré/exotique 	[{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-4u8b3i.mp4","type":"video"},{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-q1bqg2.png","type":"image"}]	t	delivery	2026-04-16 13:29:21.44262+00	28	0	0	d01dcc33-ef20-458c-afe9-938f3b209891
260b0243-494c-4207-a54a-c557ef132599	6039659c-a0fd-476f-9fd5-b159518c0e1b	PAPAYA 🥭	MELTING FARM \n\nPapaye mûre (très caractéristique)\nMangue et fruits tropicaux\nNotes sucrées et juteuses\nLéger fond terreux doux ou floral	[{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-lqai3.png","type":"image"},{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-9pnyj.mp4","type":"video"}]	t	delivery	2026-04-27 18:19:16.269537+00	43	128	0	cf24d158-08f8-4845-832a-5535aabd1176
e04a9f2e-ef13-4d5e-a4b5-9a429c955653	6039659c-a0fd-476f-9fd5-b159518c0e1b	RS11 X GUAVA GELATO 🍇🥭	SAVASTANO FARM \n\nFruits tropicaux sucrés (goyave, mangue, fruits exotiques)\nFruits rouges bonbon (héritage RS11)\nNotes crème / glace vanillée (Gelato)\nTouche sucrée type candy\nLéger fond gaz/diesel subtil	[{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-bio4af.png","type":"image"},{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-18hwyt.mov","type":"video"}]	t	delivery	2026-04-27 18:40:30.914359+00	46	87	0	8ef00cdb-c664-418b-b77c-8d86961b719b
18678b8c-6210-4c41-bc7b-cd60c50bc5df	4e0d566e-cd8e-4911-8071-678bbf114a03	MATIÈRE NOIR 🍇	Terre très sombre / humide\nNotes kush / hash très marquées\nTouches diesel ou gaz léger\nParfois un côté boisé et épicé\nLégère douceur fruit noir (raisin, prune) selon les phénotypes	[{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-xbb0fv.jpeg","type":"image"},{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-rhwpo8.mov","type":"video"}]	t	delivery	2026-04-27 20:42:31.47618+00	6	157	0	af3fcc87-c6e8-40ea-8fe5-f85800278b03
bce9d10d-c6fc-4f3c-9bcb-676e69100416	df421757-0572-4c9b-9830-09cb15f0a94c	B2 🍬🍑	Fruité doux\nNotes bonbon / candy légères\nParfois crémeux (vanille, dessert\ndoux)\nLégère base terreuse ou kush discrète\nPeu d’acidité ou de côté diesel marqué	[{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-uc3o9v.jpeg","type":"image"}]	t	delivery	2026-04-25 21:41:10.840216+00	9	188	0	d025b59c-e9d9-4891-b184-7ec657e0ad16
df5e4e2a-6e7a-42a3-bb35-db591780f12b	42f9ec27-8c72-4b81-b81f-2fd14d7eb155	G13 COFFEE SHOP BULLDOG 🍋	Notes résineuses très fortes (hash / kush)\nTouches boisées et épicées\nParfois un léger côté sucré discret en fond\nProfil global dense et puissant	[{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-rv9sup.mov","type":"video"},{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-j7ilis.png","type":"image"}]	t	delivery	2026-04-25 21:45:25.830911+00	10	88	0	047ed873-0ad0-4620-900e-9c54ebdf6199
1d395f77-0b75-4637-861c-4ae6880e7aa0	e6200d34-5234-44db-a5be-c9f1dff3a05b	ORANGE KUSH 🍊	FRUTATECH FARM \n\nOrange douce et zestée (moins acide que Tangie)\nAgrumes sucrés avec un côté naturel (pas trop “bonbon”)\nFond terreux et boisé\nLégère note épicée / hashy typique des Kush	[{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-4934fb.png","type":"image"},{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-bdiuhe.mp4","type":"video"}]	t	delivery	2026-04-27 17:57:46.209525+00	53	81	0	d606bbcf-660e-4cd6-bf35-7a75194b830c
4495a4b9-66dc-4736-8e7d-44720bf9e3f0	df390888-908f-4ed6-9af4-76685b51c90c	PURPLE KUSH 🍇	Terre humide / forêt\nNotes kush très marquées (résine, bois, hash)\nFruits noirs doux (raisin, prune, baies foncées)\nLégère touche sucrée discrète\nParfois un fond épicé ou floral léger	[{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-mwzhv.mov","type":"video"},{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-yofta.jpeg","type":"image"}]	t	delivery	2026-04-25 22:09:15.310114+00	18	97	0	3187af9e-382c-4eac-ad18-762084a14f31
dbb02ca8-8af8-4b2b-be4f-da605784064b	4e0d566e-cd8e-4911-8071-678bbf114a03	LIMEZ VERDE 🍋‍🟩	Citron vert très frais (lime / zesté)\nNotes agrumes acidulés\nTouche bonbon citron vert\nLégère base herbacée et terreuse\nParfois un fond tropical discret	[{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-9upeh.jpeg","type":"image"},{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-7idlka.mov","type":"video"}]	t	delivery	2026-04-27 20:44:30.720831+00	3	163	0	af3fcc87-c6e8-40ea-8fe5-f85800278b03
2ca7f8e3-cd76-4bcb-b3d9-b1e64621e783	06f4b8f9-1643-4444-a57f-233ad2f67e62	RS11 🍓⛽️	ELEMENTRA LABS 🇺🇸\n\nFruits rouges sucrés (fraise, framboise)\nNotes bonbon / candy\nTouches crème / vanille douce\nLégère base diesel ou gaz en fond\nParfois un côté agrumes subtil	[{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-kyi8a6.png","type":"image"},{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-8wj1a.mov","type":"video"}]	t	delivery	2026-04-27 18:36:00.810662+00	69	187	0	864bfd0f-39c2-4dc2-8e74-f9decd4157b9
db748bbb-e016-466f-87fa-eae5f45d140e	6039659c-a0fd-476f-9fd5-b159518c0e1b	SOUR DIESEL X 26MM (chaud) 🍋⛽️	MOUNTAIN GIANT \n\nDiesel / essence très marqué\nNotes piquantes et chimiques (type gaz)\nTouche citronnée légère\nFond terreux et skunk\nParfois un côté épicé / herbacé	[{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-wwp45c.mov","type":"video"},{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-tbx5gp.jpeg","type":"image"}]	t	delivery	2026-04-16 14:10:41.905416+00	27	55	0	ce7ba923-b0bd-4217-982d-32497ddd34a6
764013c9-b434-4287-ab17-3401ca9228f1	6039659c-a0fd-476f-9fd5-b159518c0e1b	100% GMO 139/73 🧄	DOCTOR FRENCH X VENOM \n\nDominant : ail / oignon / épices\nodeur très marquée de ail, parfois presque “cuisine”\nnotes oignon / poireau\ncôté terreux et épicé	[{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-o9lvb.png","type":"image"},{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-rfsvh8.mp4","type":"video"}]	t	delivery	2026-04-27 17:07:33.448227+00	29	69	0	d01dcc33-ef20-458c-afe9-938f3b209891
2a94ac0d-46bf-4f9a-bfd1-fcc179712d2f	6a2d21cf-310f-411d-be61-ec6d23417e3f	LEMON HAZE 🍋	LA CLICKAS FARM \n\nCitron très frais et zesté\nNotes haze / encens léger\nTouche épices poivrées\nLégère base herbacée\nParfois un fond terreux sec	[{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-gsu568.jpeg","type":"image"},{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-owoxt.mov","type":"video"}]	t	delivery	2026-04-27 20:20:23.899449+00	71	215	0	ce7ba923-b0bd-4217-982d-32497ddd34a6
4d085f92-ab4a-430d-92cb-ea3fd3fe5010	a1d0ae89-2151-4aa5-a0af-38040acce941	FORBIDDEN FRUIT 🍓🍇	PACKWOOD 🇺🇸\n\nCerise noire très mûre\nNotes mangue / fruits tropicaux\nTouche prune / fruits rouges foncés\nLégère base terreuse et kush\nParfois un côté doux floral et résineux	[{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-rs00fd.png","type":"image"},{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-ns8ucw.mp4","type":"video"}]	t	delivery	2026-04-27 20:24:16.138072+00	79	111	0	1a38ff25-5283-4748-a71a-e6aab38e370a
55adf4e0-968f-4c1e-b71c-0be93b7df654	6a2d21cf-310f-411d-be61-ec6d23417e3f	TANGIE 🍊	LA CLICKAS FARM \n\nOrange très sucrée et zestée\nNotes mandarine / jus d’orange frais\nTouche bonbon agrume\nLégère base herbacée\nParfois un fond terreux discret	[{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-2mpgdi.mov","type":"video"},{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-7dlsjg.jpeg","type":"image"}]	t	delivery	2026-04-27 20:16:55.159728+00	70	120	0	ce7ba923-b0bd-4217-982d-32497ddd34a6
89e6ee91-73bc-4f6e-9dc3-423722bc2ca7	e6200d34-5234-44db-a5be-c9f1dff3a05b	CALI WATER 🍉	MELT MANIAC BY DOC \n\nPastèque / melon (très présent)\nFruits tropicaux légers\nNote sucrée et juteuse (type boisson fruitée)\nPetite touche herbacée / fraîche en fond	[{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-xf3hde.png","type":"image"},{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-tlx0tq.mov","type":"video"}]	t	delivery	2026-04-27 18:00:37.495562+00	55	98	0	70b4e0c2-d0d2-4b48-ac5b-39d4b699bf41
6a32a24d-ce8b-415c-8c38-109b6e0ae9f0	e200050b-4e0b-4864-8e44-a731e716019a	RAINBOW APPLE 🍎	DRYTECH X GOLDEN FARM\n\nPomme sucrée et croquante\nMélange de fruits rouges et fruits tropicaux\nNotes bonbon / candy très présentes\nLégère touche acidulée (type pomme verte ou bonbon acide)\nFond parfois crémeux ou légèrement terreux	[{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-4ff2m.png","type":"image"},{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-ggadfp.mov","type":"video"}]	t	delivery	2026-04-27 18:59:13.823529+00	72	89	0	fa924f0c-744a-4195-b854-8c6af972c58f
b54825c6-3811-4dc5-af26-c62009e165b1	a1d0ae89-2151-4aa5-a0af-38040acce941	BANANA KUSH 🍌🍍	PACKWOOD 🇺🇸\n\nBanane mûre très sucrée\nNotes crème / vanille douce\nLégère touche bonbon fruité\nFond terreux kush classique\nParfois un côté tropical léger (ananas, fruits doux)	[{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-8gju7.png","type":"image"},{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-fftd0l.mp4","type":"video"}]	t	delivery	2026-04-27 20:26:30.932374+00	80	113	0	1a38ff25-5283-4748-a71a-e6aab38e370a
dd0a395b-3e62-4a99-95dd-7170deeae68b	2b6c81a7-9106-47ec-89d9-67aa7d7e268a	GMO KOSHER 🧄⛽️	MELTING FARM \n\n🧄 Dominant : ail / funk / gaz\nodeur très forte de ail et oignon\ncôté diesel / chimique\nprofil très “lourd” et pénétrant	[{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-okziy.png","type":"image"},{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-2yin8a.mp4","type":"video"}]	t	delivery	2026-04-27 17:33:25.649984+00	59	98	0	cf24d158-08f8-4845-832a-5535aabd1176
9cb7e09b-c47f-484a-a214-66d10ded483b	6039659c-a0fd-476f-9fd5-b159518c0e1b	MOTOR PAYTON 159/45 ⛽️🍋	DOCTOR FRENCH X VENOM \n\n⛽ Dominant : gaz / diesel\nodeur fuel / essence\ntrès citroné et persistante\ncôté chimique / OG	[{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-3efbxb.png","type":"image"},{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-qu135d.mp4","type":"video"}]	t	delivery	2026-04-27 17:29:00.550477+00	36	67	0	d01dcc33-ef20-458c-afe9-938f3b209891
a16a0b56-4b93-423c-ac41-2ccb6a7fb96f	81616928-641b-4246-93f4-bbe655f0ad79	PRESERVED XYZ 🍬🍍	TENCO 2025 \n\nBonbon fruité très sucré\nMélange de fruits tropicaux (mangue, ananas, raisin)\nNotes agrumes doux et confiserie\nTouche type soda / candy shop\nLégère base terreuse très discrète	[{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-7y14rg.jpeg","type":"image"}]	t	delivery	2026-04-25 23:02:33.936433+00	0	188	0	\N
42df53a5-5fa0-427b-a3c5-21979c39bb38	6039659c-a0fd-476f-9fd5-b159518c0e1b	SKUNK 💨	MELTING FARM \n\nTrès puissant et “funky”\nOdeur terreuse et musquée\nNotes skunk (animal / ferme / forte odeur naturelle)\nLégère touche sucrée ou fruitée selon les versions\nParfois un fond diesel ou épicé	[{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-seglon.png","type":"image"},{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-iguri9.mp4","type":"video"}]	t	delivery	2026-04-27 18:21:16.06427+00	42	138	0	cf24d158-08f8-4845-832a-5535aabd1176
a71d15ef-c67b-4475-a6a3-c248debdeac9	df390888-908f-4ed6-9af4-76685b51c90c	HAZE MIETTE🍋	Citron frais très marqué\nNotes encens / haze (boisé, herbacé)\nTouche épicée / poivrée\nFond terreux léger\nParfois un côté floral sec	[{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-nwx0i.jpeg","type":"image"}]	t	delivery	2026-04-25 22:30:58.889537+00	23	33	0	3187af9e-382c-4eac-ad18-762084a14f31
099c6037-ab4c-45ae-89a4-41c8be7a1053	155d2c4b-0eed-44fe-bd0e-29a70d954fdc	JAMAKA 🍍	Fruits tropicaux légers (ananas, mangue, agrumes doux)\nNotes herbacées et florales\nTouche boisée / épicée légère\nParfois un côté sucré naturel très subtil\nProfil global assez frais et végétal	[{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-mwmyn.mov","type":"video"},{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-lxv7hzl.jpeg","type":"image"}]	t	delivery	2026-04-16 14:34:33.378298+00	25	87	0	ce7ba923-b0bd-4217-982d-32497ddd34a6
bd30a69c-4367-4ac7-81c9-c4bc3191a1a2	e200050b-4e0b-4864-8e44-a731e716019a	LEMON AÇAI 🍋	DRYTECH X GOLDEN FARM \n\nCitron frais et zesté\nBaies d’açaï / fruits rouges foncés\nNotes acidulées et légèrement sucrées\nFond herbacé et légèrement terreux\nParfois une touche bonbon citronné	[{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-7dgblk.png","type":"image"},{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-ewkomc.mov","type":"video"}]	t	delivery	2026-04-27 19:03:59.990609+00	74	113	0	fa924f0c-744a-4195-b854-8c6af972c58f
f5b82f01-71c4-47d3-ab0a-035ba80c51ab	a1d0ae89-2151-4aa5-a0af-38040acce941	SKYWALKER OG 🍋	PACKWOOD 🇺🇸\n\nKush / terre humide très présent\nNotes pin / bois résineux\nTouche diesel légère (OG)\nLégère douceur fruitée ou épicée en fond\nParfois un côté herbacé et citronné discret	[{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-fh1kkj.png","type":"image"},{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-qmr01q.mp4","type":"video"}]	t	delivery	2026-04-27 20:28:36.139015+00	81	120	0	1a38ff25-5283-4748-a71a-e6aab38e370a
88aca951-3649-4e41-b7b9-b620b23c360a	6039659c-a0fd-476f-9fd5-b159518c0e1b	BLACKWATERR 🫐	CONCRET FARM \n\nTerre humide / forêt\nNotes kush classiques (résine, bois)\nLégère touche raisin noir ou fruits sombres\nParfois un côté épicé doux\nFond dense et légèrement sucré mais discret	[{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-pua9nmt.png","type":"image"},{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-n9d5jx.mov","type":"video"}]	t	delivery	2026-04-27 18:52:06.226942+00	48	113	0	d12eac2a-b0ac-4c65-9daa-6fc3fffc90c0
bebc4934-8f34-42f6-a735-4d3057a93dae	4e0d566e-cd8e-4911-8071-678bbf114a03	PINK LADYZ 	Bonbon fruité très sucré\nNotes fruits rouges (fraise, framboise, raisin)\nTouche florale légère\nNuances crème / vanille douce\nFond parfois terreux discret ou léger gaz	[{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-b4iox.jpeg","type":"image"},{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-5kxfu.mov","type":"video"}]	t	delivery	2026-04-27 20:48:18.710363+00	5	122	0	af3fcc87-c6e8-40ea-8fe5-f85800278b03
7edc673a-d200-4318-9c32-c27acea8414d	e6200d34-5234-44db-a5be-c9f1dff3a05b	TRIPLE N TANGIE 	MELT MANIAC BY DOC \n\nOrange / mandarine très intense\nAgrumes sucrés et juteux\nNotes de zeste (légèrement amères et fraîches)\nParfois une touche bonbon/citronnée\nLéger fond herbacé ou résineux	[{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-zimirbu.png","type":"image"},{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-10tnsk.mov","type":"video"}]	t	delivery	2026-04-27 18:03:12.600466+00	54	92	0	70b4e0c2-d0d2-4b48-ac5b-39d4b699bf41
0f3ac45d-9a35-43e8-937b-8fe983ca9bba	df390888-908f-4ed6-9af4-76685b51c90c	AMNÉSIA SILVER 🍋	Citron frais et zesté\nNotes haze / encens (type herbes, bois léger)\nTouche épicée / poivrée\nLégère base terreuse\nParfois un fond résineux et sec	[{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-b0fxqp.mov","type":"video"},{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-u1fk2.png","type":"image"}]	t	delivery	2026-04-25 22:13:57.29962+00	21	89	0	3187af9e-382c-4eac-ad18-762084a14f31
fdb1c6c2-b6c6-483c-8184-ac5c5f29ce44	df390888-908f-4ed6-9af4-76685b51c90c	AMNÉSIA TOP 🍋	Citron frais très marqué\nNotes encens / haze (boisé, herbacé)\nTouche épicée / poivrée\nFond terreux léger\nParfois un côté floral sec	[{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-pv6md.mov","type":"video"},{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-d6h2ar.png","type":"image"}]	t	delivery	2026-04-25 22:18:04.884257+00	22	257	0	3187af9e-382c-4eac-ad18-762084a14f31
8dc47481-f8b7-45e3-88c3-4847ad112a74	4acb3aca-f383-4bbc-93e0-5421428c2fd5	ORANGE FANTA 	MELTING FARM \n\nOrange très sucrée (type soda Fanta)\nNotes agrumes pétillants et zestés\nTouche bonbon / sucre candi\nParfois un fond tropical léger\nLégère base herbacée ou résineuse	[{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-164knm.png","type":"image"},{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-dlch2b.mov","type":"video"}]	t	delivery	2026-04-27 19:17:48.439714+00	76	123	0	e1358a45-d1ea-4c6a-a691-21a45c8a6ea5
8341c970-aa63-479e-9465-0b52f97654cf	022fd9dc-6e24-418e-a3ab-7c02a4e36923	LAMOUSSE	\N	[{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-j7datf.mov","type":"video"},{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-wyksr.jpeg","type":"image"}]	t	delivery	2026-04-16 14:36:20.403526+00	26	0	0	ce7ba923-b0bd-4217-982d-32497ddd34a6
a3a00b31-f0fd-4b16-8181-c5c7d67a2f42	df421757-0572-4c9b-9830-09cb15f0a94c	REDBULL 🍇🍬	Sucré et fruité (type fruits rouges ou bonbon)\nNotes acidulées / énergétiques (style boisson énergisante)\nParfois agrumes légers\nFond terreux ou kush discret\nLégère touche chimique/soda sucré	[{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-cteabb.jpeg","type":"image"},{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-i772nl.mov","type":"video"}]	f	delivery	2026-04-25 21:42:12.307086+00	11	189	0	\N
b61f75fa-85ea-454a-89d1-6f8fb260b7d4	6039659c-a0fd-476f-9fd5-b159518c0e1b	FLOUR ⛽️	MELTING FARM \n\nHerbacé / végétal (type plante fraîche)\nTerreux (sol, forêt)\nRésineux (pin, kush)\nParfois des notes sucrées ou fruitées légères selon la variété\nOu au contraire diesel / gaz pour certaines génétiques modernes	[{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-cgm5fr.png","type":"image"},{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-oe5wi4.mov","type":"video"}]	t	delivery	2026-04-27 18:17:24.487919+00	39	132	0	cf24d158-08f8-4845-832a-5535aabd1176
e01c7e35-64f0-467a-b257-c9f2735df376	3a045d92-96c0-4a14-bbdf-d51c6fe1ec6b	SFV OG 🍋⛽️	MUHAMMED 🇺🇸\n\nGaz / essence très présent (OG diesel)\nNotes citron léger et zesté\nTouche pin / résine de conifère\nBase terreuse et kush profonde\nParfois un fond épicé ou poivré	[{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-t1q6pe.jpeg","type":"image"}]	t	delivery	2026-04-27 21:07:26.937808+00	91	98	0	36febc48-4908-4681-8c4f-6a9712a1cb1f
877a5021-c6e6-4d87-a44c-3172ca28d438	e6200d34-5234-44db-a5be-c9f1dff3a05b	ONIONZ 🧅🧄	THE HIDDEN FARM \n\nOignon / ail léger (note terreuse et piquante)\nDiesel / gaz assez présent\nOdeur très forte et “skunky”\nFond terreux, humide, parfois un peu épicé	[{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-dx0oad.png","type":"image"},{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-xibavp.mov","type":"video"}]	t	delivery	2026-04-27 18:06:12.642385+00	56	88	0	37ab21d0-38b4-400a-85ce-3cfb5cf6f167
69bec769-4782-48c0-8707-987c22ac15f7	df390888-908f-4ed6-9af4-76685b51c90c	SUPER SILVER HAZE 🍋	Citron frais et zesté\nNotes épices poivrées / herbacées\nForte base encens / haze (résine, pin, bois léger)\nLégère touche sucrée discrète\nParfois un côté piquant et “fumé”	[{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-ovl7u.mov","type":"video"},{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-fbhc1h.png","type":"image"}]	t	delivery	2026-04-25 22:03:43.154802+00	17	67	0	3187af9e-382c-4eac-ad18-762084a14f31
5177a83f-acee-46ce-83e5-6866ee8b2cb6	df390888-908f-4ed6-9af4-76685b51c90c	DANCEHALL 🍍	Fruits tropicaux doux (mangue, ananas léger)\nNotes épicées / herbacées\nLégère touche agrumes sucrés\nFond terreux fin et floral\nParfois un côté résineux discret	[{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-cnzt3.mov","type":"video"},{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-6loah.jpeg","type":"image"}]	t	delivery	2026-04-25 22:12:35.620335+00	19	110	0	3187af9e-382c-4eac-ad18-762084a14f31
e4e3634c-300a-4bb4-a5e1-55eed6450786	e200050b-4e0b-4864-8e44-a731e716019a	CRASHER AÇAI 	DRYTECH X GOLDEN FARM \n\nAgrumes frais (citron léger, zeste)\nBaies d’açaï / fruits rouges foncés\nNotes bonbon acidulé\nTouche crème douce ou pâtisserie légère\nFond parfois terreux subtil	[{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-ejfimgl.png","type":"image"},{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-lefeml.mov","type":"video"}]	t	delivery	2026-04-27 19:07:14.866116+00	73	108	0	fa924f0c-744a-4195-b854-8c6af972c58f
77238a61-0be2-4d3b-8c0c-ba911d101046	6039659c-a0fd-476f-9fd5-b159518c0e1b	BLUE SMARTYZ 159/45 🍬	DOCTOR FRENCH X VENOM \n\n🍬 Dominant : bonbon sucré\n odeur de bonbons type Smarties / candy\ntrès sucré et gourmand\npresque “artificiel” dans le bon sens	[{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-eema0p.png","type":"image"},{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-270jpr.mp4","type":"video"}]	t	delivery	2026-04-27 17:23:22.348171+00	34	58	0	d01dcc33-ef20-458c-afe9-938f3b209891
218382f0-dbb6-4b29-98a2-cf05466a7726	e6200d34-5234-44db-a5be-c9f1dff3a05b	PINK CANDY 🍬	FORBIDDEN FRUIT FARM \n\nBonbon sucré / sucre cuit\nFruits rouges (fraise, framboise, parfois raisin)\nNotes florales légères\nFond parfois terreux doux ou légèrement kush	[{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-4f4a8g.png","type":"image"},{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-hgja6c.mp4","type":"video"}]	t	delivery	2026-04-27 18:08:45.467722+00	57	77	0	ce7ba923-b0bd-4217-982d-32497ddd34a6
6d29f468-0c41-4f10-8737-aad000b9c270	4e0d566e-cd8e-4911-8071-678bbf114a03	BUBBLEGUM GELATO 🍦🍬	Bubblegum (chewing-gum sucré classique)\nCrème / vanille type Gelato\nNotes fruits rouges doux\nTouche bonbon candy\nLégère base terreuse ou gaz très discret	[{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-zwps89.jpeg","type":"image"},{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-3gmgh8.mov","type":"video"}]	t	delivery	2026-04-27 20:46:27.974447+00	4	134	0	af3fcc87-c6e8-40ea-8fe5-f85800278b03
354e8659-ef4f-4a29-bfd7-f02f2f90d2a0	e6200d34-5234-44db-a5be-c9f1dff3a05b	FORBIDDEN CALIPPO 🍓🍊	BAD BERRED FARM \n\nAgrumes sucrés (orange, mandarine)\nFruits tropicaux (mangue, fruits mûrs)\nOdeur sucrée type bonbon / glace\nFond légèrement résineux et herbacé (typique du cannabis)\n	[{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-mwrfkc.png","type":"image"},{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-n3e1gp.mov","type":"video"}]	t	delivery	2026-04-27 17:50:49.271009+00	51	107	0	b29fabfc-40cd-42e5-b0ed-a486dae943e6
325d15c0-7902-4d8d-93f8-8619575db5ea	2b6c81a7-9106-47ec-89d9-67aa7d7e268a	FORBIDDEN CALIPPO 🍓🍊	MELTING FARM \n\n🍓🍊 Dominant : fruit glacé / sorbet\norange / agrumes sucrés\nfruits tropicaux\n*sensation type glace fruitée / sorbet	[{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-qed0r.png","type":"image"},{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-vknmfe.mp4","type":"video"}]	t	delivery	2026-04-27 17:35:02.336196+00	62	102	0	cf24d158-08f8-4845-832a-5535aabd1176
46980584-75e2-43dc-a96f-f505579b97c3	06f4b8f9-1643-4444-a57f-233ad2f67e62	SHACK SHACK ⛽️	ELEMENTRA LABS 🇺🇸\n\nDoux et sucré\nNotes fruitées (bonbon / fruits mûrs)\nParfois une base kush légère (terreuse, crémeuse)\nEt parfois un petit côté diesel discret	[{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-ogfdaj.png","type":"image"},{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-752w7v.mov","type":"video"}]	t	delivery	2026-04-27 18:27:34.880459+00	64	189	0	864bfd0f-39c2-4dc2-8e74-f9decd4157b9
a1dccea8-4839-4efd-992c-df9b525e7076	a1d0ae89-2151-4aa5-a0af-38040acce941	SUNDAE DRIVER 🍦	PACKWOOD 🇺🇸\n\nCrème glacée / vanille douce\nFruits rouges sucrés (raisin, baies)\nNotes bonbon léger\nTouche chocolat très discret ou noisette douce\nFond terreux léger	[{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-xukqrr.png","type":"image"},{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-gi43mk.mp4","type":"video"}]	t	delivery	2026-04-27 20:32:25.779247+00	83	137	0	1a38ff25-5283-4748-a71a-e6aab38e370a
645ebacb-d683-4b58-8fc6-715f373075ea	df390888-908f-4ed6-9af4-76685b51c90c	SOMANGO 🥭	Mangue très mûre et sucrée (dominante)\nNotes fruits tropicaux (ananas, papaye légère)\nLégère touche agrumes doux\nFond terreux et boisé léger\nParfois un côté floral subtil	[{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-mw8djp.mov","type":"video"},{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-qw9b29.jpeg","type":"image"}]	t	delivery	2026-04-25 22:15:52.305978+00	20	71	0	3187af9e-382c-4eac-ad18-762084a14f31
4d6218be-d010-452d-a4da-4ce13168ee7f	4e0d566e-cd8e-4911-8071-678bbf114a03	ORANGE ÉRUPTION 🍊	Orange très mûre et sucrée\nNotes zeste d’agrumes intenses\nTouche bonbon orange / soda orange\nLégère nuance tropicale (mangue ou fruits doux)\nFond parfois terreux léger ou haze discret	[{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-8ji6rc.jpeg","type":"image"},{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-veaamg.mov","type":"video"}]	t	delivery	2026-04-27 21:14:18.271447+00	7	101	0	af3fcc87-c6e8-40ea-8fe5-f85800278b03
99cd1547-c0f1-47b9-985a-250bc37f2118	06f4b8f9-1643-4444-a57f-233ad2f67e62	MEGAN FOX 🍬	ELEMENTRA LABS 🇺🇸\n\nTrès fruité et sucré\nNotes bonbon / candy\nParfois fruits rouges ou tropicaux\nUne base crémeuse type vanilla/kush doux\nLéger fond terreux ou gaz discret selon les lots	[{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-6nug3bc.png","type":"image"},{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-yufa9c.mov","type":"video"}]	t	delivery	2026-04-27 18:29:41.706399+00	65	198	0	864bfd0f-39c2-4dc2-8e74-f9decd4157b9
90f83692-60d5-4b8f-bf39-5de2ac890f75	81616928-641b-4246-93f4-bbe655f0ad79	SCUMBAGS 🇺🇸	\N	[{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-8mypnl.jpeg","type":"image"},{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-wos5tr.mov","type":"video"}]	t	delivery	2026-04-27 20:51:22.756372+00	2	27	0	\N
258e1f7d-35a1-4605-8fa1-3ce2bfdf78a9	6039659c-a0fd-476f-9fd5-b159518c0e1b	LARRY POP TARTS 159/45 🍰	DOCTOR FRENCH X VENOM \n🍰 Dominant : dessert sucré\nodeur de pâtisserie\nsucre / glaçage\ncôté cake / biscuit	[{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-m15xc7.png","type":"image"},{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-giutts.mp4","type":"video"}]	t	delivery	2026-04-27 17:25:18.695205+00	37	67	0	d01dcc33-ef20-458c-afe9-938f3b209891
0eb69c74-48a3-4a5d-a2b5-37a5284d663f	ff6f9dc2-3193-4492-91c9-b720dc155149	MAC1 🍋🍰	Agrumes légers (citron, orange douce)\nCrème / vanille / pâtisserie\nNotes terreuses et kush\nTouche diesel léger\nParfois un côté floral subtil	[{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-47do6c.jpeg","type":"image"}]	t	delivery	2026-04-25 21:59:07.173335+00	14	172	0	32a837ab-07da-4d2b-a6ef-dd5f5a6d5554
25c7d0cb-58a6-43d5-92fc-7fbe160b59c6	6039659c-a0fd-476f-9fd5-b159518c0e1b	LAMPONI 🍓🫐	MELTING FARM \n\nFramboise très marquée\nFruits rouges sucrés (fraise, mûre, cassis)\nNotes bonbon / confiserie\nLéger fond floral ou herbacé\nParfois une touche acidulée douce	[{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-98hfur.png","type":"image"},{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-opija.mov","type":"video"}]	t	delivery	2026-04-27 18:10:40.555651+00	40	125	0	cf24d158-08f8-4845-832a-5535aabd1176
3f385ea8-7544-4acc-b998-3ebbc971fc16	ff6f9dc2-3193-4492-91c9-b720dc155149	ZHEAD 🍋	Bonbon fruité très sucré (style Zkittlez)\nNotes fruits tropicaux (raisin, mangue, agrumes doux)\nTouche candy / bonbon acidulé léger\nParfois un fond diesel ou gaz (héritage Headband)\nLégère base terreuse	[{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-5w2o3h.jpeg","type":"image"}]	t	delivery	2026-04-25 21:58:07.556972+00	15	100	0	32a837ab-07da-4d2b-a6ef-dd5f5a6d5554
00942c89-501e-40b2-bb40-4e331c7af94d	81616928-641b-4246-93f4-bbe655f0ad79	DOJA 	\N	[{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-tq2ret.jpeg","type":"image"},{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-0ajeck.mov","type":"video"}]	t	delivery	2026-04-27 20:52:31.089866+00	1	46	0	8beefa63-ffcd-418a-ba17-0151f24b2f27
d0fbc38f-a9da-4a07-876c-aab34b1827b2	2b6c81a7-9106-47ec-89d9-67aa7d7e268a	TANGIE 🍊	MELTING FARM \n\n🍊 Dominant : orange / mandarine\nodeur très forte de zeste d’orange\nmandarine fraîche et sucrée\nsensation type jus d’orange pressé	[{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-w6lpuj.png","type":"image"},{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-din72x.mp4","type":"video"}]	t	delivery	2026-04-27 17:37:10.217549+00	60	105	0	cf24d158-08f8-4845-832a-5535aabd1176
6a6055d3-19d1-4a2b-af5e-e081e03e7148	ff6f9dc2-3193-4492-91c9-b720dc155149	CANDY CHEESE 🍬🧀	Fromage doux / skunk crémeux\nNotes bonbon sucré\nLégère touche fruitée (selon phénotype)\nFond terreux et musqué\nParfois un côté piquant / funky	[{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-zl96lm.mov","type":"video"},{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-81n2kx.jpeg","type":"image"}]	t	delivery	2026-04-25 21:52:25.11689+00	12	78	0	32a837ab-07da-4d2b-a6ef-dd5f5a6d5554
b6d7627b-9f2a-4621-81ed-156547e8df43	ff6f9dc2-3193-4492-91c9-b720dc155149	RAINBOW BELTS 🍬	Bonbon fruité très sucré (type candy / chewing-gum)\nMélange de fruits tropicaux (raisin, mangue, agrumes doux)\nNotes bonbon acidulé léger\nTouche crémeuse / vanillée\nFond parfois terreux très discret ou légèrement gaz	[{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-e8njnp.jpeg","type":"image"}]	t	delivery	2026-04-25 22:00:51.094785+00	16	97	0	32a837ab-07da-4d2b-a6ef-dd5f5a6d5554
c596b9a5-1500-48f5-9f00-8e63f0785afd	6039659c-a0fd-476f-9fd5-b159518c0e1b	PILLOWS 🍑🍇	CONCRET FARM \n\nCrémeux / laiteux\nNotes sucrées légères (vanille, bonbon doux)\nParfois fruits discrets (pêche, fruits rouges légers)\nFond kush doux et légèrement terreux\nTrès peu d’acidité ou de côté “gaz”	[{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-97lb3.png","type":"image"},{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-8r7s.mov","type":"video"}]	t	delivery	2026-04-27 18:54:47.790149+00	49	110	0	d12eac2a-b0ac-4c65-9daa-6fc3fffc90c0
31132b9c-8d7a-445f-a66a-7f561ac7d248	a1d0ae89-2151-4aa5-a0af-38040acce941	BLUE DREAM 🫐	PACKWOOD 🇺🇸\n\nMyrtilles / fruits bleus sucrés\nNotes baies légèrement sucrées\nTouche herbacée douce\nFond terreux léger\nParfois un côté vanillé discret	[{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-0dnt3b.png","type":"image"},{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-ovnrne.mp4","type":"video"}]	t	delivery	2026-04-27 20:34:20.208048+00	84	132	0	1a38ff25-5283-4748-a71a-e6aab38e370a
3d4323da-4c2b-4585-aaa0-db614989855f	06f4b8f9-1643-4444-a57f-233ad2f67e62	FRUITY PEEBLES 🍬🍯	ELEMENTRA LABS 🇺🇸\n\nBonbon fruité type céréales sucrées\nMélange de fruits tropicaux + fruits rouges\nNotes vanille / crème douce\nLégère touche candy / confiserie\nFond parfois kush doux et terreux	[{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-86d4zs.png","type":"image"},{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-a72ooh.mov","type":"video"}]	t	delivery	2026-04-27 18:31:45.406822+00	66	211	0	864bfd0f-39c2-4dc2-8e74-f9decd4157b9
08cfcde6-527c-4c5a-bdf2-d19d64d7a4dd	06f4b8f9-1643-4444-a57f-233ad2f67e62	JUNGLE CAKE 🍰	ELEMENTRA LABS 🇺🇸\n\nGâteau sucré / pâtisserie (cake, vanille)\nNotes crémeuses et sucrées\nTouche kush terreuse\nLéger côté diesel / gaz en fond\nParfois une nuance épicée douce	[{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-qnzym.png","type":"image"},{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-s62ipw.mov","type":"video"}]	t	delivery	2026-04-27 18:33:58.119686+00	67	198	0	864bfd0f-39c2-4dc2-8e74-f9decd4157b9
2d86fe23-1f05-406f-a506-7ac36e5d78af	6039659c-a0fd-476f-9fd5-b159518c0e1b	MOTOR JELLY 159/45 ⛽️	DOCTOR FRENCH X VENOM \n⛽ Dominant : gaz / diesel\nforte odeur fuel / essence\ncôté chimique / pungent\ntrès persistant	[{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-ctx50p.png","type":"image"},{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-pka21a.mp4","type":"video"}]	t	delivery	2026-04-27 17:27:13.023264+00	35	59	0	d01dcc33-ef20-458c-afe9-938f3b209891
94efbb23-ca8c-404f-909d-59d1b4d35bf3	4acb3aca-f383-4bbc-93e0-5421428c2fd5	FRUIT JOY 	MELTING FARM \n\nMélange de fruits rouges (fraise, framboise, cerise)\nNotes bonbon / candy très marquées\nTouche tropicale légère selon les lots\nParfois un fond crémeux ou vanillé doux\n* Légère base terreuse discrète	[{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-yhj52m.png","type":"image"},{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-2m98x.mov","type":"video"}]	t	delivery	2026-04-27 19:19:40.149971+00	77	110	0	e1358a45-d1ea-4c6a-a691-21a45c8a6ea5
b62c9baa-9006-40e8-b582-7a8af0d8d6c6	2b6c81a7-9106-47ec-89d9-67aa7d7e268a	CHEESE PAPAYA 🧀🥭	MELTING FARM \n\n🧀 Dominant : fromage / funk\nodeur fromagée très marquée\ncôté piquant / skunk\nparfois une sensation “vieux fromage affiné”	[{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-7xs5s7.png","type":"image"},{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-bwy8ss.mp4","type":"video"}]	t	delivery	2026-04-27 17:31:54.954076+00	58	87	0	cf24d158-08f8-4845-832a-5535aabd1176
fe6c820d-a4a2-49b3-9031-c884f760259d	e6200d34-5234-44db-a5be-c9f1dff3a05b	SOUR BLUCCI 🍓⛽️	FRUTATECH FARM \n\nFruits rouges / baies (myrtille, parfois raisin)\nNote acide “sour” (un peu piquante, presque citronnée)\nLégère touche sucrée type bonbon\nFond terreux et parfois un peu diesel	[{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-iyi1xi.png","type":"image"},{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-qsc03t.mp4","type":"video"}]	t	delivery	2026-04-27 17:55:49.859233+00	52	76	0	d606bbcf-660e-4cd6-bf35-7a75194b830c
8bff33c3-0f68-49f3-9535-bded4b99d629	2b6c81a7-9106-47ec-89d9-67aa7d7e268a	ORANGINA 🍊	MELTING FARM \n\n🍊 Dominant : orange sucrée\nforte odeur de jus d’orange\nzeste d’agrume\nsensation très juteuse et sucrée	[{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-ri87xc.png","type":"image"},{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-yptnj9.mp4","type":"video"}]	t	delivery	2026-04-27 17:38:45.711364+00	61	97	0	cf24d158-08f8-4845-832a-5535aabd1176
06dffea5-e042-4740-9e6d-4f33bacd1e78	e1c3ea04-bcef-4466-b9d4-d2d7b5471d31	WATERMELON 🍉	Pastèque très mûre et sucrée\nNotes bonbon fruité / chewing-gum\nTouche melon et fruits rouges légers\nLégère base tropicale douce\nFond parfois terreux très discret	[{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-i3ok2c.png","type":"image"},{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-gsrw9.mp4","type":"video"}]	t	delivery	2026-04-27 20:35:50.483817+00	85	100	0	161fae8a-4884-47de-a9e4-415301d30eb6
8e6a3db1-d3df-4721-a8ef-eafbee26faab	6039659c-a0fd-476f-9fd5-b159518c0e1b	BLUE TWISTER 139/73 🫐🍒	DOCTOR FRENCH X VENOM \nDominant : fruits rouges / baies\nmyrtille\nfruits rouges sucrés\nparfois raisin	[{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-4cxlan.png","type":"image"},{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-rv69t9.mp4","type":"video"}]	t	delivery	2026-04-27 17:10:17.124411+00	30	78	0	d01dcc33-ef20-458c-afe9-938f3b209891
84845f12-d514-4f40-a32f-3fe42cbf899d	6039659c-a0fd-476f-9fd5-b159518c0e1b	LARRY REASE 139/73 🍊🍋	DOCTOR FRENCH X VENOM \n\n🍋 Dominant : citron / agrumes\ncitron frais\nzeste d’agrume\ncôté légèrement acide et vif	[{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-p9xzfv.png","type":"image"},{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-hjb0xo.mp4","type":"video"}]	t	delivery	2026-04-27 17:16:27.685224+00	32	77	0	d01dcc33-ef20-458c-afe9-938f3b209891
4e4dcd88-533f-423d-9dc5-26344a86f65c	4acb3aca-f383-4bbc-93e0-5421428c2fd5	PEANUT BUTTER 🥜	MELTING FARM \n\nBeurre de cacahuète / noisette grillée\nNotes crémeuses et légèrement sucrées\nTouches terreuses et kush\nParfois un fond diesel léger ou épicé\nProfil global assez lourd et riche\n	[{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-w0e7j2.png","type":"image"},{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-767t2v.mov","type":"video"}]	t	delivery	2026-04-27 19:15:35.952515+00	75	129	0	e1358a45-d1ea-4c6a-a691-21a45c8a6ea5
b9bdf186-93b6-4561-8337-fa385f71e137	c2f37a71-039f-4cf0-8fdf-4ba0f8542e62	MIMOSA 🍑🍒	HASH FORCE ONE 🇺🇸\n\nOrange sanguine / agrumes sucrés\nNotes mandarine et zestes frais\nTouches fruits rouges légers\nLégère base tropicale\nFond parfois terreux ou gazeux très discret	[{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-wfkrj7.jpeg","type":"image"},{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-tw7ppf.mp4","type":"video"}]	t	delivery	2026-04-25 22:55:18.712029+00	63	129	1	8fcdfde5-03e8-43de-af4a-93edb11ffbea
6970f71f-e8ef-4249-942e-25ed614839d7	a1d0ae89-2151-4aa5-a0af-38040acce941	WEDDING CAKE 🍰	PACKWOOD 🇺🇸\n\nVanille / gâteau sucré (pâtisserie)\nNotes crème / frosting\nLégère touche agrumes doux\nFond terreux et kush\nParfois un côté épicé subtil	[{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-ewqk4q.png","type":"image"},{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-nxbb6.mp4","type":"video"}]	t	delivery	2026-04-27 20:30:22.357861+00	82	127	0	1a38ff25-5283-4748-a71a-e6aab38e370a
c7f174bc-3b9c-4779-ae8c-159b59dab98c	363962e8-0790-4828-9721-dd52c69fc1a7	FORBIDDEN FRUIT X FRUIT JOY 🍇🍉🍍	MELTING FARM \n\nFruits tropicaux mûrs (mangue, ananas, fruits exotiques)\nFruits rouges sucrés (cerise, fraise)\nNotes bonbon / candy\nTouche crémeuse légère\nFond terreux doux et légèrement kush\n	[{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-aq46ly.png","type":"image"},{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-1oets.mov","type":"video"}]	t	delivery	2026-04-27 19:21:25.31049+00	78	213	0	42edfc06-e1fa-4893-8a9b-d5fd82b05124
bf183c93-2be6-4cdb-a496-045f76dd91ad	e1c3ea04-bcef-4466-b9d4-d2d7b5471d31	PASSION ORANGE GUAVA 🥭🍍	Orange douce et sucrée\nFruit de la passion très marqué\nGoyave juteuse\nNotes tropicales (mangue, ananas léger)\nTouche bonbon fruité\nFond parfois crémeux ou légèrement floral	[{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-g4roqu.png","type":"image"},{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-565n7b.mp4","type":"video"}]	t	delivery	2026-04-27 20:37:24.616032+00	86	147	0	161fae8a-4884-47de-a9e4-415301d30eb6
2c3acab7-5a15-4acd-a1ab-d29ead4b0ad5	6039659c-a0fd-476f-9fd5-b159518c0e1b	GOLD 🍯	MELTING FARM \n\nDoux et sucré léger (type miel ou céréales sucrées)\nNotes terreuses et boisées\nParfois une touche épices douces / herbes\nLéger fond résineux (kush)	[{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-8o7jgx.png","type":"image"},{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-kuwc7v.mov","type":"video"}]	t	delivery	2026-04-27 18:12:30.957983+00	38	123	0	cf24d158-08f8-4845-832a-5535aabd1176
a9101d96-da35-4f87-9ab4-8f9f963c621b	3a045d92-96c0-4a14-bbdf-d51c6fe1ec6b	TRAINWRECK 	MUHAMMED 🇺🇸\n\nCitron acide et zesté\nNotes épices poivrées / piquantes\nTouche pin / résine de pin\nFond terreux et haze léger\nParfois un côté skunk discret	[{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-infr5k.jpeg","type":"image"}]	t	delivery	2026-04-27 20:55:34.819612+00	89	118	0	36febc48-4908-4681-8c4f-6a9712a1cb1f
3828ce83-e69a-4820-ae06-c66dda8dc723	df421757-0572-4c9b-9830-09cb15f0a94c	BLACK CHERRY GELATO 🍒🍦	Cerise noire très mûre et sucrée\nNotes fruits rouges profonds (mûre, cassis)\nTouches crème / glace vanille (Gelato)\nLégère base terreuse ou kush\nParfois un petit côté gaz discret	[{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-vjvazo.mov","type":"video"},{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-r87k4.png","type":"image"}]	t	delivery	2026-04-25 21:38:45.562716+00	8	211	0	d025b59c-e9d9-4891-b184-7ec657e0ad16
9bf8082c-1edf-40e0-8093-3a5c8c686e81	6039659c-a0fd-476f-9fd5-b159518c0e1b	BANANA MELONADE 🍇🍋	SAVASTANO FARM \n\nBanane mûre sucrée\nCitron / limonade fraîche\nNotes bonbon fruité\nParfois une touche tropicale (ananas ou mangue légère)\nFond léger herbacé ou crémeux	[{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-zuxtfot.png","type":"image"},{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-r6s36j.mov","type":"video"}]	t	delivery	2026-04-27 18:42:32.279745+00	44	91	0	8ef00cdb-c664-418b-b77c-8d86961b719b
5b9f08d7-eef9-4bdf-97b8-46a5e34a5b6d	e1c3ea04-bcef-4466-b9d4-d2d7b5471d31	RAINBOW BELTS 🍬	Bonbon fruité très sucré (type gummies / candy shop)\nMélange de fruits tropicaux (raisin, mangue, agrumes doux)\nNotes bonbon acidulé léger\nTouche crémeuse / vanillée\nFond parfois terreux ou gaz très léger	[{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-xyuk2x.png","type":"image"},{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-go74jk.mp4","type":"video"}]	t	delivery	2026-04-27 20:39:05.618541+00	87	122	0	161fae8a-4884-47de-a9e4-415301d30eb6
02114c96-ba7a-44ad-b704-ac344eb719f0	6039659c-a0fd-476f-9fd5-b159518c0e1b	PEACH TSUNAMI 🍑	SAVASTANO FARM \n\nPêche mûre très sucrée\nNotes nectarine / fruits juteux\nTouches bonbon fruité\nLégère nuance tropicale (mangue ou abricot)\nFond parfois crémeux ou légèrement floral	[{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-8w1bo.png","type":"image"},{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-ieia5tb.mov","type":"video"}]	t	delivery	2026-04-27 18:45:35.189956+00	45	98	0	8ef00cdb-c664-418b-b77c-8d86961b719b
9852911e-e820-401b-b18a-fe09538f4aa5	06f4b8f9-1643-4444-a57f-233ad2f67e62	STRAWBERRY PAVÉ 🍓🫐	ELEMENTRA LABS 🇺🇸\n\nFraise mûre très sucrée\nNotes bonbon / confiserie\nTouches crème / pâtisserie douce\nFond terreux ou kush léger\nParfois une nuance gaz discrète	[{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-esthy.png","type":"image"},{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-s1dtzj.mov","type":"video"}]	t	delivery	2026-04-27 18:37:58.485976+00	68	201	0	864bfd0f-39c2-4dc2-8e74-f9decd4157b9
0ccd373e-04ad-49cc-8838-8f0fcadb7214	6039659c-a0fd-476f-9fd5-b159518c0e1b	OZARK 🍇	MELTING FARM \n\nFruits mûrs / fruits rouges légers\nNotes terreuses et boisées\nParfois une touche résineuse (hash / kush)\nSelon les phénotypes : léger côté épicé ou diesel doux	[{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-7biox8.mp4","type":"video"},{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-bm28tu.png","type":"image"}]	t	delivery	2026-04-27 18:14:59.331905+00	41	118	0	cf24d158-08f8-4845-832a-5535aabd1176
d3242b43-0136-40d6-b706-cc5ef26fefed	6039659c-a0fd-476f-9fd5-b159518c0e1b	AREA 51 139/73🍋	DOCTOR FRENCH X VENOM\n\n🍋 Dominant : agrumes + sucré\ncitron / lime\nnotes fruitées légèrement tropicales\nparfois un côté bonbon acidulé	[{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-ucfc.png","type":"image"},{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-2a8s68.mp4","type":"video"}]	t	delivery	2026-04-27 17:12:59.691972+00	31	89	0	d01dcc33-ef20-458c-afe9-938f3b209891
613f0add-be12-4dff-920f-56d1a0572cd6	3a045d92-96c0-4a14-bbdf-d51c6fe1ec6b	AGENT ORANGE 🍊	MUHAMMED 🇺🇸\n\nOrange fraîche très sucrée\nNotes mandarine / jus d’orange\nTouche bonbon agrume\nLégère base citronnée et tropicale\nFond parfois terreux ou haze discret	[{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-5nm8bb.jpeg","type":"image"}]	t	delivery	2026-04-27 20:58:36.005143+00	90	182	0	36febc48-4908-4681-8c4f-6a9712a1cb1f
7ee02ba5-e351-469a-8389-d6313ea1b610	e1c3ea04-bcef-4466-b9d4-d2d7b5471d31	PAPAYA HUASCA🥭	Papaye très mûre et sucrée\nNotes fruits tropicaux juteux (mangue, ananas léger)\nTouche florale et herbacée\nParfois un côté légèrement fermenté / funky doux\nFond terreux subtil	[{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-y8kfh.png","type":"image"},{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-m8lfanp.mp4","type":"video"}]	t	delivery	2026-04-27 20:40:46.264587+00	88	113	0	161fae8a-4884-47de-a9e4-415301d30eb6
832fc8a1-cd9f-442a-8640-31229b1d211a	6039659c-a0fd-476f-9fd5-b159518c0e1b	GOLDCHERRY X BANANA 🍒🍯🍌	DRYTECH X GOLDEN FARM \n\nCerise sucrée / fruits rouges (Gold Cherry)\nBanane mûre et miel doux (Honey Banana)\nNotes bonbon / candy très marquées\nTouches crémeuses et tropicales\nLégère base terreuse ou kush douce	[{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-9k1ht.png","type":"image"},{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-47x38s.mov","type":"video"}]	t	delivery	2026-04-27 18:47:34.003453+00	47	101	0	fa924f0c-744a-4195-b854-8c6af972c58f
74bccc93-e772-4f31-a5cd-c57f426ed883	6039659c-a0fd-476f-9fd5-b159518c0e1b	PINK ROZAY 🍓🍇	CONCRET FARM \n\nFruits rouges sucrés (fraise, framboise, raisin)\nNotes rosé / floral léger\nTouches bonbon et crème douce\nFond parfois terreux subtil ou kush léger	[{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-h0p2dd.png","type":"image"},{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-b64gn.mov","type":"video"}]	t	delivery	2026-04-27 18:57:00.152474+00	50	118	0	d12eac2a-b0ac-4c65-9daa-6fc3fffc90c0
de8dfb0f-fa0e-4b33-baba-8a684f2fd6d4	e200050b-4e0b-4864-8e44-a731e716019a	RUNTZ 🍇🍬	Bonbon sucré (type candy / gomme fruitée)\nMélange de fruits tropicaux (mangue, ananas léger)\nNotes fruits rouges (fraise, raisin)\nTouche crémeuse / vanillée\nFond parfois léger gaz ou terre doux	[{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-gryoik.jpeg","type":"image"},{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-6eieg.mov","type":"video"}]	t	delivery	2026-04-25 21:33:01.69054+00	24	118	0	ce7ba923-b0bd-4217-982d-32497ddd34a6
f73122ee-aa8c-4dfa-995c-347b3f71796c	65b6adca-dbfb-4eb6-9ea7-2b9b8bc93f29	SUPER SOUR DIESEL ⛽️ 	MUHAMMED \n\nDiesel / carburant très marqué\nNotes citron acide / zesté\nTouche skunk piquante\nFond terreux et haze léger\nParfois un côté chimique / gaz prononcé	[{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-v90oz.jpeg","type":"image"}]	t	delivery	2026-04-27 21:01:19.071789+00	92	97	0	8955dcfe-bbc6-48f4-a811-6fca03e4866e
9898ccf8-f240-43e1-8c73-a6d5221f6e32	6039659c-a0fd-476f-9fd5-b159518c0e1b	BLUE TWISTER 159/45 🍇🫐	DOCTOR FRENCH X VENOM \n\n🍇 Dominant : fruits rouges / baies\nmyrtille\nfruits rouges sucrés\nparfois raisin	[{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-qta7hr.png","type":"image"},{"url":"https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/products/prod-frfdmv9.mp4","type":"video"}]	t	delivery	2026-04-27 17:20:34.05999+00	33	54	0	d01dcc33-ef20-458c-afe9-938f3b209891
\.


--
-- Data for Name: shop_settings; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.shop_settings (id, name, description, logo_url, banner_url, order_manager, channel_url, manager_chat_id, is_open, is_meetup_enabled, is_verification_enabled, is_auto_broadcast_enabled, order_dispatch_mode, delivery_group_id, meetup_group_id, last_opened_at, welcome_message, info_text, accent_color, admin_id, background_image, private_channel_id) FROM stdin;
1	DR* FANATICS	Bienvenue dans notre boutique Telegram	https://hbnmsgdpryjhdhixmhvi.supabase.co/storage/v1/object/public/product-images/logos/logo-z3expg.jpeg			https://t.me/+tLToaZWA1xphNzM0		t	f	f	t	private			2026-04-16 01:15:59.268712+00	Hello Worl!		#EC4899	8762784967		
\.


--
-- Data for Name: messages_2026_06_20; Type: TABLE DATA; Schema: realtime; Owner: supabase_realtime_admin
--

COPY realtime.messages_2026_06_20 (topic, extension, payload, event, private, updated_at, inserted_at, id, binary_payload) FROM stdin;
\.


--
-- Data for Name: messages_2026_06_21; Type: TABLE DATA; Schema: realtime; Owner: supabase_realtime_admin
--

COPY realtime.messages_2026_06_21 (topic, extension, payload, event, private, updated_at, inserted_at, id, binary_payload) FROM stdin;
\.


--
-- Data for Name: messages_2026_06_22; Type: TABLE DATA; Schema: realtime; Owner: supabase_realtime_admin
--

COPY realtime.messages_2026_06_22 (topic, extension, payload, event, private, updated_at, inserted_at, id, binary_payload) FROM stdin;
\.


--
-- Data for Name: messages_2026_06_23; Type: TABLE DATA; Schema: realtime; Owner: supabase_realtime_admin
--

COPY realtime.messages_2026_06_23 (topic, extension, payload, event, private, updated_at, inserted_at, id, binary_payload) FROM stdin;
\.


--
-- Data for Name: messages_2026_06_24; Type: TABLE DATA; Schema: realtime; Owner: supabase_realtime_admin
--

COPY realtime.messages_2026_06_24 (topic, extension, payload, event, private, updated_at, inserted_at, id, binary_payload) FROM stdin;
\.


--
-- Data for Name: messages_2026_06_25; Type: TABLE DATA; Schema: realtime; Owner: supabase_realtime_admin
--

COPY realtime.messages_2026_06_25 (topic, extension, payload, event, private, updated_at, inserted_at, id, binary_payload) FROM stdin;
\.


--
-- Data for Name: messages_2026_06_26; Type: TABLE DATA; Schema: realtime; Owner: supabase_realtime_admin
--

COPY realtime.messages_2026_06_26 (topic, extension, payload, event, private, updated_at, inserted_at, id, binary_payload) FROM stdin;
\.


--
-- Data for Name: schema_migrations; Type: TABLE DATA; Schema: realtime; Owner: supabase_admin
--

COPY realtime.schema_migrations (version, inserted_at) FROM stdin;
20211116024918	2026-04-16 00:58:00
20211116045059	2026-04-16 00:58:00
20211116050929	2026-04-16 00:58:00
20211116051442	2026-04-16 00:58:01
20211116212300	2026-04-16 00:58:01
20211116213355	2026-04-16 00:58:01
20211116213934	2026-04-16 00:58:01
20211116214523	2026-04-16 00:58:01
20211122062447	2026-04-16 00:58:01
20211124070109	2026-04-16 00:58:01
20211202204204	2026-04-16 00:58:01
20211202204605	2026-04-16 00:58:01
20211210212804	2026-04-16 00:58:01
20211228014915	2026-04-16 00:58:01
20220107221237	2026-04-16 00:58:01
20220228202821	2026-04-16 00:58:01
20220312004840	2026-04-16 00:58:01
20220603231003	2026-04-16 00:58:01
20220603232444	2026-04-16 00:58:01
20220615214548	2026-04-16 00:58:01
20220712093339	2026-04-16 00:58:01
20220908172859	2026-04-16 00:58:01
20220916233421	2026-04-16 00:58:01
20230119133233	2026-04-16 00:58:01
20230128025114	2026-04-16 00:58:01
20230128025212	2026-04-16 00:58:01
20230227211149	2026-04-16 00:58:01
20230228184745	2026-04-16 00:58:01
20230308225145	2026-04-16 00:58:01
20230328144023	2026-04-16 00:58:01
20231018144023	2026-04-16 00:58:01
20231204144023	2026-04-16 00:58:01
20231204144024	2026-04-16 00:58:01
20231204144025	2026-04-16 00:58:01
20240108234812	2026-04-16 00:58:01
20240109165339	2026-04-16 00:58:01
20240227174441	2026-04-16 00:58:01
20240311171622	2026-04-16 00:58:01
20240321100241	2026-04-16 00:58:01
20240401105812	2026-04-16 00:58:01
20240418121054	2026-04-16 00:58:01
20240523004032	2026-04-16 00:58:01
20240618124746	2026-04-16 00:58:01
20240801235015	2026-04-16 00:58:01
20240805133720	2026-04-16 00:58:01
20240827160934	2026-04-16 00:58:01
20240919163303	2026-04-16 00:58:01
20240919163305	2026-04-16 00:58:01
20241019105805	2026-04-16 00:58:01
20241030150047	2026-04-16 00:58:01
20241108114728	2026-04-16 00:58:01
20241121104152	2026-04-16 00:58:01
20241130184212	2026-04-16 00:58:01
20241220035512	2026-04-16 00:58:01
20241220123912	2026-04-16 00:58:01
20241224161212	2026-04-16 00:58:01
20250107150512	2026-04-16 00:58:01
20250110162412	2026-04-16 00:58:01
20250123174212	2026-04-16 00:58:01
20250128220012	2026-04-16 00:58:01
20250506224012	2026-04-16 00:58:01
20250523164012	2026-04-16 00:58:01
20250714121412	2026-04-16 00:58:01
20250905041441	2026-04-16 00:58:01
20251103001201	2026-04-16 00:58:01
20251120212548	2026-04-16 00:58:01
20251120215549	2026-04-16 00:58:01
20260218120000	2026-04-16 00:58:53
20260326120000	2026-04-16 00:58:53
20260514120000	2026-06-21 19:48:22
20260527120000	2026-06-21 19:48:22
20260528120000	2026-06-21 19:48:22
20260603120000	2026-06-21 19:48:22
20260605120000	2026-06-21 19:48:22
20260606110000	2026-06-21 19:48:22
\.


--
-- Data for Name: subscription; Type: TABLE DATA; Schema: realtime; Owner: supabase_admin
--

COPY realtime.subscription (id, subscription_id, entity, filters, claims, created_at, action_filter, selected_columns) FROM stdin;
\.


--
-- Data for Name: buckets; Type: TABLE DATA; Schema: storage; Owner: supabase_storage_admin
--

COPY storage.buckets (id, name, owner, created_at, updated_at, public, avif_autodetection, file_size_limit, allowed_mime_types, owner_id, type) FROM stdin;
product-images	product-images	\N	2026-04-16 01:15:59.268712+00	2026-04-16 01:15:59.268712+00	t	f	\N	\N	\N	STANDARD
\.


--
-- Data for Name: buckets_analytics; Type: TABLE DATA; Schema: storage; Owner: supabase_storage_admin
--

COPY storage.buckets_analytics (name, type, format, created_at, updated_at, id, deleted_at) FROM stdin;
\.


--
-- Data for Name: buckets_vectors; Type: TABLE DATA; Schema: storage; Owner: supabase_storage_admin
--

COPY storage.buckets_vectors (id, type, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: migrations; Type: TABLE DATA; Schema: storage; Owner: supabase_storage_admin
--

COPY storage.migrations (id, name, hash, executed_at) FROM stdin;
0	create-migrations-table	e18db593bcde2aca2a408c4d1100f6abba2195df	2026-04-16 00:58:25.629873
1	initialmigration	6ab16121fbaa08bbd11b712d05f358f9b555d777	2026-04-16 00:58:25.673142
2	storage-schema	f6a1fa2c93cbcd16d4e487b362e45fca157a8dbd	2026-04-16 00:58:25.676546
3	pathtoken-column	2cb1b0004b817b29d5b0a971af16bafeede4b70d	2026-04-16 00:58:25.695303
4	add-migrations-rls	427c5b63fe1c5937495d9c635c263ee7a5905058	2026-04-16 00:58:25.704126
5	add-size-functions	79e081a1455b63666c1294a440f8ad4b1e6a7f84	2026-04-16 00:58:25.706157
6	change-column-name-in-get-size	ded78e2f1b5d7e616117897e6443a925965b30d2	2026-04-16 00:58:25.708943
7	add-rls-to-buckets	e7e7f86adbc51049f341dfe8d30256c1abca17aa	2026-04-16 00:58:25.711706
8	add-public-to-buckets	fd670db39ed65f9d08b01db09d6202503ca2bab3	2026-04-16 00:58:25.713749
9	fix-search-function	af597a1b590c70519b464a4ab3be54490712796b	2026-04-16 00:58:25.715915
10	search-files-search-function	b595f05e92f7e91211af1bbfe9c6a13bb3391e16	2026-04-16 00:58:25.718132
11	add-trigger-to-auto-update-updated_at-column	7425bdb14366d1739fa8a18c83100636d74dcaa2	2026-04-16 00:58:25.720773
12	add-automatic-avif-detection-flag	8e92e1266eb29518b6a4c5313ab8f29dd0d08df9	2026-04-16 00:58:25.72412
13	add-bucket-custom-limits	cce962054138135cd9a8c4bcd531598684b25e7d	2026-04-16 00:58:25.726491
14	use-bytes-for-max-size	941c41b346f9802b411f06f30e972ad4744dad27	2026-04-16 00:58:25.729435
15	add-can-insert-object-function	934146bc38ead475f4ef4b555c524ee5d66799e5	2026-04-16 00:58:25.750558
16	add-version	76debf38d3fd07dcfc747ca49096457d95b1221b	2026-04-16 00:58:25.753012
17	drop-owner-foreign-key	f1cbb288f1b7a4c1eb8c38504b80ae2a0153d101	2026-04-16 00:58:25.755363
18	add_owner_id_column_deprecate_owner	e7a511b379110b08e2f214be852c35414749fe66	2026-04-16 00:58:25.757462
19	alter-default-value-objects-id	02e5e22a78626187e00d173dc45f58fa66a4f043	2026-04-16 00:58:25.761143
20	list-objects-with-delimiter	cd694ae708e51ba82bf012bba00caf4f3b6393b7	2026-04-16 00:58:25.763501
21	s3-multipart-uploads	8c804d4a566c40cd1e4cc5b3725a664a9303657f	2026-04-16 00:58:25.767592
22	s3-multipart-uploads-big-ints	9737dc258d2397953c9953d9b86920b8be0cdb73	2026-04-16 00:58:25.778423
23	optimize-search-function	9d7e604cddc4b56a5422dc68c9313f4a1b6f132c	2026-04-16 00:58:25.786431
24	operation-function	8312e37c2bf9e76bbe841aa5fda889206d2bf8aa	2026-04-16 00:58:25.789584
25	custom-metadata	d974c6057c3db1c1f847afa0e291e6165693b990	2026-04-16 00:58:25.791924
26	objects-prefixes	215cabcb7f78121892a5a2037a09fedf9a1ae322	2026-04-16 00:58:25.794647
27	search-v2	859ba38092ac96eb3964d83bf53ccc0b141663a6	2026-04-16 00:58:25.796544
28	object-bucket-name-sorting	c73a2b5b5d4041e39705814fd3a1b95502d38ce4	2026-04-16 00:58:25.798468
29	create-prefixes	ad2c1207f76703d11a9f9007f821620017a66c21	2026-04-16 00:58:25.800408
30	update-object-levels	2be814ff05c8252fdfdc7cfb4b7f5c7e17f0bed6	2026-04-16 00:58:25.802287
31	objects-level-index	b40367c14c3440ec75f19bbce2d71e914ddd3da0	2026-04-16 00:58:25.804252
32	backward-compatible-index-on-objects	e0c37182b0f7aee3efd823298fb3c76f1042c0f7	2026-04-16 00:58:25.806053
33	backward-compatible-index-on-prefixes	b480e99ed951e0900f033ec4eb34b5bdcb4e3d49	2026-04-16 00:58:25.807921
34	optimize-search-function-v1	ca80a3dc7bfef894df17108785ce29a7fc8ee456	2026-04-16 00:58:25.809829
35	add-insert-trigger-prefixes	458fe0ffd07ec53f5e3ce9df51bfdf4861929ccc	2026-04-16 00:58:25.811617
36	optimise-existing-functions	6ae5fca6af5c55abe95369cd4f93985d1814ca8f	2026-04-16 00:58:25.813372
37	add-bucket-name-length-trigger	3944135b4e3e8b22d6d4cbb568fe3b0b51df15c1	2026-04-16 00:58:25.815354
38	iceberg-catalog-flag-on-buckets	02716b81ceec9705aed84aa1501657095b32e5c5	2026-04-16 00:58:25.818287
39	add-search-v2-sort-support	6706c5f2928846abee18461279799ad12b279b78	2026-04-16 00:58:25.826913
40	fix-prefix-race-conditions-optimized	7ad69982ae2d372b21f48fc4829ae9752c518f6b	2026-04-16 00:58:25.828699
41	add-object-level-update-trigger	07fcf1a22165849b7a029deed059ffcde08d1ae0	2026-04-16 00:58:25.83056
42	rollback-prefix-triggers	771479077764adc09e2ea2043eb627503c034cd4	2026-04-16 00:58:25.83246
43	fix-object-level	84b35d6caca9d937478ad8a797491f38b8c2979f	2026-04-16 00:58:25.834272
44	vector-bucket-type	99c20c0ffd52bb1ff1f32fb992f3b351e3ef8fb3	2026-04-16 00:58:25.836046
45	vector-buckets	049e27196d77a7cb76497a85afae669d8b230953	2026-04-16 00:58:25.838724
46	buckets-objects-grants	fedeb96d60fefd8e02ab3ded9fbde05632f84aed	2026-04-16 00:58:25.846451
47	iceberg-table-metadata	649df56855c24d8b36dd4cc1aeb8251aa9ad42c2	2026-04-16 00:58:25.848887
48	iceberg-catalog-ids	e0e8b460c609b9999ccd0df9ad14294613eed939	2026-04-16 00:58:25.850856
49	buckets-objects-grants-postgres	072b1195d0d5a2f888af6b2302a1938dd94b8b3d	2026-04-16 00:58:25.863234
50	search-v2-optimised	6323ac4f850aa14e7387eb32102869578b5bd478	2026-04-16 00:58:25.865928
51	index-backward-compatible-search	2ee395d433f76e38bcd3856debaf6e0e5b674011	2026-04-16 00:58:25.880926
52	drop-not-used-indexes-and-functions	5cc44c8696749ac11dd0dc37f2a3802075f3a171	2026-04-16 00:58:25.882278
53	drop-index-lower-name	d0cb18777d9e2a98ebe0bc5cc7a42e57ebe41854	2026-04-16 00:58:25.891112
54	drop-index-object-level	6289e048b1472da17c31a7eba1ded625a6457e67	2026-04-16 00:58:25.892811
55	prevent-direct-deletes	262a4798d5e0f2e7c8970232e03ce8be695d5819	2026-04-16 00:58:25.894096
57	s3-multipart-uploads-metadata	f127886e00d1b374fadbc7c6b31e09336aad5287	2026-04-16 00:58:25.900898
58	operation-ergonomics	00ca5d483b3fe0d522133d9002ccc5df98365120	2026-04-16 00:58:25.903153
56	fix-optimized-search-function	b823ed1e418101032fa01374edc9a436e54e3ed4	2026-04-16 00:58:25.897326
59	drop-unused-functions	38456f13e39691c2bbb4b5151d0d1cdbabd4a8c4	2026-05-10 14:38:41.846563
60	optimize-existing-functions-again	db35e1c91a9201e59f4fef8d972c2f277d68b157	2026-05-10 14:38:41.854787
\.


--
-- Data for Name: objects; Type: TABLE DATA; Schema: storage; Owner: supabase_storage_admin
--

COPY storage.objects (id, bucket_id, name, owner, created_at, updated_at, last_accessed_at, metadata, version, owner_id, user_metadata) FROM stdin;
0927254d-35d7-4fc6-9c79-84f64f648c7d	product-images	logos/logo-2kqmp.jpeg	\N	2026-04-16 01:18:45.852453+00	2026-04-16 01:18:45.852453+00	2026-04-16 01:18:45.852453+00	{"eTag": "\\"b7e9298c5a65bb457767b0f7ef3d8b69\\"", "size": 139416, "mimetype": "image/jpeg", "cacheControl": "max-age=3600", "lastModified": "2026-04-16T01:18:46.000Z", "contentLength": 139416, "httpStatusCode": 200}	c2117de6-a915-43f5-884f-e6bfd8aa04ba	\N	{}
4d0d1dc7-5e94-4dca-8c56-1b8fa90796b5	product-images	products/prod-e83v8s.jpeg	\N	2026-04-25 20:45:36.771912+00	2026-04-25 20:45:36.771912+00	2026-04-25 20:45:36.771912+00	{"eTag": "\\"4fd547835bc0c7a0c8dc2f20c7d81aae\\"", "size": 127284, "mimetype": "image/jpeg", "cacheControl": "max-age=3600", "lastModified": "2026-04-25T20:45:37.000Z", "contentLength": 127284, "httpStatusCode": 200}	40505c94-103f-4ed7-9112-3cbe7a3d049c	\N	{}
b5ae8392-3ce0-47f7-8edc-f392c8360c4a	product-images	banners/banner-4gvx0a.jpeg	\N	2026-04-16 01:19:11.677252+00	2026-04-16 01:19:11.677252+00	2026-04-16 01:19:11.677252+00	{"eTag": "\\"ce2d0e9768fce94918c5e2813ff8d31a\\"", "size": 96311, "mimetype": "image/jpeg", "cacheControl": "max-age=3600", "lastModified": "2026-04-16T01:19:12.000Z", "contentLength": 96311, "httpStatusCode": 200}	94815422-acbb-49f0-ad6d-45f463e82357	\N	{}
ae2422fa-efa0-42f9-b9b2-55c8ed5ce6da	product-images	products/prod-vz6zmo.jpeg	\N	2026-04-25 22:56:56.705205+00	2026-04-25 22:56:56.705205+00	2026-04-25 22:56:56.705205+00	{"eTag": "\\"4964ae9973afbf9abc087679d4530fb2\\"", "size": 103562, "mimetype": "image/jpeg", "cacheControl": "max-age=3600", "lastModified": "2026-04-25T22:56:57.000Z", "contentLength": 103562, "httpStatusCode": 200}	84240fc6-b5a4-4d63-9bab-797d17ae6c88	\N	{}
6074bd06-98ea-4176-a44c-2b7a605894d8	product-images	products/prod-4u8b3i.mp4	\N	2026-04-16 13:31:38.482765+00	2026-04-16 13:31:38.482765+00	2026-04-16 13:31:38.482765+00	{"eTag": "\\"d52b327509bd310d2037ca1456096326-7\\"", "size": 33102181, "mimetype": "video/mp4", "cacheControl": "max-age=3600", "lastModified": "2026-04-16T13:31:38.000Z", "contentLength": 33102181, "httpStatusCode": 200}	0cb49d31-99d8-4638-accc-0c37f08a7e98	\N	{}
0ab9f0eb-06de-409f-829f-78a67c058394	product-images	products/prod-igypyf.mp4	\N	2026-04-25 20:46:19.794843+00	2026-04-25 20:46:19.794843+00	2026-04-25 20:46:19.794843+00	{"eTag": "\\"1390e78248065770bb34fe24e0f261fe-4\\"", "size": 17512585, "mimetype": "video/mp4", "cacheControl": "max-age=3600", "lastModified": "2026-04-25T20:46:20.000Z", "contentLength": 17512585, "httpStatusCode": 200}	6c0bc003-c708-4e37-aeeb-1a6925877c4d	\N	{}
a15444fa-4875-44ea-9268-13d418593185	product-images	products/prod-ij3f7n.png	\N	2026-04-16 13:34:28.398407+00	2026-04-16 13:34:28.398407+00	2026-04-16 13:34:28.398407+00	{"eTag": "\\"a98d4737a90a88da30bac0fdb76b7b45\\"", "size": 4425748, "mimetype": "image/png", "cacheControl": "max-age=3600", "lastModified": "2026-04-16T13:34:29.000Z", "contentLength": 4425748, "httpStatusCode": 200}	d454e117-2c15-4706-9769-0bf9f31b68b6	\N	{}
9ae59e22-a0bf-484e-b44a-5523a37e7541	product-images	products/prod-qnzym.png	\N	2026-04-27 18:34:04.925958+00	2026-04-27 18:34:04.925958+00	2026-04-27 18:34:04.925958+00	{"eTag": "\\"b3c60d0f3e7562f9a6a267337b394c4b-2\\"", "size": 8741613, "mimetype": "image/png", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T18:34:05.000Z", "contentLength": 8741613, "httpStatusCode": 200}	68c1dd2a-5f88-4edb-8ec1-b9a45cdbd373	\N	{}
a405acc6-041a-4ddd-b021-baa29a084e80	product-images	products/prod-cw58a.mp4	\N	2026-04-16 13:35:53.864+00	2026-04-16 13:35:53.864+00	2026-04-16 13:35:53.864+00	{"eTag": "\\"191e41f3fed5c7d0b3114fec4d840680-6\\"", "size": 27520066, "mimetype": "video/mp4", "cacheControl": "max-age=3600", "lastModified": "2026-04-16T13:35:54.000Z", "contentLength": 27520066, "httpStatusCode": 200}	600629bc-ddd5-4220-99c4-fcdc3c16c1fa	\N	{}
67a30d4f-43c4-4f65-9ef2-c3f321a98bc5	product-images	products/prod-245y3nj.jpeg	\N	2026-04-25 20:49:36.535371+00	2026-04-25 20:49:36.535371+00	2026-04-25 20:49:36.535371+00	{"eTag": "\\"9b787ae32f062a5d53e66d2b42ee43d6\\"", "size": 96219, "mimetype": "image/jpeg", "cacheControl": "max-age=3600", "lastModified": "2026-04-25T20:49:37.000Z", "contentLength": 96219, "httpStatusCode": 200}	11bf34c5-ab90-446f-a1e9-f7dfca214508	\N	{}
e1155413-3be5-4049-a61f-215b05d9de41	product-images	products/prod-1plmeh.mp4	\N	2026-04-16 13:36:22.279043+00	2026-04-16 13:36:22.279043+00	2026-04-16 13:36:22.279043+00	{"eTag": "\\"19a5b0f219c612a595153787a3c106cd-6\\"", "size": 26476414, "mimetype": "video/mp4", "cacheControl": "max-age=3600", "lastModified": "2026-04-16T13:36:22.000Z", "contentLength": 26476414, "httpStatusCode": 200}	d781aa4b-d142-435e-9d0e-474b38254818	\N	{}
7b4444ef-079a-4de6-9f46-8705b6836678	product-images	products/prod-lfa949.mp4	\N	2026-04-16 13:36:41.773449+00	2026-04-16 13:36:41.773449+00	2026-04-16 13:36:41.773449+00	{"eTag": "\\"4e6fc56807596eef4b3e69cd3364d0e6-6\\"", "size": 27250995, "mimetype": "video/mp4", "cacheControl": "max-age=3600", "lastModified": "2026-04-16T13:36:42.000Z", "contentLength": 27250995, "httpStatusCode": 200}	3796fe27-0476-48fa-aedb-18739d0b9d19	\N	{}
f90a7660-7cf2-41dd-9a30-c4d6b6f6521e	product-images	products/prod-mvmpja.mov	\N	2026-04-25 20:51:03.196605+00	2026-04-25 20:51:03.196605+00	2026-04-25 20:51:03.196605+00	{"eTag": "\\"9a2ae39540a1378fc81ce51d30a01421-3\\"", "size": 10532385, "mimetype": "video/quicktime", "cacheControl": "max-age=3600", "lastModified": "2026-04-25T20:51:03.000Z", "contentLength": 10532385, "httpStatusCode": 200}	04bf48f0-8b80-4ce3-b4d7-3dfe4494a20e	\N	{}
0512d736-7d51-4d44-b9c5-0e47222ede7a	product-images	products/prod-ajxbal.mp4	\N	2026-04-16 13:36:58.432857+00	2026-04-16 13:36:58.432857+00	2026-04-16 13:36:58.432857+00	{"eTag": "\\"9d5b1f1f96481d6ab6a133e03d738c7d-5\\"", "size": 23202490, "mimetype": "video/mp4", "cacheControl": "max-age=3600", "lastModified": "2026-04-16T13:36:58.000Z", "contentLength": 23202490, "httpStatusCode": 200}	9d104435-486c-4f4b-ad9d-9feda5c6f443	\N	{}
4d9b08d4-5b6a-4ae1-b82a-2c92240b2464	product-images	products/prod-uciz1.mov	\N	2026-04-16 13:45:52.269219+00	2026-04-16 13:45:52.269219+00	2026-04-16 13:45:52.269219+00	{"eTag": "\\"bb8f1334d5562a0fb9713efe7a1dec86-5\\"", "size": 21533142, "mimetype": "video/quicktime", "cacheControl": "max-age=3600", "lastModified": "2026-04-16T13:45:52.000Z", "contentLength": 21533142, "httpStatusCode": 200}	53e9acdb-4884-43a0-aca5-e2c53548aaf6	\N	{}
f507636c-c44a-4229-92fd-ee95e778fa3d	product-images	products/prod-ua0r0m.mov	\N	2026-04-16 13:46:14.363237+00	2026-04-16 13:46:14.363237+00	2026-04-16 13:46:14.363237+00	{"eTag": "\\"ae230b6c861e3522e667971ccbafa9b4-4\\"", "size": 20480074, "mimetype": "video/quicktime", "cacheControl": "max-age=3600", "lastModified": "2026-04-16T13:46:14.000Z", "contentLength": 20480074, "httpStatusCode": 200}	92b7fd77-5ee5-4d04-abaf-1416723f7484	\N	{}
5811b372-e56c-498b-93ed-8fd04234dade	product-images	products/prod-cw1vn.mp4	\N	2026-04-16 13:46:31.527302+00	2026-04-16 13:46:31.527302+00	2026-04-16 13:46:31.527302+00	{"eTag": "\\"ab81993d404d8f71ad72baaa2ee6855e-7\\"", "size": 31495614, "mimetype": "video/mp4", "cacheControl": "max-age=3600", "lastModified": "2026-04-16T13:46:31.000Z", "contentLength": 31495614, "httpStatusCode": 200}	9af8af89-0e01-4647-af75-d7ff4ab8a073	\N	{}
6a4d6251-e0b9-4ede-a04b-5075ac6ea551	product-images	products/prod-6rvjcsq.mov	\N	2026-04-16 13:46:47.906274+00	2026-04-16 13:46:47.906274+00	2026-04-16 13:46:47.906274+00	{"eTag": "\\"24c6cd81c32bc9908e9453f8e6d8a7c1-4\\"", "size": 19389728, "mimetype": "video/quicktime", "cacheControl": "max-age=3600", "lastModified": "2026-04-16T13:46:48.000Z", "contentLength": 19389728, "httpStatusCode": 200}	6c8ca6c5-8be7-4e24-8c13-23253a7697e3	\N	{}
26d56c11-cbd3-4670-afcf-33a195d841a8	product-images	products/prod-p5cxw.mp4	\N	2026-04-16 13:47:17.20623+00	2026-04-16 13:47:17.20623+00	2026-04-16 13:47:17.20623+00	{"eTag": "\\"f65b79403c56ac720af49d1c7bf4122d-4\\"", "size": 19330213, "mimetype": "video/mp4", "cacheControl": "max-age=3600", "lastModified": "2026-04-16T13:47:17.000Z", "contentLength": 19330213, "httpStatusCode": 200}	4f6c6618-567c-4b7e-afdb-847b55999bdc	\N	{}
b6ed33f7-d58a-43ac-914e-53101567a9a1	product-images	products/prod-3bnva.mp4	\N	2026-04-25 20:46:01.2181+00	2026-04-25 20:46:01.2181+00	2026-04-25 20:46:01.2181+00	{"eTag": "\\"bd870eeb0f6f798b867af67a10f048d0-4\\"", "size": 16603218, "mimetype": "video/mp4", "cacheControl": "max-age=3600", "lastModified": "2026-04-25T20:46:01.000Z", "contentLength": 16603218, "httpStatusCode": 200}	48fdfd52-178c-418b-ad66-105709a8a8a3	\N	{}
923b209a-1948-484f-8673-ba8d7c3646dc	product-images	products/prod-dtv6fe.mp4	\N	2026-04-16 13:49:35.561507+00	2026-04-16 13:49:35.561507+00	2026-04-16 13:49:35.561507+00	{"eTag": "\\"6597dbe69f6c5b46ff4b3c5b873c3e28-4\\"", "size": 17010230, "mimetype": "video/mp4", "cacheControl": "max-age=3600", "lastModified": "2026-04-16T13:49:36.000Z", "contentLength": 17010230, "httpStatusCode": 200}	ffc1848f-fe78-4788-8526-9b246c6a78a1	\N	{}
8a1d7545-30d4-4ae6-9d53-ca112266bab0	product-images	products/prod-njosg.mp4	\N	2026-04-25 22:57:07.497215+00	2026-04-25 22:57:07.497215+00	2026-04-25 22:57:07.497215+00	{"eTag": "\\"085b44cbc4004ba5d4b16e54176cb2fe-2\\"", "size": 8124967, "mimetype": "video/mp4", "cacheControl": "max-age=3600", "lastModified": "2026-04-25T22:57:08.000Z", "contentLength": 8124967, "httpStatusCode": 200}	c0ae60cd-0a0e-4542-9155-99cf178e22be	\N	{}
5854fe69-ce94-41be-850b-80e9c80bc530	product-images	products/prod-3tkiv.mp4	\N	2026-04-16 13:50:46.668274+00	2026-04-16 13:50:46.668274+00	2026-04-16 13:50:46.668274+00	{"eTag": "\\"f707eea91ea026cb116ebc3f7c23fb8b-4\\"", "size": 15966223, "mimetype": "video/mp4", "cacheControl": "max-age=3600", "lastModified": "2026-04-16T13:50:47.000Z", "contentLength": 15966223, "httpStatusCode": 200}	6fced128-b426-4a62-b23c-3d5fdc99bc10	\N	{}
5d62084b-328a-427e-aa40-10dd75fb31a3	product-images	products/prod-35ooi5.mov	\N	2026-04-25 20:51:18.011013+00	2026-04-25 20:51:18.011013+00	2026-04-25 20:51:18.011013+00	{"eTag": "\\"9375e611be4823a99261bb2e4d5f539a-2\\"", "size": 9572708, "mimetype": "video/quicktime", "cacheControl": "max-age=3600", "lastModified": "2026-04-25T20:51:18.000Z", "contentLength": 9572708, "httpStatusCode": 200}	5cb80b0c-b4bf-4368-9bb4-41775e866b9f	\N	{}
f8696e05-4e10-44e0-ba75-3bc81fa9309c	product-images	products/prod-8tasbg.mov	\N	2026-04-16 14:00:08.128847+00	2026-04-16 14:00:08.128847+00	2026-04-16 14:00:08.128847+00	{"eTag": "\\"f10e1eda1d2074295e493e6751884c05-10\\"", "size": 48412528, "mimetype": "video/quicktime", "cacheControl": "max-age=3600", "lastModified": "2026-04-16T14:00:08.000Z", "contentLength": 48412528, "httpStatusCode": 200}	dceaf370-182b-400a-bf31-5c94612f4543	\N	{}
f874957d-4cb6-4ecc-bfd4-e5e9d631ef64	product-images	products/prod-87vj4c.mov	\N	2026-04-25 20:56:48.097296+00	2026-04-25 20:56:48.097296+00	2026-04-25 20:56:48.097296+00	{"eTag": "\\"7882697175a65445acf10024231d166f-9\\"", "size": 44212425, "mimetype": "video/quicktime", "cacheControl": "max-age=3600", "lastModified": "2026-04-25T20:56:48.000Z", "contentLength": 44212425, "httpStatusCode": 200}	05349a02-1594-47c1-827f-bdfdcbb89c7b	\N	{}
46e336ad-b2aa-4091-8980-c2e1d0b9f76d	product-images	products/prod-81n2kx.jpeg	\N	2026-04-26 13:32:56.226732+00	2026-04-26 13:32:56.226732+00	2026-04-26 13:32:56.226732+00	{"eTag": "\\"231612e6729a638ffa414086c2221291\\"", "size": 236125, "mimetype": "image/jpeg", "cacheControl": "max-age=3600", "lastModified": "2026-04-26T13:32:57.000Z", "contentLength": 236125, "httpStatusCode": 200}	274f9d99-96bd-456e-86df-7058e5efcd04	\N	{}
15d45d0e-41a1-4d9a-b184-781bc34fd4fc	product-images	products/prod-hh1iom.mov	\N	2026-04-25 20:57:27.642761+00	2026-04-25 20:57:27.642761+00	2026-04-25 20:57:27.642761+00	{"eTag": "\\"d9b5bf05b0a3d8db4fa4246c98225c10-9\\"", "size": 42824763, "mimetype": "video/quicktime", "cacheControl": "max-age=3600", "lastModified": "2026-04-25T20:57:27.000Z", "contentLength": 42824763, "httpStatusCode": 200}	6f003230-f87c-467e-b57e-31fd284000fc	\N	{}
e60cc9b0-9cf3-4229-b3af-a70a02fabfc1	product-images	products/prod-qu135d.mp4	\N	2026-04-27 17:29:19.198213+00	2026-04-27 17:29:19.198213+00	2026-04-27 17:29:19.198213+00	{"eTag": "\\"65c97fd1f2fdab66a53025328724d163-4\\"", "size": 17071560, "mimetype": "video/mp4", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T17:29:19.000Z", "contentLength": 17071560, "httpStatusCode": 200}	c32efcbb-b633-4fcc-a9e0-57dc6e649bfd	\N	{}
2412cd20-b149-4581-9317-c9b72bbbce68	product-images	products/prod-f0s3k9.jpeg	\N	2026-04-25 20:59:09.191605+00	2026-04-25 20:59:09.191605+00	2026-04-25 20:59:09.191605+00	{"eTag": "\\"06841c8afbd3e2c6171cd6512d883d93\\"", "size": 105949, "mimetype": "image/jpeg", "cacheControl": "max-age=3600", "lastModified": "2026-04-25T20:59:10.000Z", "contentLength": 105949, "httpStatusCode": 200}	c65bb4c5-2f01-4e75-9197-92abc52bf6c9	\N	{}
13ec5136-19b3-4a64-8f2c-3fd5388a418b	product-images	products/prod-bs9nj8.mov	\N	2026-04-25 21:00:18.477746+00	2026-04-25 21:00:18.477746+00	2026-04-25 21:00:18.477746+00	{"eTag": "\\"57121050c231044fc5058f6ff6e69a4a-10\\"", "size": 48648370, "mimetype": "video/quicktime", "cacheControl": "max-age=3600", "lastModified": "2026-04-25T21:00:18.000Z", "contentLength": 48648370, "httpStatusCode": 200}	253cafcd-8acc-4555-9de8-b5a79cc0b9ba	\N	{}
e1cdda20-9af8-44cf-9ea2-abe4d4d2ec6e	product-images	products/prod-6w2fb.mov	\N	2026-04-25 21:02:23.877864+00	2026-04-25 21:02:23.877864+00	2026-04-25 21:02:23.877864+00	{"eTag": "\\"5a6357f64967698c5a285bc4499db09c-9\\"", "size": 46293454, "mimetype": "video/quicktime", "cacheControl": "max-age=3600", "lastModified": "2026-04-25T21:02:23.000Z", "contentLength": 46293454, "httpStatusCode": 200}	8068573b-a048-4bfc-ace0-0865dfad3ea9	\N	{}
761ba229-b118-48f4-b0d8-1ca2a6eeb22a	product-images	products/prod-oyheac.jpeg	\N	2026-04-25 21:05:11.169834+00	2026-04-25 21:05:11.169834+00	2026-04-25 21:05:11.169834+00	{"eTag": "\\"ec1076e1307906030a284fc7aa311945\\"", "size": 107190, "mimetype": "image/jpeg", "cacheControl": "max-age=3600", "lastModified": "2026-04-25T21:05:12.000Z", "contentLength": 107190, "httpStatusCode": 200}	d8d39ad6-aee0-4512-962c-b60b6656e340	\N	{}
f8192d15-ccbc-411b-8f75-1843dbacb19a	product-images	products/prod-7y14rg.jpeg	\N	2026-04-25 23:02:39.403485+00	2026-04-25 23:02:39.403485+00	2026-04-25 23:02:39.403485+00	{"eTag": "\\"3961e732109bb047f4c7c31c16e7930d\\"", "size": 81716, "mimetype": "image/jpeg", "cacheControl": "max-age=3600", "lastModified": "2026-04-25T23:02:40.000Z", "contentLength": 81716, "httpStatusCode": 200}	03f5ad22-6c52-4152-81f6-faa9c2c1061f	\N	{}
6acc7a76-6b0f-406f-a4c0-2b3d38201bb5	product-images	products/prod-85bbbj.mp4	\N	2026-04-16 13:47:02.900338+00	2026-04-16 13:47:02.900338+00	2026-04-16 13:47:02.900338+00	{"eTag": "\\"541a73607dafb73b7800cad21361ac81-5\\"", "size": 23326733, "mimetype": "video/mp4", "cacheControl": "max-age=3600", "lastModified": "2026-04-16T13:47:03.000Z", "contentLength": 23326733, "httpStatusCode": 200}	aafff796-b9c1-4eca-89e9-ce8445c218c1	\N	{}
f69ac4a3-03ed-485c-bd0b-afd46ed7eacc	product-images	products/prod-m4sy4t.jpeg	\N	2026-04-25 20:52:46.495969+00	2026-04-25 20:52:46.495969+00	2026-04-25 20:52:46.495969+00	{"eTag": "\\"a2996c6f02aeafe0acf5dd23528b7799\\"", "size": 101584, "mimetype": "image/jpeg", "cacheControl": "max-age=3600", "lastModified": "2026-04-25T20:52:47.000Z", "contentLength": 101584, "httpStatusCode": 200}	eeab9619-a087-4742-ae96-a486afbb0bb5	\N	{}
90d2b9d7-99ee-4bf4-9abb-c9e420143aa9	product-images	products/prod-rcumg8.mp4	\N	2026-04-16 13:49:50.751641+00	2026-04-16 13:49:50.751641+00	2026-04-16 13:49:50.751641+00	{"eTag": "\\"17e7c5da7f72db806aa38536eae30550-4\\"", "size": 16433591, "mimetype": "video/mp4", "cacheControl": "max-age=3600", "lastModified": "2026-04-16T13:49:51.000Z", "contentLength": 16433591, "httpStatusCode": 200}	ebbbb609-3b25-46d2-84a2-b922fbee6e0a	\N	{}
9d1c5821-04a2-4711-9a66-09bf4864eae6	product-images	products/prod-s62ipw.mov	\N	2026-04-27 18:34:29.815091+00	2026-04-27 18:34:29.815091+00	2026-04-27 18:34:29.815091+00	{"eTag": "\\"5fee7c8817683751c707ab9d1af2fc86-10\\"", "size": 47506771, "mimetype": "video/quicktime", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T18:34:29.000Z", "contentLength": 47506771, "httpStatusCode": 200}	4658f04f-8be1-4d5f-8088-82ee2ce9d2bc	\N	{}
a97f2396-c874-4063-903a-b4e49eb92fc2	product-images	products/prod-t2pin9.mp4	\N	2026-04-16 13:50:30.242277+00	2026-04-16 13:50:30.242277+00	2026-04-16 13:50:30.242277+00	{"eTag": "\\"536c2d788f09f6a4038f98cb56a7f630-3\\"", "size": 13808389, "mimetype": "video/mp4", "cacheControl": "max-age=3600", "lastModified": "2026-04-16T13:50:30.000Z", "contentLength": 13808389, "httpStatusCode": 200}	1addfd62-882e-4ed2-bce4-4fe977930c12	\N	{}
30f2cc54-8faa-45b2-beda-4e744ad94f7b	product-images	products/prod-op59h.mov	\N	2026-04-25 20:54:52.734611+00	2026-04-25 20:54:52.734611+00	2026-04-25 20:54:52.734611+00	{"eTag": "\\"f87c03b106d6b722fbce60a026bd27ec-9\\"", "size": 46601722, "mimetype": "video/quicktime", "cacheControl": "max-age=3600", "lastModified": "2026-04-25T20:54:52.000Z", "contentLength": 46601722, "httpStatusCode": 200}	e9dab369-2adb-47be-ad02-744b77824a6c	\N	{}
59fc00b4-802d-4d8d-bfcd-71c0f2e673ba	product-images	products/prod-n590n4.mov	\N	2026-04-16 14:01:42.711833+00	2026-04-16 14:01:42.711833+00	2026-04-16 14:01:42.711833+00	{"eTag": "\\"863b9bff059eabaead4f025cf86a409d-10\\"", "size": 50162137, "mimetype": "video/quicktime", "cacheControl": "max-age=3600", "lastModified": "2026-04-16T14:01:42.000Z", "contentLength": 50162137, "httpStatusCode": 200}	09390da6-4d49-46ac-bfa4-8c61c8ded6a1	\N	{}
84fcb889-133a-4814-9865-c5af988e9e93	product-images	products/prod-9wx2eh.jpeg	\N	2026-04-25 23:03:15.445797+00	2026-04-25 23:03:15.445797+00	2026-04-25 23:03:15.445797+00	{"eTag": "\\"c329c9276cd7d1abedf59a2f7718cb8d\\"", "size": 95287, "mimetype": "image/jpeg", "cacheControl": "max-age=3600", "lastModified": "2026-04-25T23:03:16.000Z", "contentLength": 95287, "httpStatusCode": 200}	a96b5024-eedd-4daa-b10e-9bbc4cfc20ba	\N	{}
7e295b1d-a5c9-4210-b6c8-362a08f61a04	product-images	products/prod-x89gca.mov	\N	2026-04-16 14:02:46.95722+00	2026-04-16 14:02:46.95722+00	2026-04-16 14:02:46.95722+00	{"eTag": "\\"e0768991b34baaa21897dd660bfbf290-10\\"", "size": 51878669, "mimetype": "video/quicktime", "cacheControl": "max-age=3600", "lastModified": "2026-04-16T14:02:46.000Z", "contentLength": 51878669, "httpStatusCode": 200}	e0563d5c-d8e0-4fe8-be31-73574dc3207c	\N	{}
bf0e97f3-bf21-4bfe-8e89-ab9b7175abe9	product-images	products/prod-u0cn5.mov	\N	2026-04-25 20:56:15.825813+00	2026-04-25 20:56:15.825813+00	2026-04-25 20:56:15.825813+00	{"eTag": "\\"b9eb73121f61b68a1a328d2f01ce25ed-10\\"", "size": 48207525, "mimetype": "video/quicktime", "cacheControl": "max-age=3600", "lastModified": "2026-04-25T20:56:15.000Z", "contentLength": 48207525, "httpStatusCode": 200}	b0b6ec38-0cfe-4dc0-8c04-c6e9c0f48e62	\N	{}
2b47e72d-eb1d-4644-bf69-5b1e6fcdd928	product-images	products/prod-wwp45c.mov	\N	2026-04-16 14:12:28.351229+00	2026-04-16 14:12:28.351229+00	2026-04-16 14:12:28.351229+00	{"eTag": "\\"8889429fd43ec75f433dc2b94b694ac5-9\\"", "size": 46193427, "mimetype": "video/quicktime", "cacheControl": "max-age=3600", "lastModified": "2026-04-16T14:12:28.000Z", "contentLength": 46193427, "httpStatusCode": 200}	cf8eb406-bc24-4b87-b878-078848118f05	\N	{}
5d26c996-dc2f-4f4f-8bf7-526502200a5c	product-images	products/prod-i279tf.mov	\N	2026-04-16 14:31:06.605245+00	2026-04-16 14:31:06.605245+00	2026-04-16 14:31:06.605245+00	{"eTag": "\\"7b70ab88b5d2366ca8932ae422f07138-9\\"", "size": 45601183, "mimetype": "video/quicktime", "cacheControl": "max-age=3600", "lastModified": "2026-04-16T14:31:06.000Z", "contentLength": 45601183, "httpStatusCode": 200}	8e3f1d3b-c39c-404f-a071-2b2cc2fd4424	\N	{}
af9609ef-b157-4dab-ad98-2162e1d0bbb9	product-images	products/prod-o9uswc.mov	\N	2026-04-16 14:31:27.465128+00	2026-04-16 14:31:27.465128+00	2026-04-16 14:31:27.465128+00	{"eTag": "\\"0e7eeec4c3143cfbc08fffaadd2a7851-6\\"", "size": 27287328, "mimetype": "video/quicktime", "cacheControl": "max-age=3600", "lastModified": "2026-04-16T14:31:27.000Z", "contentLength": 27287328, "httpStatusCode": 200}	31bb1f42-00b5-451f-afec-37a051fd4f17	\N	{}
bba025e7-aee0-407e-94f2-b671e54845fa	product-images	products/prod-0pmiom.mov	\N	2026-04-16 14:31:54.661428+00	2026-04-16 14:31:54.661428+00	2026-04-16 14:31:54.661428+00	{"eTag": "\\"6b277c2a7e9f500c08b39b8de8994940-7\\"", "size": 32304345, "mimetype": "video/quicktime", "cacheControl": "max-age=3600", "lastModified": "2026-04-16T14:31:54.000Z", "contentLength": 32304345, "httpStatusCode": 200}	543b4eb9-0673-4a8d-8335-255f41465399	\N	{}
0a9b8d46-741a-45bf-99f7-8b73ca7430b6	product-images	products/prod-mwmyn.mov	\N	2026-04-16 14:35:58.484303+00	2026-04-16 14:35:58.484303+00	2026-04-16 14:35:58.484303+00	{"eTag": "\\"9e7486970e8c9962812ca6d247729d9b-9\\"", "size": 42632102, "mimetype": "video/quicktime", "cacheControl": "max-age=3600", "lastModified": "2026-04-16T14:35:58.000Z", "contentLength": 42632102, "httpStatusCode": 200}	50fd00fd-cec2-45c1-8f90-f0174af78dad	\N	{}
eec35a76-90ff-4f9f-be03-5cfd0fec1e6c	product-images	products/prod-j7datf.mov	\N	2026-04-16 14:38:29.692894+00	2026-04-16 14:38:29.692894+00	2026-04-16 14:38:29.692894+00	{"eTag": "\\"f981a129a739cd02c9867d6c4740fce4-9\\"", "size": 42518144, "mimetype": "video/quicktime", "cacheControl": "max-age=3600", "lastModified": "2026-04-16T14:38:29.000Z", "contentLength": 42518144, "httpStatusCode": 200}	b5235f23-18ba-49b5-9201-66662c2b19a9	\N	{}
cd3d3a2a-3574-4cc0-92ee-7f56f8a2a076	product-images	products/prod-njov3.mp4	\N	2026-04-16 14:41:49.52154+00	2026-04-16 14:41:49.52154+00	2026-04-16 14:41:49.52154+00	{"eTag": "\\"ed0b6aa32a6e75391b661c50c66b80d2-2\\"", "size": 7194470, "mimetype": "video/mp4", "cacheControl": "max-age=3600", "lastModified": "2026-04-16T14:41:50.000Z", "contentLength": 7194470, "httpStatusCode": 200}	e8f6b16c-0c2b-47f7-9784-f4cf3ebd888f	\N	{}
b1a068d3-2ea3-4cd2-9720-2fd6cff69f1c	product-images	products/prod-aj632h.mov	\N	2026-04-25 23:04:10.272395+00	2026-04-25 23:04:10.272395+00	2026-04-25 23:04:10.272395+00	{"eTag": "\\"889ce282e4c4b3d4f54df0378f55b747-10\\"", "size": 48361660, "mimetype": "video/quicktime", "cacheControl": "max-age=3600", "lastModified": "2026-04-25T23:04:10.000Z", "contentLength": 48361660, "httpStatusCode": 200}	ba1b0a4b-57d1-4441-8651-d77c43ffba6e	\N	{}
7ffbfcac-4e96-4678-9341-23018a37d6d7	product-images	products/prod-l8ojke.mp4	\N	2026-04-16 14:42:02.814892+00	2026-04-16 14:42:02.814892+00	2026-04-16 14:42:02.814892+00	{"eTag": "\\"8c08098b718f8f9b0fa1c09f63dfba9d-3\\"", "size": 12353095, "mimetype": "video/mp4", "cacheControl": "max-age=3600", "lastModified": "2026-04-16T14:42:03.000Z", "contentLength": 12353095, "httpStatusCode": 200}	db93a850-acc5-4e4b-9d3c-5d3a971445c3	\N	{}
9c54fc9d-1ca0-4823-8b8a-c0c953b2ad09	product-images	products/prod-tre5d8.mov	\N	2026-04-25 21:01:19.40307+00	2026-04-25 21:01:19.40307+00	2026-04-25 21:01:19.40307+00	{"eTag": "\\"8d5ff31d24a592bdf985459c7d31ba37-10\\"", "size": 48492816, "mimetype": "video/quicktime", "cacheControl": "max-age=3600", "lastModified": "2026-04-25T21:01:19.000Z", "contentLength": 48492816, "httpStatusCode": 200}	d9c7a1d7-07df-4c7c-94a5-3c39871968fb	\N	{}
60cfe3ab-b098-4535-b231-3d0541f09beb	product-images	products/prod-zz4rp.mp4	\N	2026-04-16 14:42:16.556486+00	2026-04-16 14:42:16.556486+00	2026-04-16 14:42:16.556486+00	{"eTag": "\\"84c04f9dabf6167be756fcc764fa73d8-3\\"", "size": 12027979, "mimetype": "video/mp4", "cacheControl": "max-age=3600", "lastModified": "2026-04-16T14:42:17.000Z", "contentLength": 12027979, "httpStatusCode": 200}	e213e9a3-eb9b-45a2-973d-80cd3944bbe8	\N	{}
c3ad1770-6adf-41c5-aa2e-080d86f4e8f5	product-images	products/prod-jyu649.mp4	\N	2026-04-16 14:42:28.491555+00	2026-04-16 14:42:28.491555+00	2026-04-16 14:42:28.491555+00	{"eTag": "\\"e1fb4608a491d98fa1664262a35f8f5b-3\\"", "size": 10663674, "mimetype": "video/mp4", "cacheControl": "max-age=3600", "lastModified": "2026-04-16T14:42:29.000Z", "contentLength": 10663674, "httpStatusCode": 200}	220e5fb5-f843-4e4b-ab5a-195d525e8e1f	\N	{}
e35ef0d2-921b-4b02-be5f-2de934c89efa	product-images	products/prod-q1bqg2.png	\N	2026-04-27 17:07:12.449538+00	2026-04-27 17:07:12.449538+00	2026-04-27 17:07:12.449538+00	{"eTag": "\\"871b45720890722b208b0123cc4cc49e\\"", "size": 1939229, "mimetype": "image/png", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T17:07:13.000Z", "contentLength": 1939229, "httpStatusCode": 200}	65a7b1ae-a66f-491d-ae2b-df14d9f0295e	\N	{}
3e3ebbce-f263-4e96-b053-93f3b3ac21ac	product-images	products/prod-056hki.mp4	\N	2026-04-16 14:47:23.508013+00	2026-04-16 14:47:23.508013+00	2026-04-16 14:47:23.508013+00	{"eTag": "\\"cd556843ea8f65eda4d86991ede9ea96-3\\"", "size": 15280408, "mimetype": "video/mp4", "cacheControl": "max-age=3600", "lastModified": "2026-04-16T14:47:24.000Z", "contentLength": 15280408, "httpStatusCode": 200}	dd615857-30b3-4560-bdde-a0b6119802e0	\N	{}
e53bb4e2-2e7e-450b-8126-35033c7b24da	product-images	products/prod-hjck9n.mov	\N	2026-04-25 21:13:02.41593+00	2026-04-25 21:13:02.41593+00	2026-04-25 21:13:02.41593+00	{"eTag": "\\"f7054db58ef955d0c3d536bf19bf2f09-10\\"", "size": 48596939, "mimetype": "video/quicktime", "cacheControl": "max-age=3600", "lastModified": "2026-04-25T21:13:02.000Z", "contentLength": 48596939, "httpStatusCode": 200}	757489f0-dda9-4437-bf55-6aea3535e85c	\N	{}
9447e645-64e7-4733-8fe2-50afc95b7d7f	product-images	products/prod-70adscv.mp4	\N	2026-04-16 14:47:41.04378+00	2026-04-16 14:47:41.04378+00	2026-04-16 14:47:41.04378+00	{"eTag": "\\"8c3b52842ad9f357023cd48e78ce7deb-4\\"", "size": 16064077, "mimetype": "video/mp4", "cacheControl": "max-age=3600", "lastModified": "2026-04-16T14:47:41.000Z", "contentLength": 16064077, "httpStatusCode": 200}	2aa5d925-70c2-4dd1-906f-931aa6f62a3f	\N	{}
4016a756-3681-4adc-b490-0d9cdbf0091e	product-images	products/prod-pvk87j.mp4	\N	2026-04-16 14:48:38.159859+00	2026-04-16 14:48:38.159859+00	2026-04-16 14:48:38.159859+00	{"eTag": "\\"68db840bade7141c1dfb02eb534dba63-4\\"", "size": 17181529, "mimetype": "video/mp4", "cacheControl": "max-age=3600", "lastModified": "2026-04-16T14:48:38.000Z", "contentLength": 17181529, "httpStatusCode": 200}	2150df66-0fd0-478b-8306-57b33ddf884f	\N	{}
74a6fa32-dfd2-4db3-9417-6705a29de85d	product-images	products/prod-ca3imj.mov	\N	2026-04-25 21:13:37.850085+00	2026-04-25 21:13:37.850085+00	2026-04-25 21:13:37.850085+00	{"eTag": "\\"b8c27d8856acee011a1991c4be7d8af2-10\\"", "size": 49880898, "mimetype": "video/quicktime", "cacheControl": "max-age=3600", "lastModified": "2026-04-25T21:13:37.000Z", "contentLength": 49880898, "httpStatusCode": 200}	19c17e0d-7f41-4feb-9b5d-b2789bc5b802	\N	{}
55916281-af1b-476a-bae8-bc6bbc13c52a	product-images	products/prod-ldmax9.mp4	\N	2026-04-16 14:48:53.079032+00	2026-04-16 14:48:53.079032+00	2026-04-16 14:48:53.079032+00	{"eTag": "\\"9512127cbdc585a3314c0fe761f7f004-4\\"", "size": 18376970, "mimetype": "video/mp4", "cacheControl": "max-age=3600", "lastModified": "2026-04-16T14:48:53.000Z", "contentLength": 18376970, "httpStatusCode": 200}	acf8bb20-f184-446c-b73f-1828309257d0	\N	{}
4463d99e-47d1-4bf1-99e8-9b815dd269a1	product-images	products/prod-pww9y.mp4	\N	2026-04-16 14:49:08.200125+00	2026-04-16 14:49:08.200125+00	2026-04-16 14:49:08.200125+00	{"eTag": "\\"65c97fd1f2fdab66a53025328724d163-4\\"", "size": 17071560, "mimetype": "video/mp4", "cacheControl": "max-age=3600", "lastModified": "2026-04-16T14:49:08.000Z", "contentLength": 17071560, "httpStatusCode": 200}	9f6d6687-21c1-42f0-ad0b-7c88aef6c9f4	\N	{}
2e853983-dad3-4126-9622-d6648ecdb88f	product-images	products/prod-tplaou.mp4	\N	2026-04-16 14:49:41.197684+00	2026-04-16 14:49:41.197684+00	2026-04-16 14:49:41.197684+00	{"eTag": "\\"921032dd6e869281b438f7cc487b195d\\"", "size": 2098293, "mimetype": "video/mp4", "cacheControl": "max-age=3600", "lastModified": "2026-04-16T14:49:42.000Z", "contentLength": 2098293, "httpStatusCode": 200}	a6b481d3-6df5-48d6-a43f-8c7208e9ab87	\N	{}
13127e99-8c24-4d19-bc1c-fbc705cd66cb	product-images	products/prod-8n5mt.mp4	\N	2026-04-16 14:49:59.310608+00	2026-04-16 14:49:59.310608+00	2026-04-16 14:49:59.310608+00	{"eTag": "\\"e6dcdb112e608b8719f05065d4ebd1e0\\"", "size": 1990988, "mimetype": "video/mp4", "cacheControl": "max-age=3600", "lastModified": "2026-04-16T14:50:00.000Z", "contentLength": 1990988, "httpStatusCode": 200}	70ffa046-daf7-4b23-8fad-24b9d5610e9e	\N	{}
7b872644-1b69-4258-8827-f202e1669efa	product-images	products/prod-euyaj1i.mov	\N	2026-04-16 14:52:19.452148+00	2026-04-16 14:52:19.452148+00	2026-04-16 14:52:19.452148+00	{"eTag": "\\"b09aaa0d5a4a7361d16ef031284e7886-9\\"", "size": 44595673, "mimetype": "video/quicktime", "cacheControl": "max-age=3600", "lastModified": "2026-04-16T14:52:19.000Z", "contentLength": 44595673, "httpStatusCode": 200}	47e6d5d0-23ff-4328-a11a-46d72abda682	\N	{}
a33cadfe-9646-45d8-a3c9-8f496c0387b6	product-images	products/prod-7dv28c.jpeg	\N	2026-04-25 21:05:55.951679+00	2026-04-25 21:05:55.951679+00	2026-04-25 21:05:55.951679+00	{"eTag": "\\"08140e491a495060bfa447bbc2c789cb\\"", "size": 2511277, "mimetype": "image/jpeg", "cacheControl": "max-age=3600", "lastModified": "2026-04-25T21:05:56.000Z", "contentLength": 2511277, "httpStatusCode": 200}	e8c61912-98de-40cb-98c0-04bed48a6965	\N	{}
f80b2f4d-fc16-43d9-b2d5-20ac4dda2668	product-images	products/prod-pide2.mov	\N	2026-04-16 14:55:21.553232+00	2026-04-16 14:55:21.553232+00	2026-04-16 14:55:21.553232+00	{"eTag": "\\"e87c2a361bcfc92d494079bb864ff430-7\\"", "size": 35972350, "mimetype": "video/quicktime", "cacheControl": "max-age=3600", "lastModified": "2026-04-16T14:55:21.000Z", "contentLength": 35972350, "httpStatusCode": 200}	d3f8648e-6bd3-4d2d-b489-572f4fdd182e	\N	{}
89dc8887-5538-4f28-ad6a-7011e18b465e	product-images	products/prod-kyi8a6.png	\N	2026-04-27 18:36:08.516477+00	2026-04-27 18:36:08.516477+00	2026-04-27 18:36:08.516477+00	{"eTag": "\\"841748f0c7925ba657a7bc856a8a83f9-2\\"", "size": 8521594, "mimetype": "image/png", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T18:36:08.000Z", "contentLength": 8521594, "httpStatusCode": 200}	222dd8a3-bff6-4166-a921-746b7b0adcc6	\N	{}
40c573cd-a165-4d69-ac21-d47c8ea1421c	product-images	products/prod-fgvbd.mov	\N	2026-04-16 14:56:07.691695+00	2026-04-16 14:56:07.691695+00	2026-04-16 14:56:07.691695+00	{"eTag": "\\"433c464d5cdaec65c20f526a9e8e6e3f-8\\"", "size": 37398031, "mimetype": "video/quicktime", "cacheControl": "max-age=3600", "lastModified": "2026-04-16T14:56:08.000Z", "contentLength": 37398031, "httpStatusCode": 200}	a49243a6-b573-4e56-95f5-6f747943b7bd	\N	{}
72271fae-8a2c-49a2-9868-3c75cb038cb3	product-images	products/prod-u9h36g.mov	\N	2026-04-25 21:08:28.603239+00	2026-04-25 21:08:28.603239+00	2026-04-25 21:08:28.603239+00	{"eTag": "\\"15248b4d4d70a20cbbd496b90ddf0049-10\\"", "size": 51479826, "mimetype": "video/quicktime", "cacheControl": "max-age=3600", "lastModified": "2026-04-25T21:08:28.000Z", "contentLength": 51479826, "httpStatusCode": 200}	731a2f5a-12cb-402c-898f-426a45a8fb27	\N	{}
666310af-7086-4940-8cb2-2ede39707371	product-images	banners/banner-pmtlcq.png	\N	2026-04-26 03:27:42.546674+00	2026-04-26 03:27:42.546674+00	2026-04-26 03:27:42.546674+00	{"eTag": "\\"07737b56756eb0f1debd150e97abdafa\\"", "size": 2051214, "mimetype": "image/png", "cacheControl": "max-age=3600", "lastModified": "2026-04-26T03:27:43.000Z", "contentLength": 2051214, "httpStatusCode": 200}	8a21964a-0ac3-4586-8172-e43a7de61382	\N	{}
50f32e64-ab18-4956-9238-c8b0a31fcfaf	product-images	products/prod-yqljq.mov	\N	2026-04-25 21:09:51.093963+00	2026-04-25 21:09:51.093963+00	2026-04-25 21:09:51.093963+00	{"eTag": "\\"7ca03f2d171297cd1e048118bf951f36-10\\"", "size": 48734935, "mimetype": "video/quicktime", "cacheControl": "max-age=3600", "lastModified": "2026-04-25T21:09:50.000Z", "contentLength": 48734935, "httpStatusCode": 200}	a8ba7b1b-b6c3-4819-98b3-cf63cfd72e17	\N	{}
78c2398f-010e-4e48-a62f-d38db7e0f765	product-images	products/prod-9at52r.mov	\N	2026-04-25 21:10:55.270868+00	2026-04-25 21:10:55.270868+00	2026-04-25 21:10:55.270868+00	{"eTag": "\\"745585f36ffcbc14ccdaf627251a5b8f-10\\"", "size": 49705991, "mimetype": "video/quicktime", "cacheControl": "max-age=3600", "lastModified": "2026-04-25T21:10:55.000Z", "contentLength": 49705991, "httpStatusCode": 200}	b8a18e75-d046-41c4-a36d-0ec5e7857a2b	\N	{}
18a64361-b1f5-4110-9e74-1461d5668dbb	product-images	products/prod-maninr.mov	\N	2026-04-25 21:11:38.041125+00	2026-04-25 21:11:38.041125+00	2026-04-25 21:11:38.041125+00	{"eTag": "\\"2a3fdfe3d15dee46a5c3a621985d1e58-10\\"", "size": 47519126, "mimetype": "video/quicktime", "cacheControl": "max-age=3600", "lastModified": "2026-04-25T21:11:37.000Z", "contentLength": 47519126, "httpStatusCode": 200}	bb13dfdd-b9fc-4b32-bf47-d66a8ebf9e5a	\N	{}
8cb5d07a-2fa9-4f14-8022-eb1d00858931	product-images	products/prod-rx4uy.mov	\N	2026-04-25 21:23:40.125635+00	2026-04-25 21:23:40.125635+00	2026-04-25 21:23:40.125635+00	{"eTag": "\\"5f95f1ff836b74ecf5fcaefb8888276e-10\\"", "size": 47632532, "mimetype": "video/quicktime", "cacheControl": "max-age=3600", "lastModified": "2026-04-25T21:23:40.000Z", "contentLength": 47632532, "httpStatusCode": 200}	b68f0dfa-ec66-437e-a00d-fce15717ab93	\N	{}
20603f4e-377b-4913-9f0c-7c8fd98b0aac	product-images	products/prod-o9lvb.png	\N	2026-04-27 17:08:23.384236+00	2026-04-27 17:08:23.384236+00	2026-04-27 17:08:23.384236+00	{"eTag": "\\"68529bbabc457e1a51b2c3e936f4a274\\"", "size": 2260661, "mimetype": "image/png", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T17:08:24.000Z", "contentLength": 2260661, "httpStatusCode": 200}	a6bfc3b6-19d3-4535-9be9-f7433ed23d71	\N	{}
fe23906d-1697-4910-93f4-68f9a9769899	product-images	products/prod-ffa1ob.jpeg	\N	2026-04-25 21:26:33.443563+00	2026-04-25 21:26:33.443563+00	2026-04-25 21:26:33.443563+00	{"eTag": "\\"419289d1a219771679357508719655b3\\"", "size": 122196, "mimetype": "image/jpeg", "cacheControl": "max-age=3600", "lastModified": "2026-04-25T21:26:34.000Z", "contentLength": 122196, "httpStatusCode": 200}	1c896926-da4f-49e7-ae96-ba89d38f8515	\N	{}
0826660e-ecf3-4631-9573-c0be01a4f890	product-images	products/prod-fhxd9j.mov	\N	2026-04-25 21:27:57.100556+00	2026-04-25 21:27:57.100556+00	2026-04-25 21:27:57.100556+00	{"eTag": "\\"5009af7523df1284a3aebca799fa3a18-10\\"", "size": 47773409, "mimetype": "video/quicktime", "cacheControl": "max-age=3600", "lastModified": "2026-04-25T21:27:57.000Z", "contentLength": 47773409, "httpStatusCode": 200}	5dfbc2b0-f9f7-4b88-8be6-ca353d0fe6e1	\N	{}
74f49e1e-8c7b-4c0c-9fe6-0ac47a448074	product-images	products/prod-gryoik.jpeg	\N	2026-04-25 21:33:07.117505+00	2026-04-25 21:33:07.117505+00	2026-04-25 21:33:07.117505+00	{"eTag": "\\"9bc51bc8bf47d0338a5792be1d0f9ea3\\"", "size": 96549, "mimetype": "image/jpeg", "cacheControl": "max-age=3600", "lastModified": "2026-04-25T21:33:08.000Z", "contentLength": 96549, "httpStatusCode": 200}	f0f4edf7-eda3-4f0b-b53f-c5d8692c1358	\N	{}
6448b59e-7ea7-4c23-981e-8f68e39f051c	product-images	products/prod-6eieg.mov	\N	2026-04-25 21:34:31.417471+00	2026-04-25 21:34:31.417471+00	2026-04-25 21:34:31.417471+00	{"eTag": "\\"d7fb472cdf8abb82922d0400bfd78e03-9\\"", "size": 44741136, "mimetype": "video/quicktime", "cacheControl": "max-age=3600", "lastModified": "2026-04-25T21:34:31.000Z", "contentLength": 44741136, "httpStatusCode": 200}	0da8ba42-9d83-439b-b6db-efbc7e0eb32b	\N	{}
5403dffc-69cf-456c-bb24-4ef891421570	product-images	products/prod-92phr.jpeg	\N	2026-04-25 21:39:20.393745+00	2026-04-25 21:39:20.393745+00	2026-04-25 21:39:20.393745+00	{"eTag": "\\"0a357b88445d18453624c1f0da245a07\\"", "size": 257893, "mimetype": "image/jpeg", "cacheControl": "max-age=3600", "lastModified": "2026-04-25T21:39:21.000Z", "contentLength": 257893, "httpStatusCode": 200}	cd592a21-2177-4539-9a3f-b27859dd4aba	\N	{}
f2c4a169-a28a-4e84-8120-f580fa1545aa	product-images	products/prod-8wj1a.mov	\N	2026-04-27 18:36:38.4021+00	2026-04-27 18:36:38.4021+00	2026-04-27 18:36:38.4021+00	{"eTag": "\\"f0cf324871b6d72046639817b327dcd1-10\\"", "size": 48596939, "mimetype": "video/quicktime", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T18:36:38.000Z", "contentLength": 48596939, "httpStatusCode": 200}	d089bf38-d9d8-4129-b0fb-d65f2644cd47	\N	{}
087705cc-ed63-4e79-83c9-44a9f094bdb3	product-images	products/prod-p3eymwb.mov	\N	2026-04-16 14:55:40.975935+00	2026-04-16 14:55:40.975935+00	2026-04-16 14:55:40.975935+00	{"eTag": "\\"37dc5f25b65ca6bcb56a7cf25c5a7e0d-6\\"", "size": 27163959, "mimetype": "video/quicktime", "cacheControl": "max-age=3600", "lastModified": "2026-04-16T14:55:41.000Z", "contentLength": 27163959, "httpStatusCode": 200}	bf7730d0-48a5-4c11-b6c3-505755a31d47	\N	{}
64c3a4fc-a74d-4ba8-8aec-1aa13feca470	product-images	products/prod-yq8gpf.jpeg	\N	2026-04-25 21:16:26.287965+00	2026-04-25 21:16:26.287965+00	2026-04-25 21:16:26.287965+00	{"eTag": "\\"55a50aa9d6a7440f001c842cb8bd01c5\\"", "size": 99097, "mimetype": "image/jpeg", "cacheControl": "max-age=3600", "lastModified": "2026-04-25T21:16:27.000Z", "contentLength": 99097, "httpStatusCode": 200}	f032fcd8-1c1e-4d74-8892-4b413b15c6f9	\N	{}
2e0ae007-ed0d-4b63-8f97-662f885889f7	product-images	products/prod-nsiw8.jpeg	\N	2026-04-25 20:39:09.039257+00	2026-04-25 20:39:09.039257+00	2026-04-25 20:39:09.039257+00	{"eTag": "\\"7f7ccdb67386dc2df8af54d2fa06bbf3\\"", "size": 140808, "mimetype": "image/jpeg", "cacheControl": "max-age=3600", "lastModified": "2026-04-25T20:39:09.000Z", "contentLength": 140808, "httpStatusCode": 200}	94bc6802-9bfb-40d1-a830-92b9e83286fd	\N	{}
e9c070ac-216e-4a85-af4f-db20b93ab5d4	product-images	backgrounds/bg-cwd25.jpeg	\N	2026-04-26 03:27:49.601249+00	2026-04-26 03:27:49.601249+00	2026-04-26 03:27:49.601249+00	{"eTag": "\\"8c33e907138cc4bee35cf72f77854739\\"", "size": 409930, "mimetype": "image/jpeg", "cacheControl": "max-age=3600", "lastModified": "2026-04-26T03:27:50.000Z", "contentLength": 409930, "httpStatusCode": 200}	00cf55f8-ab56-4999-b470-1dac0ad5625b	\N	{}
0ad766c0-250d-4d04-a731-721f204084fe	product-images	products/prod-rdiv4q.jpeg	\N	2026-04-25 20:39:50.19442+00	2026-04-25 20:39:50.19442+00	2026-04-25 20:39:50.19442+00	{"eTag": "\\"53473fd8aef75f95908cf3942a575abb\\"", "size": 99865, "mimetype": "image/jpeg", "cacheControl": "max-age=3600", "lastModified": "2026-04-25T20:39:51.000Z", "contentLength": 99865, "httpStatusCode": 200}	f29cdecf-cfcd-41df-a8ba-a1f3d6056c83	\N	{}
7620212a-f21a-44b0-998e-49355135975f	product-images	products/prod-yapcvk.mov	\N	2026-04-25 21:17:26.533374+00	2026-04-25 21:17:26.533374+00	2026-04-25 21:17:26.533374+00	{"eTag": "\\"49b1721170924c38a736579892e856ea-10\\"", "size": 48937748, "mimetype": "video/quicktime", "cacheControl": "max-age=3600", "lastModified": "2026-04-25T21:17:26.000Z", "contentLength": 48937748, "httpStatusCode": 200}	8e54bf93-9d89-40a8-8b7b-cfe000b7c088	\N	{}
402dcd9e-b26f-4823-8ff8-c70dade56019	product-images	products/prod-itddtc.jpeg	\N	2026-04-25 20:40:07.965754+00	2026-04-25 20:40:07.965754+00	2026-04-25 20:40:07.965754+00	{"eTag": "\\"73d8477db1a4962b8cd287fbf487c471\\"", "size": 138449, "mimetype": "image/jpeg", "cacheControl": "max-age=3600", "lastModified": "2026-04-25T20:40:08.000Z", "contentLength": 138449, "httpStatusCode": 200}	cea6882b-da73-44fa-baa5-6728e92b6c05	\N	{}
70291453-5531-4cf1-bd98-028e5d8ab534	product-images	products/prod-oakyx5.jpeg	\N	2026-04-25 20:40:23.045506+00	2026-04-25 20:40:23.045506+00	2026-04-25 20:40:23.045506+00	{"eTag": "\\"e24077b2f5c7a97b97b917539a1b2ca4\\"", "size": 109661, "mimetype": "image/jpeg", "cacheControl": "max-age=3600", "lastModified": "2026-04-25T20:40:24.000Z", "contentLength": 109661, "httpStatusCode": 200}	40428a18-d98e-4c8c-9163-9b70fc5ba31c	\N	{}
cd7e2ce5-23e6-47ff-a557-798f042981a6	product-images	products/prod-0x5kuv.jpeg	\N	2026-04-25 21:22:05.887833+00	2026-04-25 21:22:05.887833+00	2026-04-25 21:22:05.887833+00	{"eTag": "\\"584466a320a23dfe66162a94802517fe\\"", "size": 96570, "mimetype": "image/jpeg", "cacheControl": "max-age=3600", "lastModified": "2026-04-25T21:22:06.000Z", "contentLength": 96570, "httpStatusCode": 200}	83d6b0f9-943f-4f0f-b64a-b6a4f261f098	\N	{}
3bce162c-1581-4a93-9aed-a6113bdd0095	product-images	products/prod-tbx5gp.jpeg	\N	2026-04-25 20:40:33.496847+00	2026-04-25 20:40:33.496847+00	2026-04-25 20:40:33.496847+00	{"eTag": "\\"cddc5c9962e9b7923213639ba80c51a1\\"", "size": 77905, "mimetype": "image/jpeg", "cacheControl": "max-age=3600", "lastModified": "2026-04-25T20:40:34.000Z", "contentLength": 77905, "httpStatusCode": 200}	f849f9f7-cf69-4958-9c10-23297a865a0a	\N	{}
a24a285d-baf4-41bd-b8e0-5b3218e6214f	product-images	products/prod-vcbp9e.jpeg	\N	2026-04-25 20:40:45.737315+00	2026-04-25 20:40:45.737315+00	2026-04-25 20:40:45.737315+00	{"eTag": "\\"22f6ea877655e91dae4a8248e25e0fd9\\"", "size": 73707, "mimetype": "image/jpeg", "cacheControl": "max-age=3600", "lastModified": "2026-04-25T20:40:46.000Z", "contentLength": 73707, "httpStatusCode": 200}	991b0203-1af8-4b5d-9be0-d74a184cd8d0	\N	{}
ea551fed-a373-45a6-af17-31570ecc28a9	product-images	products/prod-04lbwd.mov	\N	2026-04-25 21:24:40.256444+00	2026-04-25 21:24:40.256444+00	2026-04-25 21:24:40.256444+00	{"eTag": "\\"29ba082e303c42326a9ae32812e745c3-10\\"", "size": 48461954, "mimetype": "video/quicktime", "cacheControl": "max-age=3600", "lastModified": "2026-04-25T21:24:40.000Z", "contentLength": 48461954, "httpStatusCode": 200}	11edd99d-50e4-408c-a50c-107dce58a43b	\N	{}
b878b4c0-2436-42bc-8ba1-774f6ab737ca	product-images	products/prod-lxv7hzl.jpeg	\N	2026-04-25 20:40:56.59495+00	2026-04-25 20:40:56.59495+00	2026-04-25 20:40:56.59495+00	{"eTag": "\\"1b30c5fbba100e52f12e249bd8d0e5f4\\"", "size": 101662, "mimetype": "image/jpeg", "cacheControl": "max-age=3600", "lastModified": "2026-04-25T20:40:57.000Z", "contentLength": 101662, "httpStatusCode": 200}	53194fb4-fa47-4cb9-9688-ff6486fc9a13	\N	{}
33c3ad48-07c5-454a-9305-148068496b7c	product-images	products/prod-wyksr.jpeg	\N	2026-04-25 20:41:08.343075+00	2026-04-25 20:41:08.343075+00	2026-04-25 20:41:08.343075+00	{"eTag": "\\"55c17577a7086ebfee0fee03a77452f9\\"", "size": 112572, "mimetype": "image/jpeg", "cacheControl": "max-age=3600", "lastModified": "2026-04-25T20:41:09.000Z", "contentLength": 112572, "httpStatusCode": 200}	3cd20b76-2ac2-42d7-ae39-b47b98c5b529	\N	{}
93ce909b-4f80-49ac-ae7a-27d0d3f3ccac	product-images	products/prod-s83aq.jpeg	\N	2026-04-25 20:41:20.709741+00	2026-04-25 20:41:20.709741+00	2026-04-25 20:41:20.709741+00	{"eTag": "\\"834ba8d668300596644bda75a7289e52\\"", "size": 154651, "mimetype": "image/jpeg", "cacheControl": "max-age=3600", "lastModified": "2026-04-25T20:41:21.000Z", "contentLength": 154651, "httpStatusCode": 200}	b8948c9f-7642-4895-a1d3-f948de520987	\N	{}
6476b46c-abd4-49a0-a504-59147368d925	product-images	products/prod-od3vwk.jpeg	\N	2026-04-25 20:41:34.117359+00	2026-04-25 20:41:34.117359+00	2026-04-25 20:41:34.117359+00	{"eTag": "\\"0a5833e09fd0be2de6a4f93e90fe46b3\\"", "size": 90950, "mimetype": "image/jpeg", "cacheControl": "max-age=3600", "lastModified": "2026-04-25T20:41:35.000Z", "contentLength": 90950, "httpStatusCode": 200}	29b5a0bc-c34b-4bb9-a680-13ca224f51aa	\N	{}
ce7d88bd-f90f-4656-b4bc-d582dfcae22a	product-images	products/prod-4j97bl.jpeg	\N	2026-04-25 20:41:47.428939+00	2026-04-25 20:41:47.428939+00	2026-04-25 20:41:47.428939+00	{"eTag": "\\"bd5fa8c1a96cb38082f2383bd180fdb9\\"", "size": 78403, "mimetype": "image/jpeg", "cacheControl": "max-age=3600", "lastModified": "2026-04-25T20:41:48.000Z", "contentLength": 78403, "httpStatusCode": 200}	e59cbd08-83d3-45ac-be12-83ca127edccf	\N	{}
0b35a102-525b-45ed-929b-ce491060c5e0	product-images	products/prod-qfw38h.mov	\N	2026-04-25 21:18:32.000937+00	2026-04-25 21:18:32.000937+00	2026-04-25 21:18:32.000937+00	{"eTag": "\\"b9e0f4e532e131ebd2dab523b247086d-10\\"", "size": 49906417, "mimetype": "video/quicktime", "cacheControl": "max-age=3600", "lastModified": "2026-04-25T21:18:32.000Z", "contentLength": 49906417, "httpStatusCode": 200}	80259781-3d84-44a3-b4f4-be154a2e0d29	\N	{}
16a09be4-220d-416d-a6bb-810585f021a0	product-images	logos/logo-p0yo6fh.png	\N	2026-04-26 03:38:38.032946+00	2026-04-26 03:38:38.032946+00	2026-04-26 03:38:38.032946+00	{"eTag": "\\"977eb6caa842d4e22cb88d159054337d\\"", "size": 2640785, "mimetype": "image/png", "cacheControl": "max-age=3600", "lastModified": "2026-04-26T03:38:38.000Z", "contentLength": 2640785, "httpStatusCode": 200}	1f11563f-0125-4d67-8504-ddb3cc02bbeb	\N	{}
88e9b0ea-5228-49bf-b643-8d62f62b79db	product-images	products/prod-7n0tzk.mov	\N	2026-04-25 21:20:21.411764+00	2026-04-25 21:20:21.411764+00	2026-04-25 21:20:21.411764+00	{"eTag": "\\"8a5bf920d8f78a3ea6a2fa17c79b0d08-10\\"", "size": 50184368, "mimetype": "video/quicktime", "cacheControl": "max-age=3600", "lastModified": "2026-04-25T21:20:21.000Z", "contentLength": 50184368, "httpStatusCode": 200}	aeb15229-c010-42b1-ac15-673b7a5def52	\N	{}
a822875f-4eaf-4ea4-b050-88c7b572457c	product-images	products/prod-esthy.png	\N	2026-04-27 18:38:18.011222+00	2026-04-27 18:38:18.011222+00	2026-04-27 18:38:18.011222+00	{"eTag": "\\"3bc60a98a0241495e3b4c0ecfa7f1d23-2\\"", "size": 8569029, "mimetype": "image/png", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T18:38:18.000Z", "contentLength": 8569029, "httpStatusCode": 200}	ad78cafc-9dac-40e5-b202-2db76dbe1197	\N	{}
1485a36e-4444-4fbb-8c34-e51a75f5dc01	product-images	products/prod-kf91j7.mov	\N	2026-04-25 21:28:26.832155+00	2026-04-25 21:28:26.832155+00	2026-04-25 21:28:26.832155+00	{"eTag": "\\"812403e1e40e9c175f8a89337404c315-9\\"", "size": 46228035, "mimetype": "video/quicktime", "cacheControl": "max-age=3600", "lastModified": "2026-04-25T21:28:27.000Z", "contentLength": 46228035, "httpStatusCode": 200}	3a02c723-a773-4f6b-a1cb-22ca349e2515	\N	{}
91aa0330-ca2d-4c62-a1d1-1523ae941d5f	product-images	logos/logo-s1ewgk.png	\N	2026-04-26 03:38:50.153918+00	2026-04-26 03:38:50.153918+00	2026-04-26 03:38:50.153918+00	{"eTag": "\\"977eb6caa842d4e22cb88d159054337d\\"", "size": 2640785, "mimetype": "image/png", "cacheControl": "max-age=3600", "lastModified": "2026-04-26T03:38:51.000Z", "contentLength": 2640785, "httpStatusCode": 200}	89715774-0d9f-40e5-84cb-0c1c4620a000	\N	{}
85df934d-7a84-416a-bae4-de8bdd0492c7	product-images	products/prod-zv7cei.mov	\N	2026-04-25 21:28:55.210417+00	2026-04-25 21:28:55.210417+00	2026-04-25 21:28:55.210417+00	{"eTag": "\\"85e0f8cec60b5f311c221ac30ef6ee4b-10\\"", "size": 49551172, "mimetype": "video/quicktime", "cacheControl": "max-age=3600", "lastModified": "2026-04-25T21:28:55.000Z", "contentLength": 49551172, "httpStatusCode": 200}	994696c4-92cc-46c6-8e38-8d2a64149656	\N	{}
a2e76514-7ae4-4299-add0-cb8244634c8a	product-images	products/prod-vjvazo.mov	\N	2026-04-25 21:39:57.380489+00	2026-04-25 21:39:57.380489+00	2026-04-25 21:39:57.380489+00	{"eTag": "\\"84ccc6e2214d17524ba6c56d5d1bb6c5-10\\"", "size": 48939261, "mimetype": "video/quicktime", "cacheControl": "max-age=3600", "lastModified": "2026-04-25T21:39:57.000Z", "contentLength": 48939261, "httpStatusCode": 200}	ab57060a-f4cf-43bb-83fc-b03b2b596a69	\N	{}
e2719b65-ed24-42ee-b1fd-df2c92c4c6d6	product-images	products/prod-rfsvh8.mp4	\N	2026-04-27 17:08:41.181753+00	2026-04-27 17:08:41.181753+00	2026-04-27 17:08:41.181753+00	{"eTag": "\\"191e41f3fed5c7d0b3114fec4d840680-6\\"", "size": 27520066, "mimetype": "video/mp4", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T17:08:41.000Z", "contentLength": 27520066, "httpStatusCode": 200}	5e9ec65c-f739-4610-838a-a5e40c6b467b	\N	{}
8dc90d5d-6ffc-4b8f-9ff4-4f7aa10dd1a6	product-images	products/prod-uc3o9v.jpeg	\N	2026-04-25 21:41:15.5205+00	2026-04-25 21:41:15.5205+00	2026-04-25 21:41:15.5205+00	{"eTag": "\\"0611d2c229a5f2c7a832459ed5b66621\\"", "size": 287062, "mimetype": "image/jpeg", "cacheControl": "max-age=3600", "lastModified": "2026-04-25T21:41:16.000Z", "contentLength": 287062, "httpStatusCode": 200}	9325b09b-95ad-4042-b4ac-c9b5e6cfce3f	\N	{}
6bd46be5-719f-4a0f-8adc-d9f1be5ef080	product-images	products/prod-7xs5s7.png	\N	2026-04-27 17:32:03.238873+00	2026-04-27 17:32:03.238873+00	2026-04-27 17:32:03.238873+00	{"eTag": "\\"e0dde9358614a95a7e1df3579a7fbeb9\\"", "size": 4961472, "mimetype": "image/png", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T17:32:04.000Z", "contentLength": 4961472, "httpStatusCode": 200}	e2e27d6f-dcb3-47b5-b4b6-e84e9e125694	\N	{}
abb94cb1-e6b8-40da-9eab-172eff539ff1	product-images	products/prod-cteabb.jpeg	\N	2026-04-25 21:42:19.317025+00	2026-04-25 21:42:19.317025+00	2026-04-25 21:42:19.317025+00	{"eTag": "\\"8aa5bb5a6e084c3d845eccb387eca78d\\"", "size": 223577, "mimetype": "image/jpeg", "cacheControl": "max-age=3600", "lastModified": "2026-04-25T21:42:20.000Z", "contentLength": 223577, "httpStatusCode": 200}	2742067d-81dc-4cd7-9697-aadbcf1f686b	\N	{}
d28bde76-65e7-44a1-9f56-80aa4a794028	product-images	products/prod-i772nl.mov	\N	2026-04-25 21:44:30.080664+00	2026-04-25 21:44:30.080664+00	2026-04-25 21:44:30.080664+00	{"eTag": "\\"96fb2ffd0ad01f77a7d0846efc3ab5c9-9\\"", "size": 45539438, "mimetype": "video/quicktime", "cacheControl": "max-age=3600", "lastModified": "2026-04-25T21:44:30.000Z", "contentLength": 45539438, "httpStatusCode": 200}	21d3a5c6-ef70-40ea-bdd5-bf9e5c9adb51	\N	{}
a54f2ba1-1420-494c-b2ad-ce46d482435a	product-images	products/prod-rv9sup.mov	\N	2026-04-25 21:46:28.532717+00	2026-04-25 21:46:28.532717+00	2026-04-25 21:46:28.532717+00	{"eTag": "\\"ed1086e1d87e2fa864a2ef3b320d26c1-9\\"", "size": 45053988, "mimetype": "video/quicktime", "cacheControl": "max-age=3600", "lastModified": "2026-04-25T21:46:28.000Z", "contentLength": 45053988, "httpStatusCode": 200}	f2143594-f834-491d-af39-4a4fbf98aa9c	\N	{}
0347720c-d658-4144-b574-4cc39da8d880	product-images	products/prod-2uaqn.jpeg	\N	2026-04-25 21:51:20.373212+00	2026-04-25 21:51:20.373212+00	2026-04-25 21:51:20.373212+00	{"eTag": "\\"bba1c9c4cf9db75d230678f55eafa9c3\\"", "size": 206636, "mimetype": "image/jpeg", "cacheControl": "max-age=3600", "lastModified": "2026-04-25T21:51:21.000Z", "contentLength": 206636, "httpStatusCode": 200}	c68c13ad-45be-47a2-a479-ee89cf6a7c87	\N	{}
f03986f5-fae8-4419-94d3-02b568ec18ea	product-images	products/prod-6thvri.jpeg	\N	2026-04-25 21:52:30.709792+00	2026-04-25 21:52:30.709792+00	2026-04-25 21:52:30.709792+00	{"eTag": "\\"231612e6729a638ffa414086c2221291\\"", "size": 236125, "mimetype": "image/jpeg", "cacheControl": "max-age=3600", "lastModified": "2026-04-25T21:52:31.000Z", "contentLength": 236125, "httpStatusCode": 200}	266887ab-0bc3-4db9-85c0-e003042c6f87	\N	{}
96552217-b554-4949-9a15-c2e8d464f0f0	product-images	products/prod-zl96lm.mov	\N	2026-04-25 21:54:00.84251+00	2026-04-25 21:54:00.84251+00	2026-04-25 21:54:00.84251+00	{"eTag": "\\"d0ac4c18c3b59665f8b2615805e8ea6f-10\\"", "size": 50123213, "mimetype": "video/quicktime", "cacheControl": "max-age=3600", "lastModified": "2026-04-25T21:54:01.000Z", "contentLength": 50123213, "httpStatusCode": 200}	dfc19774-2c62-4986-992a-2eb927ed88ea	\N	{}
c10eaa1c-f18a-45e5-9c5d-389f94e5a105	product-images	logos/logo-k8rs4.jpeg	\N	2026-04-26 04:16:41.149315+00	2026-04-26 04:16:41.149315+00	2026-04-26 04:16:41.149315+00	{"eTag": "\\"bf8a09c1fc3536b93986e20f9f6da4dc\\"", "size": 232593, "mimetype": "image/jpeg", "cacheControl": "max-age=3600", "lastModified": "2026-04-26T04:16:42.000Z", "contentLength": 232593, "httpStatusCode": 200}	243edba9-408e-4fb0-b93e-85654eb8dedc	\N	{}
027852b8-c2bc-4b66-b480-454e7e78bd99	product-images	products/prod-5w2o3h.jpeg	\N	2026-04-25 21:58:13.330274+00	2026-04-25 21:58:13.330274+00	2026-04-25 21:58:13.330274+00	{"eTag": "\\"9378d9f605c11b6fab0621d730f9483b\\"", "size": 249278, "mimetype": "image/jpeg", "cacheControl": "max-age=3600", "lastModified": "2026-04-25T21:58:14.000Z", "contentLength": 249278, "httpStatusCode": 200}	fb5844f8-05fe-4057-acea-a04de424edfa	\N	{}
7db32473-0014-468d-a7f5-c17f232c5c09	product-images	products/prod-s1dtzj.mov	\N	2026-04-27 18:38:47.254814+00	2026-04-27 18:38:47.254814+00	2026-04-27 18:38:47.254814+00	{"eTag": "\\"d8087aebb7f879296690abfe1d5699f4-10\\"", "size": 49880898, "mimetype": "video/quicktime", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T18:38:47.000Z", "contentLength": 49880898, "httpStatusCode": 200}	50155626-cddf-4256-9cda-5c500047b8dc	\N	{}
d48e8866-f110-42dd-9335-36175e4efd3e	product-images	products/prod-47do6c.jpeg	\N	2026-04-25 21:59:12.303483+00	2026-04-25 21:59:12.303483+00	2026-04-25 21:59:12.303483+00	{"eTag": "\\"d78f45a3c9fb1cdd7c6b61329eab4031\\"", "size": 235264, "mimetype": "image/jpeg", "cacheControl": "max-age=3600", "lastModified": "2026-04-25T21:59:13.000Z", "contentLength": 235264, "httpStatusCode": 200}	f5487ae5-17d9-462d-8674-3261f3f28580	\N	{}
9b51abbb-220e-4ecf-94cf-00a3b5d5a083	product-images	products/prod-4cxlan.png	\N	2026-04-27 17:10:35.750913+00	2026-04-27 17:10:35.750913+00	2026-04-27 17:10:35.750913+00	{"eTag": "\\"437fa332d703267befb75a2e3a4455b8\\"", "size": 2180563, "mimetype": "image/png", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T17:10:36.000Z", "contentLength": 2180563, "httpStatusCode": 200}	80eaa437-c432-46ca-a1c7-a02db3947f52	\N	{}
16d588b1-1323-4979-a69c-b4a553a48fa0	product-images	products/prod-e8njnp.jpeg	\N	2026-04-25 22:01:01.90881+00	2026-04-25 22:01:01.90881+00	2026-04-25 22:01:01.90881+00	{"eTag": "\\"89e6bf1697782f4d07c78235aaa8d54d\\"", "size": 232892, "mimetype": "image/jpeg", "cacheControl": "max-age=3600", "lastModified": "2026-04-25T22:01:02.000Z", "contentLength": 232892, "httpStatusCode": 200}	511a616a-b473-44c2-98de-e3223cd980e3	\N	{}
67e3e0fb-66da-49fc-9197-8c377e548525	product-images	products/prod-gxca6o.jpeg	\N	2026-04-25 22:03:48.944027+00	2026-04-25 22:03:48.944027+00	2026-04-25 22:03:48.944027+00	{"eTag": "\\"a030237973f8bd79aea127ce4f9fa648\\"", "size": 246662, "mimetype": "image/jpeg", "cacheControl": "max-age=3600", "lastModified": "2026-04-25T22:03:49.000Z", "contentLength": 246662, "httpStatusCode": 200}	c5b943ea-2a9a-443e-b854-4ab3237e70a2	\N	{}
ee0f5e29-f90c-4f4d-beda-9843517805dd	product-images	products/prod-rv69t9.mp4	\N	2026-04-27 17:10:54.197947+00	2026-04-27 17:10:54.197947+00	2026-04-27 17:10:54.197947+00	{"eTag": "\\"9d5b1f1f96481d6ab6a133e03d738c7d-5\\"", "size": 23202490, "mimetype": "video/mp4", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T17:10:54.000Z", "contentLength": 23202490, "httpStatusCode": 200}	65c8ba37-4e8b-4e32-bbef-38eb68902932	\N	{}
443f02ce-e066-4872-bc3c-df0924923fed	product-images	products/prod-mwzhv.mov	\N	2026-04-25 22:09:50.875964+00	2026-04-25 22:09:50.875964+00	2026-04-25 22:09:50.875964+00	{"eTag": "\\"cd5ebeb50eea71cc089c342466120580-2\\"", "size": 7847684, "mimetype": "video/quicktime", "cacheControl": "max-age=3600", "lastModified": "2026-04-25T22:09:51.000Z", "contentLength": 7847684, "httpStatusCode": 200}	79dbf245-3690-4706-88df-0227f75ccecb	\N	{}
90036bac-9b9f-4c9a-8c85-afbdfb286fc5	product-images	products/prod-ieia5tb.mov	\N	2026-04-27 18:46:11.898841+00	2026-04-27 18:46:11.898841+00	2026-04-27 18:46:11.898841+00	{"eTag": "\\"8af7f4bac22c8aa3100c1e518d015120-10\\"", "size": 48722484, "mimetype": "video/quicktime", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T18:46:11.000Z", "contentLength": 48722484, "httpStatusCode": 200}	838d9945-807d-4d5b-9921-6ff0b509d5ee	\N	{}
2cab6bdb-7c7f-4bd7-8698-3f5ee4887495	product-images	products/prod-bwy8ss.mp4	\N	2026-04-27 17:32:14.516539+00	2026-04-27 17:32:14.516539+00	2026-04-27 17:32:14.516539+00	{"eTag": "\\"6597dbe69f6c5b46ff4b3c5b873c3e28-4\\"", "size": 17010230, "mimetype": "video/mp4", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T17:32:15.000Z", "contentLength": 17010230, "httpStatusCode": 200}	a541d47c-b6bf-4f80-8cb4-853f526166f5	\N	{}
54ab79d4-3471-430a-8e3e-1b64d11c59a7	product-images	products/prod-mwrfkc.png	\N	2026-04-27 17:53:50.232749+00	2026-04-27 17:53:50.232749+00	2026-04-27 17:53:50.232749+00	{"eTag": "\\"cd26431e77826bb0b1566ee31b122459-2\\"", "size": 10033202, "mimetype": "image/png", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T17:53:50.000Z", "contentLength": 10033202, "httpStatusCode": 200}	eb0b588c-598f-49ce-a009-9c79d08d818b	\N	{}
3135f5d1-edff-46e3-98c6-ebe674444ae6	product-images	products/prod-n3e1gp.mov	\N	2026-04-27 17:54:34.153536+00	2026-04-27 17:54:34.153536+00	2026-04-27 17:54:34.153536+00	{"eTag": "\\"2fc7268d066d0543338be3e09a658ad4-10\\"", "size": 50162137, "mimetype": "video/quicktime", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T17:54:34.000Z", "contentLength": 50162137, "httpStatusCode": 200}	7fd46a42-8f2c-4734-b1db-620bfee300f1	\N	{}
34463d02-1c6e-448f-b397-623cb0d10f31	product-images	products/prod-dx0oad.png	\N	2026-04-27 18:06:20.18643+00	2026-04-27 18:06:20.18643+00	2026-04-27 18:06:20.18643+00	{"eTag": "\\"42c0704cc2b0570378b2906209de1765-2\\"", "size": 9148328, "mimetype": "image/png", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T18:06:20.000Z", "contentLength": 9148328, "httpStatusCode": 200}	84572c0a-f5c5-4a8c-aaaa-0742b7cecd4a	\N	{}
29112e01-0932-4380-a5af-0b3cd4b46825	product-images	products/prod-y30a1q.mov	\N	2026-04-25 21:55:18.915084+00	2026-04-25 21:55:18.915084+00	2026-04-25 21:55:18.915084+00	{"eTag": "\\"84d9607b56fdda0156fab2b181996818-10\\"", "size": 50123213, "mimetype": "video/quicktime", "cacheControl": "max-age=3600", "lastModified": "2026-04-25T21:55:19.000Z", "contentLength": 50123213, "httpStatusCode": 200}	a86acc3b-8305-438b-89b8-e3e76d69f409	\N	{}
4401d5c8-c768-42e1-ac2c-c9b7e59db324	product-images	products/prod-bio4af.png	\N	2026-04-27 18:40:37.889423+00	2026-04-27 18:40:37.889423+00	2026-04-27 18:40:37.889423+00	{"eTag": "\\"65cb1ddd9755400d73447ac075e92006-2\\"", "size": 8972045, "mimetype": "image/png", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T18:40:38.000Z", "contentLength": 8972045, "httpStatusCode": 200}	c649086e-3bdf-41c5-ad65-6d1f6b3768f8	\N	{}
2dfac00e-adca-444f-b92b-76f674253156	product-images	products/prod-kl7z8c.jpeg	\N	2026-04-25 21:56:29.046709+00	2026-04-25 21:56:29.046709+00	2026-04-25 21:56:29.046709+00	{"eTag": "\\"5cf6519501c5a6dc56b5bcacd99e02fc\\"", "size": 221736, "mimetype": "image/jpeg", "cacheControl": "max-age=3600", "lastModified": "2026-04-25T21:56:29.000Z", "contentLength": 221736, "httpStatusCode": 200}	abe8a9d7-c184-4499-bd6f-c5d8ddc029f8	\N	{}
9f498635-5a64-494c-9cb1-14bbf448b511	product-images	products/prod-ucfc.png	\N	2026-04-27 17:13:07.796959+00	2026-04-27 17:13:07.796959+00	2026-04-27 17:13:07.796959+00	{"eTag": "\\"537909d6d83ab3058382b4147f70de5f\\"", "size": 2221653, "mimetype": "image/png", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T17:13:08.000Z", "contentLength": 2221653, "httpStatusCode": 200}	03aef6fc-cb94-4928-ac67-d45ee34698ba	\N	{}
33ffb9ab-eff4-4d56-831e-b3326e4b43c5	product-images	products/prod-okziy.png	\N	2026-04-27 17:33:35.69837+00	2026-04-27 17:33:35.69837+00	2026-04-27 17:33:35.69837+00	{"eTag": "\\"beb9e4f3d1c18177ffac2379b7555335\\"", "size": 4689232, "mimetype": "image/png", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T17:33:36.000Z", "contentLength": 4689232, "httpStatusCode": 200}	a78a5ea5-6adf-4550-995e-53b5a31fd02d	\N	{}
443b402e-5bf1-4c67-a030-05024d9efdbf	product-images	products/prod-2yin8a.mp4	\N	2026-04-27 17:33:48.629047+00	2026-04-27 17:33:48.629047+00	2026-04-27 17:33:48.629047+00	{"eTag": "\\"17e7c5da7f72db806aa38536eae30550-4\\"", "size": 16433591, "mimetype": "video/mp4", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T17:33:49.000Z", "contentLength": 16433591, "httpStatusCode": 200}	27b30d1a-6e3a-44db-acd0-70191d91c4dd	\N	{}
364f89a1-95de-40bd-b104-66b0e0ca1c36	product-images	products/prod-qed0r.png	\N	2026-04-27 17:35:11.164428+00	2026-04-27 17:35:11.164428+00	2026-04-27 17:35:11.164428+00	{"eTag": "\\"7aa86c286be00a2d7b2bc1eceb83ba57\\"", "size": 3867482, "mimetype": "image/png", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T17:35:12.000Z", "contentLength": 3867482, "httpStatusCode": 200}	5a4bc7cb-9a9c-4870-98bc-b93d1eaf1a9e	\N	{}
98b61569-6b01-4b5d-86d2-3e6f7511d752	product-images	products/prod-vknmfe.mp4	\N	2026-04-27 17:35:23.319154+00	2026-04-27 17:35:23.319154+00	2026-04-27 17:35:23.319154+00	{"eTag": "\\"536c2d788f09f6a4038f98cb56a7f630-3\\"", "size": 13808389, "mimetype": "video/mp4", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T17:35:23.000Z", "contentLength": 13808389, "httpStatusCode": 200}	f1c4917c-f90f-45c4-afbc-248e3d041700	\N	{}
bbfbc89c-3c10-45d4-be3f-5c7a8b0f1a19	product-images	products/prod-w6lpuj.png	\N	2026-04-27 17:37:16.20301+00	2026-04-27 17:37:16.20301+00	2026-04-27 17:37:16.20301+00	{"eTag": "\\"387783cf0a064c680af9b2d9e1635df9\\"", "size": 1976085, "mimetype": "image/png", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T17:37:17.000Z", "contentLength": 1976085, "httpStatusCode": 200}	eb05508b-5300-4a55-b99b-fe1d95d56711	\N	{}
42b00321-5613-47e5-ab19-538eca94a638	product-images	products/prod-din72x.mp4	\N	2026-04-27 17:37:31.045408+00	2026-04-27 17:37:31.045408+00	2026-04-27 17:37:31.045408+00	{"eTag": "\\"5ed4fd069a3109c52d936a11dca1b023-5\\"", "size": 23997075, "mimetype": "video/mp4", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T17:37:31.000Z", "contentLength": 23997075, "httpStatusCode": 200}	8246fa66-0447-4839-96a4-c3b9d17a620e	\N	{}
0d931b85-8094-4790-a476-fb7b40e52dcb	product-images	products/prod-iyi1xi.png	\N	2026-04-27 17:57:17.91266+00	2026-04-27 17:57:17.91266+00	2026-04-27 17:57:17.91266+00	{"eTag": "\\"b6039b94d19c55d1eca14849730ce6c4\\"", "size": 2201263, "mimetype": "image/png", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T17:57:18.000Z", "contentLength": 2201263, "httpStatusCode": 200}	32e18278-6016-4fa8-ae71-c13a40f831e5	\N	{}
f821aff3-2cd7-4e1f-a3ec-d4c4efe4efed	product-images	products/prod-qsc03t.mp4	\N	2026-04-27 17:57:30.969517+00	2026-04-27 17:57:30.969517+00	2026-04-27 17:57:30.969517+00	{"eTag": "\\"1390e78248065770bb34fe24e0f261fe-4\\"", "size": 17512585, "mimetype": "video/mp4", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T17:57:31.000Z", "contentLength": 17512585, "httpStatusCode": 200}	68680eca-63fd-49c1-a0f0-1a53d672a5b7	\N	{}
e32ffbdc-3aa9-4297-8ce8-a0f25523b302	product-images	products/prod-4934fb.png	\N	2026-04-27 17:57:54.202109+00	2026-04-27 17:57:54.202109+00	2026-04-27 17:57:54.202109+00	{"eTag": "\\"77f16304176ae9120636c6a6df8ca6f4\\"", "size": 2139100, "mimetype": "image/png", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T17:57:55.000Z", "contentLength": 2139100, "httpStatusCode": 200}	6ab279de-0a65-4abe-b791-052bcc786e8b	\N	{}
4d5af871-f182-4c75-9211-d35bbee9983f	product-images	products/prod-bdiuhe.mp4	\N	2026-04-27 17:58:05.904516+00	2026-04-27 17:58:05.904516+00	2026-04-27 17:58:05.904516+00	{"eTag": "\\"bd870eeb0f6f798b867af67a10f048d0-4\\"", "size": 16603218, "mimetype": "video/mp4", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T17:58:06.000Z", "contentLength": 16603218, "httpStatusCode": 200}	d999c08c-19e9-4bde-af6d-0ea574b19e69	\N	{}
ea53bf3b-cda1-4279-994d-b6f6f6c306dc	product-images	products/prod-xf3hde.png	\N	2026-04-27 18:00:54.453629+00	2026-04-27 18:00:54.453629+00	2026-04-27 18:00:54.453629+00	{"eTag": "\\"34c0f375fdc9f4a122fccba8bf0169d0-2\\"", "size": 8972747, "mimetype": "image/png", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T18:00:55.000Z", "contentLength": 8972747, "httpStatusCode": 200}	33246beb-0d88-4059-afb5-a7905178936e	\N	{}
83debf31-71fc-457c-a617-607689f510cf	product-images	products/prod-tlx0tq.mov	\N	2026-04-27 18:01:22.089621+00	2026-04-27 18:01:22.089621+00	2026-04-27 18:01:22.089621+00	{"eTag": "\\"b0ac1c1f41be7b1b70898222dfa434e7-10\\"", "size": 49551172, "mimetype": "video/quicktime", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T18:01:22.000Z", "contentLength": 49551172, "httpStatusCode": 200}	f8e4e005-55c2-49b5-8f32-7f3634bf01eb	\N	{}
c8d1384f-5a74-4624-8b90-a2e5133fcf9e	product-images	products/prod-18hwyt.mov	\N	2026-04-27 18:41:01.140509+00	2026-04-27 18:41:01.140509+00	2026-04-27 18:41:01.140509+00	{"eTag": "\\"d672a9c3ff88e2063a745ba7ea441985-9\\"", "size": 46293454, "mimetype": "video/quicktime", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T18:41:01.000Z", "contentLength": 46293454, "httpStatusCode": 200}	8f623578-4152-43ea-8712-6c0baa7bb9a4	\N	{}
ffdc1ba2-1f33-4bf0-aece-f59008923a4a	product-images	products/prod-ovl7u.mov	\N	2026-04-25 22:04:20.707457+00	2026-04-25 22:04:20.707457+00	2026-04-25 22:04:20.707457+00	{"eTag": "\\"0048d90d28fface0788bc2792a86b095-7\\"", "size": 33457785, "mimetype": "video/quicktime", "cacheControl": "max-age=3600", "lastModified": "2026-04-25T22:04:21.000Z", "contentLength": 33457785, "httpStatusCode": 200}	4ebb0f37-5729-44f9-9f06-cba129b998c1	\N	{}
eb07593b-3988-4873-bd16-91ce2ec36da4	product-images	products/prod-cnzt3.mov	\N	2026-04-25 22:12:59.992333+00	2026-04-25 22:12:59.992333+00	2026-04-25 22:12:59.992333+00	{"eTag": "\\"5b938979d1df01bf445de31a253f3bad-6\\"", "size": 31025631, "mimetype": "video/quicktime", "cacheControl": "max-age=3600", "lastModified": "2026-04-25T22:13:00.000Z", "contentLength": 31025631, "httpStatusCode": 200}	e5fec60d-383c-4e4e-b926-e4c381597d9f	\N	{}
e66601f3-da19-4ec2-af3d-cb4b917a630d	product-images	products/prod-b0fxqp.mov	\N	2026-04-25 22:14:49.97507+00	2026-04-25 22:14:49.97507+00	2026-04-25 22:14:49.97507+00	{"eTag": "\\"1f3345210d774ceb54be808bafbad4f2-7\\"", "size": 32564207, "mimetype": "video/quicktime", "cacheControl": "max-age=3600", "lastModified": "2026-04-25T22:14:50.000Z", "contentLength": 32564207, "httpStatusCode": 200}	8f64c8b7-b35f-4d9e-81ef-b5c843ba7f87	\N	{}
30a81703-6e40-4f67-89e7-34c8315d8075	product-images	logos/1.png	\N	2026-04-26 05:01:06.381398+00	2026-04-26 05:01:06.381398+00	2026-04-26 05:01:06.381398+00	{"eTag": "\\"d62c0b3b68bb5283bc38fe43e72deaff-1\\"", "size": 1098807, "mimetype": "image/png", "cacheControl": "max-age=3600", "lastModified": "2026-04-26T05:01:06.000Z", "contentLength": 1098807, "httpStatusCode": 200}	2c574265-dde1-4b8d-bf2e-9d202593de73	\N	\N
988ed9fc-22c9-4c3a-8e55-2006295c11e2	product-images	products/prod-mw8djp.mov	\N	2026-04-25 22:16:48.602659+00	2026-04-25 22:16:48.602659+00	2026-04-25 22:16:48.602659+00	{"eTag": "\\"a1f76990dba242ce066d8d1a4f4ba19a-10\\"", "size": 50924332, "mimetype": "video/quicktime", "cacheControl": "max-age=3600", "lastModified": "2026-04-25T22:16:48.000Z", "contentLength": 50924332, "httpStatusCode": 200}	d96b3070-3053-4846-93b9-b326ed2aa159	\N	{}
c4bf0183-2b16-4b48-a8e7-b09dfe748642	product-images	products/prod-pv6md.mov	\N	2026-04-25 22:19:30.338889+00	2026-04-25 22:19:30.338889+00	2026-04-25 22:19:30.338889+00	{"eTag": "\\"e322c673e6ddf556ab0eda400857f2ab-10\\"", "size": 49191433, "mimetype": "video/quicktime", "cacheControl": "max-age=3600", "lastModified": "2026-04-25T22:19:30.000Z", "contentLength": 49191433, "httpStatusCode": 200}	883da4f0-79aa-4b74-b438-d001212dc19c	\N	{}
372379de-d417-4293-87b1-d43ebffc441e	product-images	logos/2.png	\N	2026-04-26 05:02:23.353413+00	2026-04-26 05:02:23.353413+00	2026-04-26 05:02:23.353413+00	{"eTag": "\\"d62c0b3b68bb5283bc38fe43e72deaff-1\\"", "size": 1098807, "mimetype": "image/png", "cacheControl": "max-age=3600", "lastModified": "2026-04-26T05:02:23.000Z", "contentLength": 1098807, "httpStatusCode": 200}	98fc4de8-4819-4b73-8266-aca2a585ac21	\N	\N
97550706-ca8b-428d-9b6d-a923709706e9	product-images	products/prod-62wpfk.mov	\N	2026-04-25 22:21:31.510248+00	2026-04-25 22:21:31.510248+00	2026-04-25 22:21:31.510248+00	{"eTag": "\\"4a863b90cf42467c3bf4c6f4831ee525-8\\"", "size": 38756797, "mimetype": "video/quicktime", "cacheControl": "max-age=3600", "lastModified": "2026-04-25T22:21:31.000Z", "contentLength": 38756797, "httpStatusCode": 200}	ce46da73-4665-4f80-b515-b0dd4445608c	\N	{}
1db80ea7-d25a-423d-ad13-94bb2ca2a916	product-images	products/prod-swl43.mov	\N	2026-04-25 22:22:30.494751+00	2026-04-25 22:22:30.494751+00	2026-04-25 22:22:30.494751+00	{"eTag": "\\"74ba5266957ccd28dbacec1e5826bb07-7\\"", "size": 32652605, "mimetype": "video/quicktime", "cacheControl": "max-age=3600", "lastModified": "2026-04-25T22:22:30.000Z", "contentLength": 32652605, "httpStatusCode": 200}	dd6a34a7-7db8-4fb1-8c1e-a8cf1e0c83bf	\N	{}
6ddf1148-5ec5-4bdd-ab9b-6e3ef05666d4	product-images	products/prod-2a8s68.mp4	\N	2026-04-27 17:13:34.478778+00	2026-04-27 17:13:34.478778+00	2026-04-27 17:13:34.478778+00	{"eTag": "\\"19a5b0f219c612a595153787a3c106cd-6\\"", "size": 26476414, "mimetype": "video/mp4", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T17:13:34.000Z", "contentLength": 26476414, "httpStatusCode": 200}	2b7bd58f-6e4f-4a38-803e-07ba87309a5e	\N	{}
fcbfb171-3246-4fde-ac98-cd0a3b85d9cc	product-images	products/prod-f6d78p.mov	\N	2026-04-25 22:22:59.926755+00	2026-04-25 22:22:59.926755+00	2026-04-25 22:22:59.926755+00	{"eTag": "\\"2cd06089b492a8da421723cd5f7fefcb-7\\"", "size": 35315942, "mimetype": "video/quicktime", "cacheControl": "max-age=3600", "lastModified": "2026-04-25T22:22:59.000Z", "contentLength": 35315942, "httpStatusCode": 200}	014618e8-70e2-4efc-8730-1b1789ada7cb	\N	{}
0c1917ac-9cd2-456f-b3da-65d80a2649da	product-images	products/prod-tnx0r7.mov	\N	2026-04-25 22:23:29.171949+00	2026-04-25 22:23:29.171949+00	2026-04-25 22:23:29.171949+00	{"eTag": "\\"e9b72573e0f6c95f58709340f362591c-7\\"", "size": 34622172, "mimetype": "video/quicktime", "cacheControl": "max-age=3600", "lastModified": "2026-04-25T22:23:29.000Z", "contentLength": 34622172, "httpStatusCode": 200}	b31e293d-52fd-4f5a-a6ef-234ded4dfa88	\N	{}
1fdc8d67-78b7-48ac-8ab0-ba8c1ca9565f	product-images	products/prod-p9xzfv.png	\N	2026-04-27 17:16:46.424106+00	2026-04-27 17:16:46.424106+00	2026-04-27 17:16:46.424106+00	{"eTag": "\\"666f348f503c37cd3c169468d1ff5e28\\"", "size": 1932702, "mimetype": "image/png", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T17:16:47.000Z", "contentLength": 1932702, "httpStatusCode": 200}	6012802a-e925-4cae-bf26-ec2ef4dc8955	\N	{}
e40e3f99-a174-43a9-91f0-a9bb53c32170	product-images	products/prod-qgglxo.mov	\N	2026-04-25 22:23:55.507062+00	2026-04-25 22:23:55.507062+00	2026-04-25 22:23:55.507062+00	{"eTag": "\\"844d8dd49d4f1f2fbebcbdd40247b857-7\\"", "size": 35532713, "mimetype": "video/quicktime", "cacheControl": "max-age=3600", "lastModified": "2026-04-25T22:23:55.000Z", "contentLength": 35532713, "httpStatusCode": 200}	c50c47e1-b41e-42fc-b0c0-13d541f137ca	\N	{}
fbe4c328-7fd1-4d4b-ad5b-fa0e58fd13a7	product-images	products/prod-nwx0i.jpeg	\N	2026-04-25 22:31:02.934119+00	2026-04-25 22:31:02.934119+00	2026-04-25 22:31:02.934119+00	{"eTag": "\\"c93427d5243f6c1bdb864570bd30410f\\"", "size": 271802, "mimetype": "image/jpeg", "cacheControl": "max-age=3600", "lastModified": "2026-04-25T22:31:03.000Z", "contentLength": 271802, "httpStatusCode": 200}	bdffb30f-c592-445e-b462-73e80cffb8a1	\N	{}
9c11027a-4821-480d-b13a-43da84fdcceb	product-images	products/prod-hjb0xo.mp4	\N	2026-04-27 17:17:03.097509+00	2026-04-27 17:17:03.097509+00	2026-04-27 17:17:03.097509+00	{"eTag": "\\"4e6fc56807596eef4b3e69cd3364d0e6-6\\"", "size": 27250995, "mimetype": "video/mp4", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T17:17:03.000Z", "contentLength": 27250995, "httpStatusCode": 200}	3d1f1d54-d171-45f2-92b1-8b1871ec6bc8	\N	{}
f4f93122-0787-4559-b1d2-f2cff032dcb6	product-images	products/prod-w6sgci.jpeg	\N	2026-04-25 22:31:54.92317+00	2026-04-25 22:31:54.92317+00	2026-04-25 22:31:54.92317+00	{"eTag": "\\"834ba8d668300596644bda75a7289e52\\"", "size": 154651, "mimetype": "image/jpeg", "cacheControl": "max-age=3600", "lastModified": "2026-04-25T22:31:55.000Z", "contentLength": 154651, "httpStatusCode": 200}	676045b3-be45-49b9-acda-a447b4d764f5	\N	{}
055d4f45-35e9-4f98-8806-e2bf3a597976	product-images	products/prod-zuxtfot.png	\N	2026-04-27 18:42:52.686103+00	2026-04-27 18:42:52.686103+00	2026-04-27 18:42:52.686103+00	{"eTag": "\\"962196bbd7d7926bc9a6a68dff302c76-2\\"", "size": 8513223, "mimetype": "image/png", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T18:42:53.000Z", "contentLength": 8513223, "httpStatusCode": 200}	e79b89e8-0a6c-4e46-abbf-2e73c584a573	\N	{}
86931e8e-89e5-464d-b161-a3133b2e3c2c	product-images	products/prod-173qre.mp4	\N	2026-04-25 22:32:19.613804+00	2026-04-25 22:32:19.613804+00	2026-04-25 22:32:19.613804+00	{"eTag": "\\"01019c3ef06ad6e4672f7336d89e9de4\\"", "size": 4646314, "mimetype": "video/mp4", "cacheControl": "max-age=3600", "lastModified": "2026-04-25T22:32:20.000Z", "contentLength": 4646314, "httpStatusCode": 200}	b4a3254b-cb3a-44e6-b41c-26a3f218cced	\N	{}
6f2bd1a8-a327-4a35-8595-af29f4707988	product-images	logos/logo-x4hcy.png	\N	2026-04-26 07:21:23.835459+00	2026-04-26 07:21:23.835459+00	2026-04-26 07:21:23.835459+00	{"eTag": "\\"d48b00c5e77bd3b0dbb52dbdf7aa23fd\\"", "size": 1934564, "mimetype": "image/png", "cacheControl": "max-age=3600", "lastModified": "2026-04-26T07:21:24.000Z", "contentLength": 1934564, "httpStatusCode": 200}	a504e66c-a215-428a-9545-c6bb75927d32	\N	{}
f43a95c0-5855-4b30-8aa4-0d28fa392e4a	product-images	products/prod-2n1on.mp4	\N	2026-04-25 22:32:34.318421+00	2026-04-25 22:32:34.318421+00	2026-04-25 22:32:34.318421+00	{"eTag": "\\"7281353d460079968f699fab9b696fa5\\"", "size": 3886544, "mimetype": "video/mp4", "cacheControl": "max-age=3600", "lastModified": "2026-04-25T22:32:35.000Z", "contentLength": 3886544, "httpStatusCode": 200}	b691494d-77be-4627-83b1-cc423674e967	\N	{}
a4f266e2-be1b-4982-9ff5-e70a1cfeab30	product-images	logos/logo-pnrskq.jpeg	\N	2026-04-26 07:22:02.581072+00	2026-04-26 07:22:02.581072+00	2026-04-26 07:22:02.581072+00	{"eTag": "\\"bf8a09c1fc3536b93986e20f9f6da4dc\\"", "size": 232593, "mimetype": "image/jpeg", "cacheControl": "max-age=3600", "lastModified": "2026-04-26T07:22:03.000Z", "contentLength": 232593, "httpStatusCode": 200}	b29656d7-8f0c-4ba3-b7cc-baa6cfa93cc6	\N	{}
cf06bdc7-123e-495c-ad1f-d03c195e1e52	product-images	products/prod-qta7hr.png	\N	2026-04-27 17:21:23.30962+00	2026-04-27 17:21:23.30962+00	2026-04-27 17:21:23.30962+00	{"eTag": "\\"b9845eca6fab80816ef1bccce6b00d4c\\"", "size": 1824130, "mimetype": "image/png", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T17:21:24.000Z", "contentLength": 1824130, "httpStatusCode": 200}	c457e95a-2d40-4c1a-bc20-00396a2f273f	\N	{}
d745e243-4c1e-4dbf-9536-4df597fa3428	product-images	products/prod-r6s36j.mov	\N	2026-04-27 18:43:21.357605+00	2026-04-27 18:43:21.357605+00	2026-04-27 18:43:21.357605+00	{"eTag": "\\"389a3677c0df0717918365629916e70e-10\\"", "size": 48492816, "mimetype": "video/quicktime", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T18:43:21.000Z", "contentLength": 48492816, "httpStatusCode": 200}	49c440b6-0a35-4e35-a4db-99d19a566bb5	\N	{}
aada3ecb-24b6-487e-a1c7-9294a43d6d6e	product-images	products/prod-saxxfq.mov	\N	2026-04-27 17:21:59.356101+00	2026-04-27 17:21:59.356101+00	2026-04-27 17:21:59.356101+00	{"eTag": "\\"2a9af0ebe65df2c33d4105baa1aba6c4-9\\"", "size": 42518144, "mimetype": "video/quicktime", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T17:21:59.000Z", "contentLength": 42518144, "httpStatusCode": 200}	f9f3ce67-2844-4efc-9d3c-025eff19cb78	\N	{}
1910d5d0-2472-49b8-941a-4fccda73e62e	product-images	products/prod-frfdmv9.mp4	\N	2026-04-27 17:22:01.771858+00	2026-04-27 17:22:01.771858+00	2026-04-27 17:22:01.771858+00	{"eTag": "\\"9512127cbdc585a3314c0fe761f7f004-4\\"", "size": 18376970, "mimetype": "video/mp4", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T17:22:02.000Z", "contentLength": 18376970, "httpStatusCode": 200}	355b06a9-ca91-4e6c-af8c-200ddc5a5c7c	\N	{}
5c8d7f7f-308f-4d22-8f98-c9b3715b8f1e	product-images	products/prod-ri87xc.png	\N	2026-04-27 17:38:50.661925+00	2026-04-27 17:38:50.661925+00	2026-04-27 17:38:50.661925+00	{"eTag": "\\"4b962879fe87c4ebcf6c9616096cdcf2\\"", "size": 2066842, "mimetype": "image/png", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T17:38:51.000Z", "contentLength": 2066842, "httpStatusCode": 200}	9a29b700-a7a1-4a87-9916-68ad8e55f502	\N	{}
b0bcf814-191e-4475-bd47-82db7c9835fc	product-images	products/prod-yptnj9.mp4	\N	2026-04-27 17:39:08.737802+00	2026-04-27 17:39:08.737802+00	2026-04-27 17:39:08.737802+00	{"eTag": "\\"b3c80494b5fb8111d956f880acf84bc3-6\\"", "size": 28906593, "mimetype": "video/mp4", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T17:39:09.000Z", "contentLength": 28906593, "httpStatusCode": 200}	03f87406-da44-483d-892a-fe5e98e37a78	\N	{}
20123e3e-ccd4-4332-8769-932e87e77324	product-images	products/prod-zimirbu.png	\N	2026-04-27 18:03:29.526002+00	2026-04-27 18:03:29.526002+00	2026-04-27 18:03:29.526002+00	{"eTag": "\\"cf03248cba6306a3296d8f08d01b84ef-2\\"", "size": 9440449, "mimetype": "image/png", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T18:03:30.000Z", "contentLength": 9440449, "httpStatusCode": 200}	ea68da88-bcf0-4026-afce-25e72a1cfd2f	\N	{}
73dd836e-4af7-4327-b061-317108221f42	product-images	products/prod-10tnsk.mov	\N	2026-04-27 18:03:53.689626+00	2026-04-27 18:03:53.689626+00	2026-04-27 18:03:53.689626+00	{"eTag": "\\"5226b232ab51bc11a47f65db385091b1-9\\"", "size": 46228035, "mimetype": "video/quicktime", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T18:03:53.000Z", "contentLength": 46228035, "httpStatusCode": 200}	a443b056-f010-4c5c-b8b7-161b6b2d38a7	\N	{}
3e57307b-b870-46bd-adde-07b966298846	product-images	products/prod-xibavp.mov	\N	2026-04-27 18:06:43.762762+00	2026-04-27 18:06:43.762762+00	2026-04-27 18:06:43.762762+00	{"eTag": "\\"871cc7bf4952dfc3e72c2efdc16d4f33-10\\"", "size": 48361659, "mimetype": "video/quicktime", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T18:06:43.000Z", "contentLength": 48361659, "httpStatusCode": 200}	dd816797-8569-4ffc-b66d-382c247ad5a6	\N	{}
6e5319b4-9597-41e8-806a-7b8b595861c3	product-images	products/prod-4f4a8g.png	\N	2026-04-27 18:08:53.507432+00	2026-04-27 18:08:53.507432+00	2026-04-27 18:08:53.507432+00	{"eTag": "\\"adce64b94fe882e1df18197b8641dec0\\"", "size": 2130159, "mimetype": "image/png", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T18:08:54.000Z", "contentLength": 2130159, "httpStatusCode": 200}	74975c69-6c37-4f4f-ae88-0c5f8ffc5486	\N	{}
4a2a3e37-2f39-42e2-8e8a-73e56d550947	product-images	products/prod-8w1bo.png	\N	2026-04-27 18:45:43.949969+00	2026-04-27 18:45:43.949969+00	2026-04-27 18:45:43.949969+00	{"eTag": "\\"88f4f04bd0cd69c8ee19222430f6bba6-2\\"", "size": 9121764, "mimetype": "image/png", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T18:45:44.000Z", "contentLength": 9121764, "httpStatusCode": 200}	6e166f52-f700-4138-ba07-a945be8b8343	\N	{}
8834ebf0-b3bc-49be-91c5-eb0ca844588d	product-images	products/prod-btxltc.mp4	\N	2026-04-25 22:32:03.791631+00	2026-04-25 22:32:03.791631+00	2026-04-25 22:32:03.791631+00	{"eTag": "\\"991d7a3d8713f57e98e729d3066ddee6-2\\"", "size": 7488061, "mimetype": "video/mp4", "cacheControl": "max-age=3600", "lastModified": "2026-04-25T22:32:04.000Z", "contentLength": 7488061, "httpStatusCode": 200}	c46da007-970f-423c-b68d-8dee1dc29081	\N	{}
71f86e50-0b17-4ec2-887b-b1b2215d2623	product-images	products/prod-q5lxmg.png	\N	2026-04-27 18:52:13.696632+00	2026-04-27 18:52:13.696632+00	2026-04-27 18:52:13.696632+00	{"eTag": "\\"d55f70125f4cf42638224ee00f29498a-2\\"", "size": 8555032, "mimetype": "image/png", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T18:52:14.000Z", "contentLength": 8555032, "httpStatusCode": 200}	0abaa54c-1991-4c52-a4bc-5534d09a89ba	\N	{}
999634d8-9e1b-4c9a-b246-373d47cb9c6a	product-images	products/prod-b3hpj.mp4	\N	2026-04-25 22:32:12.293694+00	2026-04-25 22:32:12.293694+00	2026-04-25 22:32:12.293694+00	{"eTag": "\\"54d59cd4e2cb181550239a6e2e541586\\"", "size": 5065020, "mimetype": "video/mp4", "cacheControl": "max-age=3600", "lastModified": "2026-04-25T22:32:13.000Z", "contentLength": 5065020, "httpStatusCode": 200}	b7d63c69-ce9e-4bfb-980b-af6a1d54ccaf	\N	{}
e77a7c7a-bda1-4e6a-84c8-d364f9d01c99	product-images	products/prod-eema0p.png	\N	2026-04-27 17:23:29.554101+00	2026-04-27 17:23:29.554101+00	2026-04-27 17:23:29.554101+00	{"eTag": "\\"f6a80c90d507c7941a3f26def4bd0399\\"", "size": 1688546, "mimetype": "image/png", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T17:23:30.000Z", "contentLength": 1688546, "httpStatusCode": 200}	1249bd64-ed12-4142-99d3-b6f7dcea479e	\N	{}
f6b2d2c9-2d2e-4ebb-aa6b-2908c222ca92	product-images	products/prod-7u2zqf.mp4	\N	2026-04-25 22:32:27.239805+00	2026-04-25 22:32:27.239805+00	2026-04-25 22:32:27.239805+00	{"eTag": "\\"43dbd9feb2e0bd20453baf82353f8813-2\\"", "size": 5752325, "mimetype": "video/mp4", "cacheControl": "max-age=3600", "lastModified": "2026-04-25T22:32:27.000Z", "contentLength": 5752325, "httpStatusCode": 200}	a93e44ad-98de-414c-8ffa-6dc629c82a61	\N	{}
55453566-fa7f-4b0f-88e6-a7330cae46de	product-images	products/prod-pl0c1s.mp4	\N	2026-04-25 22:52:58.221868+00	2026-04-25 22:52:58.221868+00	2026-04-25 22:52:58.221868+00	{"eTag": "\\"6237b1bcbe4d0c39cb8f5b61545403c9-2\\"", "size": 6457479, "mimetype": "video/mp4", "cacheControl": "max-age=3600", "lastModified": "2026-04-25T22:52:58.000Z", "contentLength": 6457479, "httpStatusCode": 200}	d634242a-8bd5-4785-8e4e-d98659d1f3dd	\N	{}
2fbda278-6354-465e-909e-91ba153c6248	product-images	products/prod-270jpr.mp4	\N	2026-04-27 17:23:41.336723+00	2026-04-27 17:23:41.336723+00	2026-04-27 17:23:41.336723+00	{"eTag": "\\"cd556843ea8f65eda4d86991ede9ea96-3\\"", "size": 15280408, "mimetype": "video/mp4", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T17:23:41.000Z", "contentLength": 15280408, "httpStatusCode": 200}	e77b2993-042c-4da6-aec7-336abebd006d	\N	{}
0e8c7f20-f146-43ea-b1d9-8c6903866d81	product-images	products/prod-wfkrj7.jpeg	\N	2026-04-25 22:55:24.331294+00	2026-04-25 22:55:24.331294+00	2026-04-25 22:55:24.331294+00	{"eTag": "\\"ae8165a6bb84d8ef3c532fb4a7e6c85c\\"", "size": 160862, "mimetype": "image/jpeg", "cacheControl": "max-age=3600", "lastModified": "2026-04-25T22:55:25.000Z", "contentLength": 160862, "httpStatusCode": 200}	fd1f294b-8f30-4db2-89c0-6a2b0517a1eb	\N	{}
ba30267c-60be-47c2-84f3-ac011d4ae477	product-images	products/prod-p7t4mj.mov	\N	2026-04-27 18:52:41.283726+00	2026-04-27 18:52:41.283726+00	2026-04-27 18:52:41.283726+00	{"eTag": "\\"09ec5ad72dd6c1aaa5378537d0fef48e-10\\"", "size": 50184368, "mimetype": "video/quicktime", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T18:52:41.000Z", "contentLength": 50184368, "httpStatusCode": 200}	339c5e79-8b99-4e74-bc6b-127f1c3b8537	\N	{}
802d9a4e-39a1-432e-b8be-8419bb4c8338	product-images	products/prod-tw7ppf.mp4	\N	2026-04-25 22:55:46.789879+00	2026-04-25 22:55:46.789879+00	2026-04-25 22:55:46.789879+00	{"eTag": "\\"d17e62ab800250ec69ed574ddf9cd59d-3\\"", "size": 15713475, "mimetype": "video/mp4", "cacheControl": "max-age=3600", "lastModified": "2026-04-25T22:55:47.000Z", "contentLength": 15713475, "httpStatusCode": 200}	fc616446-f7ec-4758-8fd5-dda000f101a9	\N	{}
ba7392e1-7686-47e4-a671-2f7e2b320547	product-images	products/prod-m15xc7.png	\N	2026-04-27 17:25:29.929516+00	2026-04-27 17:25:29.929516+00	2026-04-27 17:25:29.929516+00	{"eTag": "\\"29038463929131a644b7b2dd01ab573c\\"", "size": 2273308, "mimetype": "image/png", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T17:25:30.000Z", "contentLength": 2273308, "httpStatusCode": 200}	c4883d39-a285-4005-a060-99cf10022144	\N	{}
9eaa5995-4dec-4723-92ba-71e37eeba7dd	product-images	products/prod-7dgblk.png	\N	2026-04-27 19:04:10.911769+00	2026-04-27 19:04:10.911769+00	2026-04-27 19:04:10.911769+00	{"eTag": "\\"022fd2cab67f460ad9baad4ba0c01cea\\"", "size": 2410002, "mimetype": "image/png", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T19:04:11.000Z", "contentLength": 2410002, "httpStatusCode": 200}	e81e605c-97fd-45de-90ae-3a6983b2beb6	\N	{}
de5bf1cd-e9c9-4275-8f75-a8987e44cb58	product-images	products/prod-giutts.mp4	\N	2026-04-27 17:25:43.306309+00	2026-04-27 17:25:43.306309+00	2026-04-27 17:25:43.306309+00	{"eTag": "\\"68db840bade7141c1dfb02eb534dba63-4\\"", "size": 17181529, "mimetype": "video/mp4", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T17:25:43.000Z", "contentLength": 17181529, "httpStatusCode": 200}	08e6dfce-b97f-43b7-bf28-504537dd48a0	\N	{}
57cbe59d-3746-454f-b0c0-e175f1832c7e	product-images	products/prod-ctx50p.png	\N	2026-04-27 17:27:19.756835+00	2026-04-27 17:27:19.756835+00	2026-04-27 17:27:19.756835+00	{"eTag": "\\"37d97b3a630a2fab369ca211afdf2c82\\"", "size": 1994602, "mimetype": "image/png", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T17:27:20.000Z", "contentLength": 1994602, "httpStatusCode": 200}	081bd792-f70c-4134-b934-c4464c90112c	\N	{}
2825661f-c26a-4cb0-8d4e-4154e6b15684	product-images	products/prod-pka21a.mp4	\N	2026-04-27 17:27:33.390139+00	2026-04-27 17:27:33.390139+00	2026-04-27 17:27:33.390139+00	{"eTag": "\\"8c3b52842ad9f357023cd48e78ce7deb-4\\"", "size": 16064077, "mimetype": "video/mp4", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T17:27:33.000Z", "contentLength": 16064077, "httpStatusCode": 200}	4e3b0606-07a5-4d83-8ae0-172ccb8f00fb	\N	{}
d718defc-af70-4d16-ad28-8766440cc4c7	product-images	products/prod-3efbxb.png	\N	2026-04-27 17:29:08.937538+00	2026-04-27 17:29:08.937538+00	2026-04-27 17:29:08.937538+00	{"eTag": "\\"7ad736d9e99c71d3e8c50525212efce0\\"", "size": 1533517, "mimetype": "image/png", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T17:29:09.000Z", "contentLength": 1533517, "httpStatusCode": 200}	15aeab25-b29b-461c-bed2-25a09974ed3d	\N	{}
3e8ffe33-1fd6-41eb-9eb3-8456bcb0158c	product-images	products/prod-hgja6c.mp4	\N	2026-04-27 18:09:09.346098+00	2026-04-27 18:09:09.346098+00	2026-04-27 18:09:09.346098+00	{"eTag": "\\"a4001f382da04656d17da5925ccb85d2\\"", "size": 3372012, "mimetype": "video/mp4", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T18:09:10.000Z", "contentLength": 3372012, "httpStatusCode": 200}	73a21b70-a8d6-498c-866a-04a5c1f44fdb	\N	{}
1df9bc3e-8964-47dd-8c69-8c654bfc13a3	product-images	products/prod-9k1ht.png	\N	2026-04-27 18:47:42.018191+00	2026-04-27 18:47:42.018191+00	2026-04-27 18:47:42.018191+00	{"eTag": "\\"0e54d682e00fd0aabd73dbb3e331033c-2\\"", "size": 8816394, "mimetype": "image/png", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T18:47:42.000Z", "contentLength": 8816394, "httpStatusCode": 200}	f3e5502e-b431-4f82-a2ae-73b9a82cb170	\N	{}
ceccace9-5421-4e1f-9bbb-13f664a457ce	product-images	products/prod-98hfur.png	\N	2026-04-27 18:10:47.198248+00	2026-04-27 18:10:47.198248+00	2026-04-27 18:10:47.198248+00	{"eTag": "\\"7ef29124240c4da0abe3f4f7c4c4d5a6\\"", "size": 1548217, "mimetype": "image/png", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T18:10:48.000Z", "contentLength": 1548217, "httpStatusCode": 200}	89c43923-069d-4b90-b424-76c5c6e4a971	\N	{}
70c09003-f01e-4553-9c4e-93e72bd7c2f0	product-images	products/prod-opija.mov	\N	2026-04-27 18:11:00.623068+00	2026-04-27 18:11:00.623068+00	2026-04-27 18:11:00.623068+00	{"eTag": "\\"bb8f1334d5562a0fb9713efe7a1dec86-5\\"", "size": 21533142, "mimetype": "video/quicktime", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T18:11:01.000Z", "contentLength": 21533142, "httpStatusCode": 200}	c8238f33-eff6-4ecc-9c90-3c90bcdc0e6e	\N	{}
51d370d6-d3d0-4e27-b90f-18abcdd083b3	product-images	products/prod-pua9nmt.png	\N	2026-04-27 18:52:57.43364+00	2026-04-27 18:52:57.43364+00	2026-04-27 18:52:57.43364+00	{"eTag": "\\"d55f70125f4cf42638224ee00f29498a-2\\"", "size": 8555032, "mimetype": "image/png", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T18:52:58.000Z", "contentLength": 8555032, "httpStatusCode": 200}	b2dafaf6-ca4b-4bed-a772-a32dbe6f540f	\N	{}
1d240c19-919f-4d4f-9c1b-9bf6fbdd31b2	product-images	products/prod-8o7jgx.png	\N	2026-04-27 18:14:10.760268+00	2026-04-27 18:14:10.760268+00	2026-04-27 18:14:10.760268+00	{"eTag": "\\"942304827f8e82b60fc7a135bf02432f\\"", "size": 3561671, "mimetype": "image/png", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T18:14:11.000Z", "contentLength": 3561671, "httpStatusCode": 200}	17257f05-f992-43b4-8cb8-0630421a3fcb	\N	{}
85951cdd-52a3-44c9-ab80-cb65eea9a4fa	product-images	products/prod-kuwc7v.mov	\N	2026-04-27 18:14:21.664054+00	2026-04-27 18:14:21.664054+00	2026-04-27 18:14:21.664054+00	{"eTag": "\\"ae230b6c861e3522e667971ccbafa9b4-4\\"", "size": 20480074, "mimetype": "video/quicktime", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T18:14:22.000Z", "contentLength": 20480074, "httpStatusCode": 200}	7ff29c2e-3fc4-491f-9454-68eb36ef4719	\N	{}
d6b7a120-4a6c-4fcf-a157-2fa5811885a0	product-images	products/prod-ewkomc.mov	\N	2026-04-27 19:04:28.880279+00	2026-04-27 19:04:28.880279+00	2026-04-27 19:04:28.880279+00	{"eTag": "\\"9a2ae39540a1378fc81ce51d30a01421-3\\"", "size": 10532385, "mimetype": "video/quicktime", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T19:04:29.000Z", "contentLength": 10532385, "httpStatusCode": 200}	6bd17110-41e0-4d5c-96f1-887363952a29	\N	{}
d3ef8d15-ada7-40d9-85c5-4122e2ef0130	product-images	products/prod-7mnxhq.png	\N	2026-04-27 18:15:05.597123+00	2026-04-27 18:15:05.597123+00	2026-04-27 18:15:05.597123+00	{"eTag": "\\"b3c631c0eeddd9b2987885d4310e5f23\\"", "size": 1588049, "mimetype": "image/png", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T18:15:06.000Z", "contentLength": 1588049, "httpStatusCode": 200}	a54e52f0-bbf4-4d78-b6b8-0009b46759da	\N	{}
19dded9c-6dc2-40ba-929d-35e30b4a8b3a	product-images	products/prod-lefeml.mov	\N	2026-04-27 19:07:33.611273+00	2026-04-27 19:07:33.611273+00	2026-04-27 19:07:33.611273+00	{"eTag": "\\"9375e611be4823a99261bb2e4d5f539a-2\\"", "size": 9572708, "mimetype": "video/quicktime", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T19:07:34.000Z", "contentLength": 9572708, "httpStatusCode": 200}	00ac7965-acc2-437e-a7c7-c464f9a6aed9	\N	{}
5e579d92-56b0-4a5d-b84c-c5a2ecbe30ef	product-images	products/prod-7biox8.mp4	\N	2026-04-27 18:15:32.11112+00	2026-04-27 18:15:32.11112+00	2026-04-27 18:15:32.11112+00	{"eTag": "\\"ab81993d404d8f71ad72baaa2ee6855e-7\\"", "size": 31495614, "mimetype": "video/mp4", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T18:15:32.000Z", "contentLength": 31495614, "httpStatusCode": 200}	e00b3b61-8151-45ed-9223-2919e08ebdfe	\N	{}
04748826-7373-4bf2-9a6e-791594c60dc8	product-images	products/prod-xnr2s.mp4	\N	2026-04-27 18:17:05.727364+00	2026-04-27 18:17:05.727364+00	2026-04-27 18:17:05.727364+00	{"eTag": "\\"ab81993d404d8f71ad72baaa2ee6855e-7\\"", "size": 31495614, "mimetype": "video/mp4", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T18:17:05.000Z", "contentLength": 31495614, "httpStatusCode": 200}	95a71e60-9fec-400e-880a-6cabdb9cfadb	\N	{}
05ecfa79-3da0-423f-8020-1b8341976ab5	product-images	products/prod-cgm5fr.png	\N	2026-04-27 18:17:34.097268+00	2026-04-27 18:17:34.097268+00	2026-04-27 18:17:34.097268+00	{"eTag": "\\"0e0d44b79530832ef07326e3adc6feef\\"", "size": 1539085, "mimetype": "image/png", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T18:17:35.000Z", "contentLength": 1539085, "httpStatusCode": 200}	1ae3f5db-ed55-4438-ae4a-6b4ca0c9e989	\N	{}
22a2cb37-6cf8-4343-b27f-83ed4ce1e7f3	product-images	products/prod-oe5wi4.mov	\N	2026-04-27 18:17:44.166771+00	2026-04-27 18:17:44.166771+00	2026-04-27 18:17:44.166771+00	{"eTag": "\\"24c6cd81c32bc9908e9453f8e6d8a7c1-4\\"", "size": 19389728, "mimetype": "video/quicktime", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T18:17:44.000Z", "contentLength": 19389728, "httpStatusCode": 200}	9b08095b-1ec5-42f6-9f03-3f832b853547	\N	{}
6dd081e2-aa00-4085-b8f5-3b0b9ff1a868	product-images	products/prod-lqai3.png	\N	2026-04-27 18:19:24.736718+00	2026-04-27 18:19:24.736718+00	2026-04-27 18:19:24.736718+00	{"eTag": "\\"057a4059292e2fead3491a1e6c5cc6fd\\"", "size": 1750787, "mimetype": "image/png", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T18:19:25.000Z", "contentLength": 1750787, "httpStatusCode": 200}	65aea76e-63ca-4e99-b203-50f90dc6f7fe	\N	{}
18caafe4-26e4-4b7d-bce6-d867fbfdbfb8	product-images	products/prod-9pnyj.mp4	\N	2026-04-27 18:19:38.227051+00	2026-04-27 18:19:38.227051+00	2026-04-27 18:19:38.227051+00	{"eTag": "\\"541a73607dafb73b7800cad21361ac81-5\\"", "size": 23326733, "mimetype": "video/mp4", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T18:19:38.000Z", "contentLength": 23326733, "httpStatusCode": 200}	7aaed35e-2baa-4479-b1f8-272e52a52bac	\N	{}
41b80d53-3802-4fd5-9aa1-4279754a1f49	product-images	products/prod-frx4ri.png	\N	2026-04-27 18:21:23.184127+00	2026-04-27 18:21:23.184127+00	2026-04-27 18:21:23.184127+00	{"eTag": "\\"806da5670af6dcfb4e6fecf30279197c\\"", "size": 4002909, "mimetype": "image/png", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T18:21:24.000Z", "contentLength": 4002909, "httpStatusCode": 200}	e6b10cb1-84ec-47e4-90b6-2c7fa78d46eb	\N	{}
4938e23f-236a-459d-a358-17ef7c890fd8	product-images	products/prod-47x38s.mov	\N	2026-04-27 18:48:05.761958+00	2026-04-27 18:48:05.761958+00	2026-04-27 18:48:05.761958+00	{"eTag": "\\"c4bb3b2f2ff282baec5bac80fd45997b-10\\"", "size": 48461954, "mimetype": "video/quicktime", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T18:48:05.000Z", "contentLength": 48461954, "httpStatusCode": 200}	ad7d12df-c008-494b-919d-2c01bc61315b	\N	{}
40a7313b-9d6c-425b-8f54-1de378ee9bf7	product-images	products/prod-u7jd36.png	\N	2026-04-27 18:21:32.211114+00	2026-04-27 18:21:32.211114+00	2026-04-27 18:21:32.211114+00	{"eTag": "\\"806da5670af6dcfb4e6fecf30279197c\\"", "size": 4002909, "mimetype": "image/png", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T18:21:33.000Z", "contentLength": 4002909, "httpStatusCode": 200}	b865153c-dd93-41b2-89a1-eb2b34701b97	\N	{}
c3ba28c2-e06a-4bc0-bffd-dc3129de55c2	product-images	products/prod-seglon.png	\N	2026-04-27 18:21:46.81592+00	2026-04-27 18:21:46.81592+00	2026-04-27 18:21:46.81592+00	{"eTag": "\\"806da5670af6dcfb4e6fecf30279197c\\"", "size": 4002909, "mimetype": "image/png", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T18:21:47.000Z", "contentLength": 4002909, "httpStatusCode": 200}	9fda1064-0b70-42c5-8b73-088341890291	\N	{}
2b7c3b2b-a20d-45a0-b7e5-3abf373baf29	product-images	products/prod-n9d5jx.mov	\N	2026-04-27 18:53:23.296217+00	2026-04-27 18:53:23.296217+00	2026-04-27 18:53:23.296217+00	{"eTag": "\\"3b25d5ccc0c9570e1b732bc0b78b833c-10\\"", "size": 50184368, "mimetype": "video/quicktime", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T18:53:23.000Z", "contentLength": 50184368, "httpStatusCode": 200}	75c0a490-cf6f-432b-8172-71e033757c16	\N	{}
4542ee73-7ee0-4cb3-aa0b-c808cd0a0e97	product-images	products/prod-8r7s.mov	\N	2026-04-27 18:55:23.776044+00	2026-04-27 18:55:23.776044+00	2026-04-27 18:55:23.776044+00	{"eTag": "\\"dae5e8406706fc93588a63eeced6944e-10\\"", "size": 49906417, "mimetype": "video/quicktime", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T18:55:23.000Z", "contentLength": 49906417, "httpStatusCode": 200}	c53ee72a-cf98-494e-b476-1c947c54850a	\N	{}
ef5207a1-6861-4f53-b627-506918fff0c8	product-images	products/prod-ejfimgl.png	\N	2026-04-27 19:07:23.767518+00	2026-04-27 19:07:23.767518+00	2026-04-27 19:07:23.767518+00	{"eTag": "\\"7d26fa32645700752e3bbaafbb560582-2\\"", "size": 7223146, "mimetype": "image/png", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T19:07:24.000Z", "contentLength": 7223146, "httpStatusCode": 200}	f674e53d-f984-4c46-8ce9-a157be5cca0c	\N	{}
70b7203e-ddff-4d8f-8b1a-a6800378d215	product-images	products/prod-w0e7j2.png	\N	2026-04-27 19:15:52.866608+00	2026-04-27 19:15:52.866608+00	2026-04-27 19:15:52.866608+00	{"eTag": "\\"0bf9d8b932f7fee37adfadf827c6439c-2\\"", "size": 9401451, "mimetype": "image/png", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T19:15:53.000Z", "contentLength": 9401451, "httpStatusCode": 200}	c01ce908-ccc9-4ed7-9e8d-692ffebc158b	\N	{}
6f997d52-3d52-4624-8473-f18699cd3a73	product-images	products/prod-767t2v.mov	\N	2026-04-27 19:16:12.251817+00	2026-04-27 19:16:12.251817+00	2026-04-27 19:16:12.251817+00	{"eTag": "\\"d76e9108f31f1fae6a5e3e3000163e58-6\\"", "size": 27163959, "mimetype": "video/quicktime", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T19:16:12.000Z", "contentLength": 27163959, "httpStatusCode": 200}	14758477-648c-4d06-834f-5c2cc96416d9	\N	{}
2b1dc327-a41c-4958-a754-28d133f25d6c	product-images	products/prod-3jwshp.png	\N	2026-04-27 19:17:56.722546+00	2026-04-27 19:17:56.722546+00	2026-04-27 19:17:56.722546+00	{"eTag": "\\"938f4ef5e50e1610616d96b0f24e2565-2\\"", "size": 8417448, "mimetype": "image/png", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T19:17:57.000Z", "contentLength": 8417448, "httpStatusCode": 200}	70dcf229-bea2-4421-b528-26fe79d244c8	\N	{}
53380745-271c-405e-857d-f6201000005a	product-images	products/prod-164knm.png	\N	2026-04-27 19:18:10.098914+00	2026-04-27 19:18:10.098914+00	2026-04-27 19:18:10.098914+00	{"eTag": "\\"938f4ef5e50e1610616d96b0f24e2565-2\\"", "size": 8417448, "mimetype": "image/png", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T19:18:10.000Z", "contentLength": 8417448, "httpStatusCode": 200}	43601bb7-0acd-4218-bdab-5528baf81ee8	\N	{}
5df48090-2900-4b42-baa1-893e19bff580	product-images	products/prod-dlch2b.mov	\N	2026-04-27 19:18:27.86639+00	2026-04-27 19:18:27.86639+00	2026-04-27 19:18:27.86639+00	{"eTag": "\\"80a06ff6eaf2c3031a9a9706afb8e860-8\\"", "size": 37397760, "mimetype": "video/quicktime", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T19:18:27.000Z", "contentLength": 37397760, "httpStatusCode": 200}	c31df4cf-8b9c-4218-8ebd-540f7428267c	\N	{}
d289a448-f654-435f-9194-c28319cd5232	product-images	products/prod-iguri9.mp4	\N	2026-04-27 18:21:56.018721+00	2026-04-27 18:21:56.018721+00	2026-04-27 18:21:56.018721+00	{"eTag": "\\"f65b79403c56ac720af49d1c7bf4122d-4\\"", "size": 19330213, "mimetype": "video/mp4", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T18:21:56.000Z", "contentLength": 19330213, "httpStatusCode": 200}	d119f74f-fc2a-46f2-89a8-46eff498da8a	\N	{}
341644fd-911e-4e95-b1b9-a199f8bd430c	product-images	products/prod-ogfdaj.png	\N	2026-04-27 18:27:41.273568+00	2026-04-27 18:27:41.273568+00	2026-04-27 18:27:41.273568+00	{"eTag": "\\"c433b4a3c932ccda271a308bbb91f853-2\\"", "size": 8666257, "mimetype": "image/png", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T18:27:41.000Z", "contentLength": 8666257, "httpStatusCode": 200}	1a60b8aa-aeec-4492-ae56-e518e7345c49	\N	{}
e0c5c294-a0dc-4c8c-b2f6-6109a39111c5	product-images	products/prod-bm28tu.png	\N	2026-04-27 18:51:45.942291+00	2026-04-27 18:51:45.942291+00	2026-04-27 18:51:45.942291+00	{"eTag": "\\"b3c631c0eeddd9b2987885d4310e5f23\\"", "size": 1588049, "mimetype": "image/png", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T18:51:46.000Z", "contentLength": 1588049, "httpStatusCode": 200}	a143bea8-d8bc-4bf2-994e-3f51470aa803	\N	{}
4f7c951d-3071-4dc6-afbc-f4b50884a363	product-images	products/prod-752w7v.mov	\N	2026-04-27 18:28:08.618054+00	2026-04-27 18:28:08.618054+00	2026-04-27 18:28:08.618054+00	{"eTag": "\\"6bd13376d7c533f52ca51ba7c0843c44-10\\"", "size": 51479826, "mimetype": "video/quicktime", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T18:28:08.000Z", "contentLength": 51479826, "httpStatusCode": 200}	8ae193e0-8c85-49c8-b79c-d785855000f9	\N	{}
5e2dc03b-fb1a-4be4-beb7-34d741765c89	product-images	products/prod-6nug3bc.png	\N	2026-04-27 18:31:01.122461+00	2026-04-27 18:31:01.122461+00	2026-04-27 18:31:01.122461+00	{"eTag": "\\"bf41093428ebfea0da3f1214c00a6731-2\\"", "size": 8357854, "mimetype": "image/png", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T18:31:01.000Z", "contentLength": 8357854, "httpStatusCode": 200}	e58eea80-6847-457b-bd04-a7dd5e67f950	\N	{}
f862918b-2c05-401e-9b44-bbb0dee38580	product-images	products/prod-97lb3.png	\N	2026-04-27 18:54:57.358438+00	2026-04-27 18:54:57.358438+00	2026-04-27 18:54:57.358438+00	{"eTag": "\\"358f86cd8955d92cc9ce1e0b9b74200a-2\\"", "size": 8371687, "mimetype": "image/png", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T18:54:58.000Z", "contentLength": 8371687, "httpStatusCode": 200}	9b6d00e9-1609-4ee4-8ea9-20b39ec7fe83	\N	{}
3c168283-1af5-4e23-a142-893013a0bb5b	product-images	products/prod-yufa9c.mov	\N	2026-04-27 18:31:25.766626+00	2026-04-27 18:31:25.766626+00	2026-04-27 18:31:25.766626+00	{"eTag": "\\"0c500c7a81093b91933b4fd60c92da28-10\\"", "size": 48734935, "mimetype": "video/quicktime", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T18:31:25.000Z", "contentLength": 48734935, "httpStatusCode": 200}	608b649b-27e1-422c-ab05-398fbf2f201e	\N	{}
ee6d4b12-e461-4acf-bfbd-91ce2722bea1	product-images	products/prod-86d4zs.png	\N	2026-04-27 18:31:51.93167+00	2026-04-27 18:31:51.93167+00	2026-04-27 18:31:51.93167+00	{"eTag": "\\"0a9620695a397b945aee9a04ceb75557-2\\"", "size": 8562895, "mimetype": "image/png", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T18:31:52.000Z", "contentLength": 8562895, "httpStatusCode": 200}	2c0174da-ec68-46f4-9c55-9fbe3bbcb926	\N	{}
5cc74898-d90c-47ca-9362-05dd38c722a8	product-images	products/prod-h0p2dd.png	\N	2026-04-27 18:57:06.648044+00	2026-04-27 18:57:06.648044+00	2026-04-27 18:57:06.648044+00	{"eTag": "\\"408618f0a5a493f7235cce9d5cceb2be-2\\"", "size": 9014169, "mimetype": "image/png", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T18:57:07.000Z", "contentLength": 9014169, "httpStatusCode": 200}	715ff845-afda-4c80-bdf4-b059563c97c8	\N	{}
1a521ea1-282b-4e08-a3db-df07c73582f2	product-images	products/prod-a72ooh.mov	\N	2026-04-27 18:32:20.927425+00	2026-04-27 18:32:20.927425+00	2026-04-27 18:32:20.927425+00	{"eTag": "\\"da59eaa0689be72e1b9b7d00a9d12af7-10\\"", "size": 49705991, "mimetype": "video/quicktime", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T18:32:20.000Z", "contentLength": 49705991, "httpStatusCode": 200}	fa96bdef-c590-4fc8-a82d-eff8de68ace6	\N	{}
e530adb4-dc55-411a-8d2f-9596accb2fc0	product-images	products/prod-b64gn.mov	\N	2026-04-27 18:57:38.63076+00	2026-04-27 18:57:38.63076+00	2026-04-27 18:57:38.63076+00	{"eTag": "\\"449e0597499387256c7e5ca978a3d363-10\\"", "size": 48937748, "mimetype": "video/quicktime", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T18:57:38.000Z", "contentLength": 48937748, "httpStatusCode": 200}	e13d8408-1bbd-451d-a935-4a06fea42f94	\N	{}
fc3135af-15e5-4939-99bd-f66fa639a923	product-images	products/prod-4ff2m.png	\N	2026-04-27 18:59:20.395495+00	2026-04-27 18:59:20.395495+00	2026-04-27 18:59:20.395495+00	{"eTag": "\\"52e1bfea26d6eaa1f7eea939ce982072-2\\"", "size": 8640219, "mimetype": "image/png", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T18:59:21.000Z", "contentLength": 8640219, "httpStatusCode": 200}	2a7f2644-eeca-4a46-b4b4-9d94f0da9f46	\N	{}
ecdf70ab-459b-4561-87e6-cd42f4ab7422	product-images	products/prod-ggadfp.mov	\N	2026-04-27 18:59:46.867251+00	2026-04-27 18:59:46.867251+00	2026-04-27 18:59:46.867251+00	{"eTag": "\\"77688274c50881833fa614b840cfe86c-10\\"", "size": 48207525, "mimetype": "video/quicktime", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T18:59:46.000Z", "contentLength": 48207525, "httpStatusCode": 200}	ff93d56e-4876-42f7-baa3-bcfc5a318738	\N	{}
98304f86-b38c-455a-898d-98bd12d1bed1	product-images	products/prod-yhj52m.png	\N	2026-04-27 19:19:47.357794+00	2026-04-27 19:19:47.357794+00	2026-04-27 19:19:47.357794+00	{"eTag": "\\"eebca115f098ec954e6b88985cf28454-2\\"", "size": 7855154, "mimetype": "image/png", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T19:19:47.000Z", "contentLength": 7855154, "httpStatusCode": 200}	440f89c1-22a3-4427-a3c0-33692ddd15c5	\N	{}
35fe0450-89de-4c20-9367-9f349b9f9fb9	product-images	products/prod-1oets.mov	\N	2026-04-27 19:21:53.576292+00	2026-04-27 19:21:53.576292+00	2026-04-27 19:21:53.576292+00	{"eTag": "\\"eb9fc542e13a9372dadf74e9e8491e03-9\\"", "size": 44595673, "mimetype": "video/quicktime", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T19:21:53.000Z", "contentLength": 44595673, "httpStatusCode": 200}	12412345-4009-46bc-a93a-2dfb763ba9b3	\N	{}
a8818504-4b3d-44da-ac20-245eade8122d	product-images	products/prod-2m98x.mov	\N	2026-04-27 19:20:08.394783+00	2026-04-27 19:20:08.394783+00	2026-04-27 19:20:08.394783+00	{"eTag": "\\"6065099e4b7dc689a529a858d5d3b2d7-7\\"", "size": 35972350, "mimetype": "video/quicktime", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T19:20:08.000Z", "contentLength": 35972350, "httpStatusCode": 200}	f317c194-62e2-468c-bdf6-9b923cdb98d4	\N	{}
be437c49-2e18-42ae-b5a3-270e17caf691	product-images	products/prod-aq46ly.png	\N	2026-04-27 19:21:32.768777+00	2026-04-27 19:21:32.768777+00	2026-04-27 19:21:32.768777+00	{"eTag": "\\"601078d477b4ede9133f43fb76c5d09f-2\\"", "size": 8399048, "mimetype": "image/png", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T19:21:33.000Z", "contentLength": 8399048, "httpStatusCode": 200}	3ea7ccaf-a404-40b2-ba3f-012f46c6e401	\N	{}
503aea27-c9be-4810-9651-3c72d78c4156	product-images	products/prod-r87k4.png	\N	2026-04-27 19:27:34.449021+00	2026-04-27 19:27:34.449021+00	2026-04-27 19:27:34.449021+00	{"eTag": "\\"6eb83130bf7a774b8b5ab8b1f341e792-2\\"", "size": 9865879, "mimetype": "image/png", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T19:27:35.000Z", "contentLength": 9865879, "httpStatusCode": 200}	8963bb2e-0bc0-4101-be0a-85f92b5f7552	\N	{}
862be65d-3eaa-4f0a-82cc-a8e6691fd78d	product-images	products/prod-j7ilis.png	\N	2026-04-27 19:28:01.307482+00	2026-04-27 19:28:01.307482+00	2026-04-27 19:28:01.307482+00	{"eTag": "\\"6ed941ea96163286e9001c78d322a27b-2\\"", "size": 8943906, "mimetype": "image/png", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T19:28:01.000Z", "contentLength": 8943906, "httpStatusCode": 200}	8f989738-7663-47f6-a719-cb670176dfc4	\N	{}
5ba57b97-fe19-409c-ae74-db208b3fee33	product-images	products/prod-fbhc1h.png	\N	2026-04-27 19:28:57.558326+00	2026-04-27 19:28:57.558326+00	2026-04-27 19:28:57.558326+00	{"eTag": "\\"b7891fad59308b3df7a949bbd1b08461-3\\"", "size": 10684216, "mimetype": "image/png", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T19:28:58.000Z", "contentLength": 10684216, "httpStatusCode": 200}	ae5a190f-2b69-4352-877e-78d1430015d6	\N	{}
38d18b37-7f69-4dce-a29b-d42fad642778	product-images	products/prod-yofta.jpeg	\N	2026-04-27 20:04:30.497958+00	2026-04-27 20:04:30.497958+00	2026-04-27 20:04:30.497958+00	{"eTag": "\\"14bdb15a767d8c6532f18d22c28c84c0\\"", "size": 206960, "mimetype": "image/jpeg", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T20:04:31.000Z", "contentLength": 206960, "httpStatusCode": 200}	1491b033-cc9e-402b-9cc2-9a1d56379833	\N	{}
cd6652d5-6fab-40d8-9da7-c9444f731c47	product-images	products/prod-6loah.jpeg	\N	2026-04-27 20:04:41.211572+00	2026-04-27 20:04:41.211572+00	2026-04-27 20:04:41.211572+00	{"eTag": "\\"2514e70dc595eb90010b514963b0a87c\\"", "size": 229855, "mimetype": "image/jpeg", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T20:04:42.000Z", "contentLength": 229855, "httpStatusCode": 200}	1c70c2cf-800d-4d14-a24f-b31db4eb5f22	\N	{}
c522166e-4789-4cdb-a4d9-6da5dcb3f4f6	product-images	products/prod-qw9b29.jpeg	\N	2026-04-27 20:07:00.978328+00	2026-04-27 20:07:00.978328+00	2026-04-27 20:07:00.978328+00	{"eTag": "\\"1e40b69a39f5feeedeb9d55b53845f5c\\"", "size": 264026, "mimetype": "image/jpeg", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T20:07:01.000Z", "contentLength": 264026, "httpStatusCode": 200}	46f5d658-a93d-4275-ab14-89c19d7d0318	\N	{}
08c697da-cbea-4165-af13-df5803e61741	product-images	products/prod-d6h2ar.png	\N	2026-04-27 20:07:53.38584+00	2026-04-27 20:07:53.38584+00	2026-04-27 20:07:53.38584+00	{"eTag": "\\"0bc26f03e30645e73b58d6f73b2d26ed-2\\"", "size": 9393463, "mimetype": "image/png", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T20:07:54.000Z", "contentLength": 9393463, "httpStatusCode": 200}	62398031-3896-420f-9256-875d1d315ff6	\N	{}
31b70419-8b02-4c59-9426-ad5230ee0194	product-images	products/prod-2mpgdi.mov	\N	2026-04-27 20:17:15.960918+00	2026-04-27 20:17:15.960918+00	2026-04-27 20:17:15.960918+00	{"eTag": "\\"7bce0d9b9393a47cb781eaf382746eaf-7\\"", "size": 32304345, "mimetype": "video/quicktime", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T20:17:16.000Z", "contentLength": 32304345, "httpStatusCode": 200}	48d82ca0-f057-4792-8f39-ce49fb9a0b03	\N	{}
27679ad8-276c-4132-95aa-f869a5e972b3	product-images	products/prod-gsu568.jpeg	\N	2026-04-27 20:20:37.573068+00	2026-04-27 20:20:37.573068+00	2026-04-27 20:20:37.573068+00	{"eTag": "\\"2bde958816842088a1fd3e825edd5403\\"", "size": 93577, "mimetype": "image/jpeg", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T20:20:38.000Z", "contentLength": 93577, "httpStatusCode": 200}	7e83f3fa-591e-46e5-85f1-28dd7f4edfaf	\N	{}
28ebbfdf-dbc9-4b8c-a98f-092464b30c02	product-images	products/prod-owoxt.mov	\N	2026-04-27 20:20:59.147953+00	2026-04-27 20:20:59.147953+00	2026-04-27 20:20:59.147953+00	{"eTag": "\\"cc02077c079cbf67b93e6ac7642d0b66-9\\"", "size": 45601183, "mimetype": "video/quicktime", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T20:20:59.000Z", "contentLength": 45601183, "httpStatusCode": 200}	c8304ccb-04bf-4d33-adb3-b3470b661d34	\N	{}
5acf10d0-4dd7-402a-b80d-acae4cb679d7	product-images	products/prod-7dlsjg.jpeg	\N	2026-04-27 20:22:24.428231+00	2026-04-27 20:22:24.428231+00	2026-04-27 20:22:24.428231+00	{"eTag": "\\"ae7ce68c5d24ec7d710f853708977ebd\\"", "size": 93161, "mimetype": "image/jpeg", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T20:22:25.000Z", "contentLength": 93161, "httpStatusCode": 200}	5ee1929d-179a-41b4-8112-2f4f71950629	\N	{}
35f1e408-3021-4cc2-aff2-1e340ea9521f	product-images	products/prod-u1fk2.png	\N	2026-04-27 20:22:50.47277+00	2026-04-27 20:22:50.47277+00	2026-04-27 20:22:50.47277+00	{"eTag": "\\"bbfc075dc3c1acbd3920f414a2e43274-2\\"", "size": 10322835, "mimetype": "image/png", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T20:22:51.000Z", "contentLength": 10322835, "httpStatusCode": 200}	ee57fb26-eb02-425b-a40d-b48172d83742	\N	{}
086f75c8-4b6a-4594-8bc1-03416cbf4dc6	product-images	products/prod-rs00fd.png	\N	2026-04-27 20:24:21.338186+00	2026-04-27 20:24:21.338186+00	2026-04-27 20:24:21.338186+00	{"eTag": "\\"c8e21c1ea8a1ef7175ed237ba8c8d773\\"", "size": 1185832, "mimetype": "image/png", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T20:24:22.000Z", "contentLength": 1185832, "httpStatusCode": 200}	c3c5f74c-9227-4694-9e1c-4582e40830d3	\N	{}
0815f7cb-b083-4a34-ac5c-8d0423f023d2	product-images	products/prod-ns8ucw.mp4	\N	2026-04-27 20:24:41.70595+00	2026-04-27 20:24:41.70595+00	2026-04-27 20:24:41.70595+00	{"eTag": "\\"991d7a3d8713f57e98e729d3066ddee6-2\\"", "size": 7488061, "mimetype": "video/mp4", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T20:24:42.000Z", "contentLength": 7488061, "httpStatusCode": 200}	d62f0563-a7bf-4a65-95a5-33313a817480	\N	{}
c746a88a-df7f-4584-a5a3-fac6332f75ea	product-images	products/prod-fh1kkj.png	\N	2026-04-27 20:28:41.286804+00	2026-04-27 20:28:41.286804+00	2026-04-27 20:28:41.286804+00	{"eTag": "\\"26ec8e714f9e788d64b0467bd283381c\\"", "size": 2860820, "mimetype": "image/png", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T20:28:42.000Z", "contentLength": 2860820, "httpStatusCode": 200}	71152d3f-41fd-4cf2-8569-3fa0ea551749	\N	{}
696a35a9-b8b6-43f5-ad52-e5b051b2dcb0	product-images	products/prod-gi43mk.mp4	\N	2026-04-27 20:32:40.295878+00	2026-04-27 20:32:40.295878+00	2026-04-27 20:32:40.295878+00	{"eTag": "\\"6237b1bcbe4d0c39cb8f5b61545403c9-2\\"", "size": 6457479, "mimetype": "video/mp4", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T20:32:41.000Z", "contentLength": 6457479, "httpStatusCode": 200}	f0feffa6-02f6-4614-a364-98700ef170a2	\N	{}
863d204e-4fe1-41c6-b0c8-fe6cbd6725ad	product-images	products/prod-xyuk2x.png	\N	2026-04-27 20:39:10.319532+00	2026-04-27 20:39:10.319532+00	2026-04-27 20:39:10.319532+00	{"eTag": "\\"ec69db7aefda82e4696c06ea093efa1e\\"", "size": 1825308, "mimetype": "image/png", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T20:39:11.000Z", "contentLength": 1825308, "httpStatusCode": 200}	78cb4789-e94e-4fdf-bcb7-1d8da9f8c8c1	\N	{}
d41798de-fb94-4c88-9361-488793d4194a	product-images	products/prod-8gju7.png	\N	2026-04-27 20:26:37.027+00	2026-04-27 20:26:37.027+00	2026-04-27 20:26:37.027+00	{"eTag": "\\"2fcc9d7c9245b50d1909feddb43e0b49\\"", "size": 1298048, "mimetype": "image/png", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T20:26:37.000Z", "contentLength": 1298048, "httpStatusCode": 200}	075208bd-4c2d-4e8e-8c16-e01c7decf7f9	\N	{}
6cf020a4-8a79-4ea4-bb6d-a25d8bedbb04	product-images	products/prod-nxbb6.mp4	\N	2026-04-27 20:30:38.029031+00	2026-04-27 20:30:38.029031+00	2026-04-27 20:30:38.029031+00	{"eTag": "\\"43dbd9feb2e0bd20453baf82353f8813-2\\"", "size": 5752325, "mimetype": "video/mp4", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T20:30:38.000Z", "contentLength": 5752325, "httpStatusCode": 200}	3efd3020-db6e-4834-92c2-f1379b5d8713	\N	{}
d1add453-e2cb-43c8-9565-40277beaa2b4	product-images	products/prod-fftd0l.mp4	\N	2026-04-27 20:26:46.037933+00	2026-04-27 20:26:46.037933+00	2026-04-27 20:26:46.037933+00	{"eTag": "\\"54d59cd4e2cb181550239a6e2e541586\\"", "size": 5065020, "mimetype": "video/mp4", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T20:26:46.000Z", "contentLength": 5065020, "httpStatusCode": 200}	e4462770-d6f4-4467-a3fc-787b1a9eb09e	\N	{}
bb739409-749d-40f8-8714-37010b6d9c5c	product-images	products/prod-3gmgh8.mov	\N	2026-04-27 20:47:01.902062+00	2026-04-27 20:47:01.902062+00	2026-04-27 20:47:01.902062+00	{"eTag": "\\"e7b5618dc986fec155ee5b40a36fca3e-7\\"", "size": 35315942, "mimetype": "video/quicktime", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T20:47:02.000Z", "contentLength": 35315942, "httpStatusCode": 200}	fb23f0e0-204f-4a91-a638-44e94fb41429	\N	{}
d2499e49-2182-4c38-a88a-2521ea3d8dfc	product-images	products/prod-qmr01q.mp4	\N	2026-04-27 20:28:49.108506+00	2026-04-27 20:28:49.108506+00	2026-04-27 20:28:49.108506+00	{"eTag": "\\"01019c3ef06ad6e4672f7336d89e9de4\\"", "size": 4646314, "mimetype": "video/mp4", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T20:28:49.000Z", "contentLength": 4646314, "httpStatusCode": 200}	56de49ac-bfaf-4216-82e7-8736a54104f4	\N	{}
53865024-f8f4-418f-a2a3-bb8e37145087	product-images	products/prod-ewqk4q.png	\N	2026-04-27 20:30:29.487453+00	2026-04-27 20:30:29.487453+00	2026-04-27 20:30:29.487453+00	{"eTag": "\\"fd28d0da914ede2ab4a0a4fa04c2ed80\\"", "size": 1256079, "mimetype": "image/png", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T20:30:30.000Z", "contentLength": 1256079, "httpStatusCode": 200}	62e9b356-8c99-4482-ac07-d89542be2199	\N	{}
63b4fb7a-fc6d-4209-a598-e1acb40edd9c	product-images	products/prod-xukqrr.png	\N	2026-04-27 20:32:31.818326+00	2026-04-27 20:32:31.818326+00	2026-04-27 20:32:31.818326+00	{"eTag": "\\"9f8a879bc281017c6529cfe8334f5cdd\\"", "size": 1212675, "mimetype": "image/png", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T20:32:32.000Z", "contentLength": 1212675, "httpStatusCode": 200}	8b919306-50da-4b73-813c-8eddfd4aae3c	\N	{}
50e44aff-a2cb-4ddc-9b73-1707a1e56d86	product-images	products/prod-0dnt3b.png	\N	2026-04-27 20:34:25.370893+00	2026-04-27 20:34:25.370893+00	2026-04-27 20:34:25.370893+00	{"eTag": "\\"dadd5b9f7269ae5e5f8b2c041c938791\\"", "size": 1672609, "mimetype": "image/png", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T20:34:26.000Z", "contentLength": 1672609, "httpStatusCode": 200}	ab1218ee-4e7f-49ce-8fc0-0dc8da892941	\N	{}
dc221835-a9cb-4050-ab8b-3ef0f8fb6625	product-images	products/prod-i3ok2c.png	\N	2026-04-27 20:35:55.835009+00	2026-04-27 20:35:55.835009+00	2026-04-27 20:35:55.835009+00	{"eTag": "\\"094b4c1c3566f1b5adc3c67a971693bf\\"", "size": 1820692, "mimetype": "image/png", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T20:35:56.000Z", "contentLength": 1820692, "httpStatusCode": 200}	4d0846a0-0f98-4aa3-90ce-f47065200e5d	\N	{}
ee76abc0-d53d-4895-880a-d01b772c4021	product-images	products/prod-xbb0fv.jpeg	\N	2026-04-27 20:42:36.210782+00	2026-04-27 20:42:36.210782+00	2026-04-27 20:42:36.210782+00	{"eTag": "\\"f6c80504639dba3cb21fff0cc4f8f973\\"", "size": 103954, "mimetype": "image/jpeg", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T20:42:37.000Z", "contentLength": 103954, "httpStatusCode": 200}	574e22eb-7bb9-441b-bb34-1f87d00c9ff9	\N	{}
8c41b15b-8416-4ed9-a39c-dd6e045f12f9	product-images	products/prod-rhwpo8.mov	\N	2026-04-27 20:42:57.816058+00	2026-04-27 20:42:57.816058+00	2026-04-27 20:42:57.816058+00	{"eTag": "\\"99bca8ead52a713b5e93cbb0b345b77b-7\\"", "size": 35492435, "mimetype": "video/quicktime", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T20:42:58.000Z", "contentLength": 35492435, "httpStatusCode": 200}	1c1121c7-ef00-4b89-ac00-794c75245347	\N	{}
b41ecf9d-6ed9-4927-b105-79d286b6a3eb	product-images	products/prod-7idlka.mov	\N	2026-04-27 20:44:54.337494+00	2026-04-27 20:44:54.337494+00	2026-04-27 20:44:54.337494+00	{"eTag": "\\"6f18a3d4b57e70076d348c3ebeb0890f-7\\"", "size": 34595890, "mimetype": "video/quicktime", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T20:44:54.000Z", "contentLength": 34595890, "httpStatusCode": 200}	dbed069c-058f-4031-a134-adf88346fa99	\N	{}
904e4ce2-f4c6-4a1d-8e7a-064ebfac1646	product-images	products/prod-b4iox.jpeg	\N	2026-04-27 20:48:26.867824+00	2026-04-27 20:48:26.867824+00	2026-04-27 20:48:26.867824+00	{"eTag": "\\"e96c973cb9f89002f9631b3c8d70984f\\"", "size": 98121, "mimetype": "image/jpeg", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T20:48:27.000Z", "contentLength": 98121, "httpStatusCode": 200}	04587771-b6a4-487f-ad86-4e7ce87c9c59	\N	{}
8bd1dbd8-5cb8-4de2-8897-4d6e081e7417	product-images	products/prod-8mypnl.jpeg	\N	2026-04-27 20:51:41.268637+00	2026-04-27 20:51:41.268637+00	2026-04-27 20:51:41.268637+00	{"eTag": "\\"e6389e87cdd58b58e50a779af1ff897c\\"", "size": 135636, "mimetype": "image/jpeg", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T20:51:42.000Z", "contentLength": 135636, "httpStatusCode": 200}	90d08c6c-20d2-4134-a75b-a08181aceda8	\N	{}
d48d1c3c-ad90-40ec-a2c6-15f0fda0a857	product-images	products/prod-wos5tr.mov	\N	2026-04-27 20:52:01.019964+00	2026-04-27 20:52:01.019964+00	2026-04-27 20:52:01.019964+00	{"eTag": "\\"3feb2ed4d8730af8f6235ef1cd41676c-7\\"", "size": 31907759, "mimetype": "video/quicktime", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T20:52:01.000Z", "contentLength": 31907759, "httpStatusCode": 200}	800df210-019a-4788-8f3f-efb5f0ea7087	\N	{}
b072c234-1685-4a95-bf47-2224e2c5634b	product-images	products/prod-ovnrne.mp4	\N	2026-04-27 20:34:34.091661+00	2026-04-27 20:34:34.091661+00	2026-04-27 20:34:34.091661+00	{"eTag": "\\"7281353d460079968f699fab9b696fa5\\"", "size": 3886544, "mimetype": "video/mp4", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T20:34:34.000Z", "contentLength": 3886544, "httpStatusCode": 200}	2b0e24dd-0b74-49ef-b97d-e9795fbd1667	\N	{}
ba2ce71b-a358-4933-8868-cb8579a35949	product-images	products/prod-gsrw9.mp4	\N	2026-04-27 20:36:06.397192+00	2026-04-27 20:36:06.397192+00	2026-04-27 20:36:06.397192+00	{"eTag": "\\"ed0b6aa32a6e75391b661c50c66b80d2-2\\"", "size": 7194470, "mimetype": "video/mp4", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T20:36:07.000Z", "contentLength": 7194470, "httpStatusCode": 200}	5c758419-500f-4329-85a9-2e9c6e0dad25	\N	{}
c6dffc62-1d13-4401-a3f2-99e0366982ec	product-images	products/prod-g4roqu.png	\N	2026-04-27 20:37:32.850025+00	2026-04-27 20:37:32.850025+00	2026-04-27 20:37:32.850025+00	{"eTag": "\\"00bb64d4aafc7c6ac1252e39892d6d99\\"", "size": 1849437, "mimetype": "image/png", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T20:37:33.000Z", "contentLength": 1849437, "httpStatusCode": 200}	7896fcba-11ac-4189-b4ac-4c1145a3db4f	\N	{}
99e2f523-c396-4772-a642-d1a2c1d23e58	product-images	products/prod-565n7b.mp4	\N	2026-04-27 20:37:43.20453+00	2026-04-27 20:37:43.20453+00	2026-04-27 20:37:43.20453+00	{"eTag": "\\"8c08098b718f8f9b0fa1c09f63dfba9d-3\\"", "size": 12353095, "mimetype": "video/mp4", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T20:37:43.000Z", "contentLength": 12353095, "httpStatusCode": 200}	299ca82b-05a9-42d4-aa84-496bfae903d4	\N	{}
8c641f58-6532-495c-b25b-e39302728e45	product-images	products/prod-go74jk.mp4	\N	2026-04-27 20:39:19.385231+00	2026-04-27 20:39:19.385231+00	2026-04-27 20:39:19.385231+00	{"eTag": "\\"84c04f9dabf6167be756fcc764fa73d8-3\\"", "size": 12027979, "mimetype": "video/mp4", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T20:39:19.000Z", "contentLength": 12027979, "httpStatusCode": 200}	d73b5ea8-f3de-48ab-a8bd-c8dfc8d69203	\N	{}
29e3e478-727a-4990-9963-d4c30b9a0aa2	product-images	products/prod-y8kfh.png	\N	2026-04-27 20:40:54.889917+00	2026-04-27 20:40:54.889917+00	2026-04-27 20:40:54.889917+00	{"eTag": "\\"752e45f99657095c4fcd541bee5486e8\\"", "size": 1818532, "mimetype": "image/png", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T20:40:55.000Z", "contentLength": 1818532, "httpStatusCode": 200}	d0734078-ffde-44f4-82ee-928949f22fe0	\N	{}
3bdf4ea7-e4e4-4832-af14-3fca5a4f50db	product-images	products/prod-m8lfanp.mp4	\N	2026-04-27 20:41:03.933249+00	2026-04-27 20:41:03.933249+00	2026-04-27 20:41:03.933249+00	{"eTag": "\\"e1fb4608a491d98fa1664262a35f8f5b-3\\"", "size": 10663674, "mimetype": "video/mp4", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T20:41:04.000Z", "contentLength": 10663674, "httpStatusCode": 200}	cde1dc5f-af2b-4aa8-85ca-8a1627f0fd3e	\N	{}
6f489c6f-8fb0-4b73-8941-29c568ae7590	product-images	products/prod-9upeh.jpeg	\N	2026-04-27 20:44:35.170441+00	2026-04-27 20:44:35.170441+00	2026-04-27 20:44:35.170441+00	{"eTag": "\\"3c50153a8a7fa4b41fcbacb2c2566e29\\"", "size": 113573, "mimetype": "image/jpeg", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T20:44:36.000Z", "contentLength": 113573, "httpStatusCode": 200}	088933ba-623f-4646-b538-a40f9ba595a8	\N	{}
cf0c3bf3-0057-496f-8d7b-8d3482cd9b6c	product-images	products/prod-zwps89.jpeg	\N	2026-04-27 20:46:33.831448+00	2026-04-27 20:46:33.831448+00	2026-04-27 20:46:33.831448+00	{"eTag": "\\"73b8b172e6f18a183fb07d6a52cb37de\\"", "size": 114716, "mimetype": "image/jpeg", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T20:46:34.000Z", "contentLength": 114716, "httpStatusCode": 200}	e91d852e-b897-4366-8d00-f04c10a58ed3	\N	{}
1c751d58-7700-43cd-8254-25868aba6090	product-images	products/prod-5kxfu.mov	\N	2026-04-27 20:48:49.393889+00	2026-04-27 20:48:49.393889+00	2026-04-27 20:48:49.393889+00	{"eTag": "\\"5a4c8e45e1e358a0fa493fbbbbb89b94-7\\"", "size": 32652605, "mimetype": "video/quicktime", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T20:48:49.000Z", "contentLength": 32652605, "httpStatusCode": 200}	28563292-c84f-4f71-831b-80928e39fe1d	\N	{}
1c25579f-7348-4e58-b669-6c9809183ee9	product-images	products/prod-tq2ret.jpeg	\N	2026-04-27 20:52:36.934703+00	2026-04-27 20:52:36.934703+00	2026-04-27 20:52:36.934703+00	{"eTag": "\\"48a988d71a7bd0bb05d929215ecba84a\\"", "size": 132049, "mimetype": "image/jpeg", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T20:52:37.000Z", "contentLength": 132049, "httpStatusCode": 200}	2f1970e4-c763-4c46-bc8a-35e652995538	\N	{}
954eae07-a82c-4ced-ab82-0c2768357f40	product-images	products/prod-0ajeck.mov	\N	2026-04-27 20:52:52.153203+00	2026-04-27 20:52:52.153203+00	2026-04-27 20:52:52.153203+00	{"eTag": "\\"302aa8482b923de48cda76896e21c6b6-5\\"", "size": 24972305, "mimetype": "video/quicktime", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T20:52:52.000Z", "contentLength": 24972305, "httpStatusCode": 200}	a10df276-9f67-413d-b7c2-07c8e058952d	\N	{}
ad1163cf-df55-4011-9fe8-5713de9e6ce4	product-images	products/prod-infr5k.jpeg	\N	2026-04-27 20:55:51.612246+00	2026-04-27 20:55:51.612246+00	2026-04-27 20:55:51.612246+00	{"eTag": "\\"2df0feb9a53131314f7764a89b111c36\\"", "size": 108008, "mimetype": "image/jpeg", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T20:55:52.000Z", "contentLength": 108008, "httpStatusCode": 200}	00396273-f760-4ddf-89e7-1d39ed723d51	\N	{}
b2b4fde1-25a6-4b52-bb69-c473af96d10a	product-images	products/prod-5nm8bb.jpeg	\N	2026-04-27 20:58:42.238694+00	2026-04-27 20:58:42.238694+00	2026-04-27 20:58:42.238694+00	{"eTag": "\\"58dc6f6f4848d8a42eec071705cd0043\\"", "size": 95683, "mimetype": "image/jpeg", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T20:58:43.000Z", "contentLength": 95683, "httpStatusCode": 200}	782b018c-7450-421a-a600-b0d88400854d	\N	{}
8da81a84-9c78-40c9-aad8-8040b9d30275	product-images	products/prod-v90oz.jpeg	\N	2026-04-27 21:01:26.184069+00	2026-04-27 21:01:26.184069+00	2026-04-27 21:01:26.184069+00	{"eTag": "\\"2ff9a3aa59e39b8ced22b20bb3d90459\\"", "size": 120486, "mimetype": "image/jpeg", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T21:01:27.000Z", "contentLength": 120486, "httpStatusCode": 200}	ecf0b171-5445-4860-8ac6-fb37a1819477	\N	{}
42a31dc2-26f3-4d28-8e59-8611c54d3988	product-images	products/prod-t1q6pe.jpeg	\N	2026-04-27 21:07:32.430962+00	2026-04-27 21:07:32.430962+00	2026-04-27 21:07:32.430962+00	{"eTag": "\\"5f0538095c315f87de13cdb71c76d7a3\\"", "size": 93459, "mimetype": "image/jpeg", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T21:07:33.000Z", "contentLength": 93459, "httpStatusCode": 200}	a4f29b22-4bf3-4104-a1cb-f61189fe9c87	\N	{}
a6d1033e-8116-45d4-9ce4-a5cf72d48653	product-images	products/prod-8ji6rc.jpeg	\N	2026-04-27 21:14:41.629053+00	2026-04-27 21:14:41.629053+00	2026-04-27 21:14:41.629053+00	{"eTag": "\\"3f0eda99c1901a41c8f986ffbdb9aaaf\\"", "size": 127455, "mimetype": "image/jpeg", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T21:14:42.000Z", "contentLength": 127455, "httpStatusCode": 200}	5c72a593-f8d4-42c0-b33f-f69a155e190a	\N	{}
1ef9242b-3a5b-4753-9dba-bee4e02ca529	product-images	products/prod-veaamg.mov	\N	2026-04-27 21:15:03.159116+00	2026-04-27 21:15:03.159116+00	2026-04-27 21:15:03.159116+00	{"eTag": "\\"4cd39defcc115c55a2287c320feea526-8\\"", "size": 38756797, "mimetype": "video/quicktime", "cacheControl": "max-age=3600", "lastModified": "2026-04-27T21:15:03.000Z", "contentLength": 38756797, "httpStatusCode": 200}	fd622522-b115-4eaf-9a27-494a7dabea37	\N	{}
dd8fff50-335d-479d-9f83-378a3bee7e6e	product-images	logos/logo-oc0uth.jpeg	\N	2026-06-22 17:47:27.512643+00	2026-06-22 17:47:27.512643+00	2026-06-22 17:47:27.512643+00	{"eTag": "\\"685dde3409de2d15e46928e55c79983d\\"", "size": 231811, "mimetype": "image/jpeg", "cacheControl": "max-age=3600", "lastModified": "2026-06-22T17:47:28.000Z", "contentLength": 231811, "httpStatusCode": 200}	88310abd-5018-4612-8ddb-4cb6dfc4d2dd	\N	{}
8572ad99-dcd5-4881-9a60-98b3682d93ed	product-images	logos/logo-vtj2vb.jpeg	\N	2026-06-22 18:12:18.255941+00	2026-06-22 18:12:18.255941+00	2026-06-22 18:12:18.255941+00	{"eTag": "\\"428614279725a060196672c8442a25cc\\"", "size": 111205, "mimetype": "image/jpeg", "cacheControl": "max-age=3600", "lastModified": "2026-06-22T18:12:19.000Z", "contentLength": 111205, "httpStatusCode": 200}	426e190d-ae23-464a-abcf-332886add523	\N	{}
b18fe804-b152-4638-807b-8af4beaca5b5	product-images	products/prod-oyj9to.png	\N	2026-06-23 05:20:39.652351+00	2026-06-23 05:20:39.652351+00	2026-06-23 05:20:39.652351+00	{"eTag": "\\"0585e463dc190bdc443f33adbdd32166\\"", "size": 624312, "mimetype": "image/png", "cacheControl": "max-age=3600", "lastModified": "2026-06-23T05:20:40.000Z", "contentLength": 624312, "httpStatusCode": 200}	a1ca71f1-4d48-4efa-9ccf-3a2504510789	\N	{}
f7041c36-7722-457b-84dc-e5fc55c4a3a2	product-images	banners/banner-9t8h5r.png	\N	2026-06-23 13:08:16.353896+00	2026-06-23 13:08:16.353896+00	2026-06-23 13:08:16.353896+00	{"eTag": "\\"0585e463dc190bdc443f33adbdd32166\\"", "size": 624312, "mimetype": "image/png", "cacheControl": "max-age=3600", "lastModified": "2026-06-23T13:08:17.000Z", "contentLength": 624312, "httpStatusCode": 200}	4d89a032-f55b-4b49-87f9-2fee8db05ce7	\N	{}
1737ee07-681f-4b95-ba63-e0ba8ea8cc7a	product-images	logos/logo-0ygcaa.png	\N	2026-06-23 13:08:29.881469+00	2026-06-23 13:08:29.881469+00	2026-06-23 13:08:29.881469+00	{"eTag": "\\"0585e463dc190bdc443f33adbdd32166\\"", "size": 624312, "mimetype": "image/png", "cacheControl": "max-age=3600", "lastModified": "2026-06-23T13:08:30.000Z", "contentLength": 624312, "httpStatusCode": 200}	207f1a79-549e-4e24-9496-f7e766bbcf61	\N	{}
8aa54e8b-474e-4d8d-b2e5-428251c40e17	product-images	products/prod-rw3la.png	\N	2026-06-23 13:10:14.906344+00	2026-06-23 13:10:14.906344+00	2026-06-23 13:10:14.906344+00	{"eTag": "\\"0585e463dc190bdc443f33adbdd32166\\"", "size": 624312, "mimetype": "image/png", "cacheControl": "max-age=3600", "lastModified": "2026-06-23T13:10:15.000Z", "contentLength": 624312, "httpStatusCode": 200}	2716f9a2-d4b4-43ca-a151-de73c4457af7	\N	{}
c552c9cc-2cb6-4f35-9c2c-4426cbc4f510	product-images	logos/logo-mrh2p7.png	\N	2026-06-23 13:16:24.400933+00	2026-06-23 13:16:24.400933+00	2026-06-23 13:16:24.400933+00	{"eTag": "\\"0585e463dc190bdc443f33adbdd32166\\"", "size": 624312, "mimetype": "image/png", "cacheControl": "max-age=3600", "lastModified": "2026-06-23T13:16:25.000Z", "contentLength": 624312, "httpStatusCode": 200}	b5b54cc1-fe7a-4d77-8d56-bbd6f2fc0b92	\N	{}
03c6fc13-758c-460e-a159-b3f4691d1802	product-images	banners/banner-ihg2n.png	\N	2026-06-23 13:16:30.552211+00	2026-06-23 13:16:30.552211+00	2026-06-23 13:16:30.552211+00	{"eTag": "\\"0585e463dc190bdc443f33adbdd32166\\"", "size": 624312, "mimetype": "image/png", "cacheControl": "max-age=3600", "lastModified": "2026-06-23T13:16:31.000Z", "contentLength": 624312, "httpStatusCode": 200}	de705f0c-87d7-414b-b84c-fde6299a8dfe	\N	{}
ec2820f2-61c8-45a7-beea-d4f562616d78	product-images	backgrounds/bg-rfana.png	\N	2026-06-23 13:16:38.771544+00	2026-06-23 13:16:38.771544+00	2026-06-23 13:16:38.771544+00	{"eTag": "\\"0585e463dc190bdc443f33adbdd32166\\"", "size": 624312, "mimetype": "image/png", "cacheControl": "max-age=3600", "lastModified": "2026-06-23T13:16:39.000Z", "contentLength": 624312, "httpStatusCode": 200}	bfe66f1b-893e-4208-af6f-4afec917f599	\N	{}
ff3078e8-078d-4291-bf88-e9f12b63d76a	product-images	logos/logo-pfsif9.png	\N	2026-06-23 13:23:42.826047+00	2026-06-23 13:23:42.826047+00	2026-06-23 13:23:42.826047+00	{"eTag": "\\"0585e463dc190bdc443f33adbdd32166\\"", "size": 624312, "mimetype": "image/png", "cacheControl": "max-age=3600", "lastModified": "2026-06-23T13:23:43.000Z", "contentLength": 624312, "httpStatusCode": 200}	b6da05f4-a349-42da-a4f6-eb5c0511a94b	\N	{}
86079789-3ea6-4c95-8957-eedd6f016df1	product-images	logos/logo-z3expg.jpeg	\N	2026-06-23 13:43:28.060547+00	2026-06-23 13:43:28.060547+00	2026-06-23 13:43:28.060547+00	{"eTag": "\\"685dde3409de2d15e46928e55c79983d\\"", "size": 231811, "mimetype": "image/jpeg", "cacheControl": "max-age=3600", "lastModified": "2026-06-23T13:43:28.000Z", "contentLength": 231811, "httpStatusCode": 200}	f4f54cd3-9aca-41e4-ad05-a2c9db7f4fc4	\N	{}
\.


--
-- Data for Name: s3_multipart_uploads; Type: TABLE DATA; Schema: storage; Owner: supabase_storage_admin
--

COPY storage.s3_multipart_uploads (id, in_progress_size, upload_signature, bucket_id, key, version, owner_id, created_at, user_metadata, metadata) FROM stdin;
\.


--
-- Data for Name: s3_multipart_uploads_parts; Type: TABLE DATA; Schema: storage; Owner: supabase_storage_admin
--

COPY storage.s3_multipart_uploads_parts (id, upload_id, size, part_number, bucket_id, key, etag, owner_id, version, created_at) FROM stdin;
\.


--
-- Data for Name: vector_indexes; Type: TABLE DATA; Schema: storage; Owner: supabase_storage_admin
--

COPY storage.vector_indexes (id, name, bucket_id, data_type, dimension, distance_metric, metadata_configuration, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: secrets; Type: TABLE DATA; Schema: vault; Owner: supabase_admin
--

COPY vault.secrets (id, name, description, secret, key_id, nonce, created_at, updated_at) FROM stdin;
\.


--
-- Name: refresh_tokens_id_seq; Type: SEQUENCE SET; Schema: auth; Owner: supabase_auth_admin
--

SELECT pg_catalog.setval('auth.refresh_tokens_id_seq', 1, false);


--
-- Name: bot_users_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.bot_users_id_seq', 2938, true);


--
-- Name: subscription_id_seq; Type: SEQUENCE SET; Schema: realtime; Owner: supabase_admin
--

SELECT pg_catalog.setval('realtime.subscription_id_seq', 1, false);


--
-- Name: mfa_amr_claims amr_id_pk; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.mfa_amr_claims
    ADD CONSTRAINT amr_id_pk PRIMARY KEY (id);


--
-- Name: audit_log_entries audit_log_entries_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.audit_log_entries
    ADD CONSTRAINT audit_log_entries_pkey PRIMARY KEY (id);


--
-- Name: custom_oauth_providers custom_oauth_providers_identifier_key; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.custom_oauth_providers
    ADD CONSTRAINT custom_oauth_providers_identifier_key UNIQUE (identifier);


--
-- Name: custom_oauth_providers custom_oauth_providers_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.custom_oauth_providers
    ADD CONSTRAINT custom_oauth_providers_pkey PRIMARY KEY (id);


--
-- Name: flow_state flow_state_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.flow_state
    ADD CONSTRAINT flow_state_pkey PRIMARY KEY (id);


--
-- Name: identities identities_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.identities
    ADD CONSTRAINT identities_pkey PRIMARY KEY (id);


--
-- Name: identities identities_provider_id_provider_unique; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.identities
    ADD CONSTRAINT identities_provider_id_provider_unique UNIQUE (provider_id, provider);


--
-- Name: instances instances_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.instances
    ADD CONSTRAINT instances_pkey PRIMARY KEY (id);


--
-- Name: mfa_amr_claims mfa_amr_claims_session_id_authentication_method_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.mfa_amr_claims
    ADD CONSTRAINT mfa_amr_claims_session_id_authentication_method_pkey UNIQUE (session_id, authentication_method);


--
-- Name: mfa_challenges mfa_challenges_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.mfa_challenges
    ADD CONSTRAINT mfa_challenges_pkey PRIMARY KEY (id);


--
-- Name: mfa_factors mfa_factors_last_challenged_at_key; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.mfa_factors
    ADD CONSTRAINT mfa_factors_last_challenged_at_key UNIQUE (last_challenged_at);


--
-- Name: mfa_factors mfa_factors_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.mfa_factors
    ADD CONSTRAINT mfa_factors_pkey PRIMARY KEY (id);


--
-- Name: oauth_authorizations oauth_authorizations_authorization_code_key; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.oauth_authorizations
    ADD CONSTRAINT oauth_authorizations_authorization_code_key UNIQUE (authorization_code);


--
-- Name: oauth_authorizations oauth_authorizations_authorization_id_key; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.oauth_authorizations
    ADD CONSTRAINT oauth_authorizations_authorization_id_key UNIQUE (authorization_id);


--
-- Name: oauth_authorizations oauth_authorizations_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.oauth_authorizations
    ADD CONSTRAINT oauth_authorizations_pkey PRIMARY KEY (id);


--
-- Name: oauth_client_states oauth_client_states_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.oauth_client_states
    ADD CONSTRAINT oauth_client_states_pkey PRIMARY KEY (id);


--
-- Name: oauth_clients oauth_clients_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.oauth_clients
    ADD CONSTRAINT oauth_clients_pkey PRIMARY KEY (id);


--
-- Name: oauth_consents oauth_consents_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.oauth_consents
    ADD CONSTRAINT oauth_consents_pkey PRIMARY KEY (id);


--
-- Name: oauth_consents oauth_consents_user_client_unique; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.oauth_consents
    ADD CONSTRAINT oauth_consents_user_client_unique UNIQUE (user_id, client_id);


--
-- Name: one_time_tokens one_time_tokens_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.one_time_tokens
    ADD CONSTRAINT one_time_tokens_pkey PRIMARY KEY (id);


--
-- Name: refresh_tokens refresh_tokens_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.refresh_tokens
    ADD CONSTRAINT refresh_tokens_pkey PRIMARY KEY (id);


--
-- Name: refresh_tokens refresh_tokens_token_unique; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.refresh_tokens
    ADD CONSTRAINT refresh_tokens_token_unique UNIQUE (token);


--
-- Name: saml_providers saml_providers_entity_id_key; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.saml_providers
    ADD CONSTRAINT saml_providers_entity_id_key UNIQUE (entity_id);


--
-- Name: saml_providers saml_providers_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.saml_providers
    ADD CONSTRAINT saml_providers_pkey PRIMARY KEY (id);


--
-- Name: saml_relay_states saml_relay_states_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.saml_relay_states
    ADD CONSTRAINT saml_relay_states_pkey PRIMARY KEY (id);


--
-- Name: schema_migrations schema_migrations_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.schema_migrations
    ADD CONSTRAINT schema_migrations_pkey PRIMARY KEY (version);


--
-- Name: sessions sessions_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.sessions
    ADD CONSTRAINT sessions_pkey PRIMARY KEY (id);


--
-- Name: sso_domains sso_domains_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.sso_domains
    ADD CONSTRAINT sso_domains_pkey PRIMARY KEY (id);


--
-- Name: sso_providers sso_providers_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.sso_providers
    ADD CONSTRAINT sso_providers_pkey PRIMARY KEY (id);


--
-- Name: users users_phone_key; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.users
    ADD CONSTRAINT users_phone_key UNIQUE (phone);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- Name: webauthn_challenges webauthn_challenges_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.webauthn_challenges
    ADD CONSTRAINT webauthn_challenges_pkey PRIMARY KEY (id);


--
-- Name: webauthn_credentials webauthn_credentials_pkey; Type: CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.webauthn_credentials
    ADD CONSTRAINT webauthn_credentials_pkey PRIMARY KEY (id);


--
-- Name: bot_users bot_users_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.bot_users
    ADD CONSTRAINT bot_users_pkey PRIMARY KEY (id);


--
-- Name: bot_users bot_users_telegram_id_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.bot_users
    ADD CONSTRAINT bot_users_telegram_id_key UNIQUE (telegram_id);


--
-- Name: brands brands_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.brands
    ADD CONSTRAINT brands_pkey PRIMARY KEY (id);


--
-- Name: categories categories_name_type_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.categories
    ADD CONSTRAINT categories_name_type_key UNIQUE (name, type);


--
-- Name: categories categories_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.categories
    ADD CONSTRAINT categories_pkey PRIMARY KEY (id);


--
-- Name: drivers drivers_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.drivers
    ADD CONSTRAINT drivers_pkey PRIMARY KEY (id);


--
-- Name: drivers drivers_telegram_id_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.drivers
    ADD CONSTRAINT drivers_telegram_id_key UNIQUE (telegram_id);


--
-- Name: integrated_chats integrated_chats_chat_id_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.integrated_chats
    ADD CONSTRAINT integrated_chats_chat_id_key UNIQUE (chat_id);


--
-- Name: integrated_chats integrated_chats_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.integrated_chats
    ADD CONSTRAINT integrated_chats_pkey PRIMARY KEY (id);


--
-- Name: meetup_workers meetup_workers_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.meetup_workers
    ADD CONSTRAINT meetup_workers_pkey PRIMARY KEY (id);


--
-- Name: meetup_workers meetup_workers_telegram_id_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.meetup_workers
    ADD CONSTRAINT meetup_workers_telegram_id_key UNIQUE (telegram_id);


--
-- Name: order_notifications order_notifications_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.order_notifications
    ADD CONSTRAINT order_notifications_pkey PRIMARY KEY (id);


--
-- Name: orders orders_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_pkey PRIMARY KEY (id);


--
-- Name: product_likes product_likes_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.product_likes
    ADD CONSTRAINT product_likes_pkey PRIMARY KEY (id);


--
-- Name: product_likes product_likes_product_id_user_telegram_id_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.product_likes
    ADD CONSTRAINT product_likes_product_id_user_telegram_id_key UNIQUE (product_id, user_telegram_id);


--
-- Name: product_prices product_prices_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.product_prices
    ADD CONSTRAINT product_prices_pkey PRIMARY KEY (id);


--
-- Name: products products_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_pkey PRIMARY KEY (id);


--
-- Name: shop_settings shop_settings_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.shop_settings
    ADD CONSTRAINT shop_settings_pkey PRIMARY KEY (id);


--
-- Name: messages messages_pkey; Type: CONSTRAINT; Schema: realtime; Owner: supabase_realtime_admin
--

ALTER TABLE ONLY realtime.messages
    ADD CONSTRAINT messages_pkey PRIMARY KEY (id, inserted_at);


--
-- Name: messages_2026_06_20 messages_2026_06_20_pkey; Type: CONSTRAINT; Schema: realtime; Owner: supabase_realtime_admin
--

ALTER TABLE ONLY realtime.messages_2026_06_20
    ADD CONSTRAINT messages_2026_06_20_pkey PRIMARY KEY (id, inserted_at);


--
-- Name: messages_2026_06_21 messages_2026_06_21_pkey; Type: CONSTRAINT; Schema: realtime; Owner: supabase_realtime_admin
--

ALTER TABLE ONLY realtime.messages_2026_06_21
    ADD CONSTRAINT messages_2026_06_21_pkey PRIMARY KEY (id, inserted_at);


--
-- Name: messages_2026_06_22 messages_2026_06_22_pkey; Type: CONSTRAINT; Schema: realtime; Owner: supabase_realtime_admin
--

ALTER TABLE ONLY realtime.messages_2026_06_22
    ADD CONSTRAINT messages_2026_06_22_pkey PRIMARY KEY (id, inserted_at);


--
-- Name: messages_2026_06_23 messages_2026_06_23_pkey; Type: CONSTRAINT; Schema: realtime; Owner: supabase_realtime_admin
--

ALTER TABLE ONLY realtime.messages_2026_06_23
    ADD CONSTRAINT messages_2026_06_23_pkey PRIMARY KEY (id, inserted_at);


--
-- Name: messages_2026_06_24 messages_2026_06_24_pkey; Type: CONSTRAINT; Schema: realtime; Owner: supabase_realtime_admin
--

ALTER TABLE ONLY realtime.messages_2026_06_24
    ADD CONSTRAINT messages_2026_06_24_pkey PRIMARY KEY (id, inserted_at);


--
-- Name: messages_2026_06_25 messages_2026_06_25_pkey; Type: CONSTRAINT; Schema: realtime; Owner: supabase_realtime_admin
--

ALTER TABLE ONLY realtime.messages_2026_06_25
    ADD CONSTRAINT messages_2026_06_25_pkey PRIMARY KEY (id, inserted_at);


--
-- Name: messages_2026_06_26 messages_2026_06_26_pkey; Type: CONSTRAINT; Schema: realtime; Owner: supabase_realtime_admin
--

ALTER TABLE ONLY realtime.messages_2026_06_26
    ADD CONSTRAINT messages_2026_06_26_pkey PRIMARY KEY (id, inserted_at);


--
-- Name: messages messages_payload_exclusive; Type: CHECK CONSTRAINT; Schema: realtime; Owner: supabase_realtime_admin
--

ALTER TABLE realtime.messages
    ADD CONSTRAINT messages_payload_exclusive CHECK (((payload IS NULL) OR (binary_payload IS NULL))) NOT VALID;


--
-- Name: subscription pk_subscription; Type: CONSTRAINT; Schema: realtime; Owner: supabase_admin
--

ALTER TABLE ONLY realtime.subscription
    ADD CONSTRAINT pk_subscription PRIMARY KEY (id);


--
-- Name: schema_migrations schema_migrations_pkey; Type: CONSTRAINT; Schema: realtime; Owner: supabase_admin
--

ALTER TABLE ONLY realtime.schema_migrations
    ADD CONSTRAINT schema_migrations_pkey PRIMARY KEY (version);


--
-- Name: buckets_analytics buckets_analytics_pkey; Type: CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.buckets_analytics
    ADD CONSTRAINT buckets_analytics_pkey PRIMARY KEY (id);


--
-- Name: buckets buckets_pkey; Type: CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.buckets
    ADD CONSTRAINT buckets_pkey PRIMARY KEY (id);


--
-- Name: buckets_vectors buckets_vectors_pkey; Type: CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.buckets_vectors
    ADD CONSTRAINT buckets_vectors_pkey PRIMARY KEY (id);


--
-- Name: migrations migrations_name_key; Type: CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.migrations
    ADD CONSTRAINT migrations_name_key UNIQUE (name);


--
-- Name: migrations migrations_pkey; Type: CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.migrations
    ADD CONSTRAINT migrations_pkey PRIMARY KEY (id);


--
-- Name: objects objects_pkey; Type: CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.objects
    ADD CONSTRAINT objects_pkey PRIMARY KEY (id);


--
-- Name: s3_multipart_uploads_parts s3_multipart_uploads_parts_pkey; Type: CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.s3_multipart_uploads_parts
    ADD CONSTRAINT s3_multipart_uploads_parts_pkey PRIMARY KEY (id);


--
-- Name: s3_multipart_uploads s3_multipart_uploads_pkey; Type: CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.s3_multipart_uploads
    ADD CONSTRAINT s3_multipart_uploads_pkey PRIMARY KEY (id);


--
-- Name: vector_indexes vector_indexes_pkey; Type: CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.vector_indexes
    ADD CONSTRAINT vector_indexes_pkey PRIMARY KEY (id);


--
-- Name: audit_logs_instance_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX audit_logs_instance_id_idx ON auth.audit_log_entries USING btree (instance_id);


--
-- Name: confirmation_token_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE UNIQUE INDEX confirmation_token_idx ON auth.users USING btree (confirmation_token) WHERE ((confirmation_token)::text !~ '^[0-9 ]*$'::text);


--
-- Name: custom_oauth_providers_created_at_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX custom_oauth_providers_created_at_idx ON auth.custom_oauth_providers USING btree (created_at);


--
-- Name: custom_oauth_providers_enabled_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX custom_oauth_providers_enabled_idx ON auth.custom_oauth_providers USING btree (enabled);


--
-- Name: custom_oauth_providers_identifier_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX custom_oauth_providers_identifier_idx ON auth.custom_oauth_providers USING btree (identifier);


--
-- Name: custom_oauth_providers_provider_type_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX custom_oauth_providers_provider_type_idx ON auth.custom_oauth_providers USING btree (provider_type);


--
-- Name: email_change_token_current_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE UNIQUE INDEX email_change_token_current_idx ON auth.users USING btree (email_change_token_current) WHERE ((email_change_token_current)::text !~ '^[0-9 ]*$'::text);


--
-- Name: email_change_token_new_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE UNIQUE INDEX email_change_token_new_idx ON auth.users USING btree (email_change_token_new) WHERE ((email_change_token_new)::text !~ '^[0-9 ]*$'::text);


--
-- Name: factor_id_created_at_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX factor_id_created_at_idx ON auth.mfa_factors USING btree (user_id, created_at);


--
-- Name: flow_state_created_at_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX flow_state_created_at_idx ON auth.flow_state USING btree (created_at DESC);


--
-- Name: identities_email_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX identities_email_idx ON auth.identities USING btree (email text_pattern_ops);


--
-- Name: INDEX identities_email_idx; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON INDEX auth.identities_email_idx IS 'Auth: Ensures indexed queries on the email column';


--
-- Name: identities_user_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX identities_user_id_idx ON auth.identities USING btree (user_id);


--
-- Name: idx_auth_code; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX idx_auth_code ON auth.flow_state USING btree (auth_code);


--
-- Name: idx_oauth_client_states_created_at; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX idx_oauth_client_states_created_at ON auth.oauth_client_states USING btree (created_at);


--
-- Name: idx_user_id_auth_method; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX idx_user_id_auth_method ON auth.flow_state USING btree (user_id, authentication_method);


--
-- Name: idx_users_created_at_desc; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX idx_users_created_at_desc ON auth.users USING btree (created_at DESC);


--
-- Name: idx_users_email; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX idx_users_email ON auth.users USING btree (email);


--
-- Name: idx_users_last_sign_in_at_desc; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX idx_users_last_sign_in_at_desc ON auth.users USING btree (last_sign_in_at DESC);


--
-- Name: idx_users_name; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX idx_users_name ON auth.users USING btree (((raw_user_meta_data ->> 'name'::text))) WHERE ((raw_user_meta_data ->> 'name'::text) IS NOT NULL);


--
-- Name: mfa_challenge_created_at_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX mfa_challenge_created_at_idx ON auth.mfa_challenges USING btree (created_at DESC);


--
-- Name: mfa_factors_user_friendly_name_unique; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE UNIQUE INDEX mfa_factors_user_friendly_name_unique ON auth.mfa_factors USING btree (friendly_name, user_id) WHERE (TRIM(BOTH FROM friendly_name) <> ''::text);


--
-- Name: mfa_factors_user_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX mfa_factors_user_id_idx ON auth.mfa_factors USING btree (user_id);


--
-- Name: oauth_auth_pending_exp_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX oauth_auth_pending_exp_idx ON auth.oauth_authorizations USING btree (expires_at) WHERE (status = 'pending'::auth.oauth_authorization_status);


--
-- Name: oauth_clients_deleted_at_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX oauth_clients_deleted_at_idx ON auth.oauth_clients USING btree (deleted_at);


--
-- Name: oauth_consents_active_client_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX oauth_consents_active_client_idx ON auth.oauth_consents USING btree (client_id) WHERE (revoked_at IS NULL);


--
-- Name: oauth_consents_active_user_client_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX oauth_consents_active_user_client_idx ON auth.oauth_consents USING btree (user_id, client_id) WHERE (revoked_at IS NULL);


--
-- Name: oauth_consents_user_order_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX oauth_consents_user_order_idx ON auth.oauth_consents USING btree (user_id, granted_at DESC);


--
-- Name: one_time_tokens_relates_to_hash_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX one_time_tokens_relates_to_hash_idx ON auth.one_time_tokens USING hash (relates_to);


--
-- Name: one_time_tokens_token_hash_hash_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX one_time_tokens_token_hash_hash_idx ON auth.one_time_tokens USING hash (token_hash);


--
-- Name: one_time_tokens_user_id_token_type_key; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE UNIQUE INDEX one_time_tokens_user_id_token_type_key ON auth.one_time_tokens USING btree (user_id, token_type);


--
-- Name: reauthentication_token_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE UNIQUE INDEX reauthentication_token_idx ON auth.users USING btree (reauthentication_token) WHERE ((reauthentication_token)::text !~ '^[0-9 ]*$'::text);


--
-- Name: recovery_token_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE UNIQUE INDEX recovery_token_idx ON auth.users USING btree (recovery_token) WHERE ((recovery_token)::text !~ '^[0-9 ]*$'::text);


--
-- Name: refresh_tokens_instance_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX refresh_tokens_instance_id_idx ON auth.refresh_tokens USING btree (instance_id);


--
-- Name: refresh_tokens_instance_id_user_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX refresh_tokens_instance_id_user_id_idx ON auth.refresh_tokens USING btree (instance_id, user_id);


--
-- Name: refresh_tokens_parent_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX refresh_tokens_parent_idx ON auth.refresh_tokens USING btree (parent);


--
-- Name: refresh_tokens_session_id_revoked_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX refresh_tokens_session_id_revoked_idx ON auth.refresh_tokens USING btree (session_id, revoked);


--
-- Name: refresh_tokens_updated_at_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX refresh_tokens_updated_at_idx ON auth.refresh_tokens USING btree (updated_at DESC);


--
-- Name: saml_providers_sso_provider_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX saml_providers_sso_provider_id_idx ON auth.saml_providers USING btree (sso_provider_id);


--
-- Name: saml_relay_states_created_at_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX saml_relay_states_created_at_idx ON auth.saml_relay_states USING btree (created_at DESC);


--
-- Name: saml_relay_states_for_email_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX saml_relay_states_for_email_idx ON auth.saml_relay_states USING btree (for_email);


--
-- Name: saml_relay_states_sso_provider_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX saml_relay_states_sso_provider_id_idx ON auth.saml_relay_states USING btree (sso_provider_id);


--
-- Name: sessions_not_after_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX sessions_not_after_idx ON auth.sessions USING btree (not_after DESC);


--
-- Name: sessions_oauth_client_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX sessions_oauth_client_id_idx ON auth.sessions USING btree (oauth_client_id);


--
-- Name: sessions_user_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX sessions_user_id_idx ON auth.sessions USING btree (user_id);


--
-- Name: sso_domains_domain_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE UNIQUE INDEX sso_domains_domain_idx ON auth.sso_domains USING btree (lower(domain));


--
-- Name: sso_domains_sso_provider_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX sso_domains_sso_provider_id_idx ON auth.sso_domains USING btree (sso_provider_id);


--
-- Name: sso_providers_resource_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE UNIQUE INDEX sso_providers_resource_id_idx ON auth.sso_providers USING btree (lower(resource_id));


--
-- Name: sso_providers_resource_id_pattern_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX sso_providers_resource_id_pattern_idx ON auth.sso_providers USING btree (resource_id text_pattern_ops);


--
-- Name: unique_phone_factor_per_user; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE UNIQUE INDEX unique_phone_factor_per_user ON auth.mfa_factors USING btree (user_id, phone);


--
-- Name: user_id_created_at_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX user_id_created_at_idx ON auth.sessions USING btree (user_id, created_at);


--
-- Name: users_email_partial_key; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE UNIQUE INDEX users_email_partial_key ON auth.users USING btree (email) WHERE (is_sso_user = false);


--
-- Name: INDEX users_email_partial_key; Type: COMMENT; Schema: auth; Owner: supabase_auth_admin
--

COMMENT ON INDEX auth.users_email_partial_key IS 'Auth: A partial unique index that applies only when is_sso_user is false';


--
-- Name: users_instance_id_email_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX users_instance_id_email_idx ON auth.users USING btree (instance_id, lower((email)::text));


--
-- Name: users_instance_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX users_instance_id_idx ON auth.users USING btree (instance_id);


--
-- Name: users_is_anonymous_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX users_is_anonymous_idx ON auth.users USING btree (is_anonymous);


--
-- Name: webauthn_challenges_expires_at_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX webauthn_challenges_expires_at_idx ON auth.webauthn_challenges USING btree (expires_at);


--
-- Name: webauthn_challenges_user_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX webauthn_challenges_user_id_idx ON auth.webauthn_challenges USING btree (user_id);


--
-- Name: webauthn_credentials_credential_id_key; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE UNIQUE INDEX webauthn_credentials_credential_id_key ON auth.webauthn_credentials USING btree (credential_id);


--
-- Name: webauthn_credentials_user_id_idx; Type: INDEX; Schema: auth; Owner: supabase_auth_admin
--

CREATE INDEX webauthn_credentials_user_id_idx ON auth.webauthn_credentials USING btree (user_id);


--
-- Name: ix_realtime_subscription_entity; Type: INDEX; Schema: realtime; Owner: supabase_admin
--

CREATE INDEX ix_realtime_subscription_entity ON realtime.subscription USING btree (entity);


--
-- Name: messages_inserted_at_topic_index; Type: INDEX; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE INDEX messages_inserted_at_topic_index ON ONLY realtime.messages USING btree (inserted_at DESC, topic) WHERE ((extension = 'broadcast'::text) AND (private IS TRUE));


--
-- Name: messages_2026_06_20_inserted_at_topic_idx; Type: INDEX; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE INDEX messages_2026_06_20_inserted_at_topic_idx ON realtime.messages_2026_06_20 USING btree (inserted_at DESC, topic) WHERE ((extension = 'broadcast'::text) AND (private IS TRUE));


--
-- Name: messages_2026_06_21_inserted_at_topic_idx; Type: INDEX; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE INDEX messages_2026_06_21_inserted_at_topic_idx ON realtime.messages_2026_06_21 USING btree (inserted_at DESC, topic) WHERE ((extension = 'broadcast'::text) AND (private IS TRUE));


--
-- Name: messages_2026_06_22_inserted_at_topic_idx; Type: INDEX; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE INDEX messages_2026_06_22_inserted_at_topic_idx ON realtime.messages_2026_06_22 USING btree (inserted_at DESC, topic) WHERE ((extension = 'broadcast'::text) AND (private IS TRUE));


--
-- Name: messages_2026_06_23_inserted_at_topic_idx; Type: INDEX; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE INDEX messages_2026_06_23_inserted_at_topic_idx ON realtime.messages_2026_06_23 USING btree (inserted_at DESC, topic) WHERE ((extension = 'broadcast'::text) AND (private IS TRUE));


--
-- Name: messages_2026_06_24_inserted_at_topic_idx; Type: INDEX; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE INDEX messages_2026_06_24_inserted_at_topic_idx ON realtime.messages_2026_06_24 USING btree (inserted_at DESC, topic) WHERE ((extension = 'broadcast'::text) AND (private IS TRUE));


--
-- Name: messages_2026_06_25_inserted_at_topic_idx; Type: INDEX; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE INDEX messages_2026_06_25_inserted_at_topic_idx ON realtime.messages_2026_06_25 USING btree (inserted_at DESC, topic) WHERE ((extension = 'broadcast'::text) AND (private IS TRUE));


--
-- Name: messages_2026_06_26_inserted_at_topic_idx; Type: INDEX; Schema: realtime; Owner: supabase_realtime_admin
--

CREATE INDEX messages_2026_06_26_inserted_at_topic_idx ON realtime.messages_2026_06_26 USING btree (inserted_at DESC, topic) WHERE ((extension = 'broadcast'::text) AND (private IS TRUE));


--
-- Name: subscription_subscription_id_entity_filters_action_filter_selec; Type: INDEX; Schema: realtime; Owner: supabase_admin
--

CREATE UNIQUE INDEX subscription_subscription_id_entity_filters_action_filter_selec ON realtime.subscription USING btree (subscription_id, entity, filters, action_filter, COALESCE(selected_columns, '{}'::text[]));


--
-- Name: bname; Type: INDEX; Schema: storage; Owner: supabase_storage_admin
--

CREATE UNIQUE INDEX bname ON storage.buckets USING btree (name);


--
-- Name: bucketid_objname; Type: INDEX; Schema: storage; Owner: supabase_storage_admin
--

CREATE UNIQUE INDEX bucketid_objname ON storage.objects USING btree (bucket_id, name);


--
-- Name: buckets_analytics_unique_name_idx; Type: INDEX; Schema: storage; Owner: supabase_storage_admin
--

CREATE UNIQUE INDEX buckets_analytics_unique_name_idx ON storage.buckets_analytics USING btree (name) WHERE (deleted_at IS NULL);


--
-- Name: idx_multipart_uploads_list; Type: INDEX; Schema: storage; Owner: supabase_storage_admin
--

CREATE INDEX idx_multipart_uploads_list ON storage.s3_multipart_uploads USING btree (bucket_id, key, created_at);


--
-- Name: idx_objects_bucket_id_name; Type: INDEX; Schema: storage; Owner: supabase_storage_admin
--

CREATE INDEX idx_objects_bucket_id_name ON storage.objects USING btree (bucket_id, name COLLATE "C");


--
-- Name: idx_objects_bucket_id_name_lower; Type: INDEX; Schema: storage; Owner: supabase_storage_admin
--

CREATE INDEX idx_objects_bucket_id_name_lower ON storage.objects USING btree (bucket_id, lower(name) COLLATE "C");


--
-- Name: name_prefix_search; Type: INDEX; Schema: storage; Owner: supabase_storage_admin
--

CREATE INDEX name_prefix_search ON storage.objects USING btree (name text_pattern_ops);


--
-- Name: vector_indexes_name_bucket_id_idx; Type: INDEX; Schema: storage; Owner: supabase_storage_admin
--

CREATE UNIQUE INDEX vector_indexes_name_bucket_id_idx ON storage.vector_indexes USING btree (name, bucket_id);


--
-- Name: messages_2026_06_20_inserted_at_topic_idx; Type: INDEX ATTACH; Schema: realtime; Owner: supabase_realtime_admin
--

ALTER INDEX realtime.messages_inserted_at_topic_index ATTACH PARTITION realtime.messages_2026_06_20_inserted_at_topic_idx;


--
-- Name: messages_2026_06_20_pkey; Type: INDEX ATTACH; Schema: realtime; Owner: supabase_realtime_admin
--

ALTER INDEX realtime.messages_pkey ATTACH PARTITION realtime.messages_2026_06_20_pkey;


--
-- Name: messages_2026_06_21_inserted_at_topic_idx; Type: INDEX ATTACH; Schema: realtime; Owner: supabase_realtime_admin
--

ALTER INDEX realtime.messages_inserted_at_topic_index ATTACH PARTITION realtime.messages_2026_06_21_inserted_at_topic_idx;


--
-- Name: messages_2026_06_21_pkey; Type: INDEX ATTACH; Schema: realtime; Owner: supabase_realtime_admin
--

ALTER INDEX realtime.messages_pkey ATTACH PARTITION realtime.messages_2026_06_21_pkey;


--
-- Name: messages_2026_06_22_inserted_at_topic_idx; Type: INDEX ATTACH; Schema: realtime; Owner: supabase_realtime_admin
--

ALTER INDEX realtime.messages_inserted_at_topic_index ATTACH PARTITION realtime.messages_2026_06_22_inserted_at_topic_idx;


--
-- Name: messages_2026_06_22_pkey; Type: INDEX ATTACH; Schema: realtime; Owner: supabase_realtime_admin
--

ALTER INDEX realtime.messages_pkey ATTACH PARTITION realtime.messages_2026_06_22_pkey;


--
-- Name: messages_2026_06_23_inserted_at_topic_idx; Type: INDEX ATTACH; Schema: realtime; Owner: supabase_realtime_admin
--

ALTER INDEX realtime.messages_inserted_at_topic_index ATTACH PARTITION realtime.messages_2026_06_23_inserted_at_topic_idx;


--
-- Name: messages_2026_06_23_pkey; Type: INDEX ATTACH; Schema: realtime; Owner: supabase_realtime_admin
--

ALTER INDEX realtime.messages_pkey ATTACH PARTITION realtime.messages_2026_06_23_pkey;


--
-- Name: messages_2026_06_24_inserted_at_topic_idx; Type: INDEX ATTACH; Schema: realtime; Owner: supabase_realtime_admin
--

ALTER INDEX realtime.messages_inserted_at_topic_index ATTACH PARTITION realtime.messages_2026_06_24_inserted_at_topic_idx;


--
-- Name: messages_2026_06_24_pkey; Type: INDEX ATTACH; Schema: realtime; Owner: supabase_realtime_admin
--

ALTER INDEX realtime.messages_pkey ATTACH PARTITION realtime.messages_2026_06_24_pkey;


--
-- Name: messages_2026_06_25_inserted_at_topic_idx; Type: INDEX ATTACH; Schema: realtime; Owner: supabase_realtime_admin
--

ALTER INDEX realtime.messages_inserted_at_topic_index ATTACH PARTITION realtime.messages_2026_06_25_inserted_at_topic_idx;


--
-- Name: messages_2026_06_25_pkey; Type: INDEX ATTACH; Schema: realtime; Owner: supabase_realtime_admin
--

ALTER INDEX realtime.messages_pkey ATTACH PARTITION realtime.messages_2026_06_25_pkey;


--
-- Name: messages_2026_06_26_inserted_at_topic_idx; Type: INDEX ATTACH; Schema: realtime; Owner: supabase_realtime_admin
--

ALTER INDEX realtime.messages_inserted_at_topic_index ATTACH PARTITION realtime.messages_2026_06_26_inserted_at_topic_idx;


--
-- Name: messages_2026_06_26_pkey; Type: INDEX ATTACH; Schema: realtime; Owner: supabase_realtime_admin
--

ALTER INDEX realtime.messages_pkey ATTACH PARTITION realtime.messages_2026_06_26_pkey;


--
-- Name: product_likes on_product_like; Type: TRIGGER; Schema: public; Owner: postgres
--

CREATE TRIGGER on_product_like AFTER INSERT OR DELETE ON public.product_likes FOR EACH ROW EXECUTE FUNCTION public.update_product_likes_count();


--
-- Name: subscription tr_check_filters; Type: TRIGGER; Schema: realtime; Owner: supabase_admin
--

CREATE TRIGGER tr_check_filters BEFORE INSERT OR UPDATE ON realtime.subscription FOR EACH ROW EXECUTE FUNCTION realtime.subscription_check_filters();


--
-- Name: buckets enforce_bucket_name_length_trigger; Type: TRIGGER; Schema: storage; Owner: supabase_storage_admin
--

CREATE TRIGGER enforce_bucket_name_length_trigger BEFORE INSERT OR UPDATE OF name ON storage.buckets FOR EACH ROW EXECUTE FUNCTION storage.enforce_bucket_name_length();


--
-- Name: buckets protect_buckets_delete; Type: TRIGGER; Schema: storage; Owner: supabase_storage_admin
--

CREATE TRIGGER protect_buckets_delete BEFORE DELETE ON storage.buckets FOR EACH STATEMENT EXECUTE FUNCTION storage.protect_delete();


--
-- Name: objects protect_objects_delete; Type: TRIGGER; Schema: storage; Owner: supabase_storage_admin
--

CREATE TRIGGER protect_objects_delete BEFORE DELETE ON storage.objects FOR EACH STATEMENT EXECUTE FUNCTION storage.protect_delete();


--
-- Name: objects update_objects_updated_at; Type: TRIGGER; Schema: storage; Owner: supabase_storage_admin
--

CREATE TRIGGER update_objects_updated_at BEFORE UPDATE ON storage.objects FOR EACH ROW EXECUTE FUNCTION storage.update_updated_at_column();


--
-- Name: identities identities_user_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.identities
    ADD CONSTRAINT identities_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: mfa_amr_claims mfa_amr_claims_session_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.mfa_amr_claims
    ADD CONSTRAINT mfa_amr_claims_session_id_fkey FOREIGN KEY (session_id) REFERENCES auth.sessions(id) ON DELETE CASCADE;


--
-- Name: mfa_challenges mfa_challenges_auth_factor_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.mfa_challenges
    ADD CONSTRAINT mfa_challenges_auth_factor_id_fkey FOREIGN KEY (factor_id) REFERENCES auth.mfa_factors(id) ON DELETE CASCADE;


--
-- Name: mfa_factors mfa_factors_user_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.mfa_factors
    ADD CONSTRAINT mfa_factors_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: oauth_authorizations oauth_authorizations_client_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.oauth_authorizations
    ADD CONSTRAINT oauth_authorizations_client_id_fkey FOREIGN KEY (client_id) REFERENCES auth.oauth_clients(id) ON DELETE CASCADE;


--
-- Name: oauth_authorizations oauth_authorizations_user_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.oauth_authorizations
    ADD CONSTRAINT oauth_authorizations_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: oauth_consents oauth_consents_client_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.oauth_consents
    ADD CONSTRAINT oauth_consents_client_id_fkey FOREIGN KEY (client_id) REFERENCES auth.oauth_clients(id) ON DELETE CASCADE;


--
-- Name: oauth_consents oauth_consents_user_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.oauth_consents
    ADD CONSTRAINT oauth_consents_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: one_time_tokens one_time_tokens_user_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.one_time_tokens
    ADD CONSTRAINT one_time_tokens_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: refresh_tokens refresh_tokens_session_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.refresh_tokens
    ADD CONSTRAINT refresh_tokens_session_id_fkey FOREIGN KEY (session_id) REFERENCES auth.sessions(id) ON DELETE CASCADE;


--
-- Name: saml_providers saml_providers_sso_provider_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.saml_providers
    ADD CONSTRAINT saml_providers_sso_provider_id_fkey FOREIGN KEY (sso_provider_id) REFERENCES auth.sso_providers(id) ON DELETE CASCADE;


--
-- Name: saml_relay_states saml_relay_states_flow_state_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.saml_relay_states
    ADD CONSTRAINT saml_relay_states_flow_state_id_fkey FOREIGN KEY (flow_state_id) REFERENCES auth.flow_state(id) ON DELETE CASCADE;


--
-- Name: saml_relay_states saml_relay_states_sso_provider_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.saml_relay_states
    ADD CONSTRAINT saml_relay_states_sso_provider_id_fkey FOREIGN KEY (sso_provider_id) REFERENCES auth.sso_providers(id) ON DELETE CASCADE;


--
-- Name: sessions sessions_oauth_client_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.sessions
    ADD CONSTRAINT sessions_oauth_client_id_fkey FOREIGN KEY (oauth_client_id) REFERENCES auth.oauth_clients(id) ON DELETE CASCADE;


--
-- Name: sessions sessions_user_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.sessions
    ADD CONSTRAINT sessions_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: sso_domains sso_domains_sso_provider_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.sso_domains
    ADD CONSTRAINT sso_domains_sso_provider_id_fkey FOREIGN KEY (sso_provider_id) REFERENCES auth.sso_providers(id) ON DELETE CASCADE;


--
-- Name: webauthn_challenges webauthn_challenges_user_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.webauthn_challenges
    ADD CONSTRAINT webauthn_challenges_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: webauthn_credentials webauthn_credentials_user_id_fkey; Type: FK CONSTRAINT; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE ONLY auth.webauthn_credentials
    ADD CONSTRAINT webauthn_credentials_user_id_fkey FOREIGN KEY (user_id) REFERENCES auth.users(id) ON DELETE CASCADE;


--
-- Name: order_notifications order_notifications_order_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.order_notifications
    ADD CONSTRAINT order_notifications_order_id_fkey FOREIGN KEY (order_id) REFERENCES public.orders(id) ON DELETE CASCADE;


--
-- Name: product_likes product_likes_product_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.product_likes
    ADD CONSTRAINT product_likes_product_id_fkey FOREIGN KEY (product_id) REFERENCES public.products(id) ON DELETE CASCADE;


--
-- Name: product_prices product_prices_product_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.product_prices
    ADD CONSTRAINT product_prices_product_id_fkey FOREIGN KEY (product_id) REFERENCES public.products(id) ON DELETE CASCADE;


--
-- Name: products products_brand_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_brand_id_fkey FOREIGN KEY (brand_id) REFERENCES public.brands(id) ON DELETE SET NULL;


--
-- Name: products products_category_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_category_id_fkey FOREIGN KEY (category_id) REFERENCES public.categories(id) ON DELETE CASCADE;


--
-- Name: objects objects_bucketId_fkey; Type: FK CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.objects
    ADD CONSTRAINT "objects_bucketId_fkey" FOREIGN KEY (bucket_id) REFERENCES storage.buckets(id);


--
-- Name: s3_multipart_uploads s3_multipart_uploads_bucket_id_fkey; Type: FK CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.s3_multipart_uploads
    ADD CONSTRAINT s3_multipart_uploads_bucket_id_fkey FOREIGN KEY (bucket_id) REFERENCES storage.buckets(id);


--
-- Name: s3_multipart_uploads_parts s3_multipart_uploads_parts_bucket_id_fkey; Type: FK CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.s3_multipart_uploads_parts
    ADD CONSTRAINT s3_multipart_uploads_parts_bucket_id_fkey FOREIGN KEY (bucket_id) REFERENCES storage.buckets(id);


--
-- Name: s3_multipart_uploads_parts s3_multipart_uploads_parts_upload_id_fkey; Type: FK CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.s3_multipart_uploads_parts
    ADD CONSTRAINT s3_multipart_uploads_parts_upload_id_fkey FOREIGN KEY (upload_id) REFERENCES storage.s3_multipart_uploads(id) ON DELETE CASCADE;


--
-- Name: vector_indexes vector_indexes_bucket_id_fkey; Type: FK CONSTRAINT; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE ONLY storage.vector_indexes
    ADD CONSTRAINT vector_indexes_bucket_id_fkey FOREIGN KEY (bucket_id) REFERENCES storage.buckets_vectors(id);


--
-- Name: audit_log_entries; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.audit_log_entries ENABLE ROW LEVEL SECURITY;

--
-- Name: flow_state; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.flow_state ENABLE ROW LEVEL SECURITY;

--
-- Name: identities; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.identities ENABLE ROW LEVEL SECURITY;

--
-- Name: instances; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.instances ENABLE ROW LEVEL SECURITY;

--
-- Name: mfa_amr_claims; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.mfa_amr_claims ENABLE ROW LEVEL SECURITY;

--
-- Name: mfa_challenges; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.mfa_challenges ENABLE ROW LEVEL SECURITY;

--
-- Name: mfa_factors; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.mfa_factors ENABLE ROW LEVEL SECURITY;

--
-- Name: one_time_tokens; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.one_time_tokens ENABLE ROW LEVEL SECURITY;

--
-- Name: refresh_tokens; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.refresh_tokens ENABLE ROW LEVEL SECURITY;

--
-- Name: saml_providers; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.saml_providers ENABLE ROW LEVEL SECURITY;

--
-- Name: saml_relay_states; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.saml_relay_states ENABLE ROW LEVEL SECURITY;

--
-- Name: schema_migrations; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.schema_migrations ENABLE ROW LEVEL SECURITY;

--
-- Name: sessions; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.sessions ENABLE ROW LEVEL SECURITY;

--
-- Name: sso_domains; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.sso_domains ENABLE ROW LEVEL SECURITY;

--
-- Name: sso_providers; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.sso_providers ENABLE ROW LEVEL SECURITY;

--
-- Name: users; Type: ROW SECURITY; Schema: auth; Owner: supabase_auth_admin
--

ALTER TABLE auth.users ENABLE ROW LEVEL SECURITY;

--
-- Name: bot_users Allow all operations; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Allow all operations" ON public.bot_users USING (true) WITH CHECK (true);


--
-- Name: brands Allow all operations; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Allow all operations" ON public.brands USING (true) WITH CHECK (true);


--
-- Name: categories Allow all operations; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Allow all operations" ON public.categories USING (true) WITH CHECK (true);


--
-- Name: meetup_workers Allow all operations; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Allow all operations" ON public.meetup_workers USING (true) WITH CHECK (true);


--
-- Name: orders Allow all operations; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Allow all operations" ON public.orders USING (true) WITH CHECK (true);


--
-- Name: products Allow all operations; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Allow all operations" ON public.products USING (true) WITH CHECK (true);


--
-- Name: shop_settings Allow all operations; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Allow all operations" ON public.shop_settings USING (true) WITH CHECK (true);


--
-- Name: brands Allow public read access on brands; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Allow public read access on brands" ON public.brands FOR SELECT USING (true);


--
-- Name: brands Allow service_role full access on brands; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY "Allow service_role full access on brands" ON public.brands USING (true);


--
-- Name: integrated_chats service_role_only_chats; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY service_role_only_chats ON public.integrated_chats TO service_role USING (true);


--
-- Name: drivers service_role_only_drivers; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY service_role_only_drivers ON public.drivers TO service_role USING (true);


--
-- Name: order_notifications service_role_only_notifs; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY service_role_only_notifs ON public.order_notifications TO service_role USING (true);


--
-- Name: meetup_workers service_role_only_workers; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY service_role_only_workers ON public.meetup_workers TO service_role USING (true);


--
-- Name: product_likes webapp_delete_likes; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY webapp_delete_likes ON public.product_likes FOR DELETE TO authenticated, anon, service_role USING ((id IS NOT NULL));


--
-- Name: product_likes webapp_insert_likes; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY webapp_insert_likes ON public.product_likes FOR INSERT TO authenticated, anon, service_role WITH CHECK ((id IS NOT NULL));


--
-- Name: orders webapp_insert_orders; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY webapp_insert_orders ON public.orders FOR INSERT TO authenticated, anon, service_role WITH CHECK ((id IS NOT NULL));


--
-- Name: bot_users webapp_insert_users; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY webapp_insert_users ON public.bot_users FOR INSERT TO authenticated, anon, service_role WITH CHECK ((id IS NOT NULL));


--
-- Name: categories webapp_select_categories; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY webapp_select_categories ON public.categories FOR SELECT TO authenticated, anon, service_role USING ((id IS NOT NULL));


--
-- Name: product_likes webapp_select_likes; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY webapp_select_likes ON public.product_likes FOR SELECT TO authenticated, anon, service_role USING ((id IS NOT NULL));


--
-- Name: product_prices webapp_select_prices; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY webapp_select_prices ON public.product_prices FOR SELECT TO authenticated, anon, service_role USING ((id IS NOT NULL));


--
-- Name: products webapp_select_products; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY webapp_select_products ON public.products FOR SELECT TO authenticated, anon, service_role USING ((id IS NOT NULL));


--
-- Name: shop_settings webapp_select_settings; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY webapp_select_settings ON public.shop_settings FOR SELECT TO authenticated, anon, service_role USING ((id IS NOT NULL));


--
-- Name: shop_settings webapp_update_settings; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY webapp_update_settings ON public.shop_settings FOR UPDATE TO authenticated, anon, service_role USING ((id IS NOT NULL));


--
-- Name: bot_users webapp_update_users; Type: POLICY; Schema: public; Owner: postgres
--

CREATE POLICY webapp_update_users ON public.bot_users FOR UPDATE TO authenticated, anon, service_role USING ((id IS NOT NULL));


--
-- Name: messages; Type: ROW SECURITY; Schema: realtime; Owner: supabase_realtime_admin
--

ALTER TABLE realtime.messages ENABLE ROW LEVEL SECURITY;

--
-- Name: objects Public Delete Access; Type: POLICY; Schema: storage; Owner: supabase_storage_admin
--

CREATE POLICY "Public Delete Access" ON storage.objects FOR DELETE TO authenticated, anon, service_role USING ((bucket_id = 'product-images'::text));


--
-- Name: objects Public Read Access; Type: POLICY; Schema: storage; Owner: supabase_storage_admin
--

CREATE POLICY "Public Read Access" ON storage.objects FOR SELECT TO authenticated, anon, service_role USING ((bucket_id = 'product-images'::text));


--
-- Name: objects Public Update Access; Type: POLICY; Schema: storage; Owner: supabase_storage_admin
--

CREATE POLICY "Public Update Access" ON storage.objects FOR UPDATE TO authenticated, anon, service_role USING ((bucket_id = 'product-images'::text));


--
-- Name: objects Public Upload Access; Type: POLICY; Schema: storage; Owner: supabase_storage_admin
--

CREATE POLICY "Public Upload Access" ON storage.objects FOR INSERT TO authenticated, anon, service_role WITH CHECK ((bucket_id = 'product-images'::text));


--
-- Name: buckets; Type: ROW SECURITY; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE storage.buckets ENABLE ROW LEVEL SECURITY;

--
-- Name: buckets_analytics; Type: ROW SECURITY; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE storage.buckets_analytics ENABLE ROW LEVEL SECURITY;

--
-- Name: buckets_vectors; Type: ROW SECURITY; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE storage.buckets_vectors ENABLE ROW LEVEL SECURITY;

--
-- Name: migrations; Type: ROW SECURITY; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE storage.migrations ENABLE ROW LEVEL SECURITY;

--
-- Name: objects; Type: ROW SECURITY; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE storage.objects ENABLE ROW LEVEL SECURITY;

--
-- Name: s3_multipart_uploads; Type: ROW SECURITY; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE storage.s3_multipart_uploads ENABLE ROW LEVEL SECURITY;

--
-- Name: s3_multipart_uploads_parts; Type: ROW SECURITY; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE storage.s3_multipart_uploads_parts ENABLE ROW LEVEL SECURITY;

--
-- Name: vector_indexes; Type: ROW SECURITY; Schema: storage; Owner: supabase_storage_admin
--

ALTER TABLE storage.vector_indexes ENABLE ROW LEVEL SECURITY;

--
-- Name: supabase_realtime; Type: PUBLICATION; Schema: -; Owner: postgres
--

CREATE PUBLICATION supabase_realtime WITH (publish = 'insert, update, delete, truncate');


ALTER PUBLICATION supabase_realtime OWNER TO postgres;

--
-- Name: supabase_realtime_messages_publication; Type: PUBLICATION; Schema: -; Owner: supabase_admin
--

CREATE PUBLICATION supabase_realtime_messages_publication WITH (publish = 'insert, update, delete, truncate');


ALTER PUBLICATION supabase_realtime_messages_publication OWNER TO supabase_admin;

--
-- Name: supabase_realtime_messages_publication messages; Type: PUBLICATION TABLE; Schema: realtime; Owner: supabase_admin
--

ALTER PUBLICATION supabase_realtime_messages_publication ADD TABLE ONLY realtime.messages;


--
-- Name: SCHEMA auth; Type: ACL; Schema: -; Owner: supabase_admin
--

GRANT USAGE ON SCHEMA auth TO anon;
GRANT USAGE ON SCHEMA auth TO authenticated;
GRANT USAGE ON SCHEMA auth TO service_role;
GRANT ALL ON SCHEMA auth TO supabase_auth_admin;
GRANT ALL ON SCHEMA auth TO dashboard_user;
GRANT USAGE ON SCHEMA auth TO postgres;


--
-- Name: SCHEMA extensions; Type: ACL; Schema: -; Owner: postgres
--

GRANT USAGE ON SCHEMA extensions TO anon;
GRANT USAGE ON SCHEMA extensions TO authenticated;
GRANT USAGE ON SCHEMA extensions TO service_role;
GRANT ALL ON SCHEMA extensions TO dashboard_user;


--
-- Name: SCHEMA public; Type: ACL; Schema: -; Owner: pg_database_owner
--

GRANT USAGE ON SCHEMA public TO postgres;
GRANT USAGE ON SCHEMA public TO anon;
GRANT USAGE ON SCHEMA public TO authenticated;
GRANT USAGE ON SCHEMA public TO service_role;


--
-- Name: SCHEMA realtime; Type: ACL; Schema: -; Owner: supabase_admin
--

GRANT USAGE ON SCHEMA realtime TO postgres;
GRANT USAGE ON SCHEMA realtime TO anon;
GRANT USAGE ON SCHEMA realtime TO authenticated;
GRANT USAGE ON SCHEMA realtime TO service_role;
GRANT ALL ON SCHEMA realtime TO supabase_realtime_admin;


--
-- Name: SCHEMA storage; Type: ACL; Schema: -; Owner: supabase_admin
--

GRANT USAGE ON SCHEMA storage TO postgres WITH GRANT OPTION;
GRANT USAGE ON SCHEMA storage TO anon;
GRANT USAGE ON SCHEMA storage TO authenticated;
GRANT USAGE ON SCHEMA storage TO service_role;
GRANT ALL ON SCHEMA storage TO supabase_storage_admin WITH GRANT OPTION;
GRANT ALL ON SCHEMA storage TO dashboard_user;


--
-- Name: SCHEMA vault; Type: ACL; Schema: -; Owner: supabase_admin
--

GRANT USAGE ON SCHEMA vault TO postgres WITH GRANT OPTION;
GRANT USAGE ON SCHEMA vault TO service_role;


--
-- Name: FUNCTION email(); Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON FUNCTION auth.email() TO dashboard_user;


--
-- Name: FUNCTION jwt(); Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON FUNCTION auth.jwt() TO postgres;
GRANT ALL ON FUNCTION auth.jwt() TO dashboard_user;


--
-- Name: FUNCTION role(); Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON FUNCTION auth.role() TO dashboard_user;


--
-- Name: FUNCTION uid(); Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON FUNCTION auth.uid() TO dashboard_user;


--
-- Name: FUNCTION armor(bytea); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.armor(bytea) FROM postgres;
GRANT ALL ON FUNCTION extensions.armor(bytea) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.armor(bytea) TO dashboard_user;


--
-- Name: FUNCTION armor(bytea, text[], text[]); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.armor(bytea, text[], text[]) FROM postgres;
GRANT ALL ON FUNCTION extensions.armor(bytea, text[], text[]) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.armor(bytea, text[], text[]) TO dashboard_user;


--
-- Name: FUNCTION crypt(text, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.crypt(text, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.crypt(text, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.crypt(text, text) TO dashboard_user;


--
-- Name: FUNCTION dearmor(text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.dearmor(text) FROM postgres;
GRANT ALL ON FUNCTION extensions.dearmor(text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.dearmor(text) TO dashboard_user;


--
-- Name: FUNCTION decrypt(bytea, bytea, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.decrypt(bytea, bytea, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.decrypt(bytea, bytea, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.decrypt(bytea, bytea, text) TO dashboard_user;


--
-- Name: FUNCTION decrypt_iv(bytea, bytea, bytea, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.decrypt_iv(bytea, bytea, bytea, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.decrypt_iv(bytea, bytea, bytea, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.decrypt_iv(bytea, bytea, bytea, text) TO dashboard_user;


--
-- Name: FUNCTION digest(bytea, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.digest(bytea, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.digest(bytea, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.digest(bytea, text) TO dashboard_user;


--
-- Name: FUNCTION digest(text, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.digest(text, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.digest(text, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.digest(text, text) TO dashboard_user;


--
-- Name: FUNCTION encrypt(bytea, bytea, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.encrypt(bytea, bytea, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.encrypt(bytea, bytea, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.encrypt(bytea, bytea, text) TO dashboard_user;


--
-- Name: FUNCTION encrypt_iv(bytea, bytea, bytea, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.encrypt_iv(bytea, bytea, bytea, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.encrypt_iv(bytea, bytea, bytea, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.encrypt_iv(bytea, bytea, bytea, text) TO dashboard_user;


--
-- Name: FUNCTION gen_random_bytes(integer); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.gen_random_bytes(integer) FROM postgres;
GRANT ALL ON FUNCTION extensions.gen_random_bytes(integer) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.gen_random_bytes(integer) TO dashboard_user;


--
-- Name: FUNCTION gen_random_uuid(); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.gen_random_uuid() FROM postgres;
GRANT ALL ON FUNCTION extensions.gen_random_uuid() TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.gen_random_uuid() TO dashboard_user;


--
-- Name: FUNCTION gen_salt(text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.gen_salt(text) FROM postgres;
GRANT ALL ON FUNCTION extensions.gen_salt(text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.gen_salt(text) TO dashboard_user;


--
-- Name: FUNCTION gen_salt(text, integer); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.gen_salt(text, integer) FROM postgres;
GRANT ALL ON FUNCTION extensions.gen_salt(text, integer) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.gen_salt(text, integer) TO dashboard_user;


--
-- Name: FUNCTION grant_pg_cron_access(); Type: ACL; Schema: extensions; Owner: supabase_admin
--

REVOKE ALL ON FUNCTION extensions.grant_pg_cron_access() FROM supabase_admin;
GRANT ALL ON FUNCTION extensions.grant_pg_cron_access() TO supabase_admin WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.grant_pg_cron_access() TO dashboard_user;


--
-- Name: FUNCTION grant_pg_graphql_access(); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.grant_pg_graphql_access() TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION grant_pg_net_access(); Type: ACL; Schema: extensions; Owner: supabase_admin
--

REVOKE ALL ON FUNCTION extensions.grant_pg_net_access() FROM supabase_admin;
GRANT ALL ON FUNCTION extensions.grant_pg_net_access() TO supabase_admin WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.grant_pg_net_access() TO dashboard_user;


--
-- Name: FUNCTION hmac(bytea, bytea, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.hmac(bytea, bytea, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.hmac(bytea, bytea, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.hmac(bytea, bytea, text) TO dashboard_user;


--
-- Name: FUNCTION hmac(text, text, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.hmac(text, text, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.hmac(text, text, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.hmac(text, text, text) TO dashboard_user;


--
-- Name: FUNCTION pg_stat_statements(showtext boolean, OUT userid oid, OUT dbid oid, OUT toplevel boolean, OUT queryid bigint, OUT query text, OUT plans bigint, OUT total_plan_time double precision, OUT min_plan_time double precision, OUT max_plan_time double precision, OUT mean_plan_time double precision, OUT stddev_plan_time double precision, OUT calls bigint, OUT total_exec_time double precision, OUT min_exec_time double precision, OUT max_exec_time double precision, OUT mean_exec_time double precision, OUT stddev_exec_time double precision, OUT rows bigint, OUT shared_blks_hit bigint, OUT shared_blks_read bigint, OUT shared_blks_dirtied bigint, OUT shared_blks_written bigint, OUT local_blks_hit bigint, OUT local_blks_read bigint, OUT local_blks_dirtied bigint, OUT local_blks_written bigint, OUT temp_blks_read bigint, OUT temp_blks_written bigint, OUT shared_blk_read_time double precision, OUT shared_blk_write_time double precision, OUT local_blk_read_time double precision, OUT local_blk_write_time double precision, OUT temp_blk_read_time double precision, OUT temp_blk_write_time double precision, OUT wal_records bigint, OUT wal_fpi bigint, OUT wal_bytes numeric, OUT jit_functions bigint, OUT jit_generation_time double precision, OUT jit_inlining_count bigint, OUT jit_inlining_time double precision, OUT jit_optimization_count bigint, OUT jit_optimization_time double precision, OUT jit_emission_count bigint, OUT jit_emission_time double precision, OUT jit_deform_count bigint, OUT jit_deform_time double precision, OUT stats_since timestamp with time zone, OUT minmax_stats_since timestamp with time zone); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pg_stat_statements(showtext boolean, OUT userid oid, OUT dbid oid, OUT toplevel boolean, OUT queryid bigint, OUT query text, OUT plans bigint, OUT total_plan_time double precision, OUT min_plan_time double precision, OUT max_plan_time double precision, OUT mean_plan_time double precision, OUT stddev_plan_time double precision, OUT calls bigint, OUT total_exec_time double precision, OUT min_exec_time double precision, OUT max_exec_time double precision, OUT mean_exec_time double precision, OUT stddev_exec_time double precision, OUT rows bigint, OUT shared_blks_hit bigint, OUT shared_blks_read bigint, OUT shared_blks_dirtied bigint, OUT shared_blks_written bigint, OUT local_blks_hit bigint, OUT local_blks_read bigint, OUT local_blks_dirtied bigint, OUT local_blks_written bigint, OUT temp_blks_read bigint, OUT temp_blks_written bigint, OUT shared_blk_read_time double precision, OUT shared_blk_write_time double precision, OUT local_blk_read_time double precision, OUT local_blk_write_time double precision, OUT temp_blk_read_time double precision, OUT temp_blk_write_time double precision, OUT wal_records bigint, OUT wal_fpi bigint, OUT wal_bytes numeric, OUT jit_functions bigint, OUT jit_generation_time double precision, OUT jit_inlining_count bigint, OUT jit_inlining_time double precision, OUT jit_optimization_count bigint, OUT jit_optimization_time double precision, OUT jit_emission_count bigint, OUT jit_emission_time double precision, OUT jit_deform_count bigint, OUT jit_deform_time double precision, OUT stats_since timestamp with time zone, OUT minmax_stats_since timestamp with time zone) FROM postgres;
GRANT ALL ON FUNCTION extensions.pg_stat_statements(showtext boolean, OUT userid oid, OUT dbid oid, OUT toplevel boolean, OUT queryid bigint, OUT query text, OUT plans bigint, OUT total_plan_time double precision, OUT min_plan_time double precision, OUT max_plan_time double precision, OUT mean_plan_time double precision, OUT stddev_plan_time double precision, OUT calls bigint, OUT total_exec_time double precision, OUT min_exec_time double precision, OUT max_exec_time double precision, OUT mean_exec_time double precision, OUT stddev_exec_time double precision, OUT rows bigint, OUT shared_blks_hit bigint, OUT shared_blks_read bigint, OUT shared_blks_dirtied bigint, OUT shared_blks_written bigint, OUT local_blks_hit bigint, OUT local_blks_read bigint, OUT local_blks_dirtied bigint, OUT local_blks_written bigint, OUT temp_blks_read bigint, OUT temp_blks_written bigint, OUT shared_blk_read_time double precision, OUT shared_blk_write_time double precision, OUT local_blk_read_time double precision, OUT local_blk_write_time double precision, OUT temp_blk_read_time double precision, OUT temp_blk_write_time double precision, OUT wal_records bigint, OUT wal_fpi bigint, OUT wal_bytes numeric, OUT jit_functions bigint, OUT jit_generation_time double precision, OUT jit_inlining_count bigint, OUT jit_inlining_time double precision, OUT jit_optimization_count bigint, OUT jit_optimization_time double precision, OUT jit_emission_count bigint, OUT jit_emission_time double precision, OUT jit_deform_count bigint, OUT jit_deform_time double precision, OUT stats_since timestamp with time zone, OUT minmax_stats_since timestamp with time zone) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pg_stat_statements(showtext boolean, OUT userid oid, OUT dbid oid, OUT toplevel boolean, OUT queryid bigint, OUT query text, OUT plans bigint, OUT total_plan_time double precision, OUT min_plan_time double precision, OUT max_plan_time double precision, OUT mean_plan_time double precision, OUT stddev_plan_time double precision, OUT calls bigint, OUT total_exec_time double precision, OUT min_exec_time double precision, OUT max_exec_time double precision, OUT mean_exec_time double precision, OUT stddev_exec_time double precision, OUT rows bigint, OUT shared_blks_hit bigint, OUT shared_blks_read bigint, OUT shared_blks_dirtied bigint, OUT shared_blks_written bigint, OUT local_blks_hit bigint, OUT local_blks_read bigint, OUT local_blks_dirtied bigint, OUT local_blks_written bigint, OUT temp_blks_read bigint, OUT temp_blks_written bigint, OUT shared_blk_read_time double precision, OUT shared_blk_write_time double precision, OUT local_blk_read_time double precision, OUT local_blk_write_time double precision, OUT temp_blk_read_time double precision, OUT temp_blk_write_time double precision, OUT wal_records bigint, OUT wal_fpi bigint, OUT wal_bytes numeric, OUT jit_functions bigint, OUT jit_generation_time double precision, OUT jit_inlining_count bigint, OUT jit_inlining_time double precision, OUT jit_optimization_count bigint, OUT jit_optimization_time double precision, OUT jit_emission_count bigint, OUT jit_emission_time double precision, OUT jit_deform_count bigint, OUT jit_deform_time double precision, OUT stats_since timestamp with time zone, OUT minmax_stats_since timestamp with time zone) TO dashboard_user;


--
-- Name: FUNCTION pg_stat_statements_info(OUT dealloc bigint, OUT stats_reset timestamp with time zone); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pg_stat_statements_info(OUT dealloc bigint, OUT stats_reset timestamp with time zone) FROM postgres;
GRANT ALL ON FUNCTION extensions.pg_stat_statements_info(OUT dealloc bigint, OUT stats_reset timestamp with time zone) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pg_stat_statements_info(OUT dealloc bigint, OUT stats_reset timestamp with time zone) TO dashboard_user;


--
-- Name: FUNCTION pg_stat_statements_reset(userid oid, dbid oid, queryid bigint, minmax_only boolean); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pg_stat_statements_reset(userid oid, dbid oid, queryid bigint, minmax_only boolean) FROM postgres;
GRANT ALL ON FUNCTION extensions.pg_stat_statements_reset(userid oid, dbid oid, queryid bigint, minmax_only boolean) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pg_stat_statements_reset(userid oid, dbid oid, queryid bigint, minmax_only boolean) TO dashboard_user;


--
-- Name: FUNCTION pgp_armor_headers(text, OUT key text, OUT value text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_armor_headers(text, OUT key text, OUT value text) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_armor_headers(text, OUT key text, OUT value text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_armor_headers(text, OUT key text, OUT value text) TO dashboard_user;


--
-- Name: FUNCTION pgp_key_id(bytea); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_key_id(bytea) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_key_id(bytea) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_key_id(bytea) TO dashboard_user;


--
-- Name: FUNCTION pgp_pub_decrypt(bytea, bytea); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_pub_decrypt(bytea, bytea) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_pub_decrypt(bytea, bytea) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_pub_decrypt(bytea, bytea) TO dashboard_user;


--
-- Name: FUNCTION pgp_pub_decrypt(bytea, bytea, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_pub_decrypt(bytea, bytea, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_pub_decrypt(bytea, bytea, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_pub_decrypt(bytea, bytea, text) TO dashboard_user;


--
-- Name: FUNCTION pgp_pub_decrypt(bytea, bytea, text, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_pub_decrypt(bytea, bytea, text, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_pub_decrypt(bytea, bytea, text, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_pub_decrypt(bytea, bytea, text, text) TO dashboard_user;


--
-- Name: FUNCTION pgp_pub_decrypt_bytea(bytea, bytea); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_pub_decrypt_bytea(bytea, bytea) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_pub_decrypt_bytea(bytea, bytea) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_pub_decrypt_bytea(bytea, bytea) TO dashboard_user;


--
-- Name: FUNCTION pgp_pub_decrypt_bytea(bytea, bytea, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_pub_decrypt_bytea(bytea, bytea, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_pub_decrypt_bytea(bytea, bytea, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_pub_decrypt_bytea(bytea, bytea, text) TO dashboard_user;


--
-- Name: FUNCTION pgp_pub_decrypt_bytea(bytea, bytea, text, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_pub_decrypt_bytea(bytea, bytea, text, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_pub_decrypt_bytea(bytea, bytea, text, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_pub_decrypt_bytea(bytea, bytea, text, text) TO dashboard_user;


--
-- Name: FUNCTION pgp_pub_encrypt(text, bytea); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_pub_encrypt(text, bytea) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_pub_encrypt(text, bytea) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_pub_encrypt(text, bytea) TO dashboard_user;


--
-- Name: FUNCTION pgp_pub_encrypt(text, bytea, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_pub_encrypt(text, bytea, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_pub_encrypt(text, bytea, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_pub_encrypt(text, bytea, text) TO dashboard_user;


--
-- Name: FUNCTION pgp_pub_encrypt_bytea(bytea, bytea); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_pub_encrypt_bytea(bytea, bytea) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_pub_encrypt_bytea(bytea, bytea) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_pub_encrypt_bytea(bytea, bytea) TO dashboard_user;


--
-- Name: FUNCTION pgp_pub_encrypt_bytea(bytea, bytea, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_pub_encrypt_bytea(bytea, bytea, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_pub_encrypt_bytea(bytea, bytea, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_pub_encrypt_bytea(bytea, bytea, text) TO dashboard_user;


--
-- Name: FUNCTION pgp_sym_decrypt(bytea, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_sym_decrypt(bytea, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_sym_decrypt(bytea, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_sym_decrypt(bytea, text) TO dashboard_user;


--
-- Name: FUNCTION pgp_sym_decrypt(bytea, text, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_sym_decrypt(bytea, text, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_sym_decrypt(bytea, text, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_sym_decrypt(bytea, text, text) TO dashboard_user;


--
-- Name: FUNCTION pgp_sym_decrypt_bytea(bytea, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_sym_decrypt_bytea(bytea, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_sym_decrypt_bytea(bytea, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_sym_decrypt_bytea(bytea, text) TO dashboard_user;


--
-- Name: FUNCTION pgp_sym_decrypt_bytea(bytea, text, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_sym_decrypt_bytea(bytea, text, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_sym_decrypt_bytea(bytea, text, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_sym_decrypt_bytea(bytea, text, text) TO dashboard_user;


--
-- Name: FUNCTION pgp_sym_encrypt(text, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_sym_encrypt(text, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_sym_encrypt(text, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_sym_encrypt(text, text) TO dashboard_user;


--
-- Name: FUNCTION pgp_sym_encrypt(text, text, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_sym_encrypt(text, text, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_sym_encrypt(text, text, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_sym_encrypt(text, text, text) TO dashboard_user;


--
-- Name: FUNCTION pgp_sym_encrypt_bytea(bytea, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_sym_encrypt_bytea(bytea, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_sym_encrypt_bytea(bytea, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_sym_encrypt_bytea(bytea, text) TO dashboard_user;


--
-- Name: FUNCTION pgp_sym_encrypt_bytea(bytea, text, text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.pgp_sym_encrypt_bytea(bytea, text, text) FROM postgres;
GRANT ALL ON FUNCTION extensions.pgp_sym_encrypt_bytea(bytea, text, text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.pgp_sym_encrypt_bytea(bytea, text, text) TO dashboard_user;


--
-- Name: FUNCTION pgrst_ddl_watch(); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.pgrst_ddl_watch() TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION pgrst_drop_watch(); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.pgrst_drop_watch() TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION set_graphql_placeholder(); Type: ACL; Schema: extensions; Owner: supabase_admin
--

GRANT ALL ON FUNCTION extensions.set_graphql_placeholder() TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION uuid_generate_v1(); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.uuid_generate_v1() FROM postgres;
GRANT ALL ON FUNCTION extensions.uuid_generate_v1() TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.uuid_generate_v1() TO dashboard_user;


--
-- Name: FUNCTION uuid_generate_v1mc(); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.uuid_generate_v1mc() FROM postgres;
GRANT ALL ON FUNCTION extensions.uuid_generate_v1mc() TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.uuid_generate_v1mc() TO dashboard_user;


--
-- Name: FUNCTION uuid_generate_v3(namespace uuid, name text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.uuid_generate_v3(namespace uuid, name text) FROM postgres;
GRANT ALL ON FUNCTION extensions.uuid_generate_v3(namespace uuid, name text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.uuid_generate_v3(namespace uuid, name text) TO dashboard_user;


--
-- Name: FUNCTION uuid_generate_v4(); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.uuid_generate_v4() FROM postgres;
GRANT ALL ON FUNCTION extensions.uuid_generate_v4() TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.uuid_generate_v4() TO dashboard_user;


--
-- Name: FUNCTION uuid_generate_v5(namespace uuid, name text); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.uuid_generate_v5(namespace uuid, name text) FROM postgres;
GRANT ALL ON FUNCTION extensions.uuid_generate_v5(namespace uuid, name text) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.uuid_generate_v5(namespace uuid, name text) TO dashboard_user;


--
-- Name: FUNCTION uuid_nil(); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.uuid_nil() FROM postgres;
GRANT ALL ON FUNCTION extensions.uuid_nil() TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.uuid_nil() TO dashboard_user;


--
-- Name: FUNCTION uuid_ns_dns(); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.uuid_ns_dns() FROM postgres;
GRANT ALL ON FUNCTION extensions.uuid_ns_dns() TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.uuid_ns_dns() TO dashboard_user;


--
-- Name: FUNCTION uuid_ns_oid(); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.uuid_ns_oid() FROM postgres;
GRANT ALL ON FUNCTION extensions.uuid_ns_oid() TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.uuid_ns_oid() TO dashboard_user;


--
-- Name: FUNCTION uuid_ns_url(); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.uuid_ns_url() FROM postgres;
GRANT ALL ON FUNCTION extensions.uuid_ns_url() TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.uuid_ns_url() TO dashboard_user;


--
-- Name: FUNCTION uuid_ns_x500(); Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON FUNCTION extensions.uuid_ns_x500() FROM postgres;
GRANT ALL ON FUNCTION extensions.uuid_ns_x500() TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION extensions.uuid_ns_x500() TO dashboard_user;


--
-- Name: FUNCTION graphql("operationName" text, query text, variables jsonb, extensions jsonb); Type: ACL; Schema: graphql_public; Owner: supabase_admin
--

GRANT ALL ON FUNCTION graphql_public.graphql("operationName" text, query text, variables jsonb, extensions jsonb) TO postgres;
GRANT ALL ON FUNCTION graphql_public.graphql("operationName" text, query text, variables jsonb, extensions jsonb) TO anon;
GRANT ALL ON FUNCTION graphql_public.graphql("operationName" text, query text, variables jsonb, extensions jsonb) TO authenticated;
GRANT ALL ON FUNCTION graphql_public.graphql("operationName" text, query text, variables jsonb, extensions jsonb) TO service_role;


--
-- Name: FUNCTION pg_reload_conf(); Type: ACL; Schema: pg_catalog; Owner: supabase_admin
--

GRANT ALL ON FUNCTION pg_catalog.pg_reload_conf() TO postgres WITH GRANT OPTION;


--
-- Name: FUNCTION get_auth(p_usename text); Type: ACL; Schema: pgbouncer; Owner: supabase_admin
--

REVOKE ALL ON FUNCTION pgbouncer.get_auth(p_usename text) FROM PUBLIC;
GRANT ALL ON FUNCTION pgbouncer.get_auth(p_usename text) TO pgbouncer;


--
-- Name: FUNCTION rls_auto_enable(); Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON FUNCTION public.rls_auto_enable() TO anon;
GRANT ALL ON FUNCTION public.rls_auto_enable() TO authenticated;
GRANT ALL ON FUNCTION public.rls_auto_enable() TO service_role;


--
-- Name: FUNCTION update_product_likes_count(); Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON FUNCTION public.update_product_likes_count() TO anon;
GRANT ALL ON FUNCTION public.update_product_likes_count() TO authenticated;
GRANT ALL ON FUNCTION public.update_product_likes_count() TO service_role;


--
-- Name: FUNCTION apply_rls(wal jsonb, max_record_bytes integer); Type: ACL; Schema: realtime; Owner: supabase_admin
--

GRANT ALL ON FUNCTION realtime.apply_rls(wal jsonb, max_record_bytes integer) TO postgres;
GRANT ALL ON FUNCTION realtime.apply_rls(wal jsonb, max_record_bytes integer) TO dashboard_user;
GRANT ALL ON FUNCTION realtime.apply_rls(wal jsonb, max_record_bytes integer) TO anon;
GRANT ALL ON FUNCTION realtime.apply_rls(wal jsonb, max_record_bytes integer) TO authenticated;
GRANT ALL ON FUNCTION realtime.apply_rls(wal jsonb, max_record_bytes integer) TO service_role;
GRANT ALL ON FUNCTION realtime.apply_rls(wal jsonb, max_record_bytes integer) TO supabase_realtime_admin;


--
-- Name: FUNCTION broadcast_changes(topic_name text, event_name text, operation text, table_name text, table_schema text, new record, old record, level text); Type: ACL; Schema: realtime; Owner: supabase_admin
--

GRANT ALL ON FUNCTION realtime.broadcast_changes(topic_name text, event_name text, operation text, table_name text, table_schema text, new record, old record, level text) TO postgres;
GRANT ALL ON FUNCTION realtime.broadcast_changes(topic_name text, event_name text, operation text, table_name text, table_schema text, new record, old record, level text) TO dashboard_user;


--
-- Name: FUNCTION build_prepared_statement_sql(prepared_statement_name text, entity regclass, columns realtime.wal_column[]); Type: ACL; Schema: realtime; Owner: supabase_admin
--

GRANT ALL ON FUNCTION realtime.build_prepared_statement_sql(prepared_statement_name text, entity regclass, columns realtime.wal_column[]) TO postgres;
GRANT ALL ON FUNCTION realtime.build_prepared_statement_sql(prepared_statement_name text, entity regclass, columns realtime.wal_column[]) TO dashboard_user;
GRANT ALL ON FUNCTION realtime.build_prepared_statement_sql(prepared_statement_name text, entity regclass, columns realtime.wal_column[]) TO anon;
GRANT ALL ON FUNCTION realtime.build_prepared_statement_sql(prepared_statement_name text, entity regclass, columns realtime.wal_column[]) TO authenticated;
GRANT ALL ON FUNCTION realtime.build_prepared_statement_sql(prepared_statement_name text, entity regclass, columns realtime.wal_column[]) TO service_role;
GRANT ALL ON FUNCTION realtime.build_prepared_statement_sql(prepared_statement_name text, entity regclass, columns realtime.wal_column[]) TO supabase_realtime_admin;


--
-- Name: FUNCTION "cast"(val text, type_ regtype); Type: ACL; Schema: realtime; Owner: supabase_admin
--

GRANT ALL ON FUNCTION realtime."cast"(val text, type_ regtype) TO postgres;
GRANT ALL ON FUNCTION realtime."cast"(val text, type_ regtype) TO dashboard_user;
GRANT ALL ON FUNCTION realtime."cast"(val text, type_ regtype) TO anon;
GRANT ALL ON FUNCTION realtime."cast"(val text, type_ regtype) TO authenticated;
GRANT ALL ON FUNCTION realtime."cast"(val text, type_ regtype) TO service_role;
GRANT ALL ON FUNCTION realtime."cast"(val text, type_ regtype) TO supabase_realtime_admin;


--
-- Name: FUNCTION check_equality_op(op realtime.equality_op, type_ regtype, val_1 text, val_2 text); Type: ACL; Schema: realtime; Owner: supabase_admin
--

GRANT ALL ON FUNCTION realtime.check_equality_op(op realtime.equality_op, type_ regtype, val_1 text, val_2 text) TO postgres;
GRANT ALL ON FUNCTION realtime.check_equality_op(op realtime.equality_op, type_ regtype, val_1 text, val_2 text) TO dashboard_user;
GRANT ALL ON FUNCTION realtime.check_equality_op(op realtime.equality_op, type_ regtype, val_1 text, val_2 text) TO anon;
GRANT ALL ON FUNCTION realtime.check_equality_op(op realtime.equality_op, type_ regtype, val_1 text, val_2 text) TO authenticated;
GRANT ALL ON FUNCTION realtime.check_equality_op(op realtime.equality_op, type_ regtype, val_1 text, val_2 text) TO service_role;
GRANT ALL ON FUNCTION realtime.check_equality_op(op realtime.equality_op, type_ regtype, val_1 text, val_2 text) TO supabase_realtime_admin;


--
-- Name: FUNCTION is_visible_through_filters(columns realtime.wal_column[], filters realtime.user_defined_filter[]); Type: ACL; Schema: realtime; Owner: supabase_admin
--

GRANT ALL ON FUNCTION realtime.is_visible_through_filters(columns realtime.wal_column[], filters realtime.user_defined_filter[]) TO postgres;
GRANT ALL ON FUNCTION realtime.is_visible_through_filters(columns realtime.wal_column[], filters realtime.user_defined_filter[]) TO dashboard_user;
GRANT ALL ON FUNCTION realtime.is_visible_through_filters(columns realtime.wal_column[], filters realtime.user_defined_filter[]) TO anon;
GRANT ALL ON FUNCTION realtime.is_visible_through_filters(columns realtime.wal_column[], filters realtime.user_defined_filter[]) TO authenticated;
GRANT ALL ON FUNCTION realtime.is_visible_through_filters(columns realtime.wal_column[], filters realtime.user_defined_filter[]) TO service_role;
GRANT ALL ON FUNCTION realtime.is_visible_through_filters(columns realtime.wal_column[], filters realtime.user_defined_filter[]) TO supabase_realtime_admin;


--
-- Name: FUNCTION list_changes(publication name, slot_name name, max_changes integer, max_record_bytes integer); Type: ACL; Schema: realtime; Owner: supabase_admin
--

GRANT ALL ON FUNCTION realtime.list_changes(publication name, slot_name name, max_changes integer, max_record_bytes integer) TO postgres;
GRANT ALL ON FUNCTION realtime.list_changes(publication name, slot_name name, max_changes integer, max_record_bytes integer) TO dashboard_user;


--
-- Name: FUNCTION quote_wal2json(entity regclass); Type: ACL; Schema: realtime; Owner: supabase_admin
--

GRANT ALL ON FUNCTION realtime.quote_wal2json(entity regclass) TO postgres;
GRANT ALL ON FUNCTION realtime.quote_wal2json(entity regclass) TO dashboard_user;
GRANT ALL ON FUNCTION realtime.quote_wal2json(entity regclass) TO anon;
GRANT ALL ON FUNCTION realtime.quote_wal2json(entity regclass) TO authenticated;
GRANT ALL ON FUNCTION realtime.quote_wal2json(entity regclass) TO service_role;
GRANT ALL ON FUNCTION realtime.quote_wal2json(entity regclass) TO supabase_realtime_admin;


--
-- Name: FUNCTION send(payload jsonb, event text, topic text, private boolean); Type: ACL; Schema: realtime; Owner: supabase_admin
--

GRANT ALL ON FUNCTION realtime.send(payload jsonb, event text, topic text, private boolean) TO postgres;
GRANT ALL ON FUNCTION realtime.send(payload jsonb, event text, topic text, private boolean) TO dashboard_user;


--
-- Name: FUNCTION send_binary(payload bytea, event text, topic text, private boolean); Type: ACL; Schema: realtime; Owner: supabase_admin
--

GRANT ALL ON FUNCTION realtime.send_binary(payload bytea, event text, topic text, private boolean) TO postgres;
GRANT ALL ON FUNCTION realtime.send_binary(payload bytea, event text, topic text, private boolean) TO dashboard_user;


--
-- Name: FUNCTION subscription_check_filters(); Type: ACL; Schema: realtime; Owner: supabase_admin
--

GRANT ALL ON FUNCTION realtime.subscription_check_filters() TO postgres;
GRANT ALL ON FUNCTION realtime.subscription_check_filters() TO dashboard_user;
GRANT ALL ON FUNCTION realtime.subscription_check_filters() TO anon;
GRANT ALL ON FUNCTION realtime.subscription_check_filters() TO authenticated;
GRANT ALL ON FUNCTION realtime.subscription_check_filters() TO service_role;
GRANT ALL ON FUNCTION realtime.subscription_check_filters() TO supabase_realtime_admin;


--
-- Name: FUNCTION to_regrole(role_name text); Type: ACL; Schema: realtime; Owner: supabase_admin
--

GRANT ALL ON FUNCTION realtime.to_regrole(role_name text) TO postgres;
GRANT ALL ON FUNCTION realtime.to_regrole(role_name text) TO dashboard_user;
GRANT ALL ON FUNCTION realtime.to_regrole(role_name text) TO anon;
GRANT ALL ON FUNCTION realtime.to_regrole(role_name text) TO authenticated;
GRANT ALL ON FUNCTION realtime.to_regrole(role_name text) TO service_role;
GRANT ALL ON FUNCTION realtime.to_regrole(role_name text) TO supabase_realtime_admin;


--
-- Name: FUNCTION topic(); Type: ACL; Schema: realtime; Owner: supabase_realtime_admin
--

GRANT ALL ON FUNCTION realtime.topic() TO postgres;
GRANT ALL ON FUNCTION realtime.topic() TO dashboard_user;


--
-- Name: FUNCTION wal2json_escape_identifier(name text); Type: ACL; Schema: realtime; Owner: supabase_admin
--

GRANT ALL ON FUNCTION realtime.wal2json_escape_identifier(name text) TO postgres;
GRANT ALL ON FUNCTION realtime.wal2json_escape_identifier(name text) TO dashboard_user;


--
-- Name: FUNCTION _crypto_aead_det_decrypt(message bytea, additional bytea, key_id bigint, context bytea, nonce bytea); Type: ACL; Schema: vault; Owner: supabase_admin
--

GRANT ALL ON FUNCTION vault._crypto_aead_det_decrypt(message bytea, additional bytea, key_id bigint, context bytea, nonce bytea) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION vault._crypto_aead_det_decrypt(message bytea, additional bytea, key_id bigint, context bytea, nonce bytea) TO service_role;


--
-- Name: FUNCTION create_secret(new_secret text, new_name text, new_description text, new_key_id uuid); Type: ACL; Schema: vault; Owner: supabase_admin
--

GRANT ALL ON FUNCTION vault.create_secret(new_secret text, new_name text, new_description text, new_key_id uuid) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION vault.create_secret(new_secret text, new_name text, new_description text, new_key_id uuid) TO service_role;


--
-- Name: FUNCTION update_secret(secret_id uuid, new_secret text, new_name text, new_description text, new_key_id uuid); Type: ACL; Schema: vault; Owner: supabase_admin
--

GRANT ALL ON FUNCTION vault.update_secret(secret_id uuid, new_secret text, new_name text, new_description text, new_key_id uuid) TO postgres WITH GRANT OPTION;
GRANT ALL ON FUNCTION vault.update_secret(secret_id uuid, new_secret text, new_name text, new_description text, new_key_id uuid) TO service_role;


--
-- Name: TABLE audit_log_entries; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON TABLE auth.audit_log_entries TO dashboard_user;
GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.audit_log_entries TO postgres;
GRANT SELECT ON TABLE auth.audit_log_entries TO postgres WITH GRANT OPTION;


--
-- Name: TABLE custom_oauth_providers; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON TABLE auth.custom_oauth_providers TO postgres;
GRANT ALL ON TABLE auth.custom_oauth_providers TO dashboard_user;


--
-- Name: TABLE flow_state; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.flow_state TO postgres;
GRANT SELECT ON TABLE auth.flow_state TO postgres WITH GRANT OPTION;
GRANT ALL ON TABLE auth.flow_state TO dashboard_user;


--
-- Name: TABLE identities; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.identities TO postgres;
GRANT SELECT ON TABLE auth.identities TO postgres WITH GRANT OPTION;
GRANT ALL ON TABLE auth.identities TO dashboard_user;


--
-- Name: TABLE instances; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON TABLE auth.instances TO dashboard_user;
GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.instances TO postgres;
GRANT SELECT ON TABLE auth.instances TO postgres WITH GRANT OPTION;


--
-- Name: TABLE mfa_amr_claims; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.mfa_amr_claims TO postgres;
GRANT SELECT ON TABLE auth.mfa_amr_claims TO postgres WITH GRANT OPTION;
GRANT ALL ON TABLE auth.mfa_amr_claims TO dashboard_user;


--
-- Name: TABLE mfa_challenges; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.mfa_challenges TO postgres;
GRANT SELECT ON TABLE auth.mfa_challenges TO postgres WITH GRANT OPTION;
GRANT ALL ON TABLE auth.mfa_challenges TO dashboard_user;


--
-- Name: TABLE mfa_factors; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.mfa_factors TO postgres;
GRANT SELECT ON TABLE auth.mfa_factors TO postgres WITH GRANT OPTION;
GRANT ALL ON TABLE auth.mfa_factors TO dashboard_user;


--
-- Name: TABLE oauth_authorizations; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON TABLE auth.oauth_authorizations TO postgres;
GRANT ALL ON TABLE auth.oauth_authorizations TO dashboard_user;


--
-- Name: TABLE oauth_client_states; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON TABLE auth.oauth_client_states TO postgres;
GRANT ALL ON TABLE auth.oauth_client_states TO dashboard_user;


--
-- Name: TABLE oauth_clients; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON TABLE auth.oauth_clients TO postgres;
GRANT ALL ON TABLE auth.oauth_clients TO dashboard_user;


--
-- Name: TABLE oauth_consents; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON TABLE auth.oauth_consents TO postgres;
GRANT ALL ON TABLE auth.oauth_consents TO dashboard_user;


--
-- Name: TABLE one_time_tokens; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.one_time_tokens TO postgres;
GRANT SELECT ON TABLE auth.one_time_tokens TO postgres WITH GRANT OPTION;
GRANT ALL ON TABLE auth.one_time_tokens TO dashboard_user;


--
-- Name: TABLE refresh_tokens; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON TABLE auth.refresh_tokens TO dashboard_user;
GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.refresh_tokens TO postgres;
GRANT SELECT ON TABLE auth.refresh_tokens TO postgres WITH GRANT OPTION;


--
-- Name: SEQUENCE refresh_tokens_id_seq; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON SEQUENCE auth.refresh_tokens_id_seq TO dashboard_user;
GRANT ALL ON SEQUENCE auth.refresh_tokens_id_seq TO postgres;


--
-- Name: TABLE saml_providers; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.saml_providers TO postgres;
GRANT SELECT ON TABLE auth.saml_providers TO postgres WITH GRANT OPTION;
GRANT ALL ON TABLE auth.saml_providers TO dashboard_user;


--
-- Name: TABLE saml_relay_states; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.saml_relay_states TO postgres;
GRANT SELECT ON TABLE auth.saml_relay_states TO postgres WITH GRANT OPTION;
GRANT ALL ON TABLE auth.saml_relay_states TO dashboard_user;


--
-- Name: TABLE schema_migrations; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT SELECT ON TABLE auth.schema_migrations TO postgres WITH GRANT OPTION;


--
-- Name: TABLE sessions; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.sessions TO postgres;
GRANT SELECT ON TABLE auth.sessions TO postgres WITH GRANT OPTION;
GRANT ALL ON TABLE auth.sessions TO dashboard_user;


--
-- Name: TABLE sso_domains; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.sso_domains TO postgres;
GRANT SELECT ON TABLE auth.sso_domains TO postgres WITH GRANT OPTION;
GRANT ALL ON TABLE auth.sso_domains TO dashboard_user;


--
-- Name: TABLE sso_providers; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.sso_providers TO postgres;
GRANT SELECT ON TABLE auth.sso_providers TO postgres WITH GRANT OPTION;
GRANT ALL ON TABLE auth.sso_providers TO dashboard_user;


--
-- Name: TABLE users; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON TABLE auth.users TO dashboard_user;
GRANT INSERT,REFERENCES,DELETE,TRIGGER,TRUNCATE,MAINTAIN,UPDATE ON TABLE auth.users TO postgres;
GRANT SELECT ON TABLE auth.users TO postgres WITH GRANT OPTION;


--
-- Name: TABLE webauthn_challenges; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON TABLE auth.webauthn_challenges TO postgres;
GRANT ALL ON TABLE auth.webauthn_challenges TO dashboard_user;


--
-- Name: TABLE webauthn_credentials; Type: ACL; Schema: auth; Owner: supabase_auth_admin
--

GRANT ALL ON TABLE auth.webauthn_credentials TO postgres;
GRANT ALL ON TABLE auth.webauthn_credentials TO dashboard_user;


--
-- Name: TABLE pg_stat_statements; Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON TABLE extensions.pg_stat_statements FROM postgres;
GRANT ALL ON TABLE extensions.pg_stat_statements TO postgres WITH GRANT OPTION;
GRANT ALL ON TABLE extensions.pg_stat_statements TO dashboard_user;


--
-- Name: TABLE pg_stat_statements_info; Type: ACL; Schema: extensions; Owner: postgres
--

REVOKE ALL ON TABLE extensions.pg_stat_statements_info FROM postgres;
GRANT ALL ON TABLE extensions.pg_stat_statements_info TO postgres WITH GRANT OPTION;
GRANT ALL ON TABLE extensions.pg_stat_statements_info TO dashboard_user;


--
-- Name: TABLE bot_users; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.bot_users TO anon;
GRANT ALL ON TABLE public.bot_users TO authenticated;
GRANT ALL ON TABLE public.bot_users TO service_role;


--
-- Name: SEQUENCE bot_users_id_seq; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON SEQUENCE public.bot_users_id_seq TO anon;
GRANT ALL ON SEQUENCE public.bot_users_id_seq TO authenticated;
GRANT ALL ON SEQUENCE public.bot_users_id_seq TO service_role;


--
-- Name: TABLE brands; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.brands TO anon;
GRANT ALL ON TABLE public.brands TO authenticated;
GRANT ALL ON TABLE public.brands TO service_role;


--
-- Name: TABLE categories; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.categories TO anon;
GRANT ALL ON TABLE public.categories TO authenticated;
GRANT ALL ON TABLE public.categories TO service_role;


--
-- Name: TABLE drivers; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.drivers TO anon;
GRANT ALL ON TABLE public.drivers TO authenticated;
GRANT ALL ON TABLE public.drivers TO service_role;


--
-- Name: TABLE integrated_chats; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.integrated_chats TO anon;
GRANT ALL ON TABLE public.integrated_chats TO authenticated;
GRANT ALL ON TABLE public.integrated_chats TO service_role;


--
-- Name: TABLE meetup_workers; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.meetup_workers TO anon;
GRANT ALL ON TABLE public.meetup_workers TO authenticated;
GRANT ALL ON TABLE public.meetup_workers TO service_role;


--
-- Name: TABLE order_notifications; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.order_notifications TO anon;
GRANT ALL ON TABLE public.order_notifications TO authenticated;
GRANT ALL ON TABLE public.order_notifications TO service_role;


--
-- Name: TABLE orders; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.orders TO anon;
GRANT ALL ON TABLE public.orders TO authenticated;
GRANT ALL ON TABLE public.orders TO service_role;


--
-- Name: TABLE product_likes; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.product_likes TO anon;
GRANT ALL ON TABLE public.product_likes TO authenticated;
GRANT ALL ON TABLE public.product_likes TO service_role;


--
-- Name: TABLE product_prices; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.product_prices TO anon;
GRANT ALL ON TABLE public.product_prices TO authenticated;
GRANT ALL ON TABLE public.product_prices TO service_role;


--
-- Name: TABLE products; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.products TO anon;
GRANT ALL ON TABLE public.products TO authenticated;
GRANT ALL ON TABLE public.products TO service_role;


--
-- Name: TABLE shop_settings; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.shop_settings TO anon;
GRANT ALL ON TABLE public.shop_settings TO authenticated;
GRANT ALL ON TABLE public.shop_settings TO service_role;


--
-- Name: TABLE messages; Type: ACL; Schema: realtime; Owner: supabase_realtime_admin
--

GRANT ALL ON TABLE realtime.messages TO postgres;
GRANT ALL ON TABLE realtime.messages TO dashboard_user;
GRANT SELECT,INSERT,UPDATE ON TABLE realtime.messages TO anon;
GRANT SELECT,INSERT,UPDATE ON TABLE realtime.messages TO authenticated;
GRANT SELECT,INSERT,UPDATE ON TABLE realtime.messages TO service_role;


--
-- Name: TABLE messages_2026_06_20; Type: ACL; Schema: realtime; Owner: supabase_realtime_admin
--

GRANT ALL ON TABLE realtime.messages_2026_06_20 TO postgres;
GRANT ALL ON TABLE realtime.messages_2026_06_20 TO dashboard_user;


--
-- Name: TABLE messages_2026_06_21; Type: ACL; Schema: realtime; Owner: supabase_realtime_admin
--

GRANT ALL ON TABLE realtime.messages_2026_06_21 TO postgres;
GRANT ALL ON TABLE realtime.messages_2026_06_21 TO dashboard_user;


--
-- Name: TABLE messages_2026_06_22; Type: ACL; Schema: realtime; Owner: supabase_realtime_admin
--

GRANT ALL ON TABLE realtime.messages_2026_06_22 TO postgres;
GRANT ALL ON TABLE realtime.messages_2026_06_22 TO dashboard_user;


--
-- Name: TABLE messages_2026_06_23; Type: ACL; Schema: realtime; Owner: supabase_realtime_admin
--

GRANT ALL ON TABLE realtime.messages_2026_06_23 TO postgres;
GRANT ALL ON TABLE realtime.messages_2026_06_23 TO dashboard_user;


--
-- Name: TABLE messages_2026_06_24; Type: ACL; Schema: realtime; Owner: supabase_realtime_admin
--

GRANT ALL ON TABLE realtime.messages_2026_06_24 TO postgres;
GRANT ALL ON TABLE realtime.messages_2026_06_24 TO dashboard_user;


--
-- Name: TABLE messages_2026_06_25; Type: ACL; Schema: realtime; Owner: supabase_realtime_admin
--

GRANT ALL ON TABLE realtime.messages_2026_06_25 TO postgres;
GRANT ALL ON TABLE realtime.messages_2026_06_25 TO dashboard_user;


--
-- Name: TABLE messages_2026_06_26; Type: ACL; Schema: realtime; Owner: supabase_realtime_admin
--

GRANT ALL ON TABLE realtime.messages_2026_06_26 TO postgres;
GRANT ALL ON TABLE realtime.messages_2026_06_26 TO dashboard_user;


--
-- Name: TABLE schema_migrations; Type: ACL; Schema: realtime; Owner: supabase_admin
--

GRANT ALL ON TABLE realtime.schema_migrations TO postgres;
GRANT ALL ON TABLE realtime.schema_migrations TO dashboard_user;
GRANT SELECT ON TABLE realtime.schema_migrations TO anon;
GRANT SELECT ON TABLE realtime.schema_migrations TO authenticated;
GRANT SELECT ON TABLE realtime.schema_migrations TO service_role;
GRANT ALL ON TABLE realtime.schema_migrations TO supabase_realtime_admin;


--
-- Name: TABLE subscription; Type: ACL; Schema: realtime; Owner: supabase_admin
--

GRANT ALL ON TABLE realtime.subscription TO postgres;
GRANT ALL ON TABLE realtime.subscription TO dashboard_user;
GRANT SELECT ON TABLE realtime.subscription TO anon;
GRANT SELECT ON TABLE realtime.subscription TO authenticated;
GRANT SELECT ON TABLE realtime.subscription TO service_role;
GRANT ALL ON TABLE realtime.subscription TO supabase_realtime_admin;


--
-- Name: SEQUENCE subscription_id_seq; Type: ACL; Schema: realtime; Owner: supabase_admin
--

GRANT ALL ON SEQUENCE realtime.subscription_id_seq TO postgres;
GRANT ALL ON SEQUENCE realtime.subscription_id_seq TO dashboard_user;
GRANT USAGE ON SEQUENCE realtime.subscription_id_seq TO anon;
GRANT USAGE ON SEQUENCE realtime.subscription_id_seq TO authenticated;
GRANT USAGE ON SEQUENCE realtime.subscription_id_seq TO service_role;
GRANT ALL ON SEQUENCE realtime.subscription_id_seq TO supabase_realtime_admin;


--
-- Name: TABLE buckets; Type: ACL; Schema: storage; Owner: supabase_storage_admin
--

REVOKE ALL ON TABLE storage.buckets FROM supabase_storage_admin;
GRANT ALL ON TABLE storage.buckets TO supabase_storage_admin WITH GRANT OPTION;
GRANT ALL ON TABLE storage.buckets TO service_role;
GRANT ALL ON TABLE storage.buckets TO authenticated;
GRANT ALL ON TABLE storage.buckets TO anon;
GRANT ALL ON TABLE storage.buckets TO postgres WITH GRANT OPTION;


--
-- Name: TABLE buckets_analytics; Type: ACL; Schema: storage; Owner: supabase_storage_admin
--

GRANT ALL ON TABLE storage.buckets_analytics TO service_role;
GRANT ALL ON TABLE storage.buckets_analytics TO authenticated;
GRANT ALL ON TABLE storage.buckets_analytics TO anon;


--
-- Name: TABLE buckets_vectors; Type: ACL; Schema: storage; Owner: supabase_storage_admin
--

GRANT SELECT ON TABLE storage.buckets_vectors TO service_role;
GRANT SELECT ON TABLE storage.buckets_vectors TO authenticated;
GRANT SELECT ON TABLE storage.buckets_vectors TO anon;


--
-- Name: TABLE objects; Type: ACL; Schema: storage; Owner: supabase_storage_admin
--

REVOKE ALL ON TABLE storage.objects FROM supabase_storage_admin;
GRANT ALL ON TABLE storage.objects TO supabase_storage_admin WITH GRANT OPTION;
GRANT ALL ON TABLE storage.objects TO service_role;
GRANT ALL ON TABLE storage.objects TO authenticated;
GRANT ALL ON TABLE storage.objects TO anon;
GRANT ALL ON TABLE storage.objects TO postgres WITH GRANT OPTION;


--
-- Name: TABLE s3_multipart_uploads; Type: ACL; Schema: storage; Owner: supabase_storage_admin
--

GRANT ALL ON TABLE storage.s3_multipart_uploads TO service_role;
GRANT SELECT ON TABLE storage.s3_multipart_uploads TO authenticated;
GRANT SELECT ON TABLE storage.s3_multipart_uploads TO anon;


--
-- Name: TABLE s3_multipart_uploads_parts; Type: ACL; Schema: storage; Owner: supabase_storage_admin
--

GRANT ALL ON TABLE storage.s3_multipart_uploads_parts TO service_role;
GRANT SELECT ON TABLE storage.s3_multipart_uploads_parts TO authenticated;
GRANT SELECT ON TABLE storage.s3_multipart_uploads_parts TO anon;


--
-- Name: TABLE vector_indexes; Type: ACL; Schema: storage; Owner: supabase_storage_admin
--

GRANT SELECT ON TABLE storage.vector_indexes TO service_role;
GRANT SELECT ON TABLE storage.vector_indexes TO authenticated;
GRANT SELECT ON TABLE storage.vector_indexes TO anon;


--
-- Name: TABLE secrets; Type: ACL; Schema: vault; Owner: supabase_admin
--

GRANT SELECT,REFERENCES,DELETE,TRUNCATE ON TABLE vault.secrets TO postgres WITH GRANT OPTION;
GRANT SELECT,DELETE ON TABLE vault.secrets TO service_role;


--
-- Name: TABLE decrypted_secrets; Type: ACL; Schema: vault; Owner: supabase_admin
--

GRANT SELECT,REFERENCES,DELETE,TRUNCATE ON TABLE vault.decrypted_secrets TO postgres WITH GRANT OPTION;
GRANT SELECT,DELETE ON TABLE vault.decrypted_secrets TO service_role;


--
-- Name: DEFAULT PRIVILEGES FOR SEQUENCES; Type: DEFAULT ACL; Schema: auth; Owner: supabase_auth_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_auth_admin IN SCHEMA auth GRANT ALL ON SEQUENCES TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_auth_admin IN SCHEMA auth GRANT ALL ON SEQUENCES TO dashboard_user;


--
-- Name: DEFAULT PRIVILEGES FOR FUNCTIONS; Type: DEFAULT ACL; Schema: auth; Owner: supabase_auth_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_auth_admin IN SCHEMA auth GRANT ALL ON FUNCTIONS TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_auth_admin IN SCHEMA auth GRANT ALL ON FUNCTIONS TO dashboard_user;


--
-- Name: DEFAULT PRIVILEGES FOR TABLES; Type: DEFAULT ACL; Schema: auth; Owner: supabase_auth_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_auth_admin IN SCHEMA auth GRANT ALL ON TABLES TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_auth_admin IN SCHEMA auth GRANT ALL ON TABLES TO dashboard_user;


--
-- Name: DEFAULT PRIVILEGES FOR SEQUENCES; Type: DEFAULT ACL; Schema: extensions; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA extensions GRANT ALL ON SEQUENCES TO postgres WITH GRANT OPTION;


--
-- Name: DEFAULT PRIVILEGES FOR FUNCTIONS; Type: DEFAULT ACL; Schema: extensions; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA extensions GRANT ALL ON FUNCTIONS TO postgres WITH GRANT OPTION;


--
-- Name: DEFAULT PRIVILEGES FOR TABLES; Type: DEFAULT ACL; Schema: extensions; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA extensions GRANT ALL ON TABLES TO postgres WITH GRANT OPTION;


--
-- Name: DEFAULT PRIVILEGES FOR SEQUENCES; Type: DEFAULT ACL; Schema: graphql; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql GRANT ALL ON SEQUENCES TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql GRANT ALL ON SEQUENCES TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql GRANT ALL ON SEQUENCES TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql GRANT ALL ON SEQUENCES TO service_role;


--
-- Name: DEFAULT PRIVILEGES FOR FUNCTIONS; Type: DEFAULT ACL; Schema: graphql; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql GRANT ALL ON FUNCTIONS TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql GRANT ALL ON FUNCTIONS TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql GRANT ALL ON FUNCTIONS TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql GRANT ALL ON FUNCTIONS TO service_role;


--
-- Name: DEFAULT PRIVILEGES FOR TABLES; Type: DEFAULT ACL; Schema: graphql; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql GRANT ALL ON TABLES TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql GRANT ALL ON TABLES TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql GRANT ALL ON TABLES TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql GRANT ALL ON TABLES TO service_role;


--
-- Name: DEFAULT PRIVILEGES FOR SEQUENCES; Type: DEFAULT ACL; Schema: graphql_public; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql_public GRANT ALL ON SEQUENCES TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql_public GRANT ALL ON SEQUENCES TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql_public GRANT ALL ON SEQUENCES TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql_public GRANT ALL ON SEQUENCES TO service_role;


--
-- Name: DEFAULT PRIVILEGES FOR FUNCTIONS; Type: DEFAULT ACL; Schema: graphql_public; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql_public GRANT ALL ON FUNCTIONS TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql_public GRANT ALL ON FUNCTIONS TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql_public GRANT ALL ON FUNCTIONS TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql_public GRANT ALL ON FUNCTIONS TO service_role;


--
-- Name: DEFAULT PRIVILEGES FOR TABLES; Type: DEFAULT ACL; Schema: graphql_public; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql_public GRANT ALL ON TABLES TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql_public GRANT ALL ON TABLES TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql_public GRANT ALL ON TABLES TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA graphql_public GRANT ALL ON TABLES TO service_role;


--
-- Name: DEFAULT PRIVILEGES FOR SEQUENCES; Type: DEFAULT ACL; Schema: public; Owner: postgres
--

ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public GRANT ALL ON SEQUENCES TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public GRANT ALL ON SEQUENCES TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public GRANT ALL ON SEQUENCES TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public GRANT ALL ON SEQUENCES TO service_role;


--
-- Name: DEFAULT PRIVILEGES FOR SEQUENCES; Type: DEFAULT ACL; Schema: public; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA public GRANT ALL ON SEQUENCES TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA public GRANT ALL ON SEQUENCES TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA public GRANT ALL ON SEQUENCES TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA public GRANT ALL ON SEQUENCES TO service_role;


--
-- Name: DEFAULT PRIVILEGES FOR FUNCTIONS; Type: DEFAULT ACL; Schema: public; Owner: postgres
--

ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public GRANT ALL ON FUNCTIONS TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public GRANT ALL ON FUNCTIONS TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public GRANT ALL ON FUNCTIONS TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public GRANT ALL ON FUNCTIONS TO service_role;


--
-- Name: DEFAULT PRIVILEGES FOR FUNCTIONS; Type: DEFAULT ACL; Schema: public; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA public GRANT ALL ON FUNCTIONS TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA public GRANT ALL ON FUNCTIONS TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA public GRANT ALL ON FUNCTIONS TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA public GRANT ALL ON FUNCTIONS TO service_role;


--
-- Name: DEFAULT PRIVILEGES FOR TABLES; Type: DEFAULT ACL; Schema: public; Owner: postgres
--

ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public GRANT ALL ON TABLES TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public GRANT ALL ON TABLES TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public GRANT ALL ON TABLES TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public GRANT ALL ON TABLES TO service_role;


--
-- Name: DEFAULT PRIVILEGES FOR TABLES; Type: DEFAULT ACL; Schema: public; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA public GRANT ALL ON TABLES TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA public GRANT ALL ON TABLES TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA public GRANT ALL ON TABLES TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA public GRANT ALL ON TABLES TO service_role;


--
-- Name: DEFAULT PRIVILEGES FOR SEQUENCES; Type: DEFAULT ACL; Schema: realtime; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA realtime GRANT ALL ON SEQUENCES TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA realtime GRANT ALL ON SEQUENCES TO dashboard_user;


--
-- Name: DEFAULT PRIVILEGES FOR FUNCTIONS; Type: DEFAULT ACL; Schema: realtime; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA realtime GRANT ALL ON FUNCTIONS TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA realtime GRANT ALL ON FUNCTIONS TO dashboard_user;


--
-- Name: DEFAULT PRIVILEGES FOR TABLES; Type: DEFAULT ACL; Schema: realtime; Owner: supabase_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA realtime GRANT ALL ON TABLES TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE supabase_admin IN SCHEMA realtime GRANT ALL ON TABLES TO dashboard_user;


--
-- Name: DEFAULT PRIVILEGES FOR SEQUENCES; Type: DEFAULT ACL; Schema: storage; Owner: postgres
--

ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA storage GRANT ALL ON SEQUENCES TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA storage GRANT ALL ON SEQUENCES TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA storage GRANT ALL ON SEQUENCES TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA storage GRANT ALL ON SEQUENCES TO service_role;


--
-- Name: DEFAULT PRIVILEGES FOR FUNCTIONS; Type: DEFAULT ACL; Schema: storage; Owner: postgres
--

ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA storage GRANT ALL ON FUNCTIONS TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA storage GRANT ALL ON FUNCTIONS TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA storage GRANT ALL ON FUNCTIONS TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA storage GRANT ALL ON FUNCTIONS TO service_role;


--
-- Name: DEFAULT PRIVILEGES FOR TABLES; Type: DEFAULT ACL; Schema: storage; Owner: postgres
--

ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA storage GRANT ALL ON TABLES TO postgres;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA storage GRANT ALL ON TABLES TO anon;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA storage GRANT ALL ON TABLES TO authenticated;
ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA storage GRANT ALL ON TABLES TO service_role;


--
-- Name: ensure_rls; Type: EVENT TRIGGER; Schema: -; Owner: postgres
--

CREATE EVENT TRIGGER ensure_rls ON ddl_command_end
         WHEN TAG IN ('CREATE TABLE', 'CREATE TABLE AS', 'SELECT INTO')
   EXECUTE FUNCTION public.rls_auto_enable();


ALTER EVENT TRIGGER ensure_rls OWNER TO postgres;

--
-- Name: issue_graphql_placeholder; Type: EVENT TRIGGER; Schema: -; Owner: supabase_admin
--

CREATE EVENT TRIGGER issue_graphql_placeholder ON sql_drop
         WHEN TAG IN ('DROP EXTENSION')
   EXECUTE FUNCTION extensions.set_graphql_placeholder();


ALTER EVENT TRIGGER issue_graphql_placeholder OWNER TO supabase_admin;

--
-- Name: issue_pg_cron_access; Type: EVENT TRIGGER; Schema: -; Owner: supabase_admin
--

CREATE EVENT TRIGGER issue_pg_cron_access ON ddl_command_end
         WHEN TAG IN ('CREATE EXTENSION')
   EXECUTE FUNCTION extensions.grant_pg_cron_access();


ALTER EVENT TRIGGER issue_pg_cron_access OWNER TO supabase_admin;

--
-- Name: issue_pg_graphql_access; Type: EVENT TRIGGER; Schema: -; Owner: supabase_admin
--

CREATE EVENT TRIGGER issue_pg_graphql_access ON ddl_command_end
         WHEN TAG IN ('CREATE FUNCTION')
   EXECUTE FUNCTION extensions.grant_pg_graphql_access();


ALTER EVENT TRIGGER issue_pg_graphql_access OWNER TO supabase_admin;

--
-- Name: issue_pg_net_access; Type: EVENT TRIGGER; Schema: -; Owner: supabase_admin
--

CREATE EVENT TRIGGER issue_pg_net_access ON ddl_command_end
         WHEN TAG IN ('CREATE EXTENSION')
   EXECUTE FUNCTION extensions.grant_pg_net_access();


ALTER EVENT TRIGGER issue_pg_net_access OWNER TO supabase_admin;

--
-- Name: pgrst_ddl_watch; Type: EVENT TRIGGER; Schema: -; Owner: supabase_admin
--

CREATE EVENT TRIGGER pgrst_ddl_watch ON ddl_command_end
   EXECUTE FUNCTION extensions.pgrst_ddl_watch();


ALTER EVENT TRIGGER pgrst_ddl_watch OWNER TO supabase_admin;

--
-- Name: pgrst_drop_watch; Type: EVENT TRIGGER; Schema: -; Owner: supabase_admin
--

CREATE EVENT TRIGGER pgrst_drop_watch ON sql_drop
   EXECUTE FUNCTION extensions.pgrst_drop_watch();


ALTER EVENT TRIGGER pgrst_drop_watch OWNER TO supabase_admin;

--
-- PostgreSQL database dump complete
--

\unrestrict 2c7MXlp2A9loIAbkT7iiU87XAGSBITBSZ3xjOYOaHgZQBEfakE74Z7IPajmFY9h

