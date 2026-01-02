--
-- PostgreSQL database dump
--

\restrict eXH1Ht6M5qOhpg5fB11MLi7bhJgGdcTbefKXe5hWl56UkmwnynG9FLzHznCU2EK

-- Dumped from database version 16.11 (Ubuntu 16.11-0ubuntu0.24.04.1)
-- Dumped by pg_dump version 16.11 (Ubuntu 16.11-0ubuntu0.24.04.1)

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
-- Name: timescaledb; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS timescaledb WITH SCHEMA public;


--
-- Name: EXTENSION timescaledb; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION timescaledb IS 'Enables scalable inserts and complex queries for time-series data (Community Edition)';


--
-- Name: ipfix; Type: SCHEMA; Schema: -; Owner: ipfixuser
--

CREATE SCHEMA ipfix;


ALTER SCHEMA ipfix OWNER TO ipfixuser;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: pmacct_flows; Type: TABLE; Schema: ipfix; Owner: ipfixuser
--

CREATE TABLE ipfix.pmacct_flows (
    "time" timestamp with time zone NOT NULL,
    event_type text,
    host text,
    ip_dst text,
    ip_proto text,
    ip_src text,
    path text,
    thread_dst_mac text,
    thread_dst_net_id text,
    thread_dst_rloc text,
    thread_src_mac text,
    thread_src_net_id text,
    thread_src_rloc text,
    bytes double precision,
    packets double precision,
    port_dst double precision,
    port_src double precision,
    thread_frame_count text,
    icmpv6_code text,
    icmpv6_type text
);


ALTER TABLE ipfix.pmacct_flows OWNER TO ipfixuser;

--
-- Name: COLUMN pmacct_flows.event_type; Type: COMMENT; Schema: ipfix; Owner: ipfixuser
--

COMMENT ON COLUMN ipfix.pmacct_flows.event_type IS 'tag';


--
-- Name: COLUMN pmacct_flows.host; Type: COMMENT; Schema: ipfix; Owner: ipfixuser
--

COMMENT ON COLUMN ipfix.pmacct_flows.host IS 'tag';


--
-- Name: COLUMN pmacct_flows.ip_dst; Type: COMMENT; Schema: ipfix; Owner: ipfixuser
--

COMMENT ON COLUMN ipfix.pmacct_flows.ip_dst IS 'tag';


--
-- Name: COLUMN pmacct_flows.ip_proto; Type: COMMENT; Schema: ipfix; Owner: ipfixuser
--

COMMENT ON COLUMN ipfix.pmacct_flows.ip_proto IS 'tag';


--
-- Name: COLUMN pmacct_flows.ip_src; Type: COMMENT; Schema: ipfix; Owner: ipfixuser
--

COMMENT ON COLUMN ipfix.pmacct_flows.ip_src IS 'tag';


--
-- Name: COLUMN pmacct_flows.path; Type: COMMENT; Schema: ipfix; Owner: ipfixuser
--

COMMENT ON COLUMN ipfix.pmacct_flows.path IS 'tag';


--
-- Name: COLUMN pmacct_flows.thread_dst_mac; Type: COMMENT; Schema: ipfix; Owner: ipfixuser
--

COMMENT ON COLUMN ipfix.pmacct_flows.thread_dst_mac IS 'tag';


--
-- Name: COLUMN pmacct_flows.thread_dst_net_id; Type: COMMENT; Schema: ipfix; Owner: ipfixuser
--

COMMENT ON COLUMN ipfix.pmacct_flows.thread_dst_net_id IS 'tag';


--
-- Name: COLUMN pmacct_flows.thread_dst_rloc; Type: COMMENT; Schema: ipfix; Owner: ipfixuser
--

COMMENT ON COLUMN ipfix.pmacct_flows.thread_dst_rloc IS 'tag';


--
-- Name: COLUMN pmacct_flows.thread_src_mac; Type: COMMENT; Schema: ipfix; Owner: ipfixuser
--

COMMENT ON COLUMN ipfix.pmacct_flows.thread_src_mac IS 'tag';


--
-- Name: COLUMN pmacct_flows.thread_src_net_id; Type: COMMENT; Schema: ipfix; Owner: ipfixuser
--

COMMENT ON COLUMN ipfix.pmacct_flows.thread_src_net_id IS 'tag';


--
-- Name: COLUMN pmacct_flows.thread_src_rloc; Type: COMMENT; Schema: ipfix; Owner: ipfixuser
--

COMMENT ON COLUMN ipfix.pmacct_flows.thread_src_rloc IS 'tag';


--
-- Name: COLUMN pmacct_flows.thread_frame_count; Type: COMMENT; Schema: ipfix; Owner: ipfixuser
--

COMMENT ON COLUMN ipfix.pmacct_flows.thread_frame_count IS 'tag';


--
-- Name: COLUMN pmacct_flows.icmpv6_code; Type: COMMENT; Schema: ipfix; Owner: ipfixuser
--

COMMENT ON COLUMN ipfix.pmacct_flows.icmpv6_code IS 'tag';


--
-- Name: COLUMN pmacct_flows.icmpv6_type; Type: COMMENT; Schema: ipfix; Owner: ipfixuser
--

COMMENT ON COLUMN ipfix.pmacct_flows.icmpv6_type IS 'tag';


--
-- Name: _hyper_1_1_chunk; Type: TABLE; Schema: _timescaledb_internal; Owner: ipfixuser
--

CREATE TABLE _timescaledb_internal._hyper_1_1_chunk (
    CONSTRAINT constraint_1 CHECK ((("time" >= '2025-11-27 01:00:00+01'::timestamp with time zone) AND ("time" < '2025-12-04 01:00:00+01'::timestamp with time zone)))
)
INHERITS (ipfix.pmacct_flows);


ALTER TABLE _timescaledb_internal._hyper_1_1_chunk OWNER TO ipfixuser;

--
-- Name: _hyper_1_2_chunk; Type: TABLE; Schema: _timescaledb_internal; Owner: ipfixuser
--

CREATE TABLE _timescaledb_internal._hyper_1_2_chunk (
    CONSTRAINT constraint_2 CHECK ((("time" >= '2025-12-04 01:00:00+01'::timestamp with time zone) AND ("time" < '2025-12-11 01:00:00+01'::timestamp with time zone)))
)
INHERITS (ipfix.pmacct_flows);


ALTER TABLE _timescaledb_internal._hyper_1_2_chunk OWNER TO ipfixuser;

--
-- Data for Name: hypertable; Type: TABLE DATA; Schema: _timescaledb_catalog; Owner: postgres
--

COPY _timescaledb_catalog.hypertable (id, schema_name, table_name, associated_schema_name, associated_table_prefix, num_dimensions, chunk_sizing_func_schema, chunk_sizing_func_name, chunk_target_size, compression_state, compressed_hypertable_id, status) FROM stdin;
1	ipfix	pmacct_flows	_timescaledb_internal	_hyper_1	1	_timescaledb_functions	calculate_chunk_interval	0	0	\N	0
\.


--
-- Data for Name: chunk; Type: TABLE DATA; Schema: _timescaledb_catalog; Owner: postgres
--

COPY _timescaledb_catalog.chunk (id, hypertable_id, schema_name, table_name, compressed_chunk_id, dropped, status, osm_chunk, creation_time) FROM stdin;
1	1	_timescaledb_internal	_hyper_1_1_chunk	\N	f	0	f	2025-12-06 16:22:47.578698+01
2	1	_timescaledb_internal	_hyper_1_2_chunk	\N	f	0	f	2025-12-06 16:22:47.590628+01
\.


--
-- Data for Name: chunk_column_stats; Type: TABLE DATA; Schema: _timescaledb_catalog; Owner: postgres
--

COPY _timescaledb_catalog.chunk_column_stats (id, hypertable_id, chunk_id, column_name, range_start, range_end, valid) FROM stdin;
\.


--
-- Data for Name: dimension; Type: TABLE DATA; Schema: _timescaledb_catalog; Owner: postgres
--

COPY _timescaledb_catalog.dimension (id, hypertable_id, column_name, column_type, aligned, num_slices, partitioning_func_schema, partitioning_func, interval_length, compress_interval_length, integer_now_func_schema, integer_now_func) FROM stdin;
1	1	time	timestamp with time zone	t	\N	\N	\N	604800000000	\N	\N	\N
\.


--
-- Data for Name: dimension_slice; Type: TABLE DATA; Schema: _timescaledb_catalog; Owner: postgres
--

COPY _timescaledb_catalog.dimension_slice (id, dimension_id, range_start, range_end) FROM stdin;
1	1	1764201600000000	1764806400000000
2	1	1764806400000000	1765411200000000
\.


--
-- Data for Name: chunk_constraint; Type: TABLE DATA; Schema: _timescaledb_catalog; Owner: postgres
--

COPY _timescaledb_catalog.chunk_constraint (chunk_id, dimension_slice_id, constraint_name, hypertable_constraint_name) FROM stdin;
1	1	constraint_1	\N
2	2	constraint_2	\N
\.


--
-- Data for Name: chunk_index; Type: TABLE DATA; Schema: _timescaledb_catalog; Owner: postgres
--

COPY _timescaledb_catalog.chunk_index (chunk_id, index_name, hypertable_id, hypertable_index_name) FROM stdin;
1	_hyper_1_1_chunk_pmacct_flows_time_idx	1	pmacct_flows_time_idx
2	_hyper_1_2_chunk_pmacct_flows_time_idx	1	pmacct_flows_time_idx
\.


--
-- Data for Name: compression_chunk_size; Type: TABLE DATA; Schema: _timescaledb_catalog; Owner: postgres
--

COPY _timescaledb_catalog.compression_chunk_size (chunk_id, compressed_chunk_id, uncompressed_heap_size, uncompressed_toast_size, uncompressed_index_size, compressed_heap_size, compressed_toast_size, compressed_index_size, numrows_pre_compression, numrows_post_compression, numrows_frozen_immediately) FROM stdin;
\.


--
-- Data for Name: compression_settings; Type: TABLE DATA; Schema: _timescaledb_catalog; Owner: postgres
--

COPY _timescaledb_catalog.compression_settings (relid, compress_relid, segmentby, orderby, orderby_desc, orderby_nullsfirst) FROM stdin;
\.


--
-- Data for Name: continuous_agg; Type: TABLE DATA; Schema: _timescaledb_catalog; Owner: postgres
--

COPY _timescaledb_catalog.continuous_agg (mat_hypertable_id, raw_hypertable_id, parent_mat_hypertable_id, user_view_schema, user_view_name, partial_view_schema, partial_view_name, direct_view_schema, direct_view_name, materialized_only, finalized) FROM stdin;
\.


--
-- Data for Name: continuous_agg_migrate_plan; Type: TABLE DATA; Schema: _timescaledb_catalog; Owner: postgres
--

COPY _timescaledb_catalog.continuous_agg_migrate_plan (mat_hypertable_id, start_ts, end_ts, user_view_definition) FROM stdin;
\.


--
-- Data for Name: continuous_agg_migrate_plan_step; Type: TABLE DATA; Schema: _timescaledb_catalog; Owner: postgres
--

COPY _timescaledb_catalog.continuous_agg_migrate_plan_step (mat_hypertable_id, step_id, status, start_ts, end_ts, type, config) FROM stdin;
\.


--
-- Data for Name: continuous_aggs_bucket_function; Type: TABLE DATA; Schema: _timescaledb_catalog; Owner: postgres
--

COPY _timescaledb_catalog.continuous_aggs_bucket_function (mat_hypertable_id, bucket_func, bucket_width, bucket_origin, bucket_offset, bucket_timezone, bucket_fixed_width) FROM stdin;
\.


--
-- Data for Name: continuous_aggs_hypertable_invalidation_log; Type: TABLE DATA; Schema: _timescaledb_catalog; Owner: postgres
--

COPY _timescaledb_catalog.continuous_aggs_hypertable_invalidation_log (hypertable_id, lowest_modified_value, greatest_modified_value) FROM stdin;
\.


--
-- Data for Name: continuous_aggs_invalidation_threshold; Type: TABLE DATA; Schema: _timescaledb_catalog; Owner: postgres
--

COPY _timescaledb_catalog.continuous_aggs_invalidation_threshold (hypertable_id, watermark) FROM stdin;
\.


--
-- Data for Name: continuous_aggs_materialization_invalidation_log; Type: TABLE DATA; Schema: _timescaledb_catalog; Owner: postgres
--

COPY _timescaledb_catalog.continuous_aggs_materialization_invalidation_log (materialization_id, lowest_modified_value, greatest_modified_value) FROM stdin;
\.


--
-- Data for Name: continuous_aggs_watermark; Type: TABLE DATA; Schema: _timescaledb_catalog; Owner: postgres
--

COPY _timescaledb_catalog.continuous_aggs_watermark (mat_hypertable_id, watermark) FROM stdin;
\.


--
-- Data for Name: metadata; Type: TABLE DATA; Schema: _timescaledb_catalog; Owner: postgres
--

COPY _timescaledb_catalog.metadata (key, value, include_in_telemetry) FROM stdin;
install_timestamp	2025-12-06 16:01:01.640258+01	t
timescaledb_version	2.21.1	f
exported_uuid	b831b12a-f8d1-4af1-aa36-65e0102406db	t
\.


--
-- Data for Name: tablespace; Type: TABLE DATA; Schema: _timescaledb_catalog; Owner: postgres
--

COPY _timescaledb_catalog.tablespace (id, hypertable_id, tablespace_name) FROM stdin;
\.


--
-- Data for Name: bgw_job; Type: TABLE DATA; Schema: _timescaledb_config; Owner: postgres
--

COPY _timescaledb_config.bgw_job (id, application_name, schedule_interval, max_runtime, max_retries, retry_period, proc_schema, proc_name, owner, scheduled, fixed_schedule, initial_start, hypertable_id, config, check_schema, check_name, timezone) FROM stdin;
\.


--
-- Data for Name: _hyper_1_1_chunk; Type: TABLE DATA; Schema: _timescaledb_internal; Owner: ipfixuser
--

COPY _timescaledb_internal._hyper_1_1_chunk ("time", event_type, host, ip_dst, ip_proto, ip_src, path, thread_dst_mac, thread_dst_net_id, thread_dst_rloc, thread_src_mac, thread_src_net_id, thread_src_rloc, bytes, packets, port_dst, port_src, thread_frame_count, icmpv6_code, icmpv6_type) FROM stdin;
2025-12-02 15:31:01.540898+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	\N	\N	\N
2025-12-02 15:31:01.540952+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	\N	\N	\N
2025-12-02 15:32:01.596215+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	\N	\N	\N
2025-12-02 15:33:01.578597+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	\N	\N	\N
2025-12-02 15:33:01.578721+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	\N	\N	\N
2025-12-02 15:34:01.59892+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	526	6	19788	19788	\N	\N	\N
2025-12-02 15:35:01.570137+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	\N	\N	\N
2025-12-02 15:36:01.58816+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	\N	\N	\N
2025-12-02 15:36:01.588225+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	540	6	19788	19788	\N	\N	\N
2025-12-02 15:37:01.559277+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	\N	\N	\N
2025-12-02 15:38:01.596158+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	\N	\N	\N
2025-12-02 15:38:01.596304+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	\N	\N	\N
2025-12-02 15:39:01.60402+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	\N	\N	\N
2025-12-02 15:40:01.611276+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	\N	\N	\N
2025-12-02 15:41:01.591881+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	\N	\N	\N
2025-12-02 15:41:01.592246+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	609	7	19788	19788	\N	\N	\N
2025-12-02 15:42:01.6038+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	\N	\N	\N
2025-12-02 15:43:01.570447+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	\N	\N	\N
2025-12-02 15:43:01.570584+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	789	9	19788	19788	\N	\N	\N
2025-12-02 15:44:01.589493+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	526	6	19788	19788	\N	\N	\N
2025-12-02 15:45:01.614311+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	540	6	19788	19788	\N	\N	\N
2025-12-02 15:46:01.604627+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	\N	\N	\N
2025-12-02 15:46:01.604691+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	360	4	19788	19788	\N	\N	\N
2025-12-02 15:47:01.611199+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	\N	\N	\N
2025-12-02 15:48:01.605809+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	\N	\N	\N
2025-12-02 15:48:01.606026+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	\N	\N	\N
2025-12-02 15:49:01.590971+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	\N	\N	\N
2025-12-02 15:49:01.591092+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	540	6	19788	19788	\N	\N	\N
2025-12-02 15:49:01.591273+01	purge	myubu1	ff02::2	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	48	1	0	0	\N	\N	\N
2025-12-02 15:50:01.591445+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	\N	\N	\N
2025-12-02 15:51:01.617473+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	360	4	19788	19788	\N	\N	\N
2025-12-02 15:52:01.614164+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	\N	\N	\N
2025-12-02 15:52:01.614223+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	540	6	19788	19788	\N	\N	\N
2025-12-02 15:53:01.621182+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	\N	\N	\N
2025-12-02 15:53:01.621236+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	\N	\N	\N
2025-12-02 15:54:01.625131+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	\N	\N	\N
2025-12-02 15:55:01.603497+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	609	7	19788	19788	\N	\N	\N
2025-12-02 15:56:01.604162+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	\N	\N	\N
2025-12-02 15:56:01.604196+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	789	9	19788	19788	\N	\N	\N
2025-12-02 15:57:01.605536+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	\N	\N	\N
2025-12-02 15:59:01.619414+01	purge	myubu1	fe80::3954:ec31:2fb:157d	ipv6-icmp	fe80::7e4d:8fff:fefd:9957	/var/log/pmacct_otbr.json	0	0	0	0	3	0	64	1	0	0	\N	\N	\N
2025-12-02 15:59:01.619497+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	416	4	0	0	\N	\N	\N
2025-12-02 15:59:01.619563+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	706	8	19788	19788	\N	\N	\N
2025-12-02 15:59:01.619611+01	purge	myubu1	ff02::2	ipv6-icmp	fe80::7e4d:8fff:fefd:9957	/var/log/pmacct_otbr.json	0	0	0	0	3	0	280	5	0	0	\N	\N	\N
2025-12-02 16:00:01.638224+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	\N	\N	\N
2025-12-02 16:01:01.629748+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	\N	\N	\N
2025-12-02 16:02:01.621812+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	\N	\N	\N
2025-12-02 16:02:01.621847+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	\N	\N	\N
2025-12-02 16:03:01.638482+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	\N	\N	\N
2025-12-02 16:03:01.638603+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	443	5	19788	19788	\N	\N	\N
2025-12-02 16:04:01.629982+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	789	9	19788	19788	\N	\N	\N
2025-12-02 16:05:01.613364+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	\N	\N	\N
2025-12-02 16:06:01.604372+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	\N	\N	\N
2025-12-02 16:06:01.604435+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	\N	\N	\N
2025-12-02 16:07:01.627072+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	\N	\N	\N
2025-12-02 16:08:01.631125+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	\N	\N	\N
2025-12-02 16:08:01.631213+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	\N	\N	\N
2025-12-02 16:09:01.618076+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	533	6	19788	19788	\N	\N	\N
2025-12-02 16:10:01.61532+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	\N	\N	\N
2025-12-02 16:11:01.617089+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	\N	\N	\N
2025-12-02 16:11:01.617152+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	\N	\N	\N
2025-12-02 16:12:01.627824+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	\N	\N	\N
2025-12-02 16:13:01.624744+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	\N	\N	\N
2025-12-02 16:13:01.624778+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	\N	\N	\N
2025-12-02 16:14:01.642959+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	\N	\N	\N
2025-12-02 16:15:01.611237+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	609	7	19788	19788	\N	\N	\N
2025-12-02 16:16:01.645082+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	\N	\N	\N
2025-12-02 16:16:01.645255+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	706	8	19788	19788	\N	\N	\N
2025-12-02 16:17:01.658672+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	533	6	19788	19788	\N	\N	\N
2025-12-02 16:18:01.619442+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	\N	\N	\N
2025-12-02 16:18:01.619524+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	\N	\N	\N
2025-12-02 16:19:01.623754+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	\N	\N	\N
2025-12-02 16:20:01.657762+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	\N	\N	\N
2025-12-02 16:21:01.619244+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	\N	\N	\N
2025-12-02 16:21:01.619327+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	\N	\N	\N
2025-12-02 16:22:01.627142+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	360	4	19788	19788	\N	\N	\N
2025-12-02 16:23:01.648681+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	\N	\N	\N
2025-12-02 16:23:01.648737+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	540	6	19788	19788	\N	\N	\N
2025-12-02 16:24:01.651292+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	\N	\N	\N
2025-12-02 16:25:01.61179+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	\N	\N	\N
2025-12-02 16:26:01.650618+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	\N	\N	\N
2025-12-02 16:26:01.650693+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	533	6	19788	19788	\N	\N	\N
2025-12-02 16:27:01.629507+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	\N	\N	\N
2025-12-02 16:28:01.622479+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	\N	\N	\N
2025-12-02 16:28:01.622536+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	\N	\N	\N
2025-12-02 16:29:01.633468+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	526	6	19788	19788	\N	\N	\N
2025-12-02 16:30:01.655114+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	789	9	19788	19788	\N	\N	\N
2025-12-02 16:31:01.64711+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	\N	\N	\N
2025-12-02 16:31:01.647171+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	\N	\N	\N
2025-12-02 16:32:01.625162+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	533	6	19788	19788	\N	\N	\N
2025-12-02 16:33:01.665411+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	\N	\N	\N
2025-12-02 16:33:01.66547+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	\N	\N	\N
2025-12-02 16:34:01.645489+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	\N	\N	\N
2025-12-02 16:35:01.654991+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	609	7	19788	19788	\N	\N	\N
2025-12-02 16:36:01.625412+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	\N	\N	\N
2025-12-02 16:36:01.625597+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	706	8	19788	19788	\N	\N	\N
2025-12-02 16:37:01.635237+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	609	7	19788	19788	\N	\N	\N
2025-12-02 16:38:01.666613+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	\N	\N	\N
2025-12-02 16:38:01.666651+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	789	9	19788	19788	\N	\N	\N
2025-12-02 16:39:01.6468+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	\N	\N	\N
2025-12-02 16:40:01.658563+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	\N	\N	\N
2025-12-02 16:41:01.659415+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	\N	\N	\N
2025-12-02 16:41:01.659806+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	\N	\N	\N
2025-12-02 16:42:01.664086+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	\N	\N	\N
2025-12-02 16:43:01.642191+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	\N	\N	\N
2025-12-02 16:43:01.642267+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	360	4	19788	19788	\N	\N	\N
2025-12-02 16:44:01.669566+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	540	6	19788	19788	\N	\N	\N
2025-12-02 16:45:01.657337+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	\N	\N	\N
2025-12-02 16:46:01.651487+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	\N	\N	\N
2025-12-02 16:46:01.65161+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	\N	\N	\N
2025-12-02 16:47:01.642628+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	\N	\N	\N
2025-12-02 16:48:01.651225+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	\N	\N	\N
2025-12-02 16:48:01.651348+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	533	6	19788	19788	\N	\N	\N
2025-12-02 16:49:01.638338+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	\N	\N	\N
2025-12-02 16:49:01.638573+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	\N	\N	\N
2025-12-02 16:49:01.638658+01	purge	myubu1	ff02::2	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	48	1	0	0	\N	\N	\N
2025-12-02 16:50:01.645467+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	\N	\N	\N
2025-12-02 16:51:01.656766+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	\N	\N	\N
2025-12-02 16:52:01.646497+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	\N	\N	\N
2025-12-02 16:52:01.646563+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	609	7	19788	19788	\N	\N	\N
2025-12-02 16:53:01.623504+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	\N	\N	\N
2025-12-02 16:53:01.623576+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	789	9	19788	19788	\N	\N	\N
2025-12-02 16:54:01.68526+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	443	5	19788	19788	\N	\N	\N
2025-12-02 16:55:01.653718+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	540	6	19788	19788	\N	\N	\N
2025-12-02 16:56:01.665386+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	\N	\N	\N
2025-12-02 16:56:01.66574+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	\N	\N	\N
2025-12-02 16:57:01.686829+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	\N	\N	\N
2025-12-02 16:58:01.663095+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	\N	\N	\N
2025-12-02 16:58:01.663186+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	\N	\N	\N
2025-12-02 16:59:01.674604+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	\N	\N	\N
2025-12-02 17:00:01.686245+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	443	5	19788	19788	\N	\N	\N
2025-12-02 17:01:01.637326+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	\N	\N	\N
2025-12-02 17:01:01.637365+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	789	9	19788	19788	\N	\N	\N
2025-12-02 17:02:01.667438+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	\N	\N	\N
2025-12-02 17:03:01.656908+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	\N	\N	\N
2025-12-02 17:03:01.656962+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	\N	\N	\N
2025-12-02 17:04:01.669773+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	\N	\N	\N
2025-12-02 17:05:01.6664+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	\N	\N	\N
2025-12-02 17:07:01.688299+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	\N	\N	\N
2025-12-02 17:08:01.704641+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	\N	\N	\N
2025-12-02 17:08:01.7048+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	\N	\N	\N
2025-12-02 17:09:01.645827+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	\N	\N	\N
2025-12-02 17:10:01.658853+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	\N	\N	\N
2025-12-02 17:11:01.659375+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	\N	\N	\N
2025-12-02 17:11:01.659462+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	\N	\N	\N
2025-12-02 17:12:01.652952+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	\N	\N	\N
2025-12-02 17:13:01.684084+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	\N	\N	\N
2025-12-02 17:13:01.684145+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	\N	\N	\N
2025-12-02 17:14:01.651294+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	526	6	19788	19788	\N	\N	\N
2025-12-02 17:15:01.679715+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	\N	\N	\N
2025-12-02 17:16:01.672701+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	\N	\N	\N
2025-12-02 17:16:01.67275+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	706	8	19788	19788	\N	\N	\N
2025-12-02 17:17:01.694462+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	360	4	19788	19788	\N	\N	\N
2025-12-02 17:18:01.708672+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	\N	\N	\N
2025-12-02 17:18:01.708888+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	\N	\N	\N
2025-12-02 17:19:01.707935+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	540	6	19788	19788	\N	\N	\N
2025-12-02 17:20:01.700879+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	\N	\N	\N
2025-12-02 17:21:01.694359+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	\N	\N	\N
2025-12-02 17:21:01.694543+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	\N	\N	\N
2025-12-02 17:22:01.674465+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	\N	\N	\N
2025-12-02 17:23:01.70989+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	\N	\N	\N
2025-12-02 17:23:01.709993+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	\N	\N	\N
2025-12-02 17:24:01.716575+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	\N	\N	\N
2025-12-02 17:25:01.678667+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	\N	\N	\N
2025-12-02 17:26:01.714851+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	\N	\N	\N
2025-12-02 17:26:01.714883+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	\N	\N	\N
2025-12-02 17:27:01.716291+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	\N	\N	\N
2025-12-02 17:28:01.669308+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	\N	\N	\N
2025-12-02 17:28:01.669372+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	\N	\N	\N
2025-12-02 17:29:01.681277+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	\N	\N	\N
2025-12-02 17:30:01.684774+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	\N	\N	\N
2025-12-02 17:31:01.703998+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	\N	\N	\N
2025-12-02 17:31:01.704096+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	\N	\N	\N
2025-12-02 17:32:01.707255+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	\N	\N	\N
2025-12-02 17:33:01.677908+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	\N	\N	\N
2025-12-02 17:33:01.677966+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	\N	\N	\N
2025-12-02 17:34:01.711414+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	\N	\N	\N
2025-12-02 17:35:01.719566+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	\N	\N	\N
2025-12-02 17:36:01.685008+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	\N	\N	\N
2025-12-02 17:36:01.685042+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	\N	\N	\N
2025-12-02 17:37:01.730292+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	609	7	19788	19788	\N	\N	\N
2025-12-02 17:38:01.731373+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	\N	\N	\N
2025-12-02 17:38:01.731457+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	789	9	19788	19788	\N	\N	\N
2025-12-02 17:39:01.728996+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	\N	\N	\N
2025-12-02 17:40:01.707274+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	\N	\N	\N
2025-12-02 17:41:01.675203+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	\N	\N	\N
2025-12-02 17:41:01.67525+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	\N	\N	\N
2025-12-02 17:42:01.715281+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	\N	\N	\N
2025-12-02 17:43:01.685935+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	\N	\N	\N
2025-12-02 17:43:01.686091+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	\N	\N	\N
2025-12-02 17:44:01.732032+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	\N	\N	\N
2025-12-02 17:45:01.72741+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	360	4	19788	19788	\N	\N	\N
2025-12-02 17:46:01.729125+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	\N	\N	\N
2025-12-02 17:46:01.729219+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	623	7	19788	19788	\N	\N	\N
2025-12-02 17:47:01.735402+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	\N	\N	\N
2025-12-02 17:48:01.677484+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	\N	\N	\N
2025-12-02 17:48:01.67752+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	\N	\N	\N
2025-12-02 17:49:01.707139+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	\N	\N	\N
2025-12-02 17:49:01.707221+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	\N	\N	\N
2025-12-02 17:49:01.707446+01	purge	myubu1	ff02::2	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	48	1	0	0	\N	\N	\N
2025-12-02 17:50:01.73547+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	\N	\N	\N
2025-12-02 17:51:01.74141+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	\N	\N	\N
2025-12-02 17:52:01.74255+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	\N	\N	\N
2025-12-02 17:52:01.742605+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	443	5	19788	19788	\N	\N	\N
2025-12-02 17:53:01.742217+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	\N	\N	\N
2025-12-02 17:53:01.742299+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	540	6	19788	19788	\N	\N	\N
2025-12-02 17:54:01.68677+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	\N	\N	\N
2025-12-02 17:55:01.745363+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	\N	\N	\N
2025-12-02 17:56:01.683535+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	\N	\N	\N
2025-12-02 17:56:01.683581+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	\N	\N	\N
2025-12-02 17:57:01.692239+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	360	4	19788	19788	\N	\N	\N
2025-12-02 17:58:01.710347+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	\N	\N	\N
2025-12-02 17:58:01.710383+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	540	6	19788	19788	\N	\N	\N
2025-12-02 17:59:01.691613+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	443	5	19788	19788	\N	\N	\N
2025-12-02 18:00:01.745117+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	789	9	19788	19788	\N	\N	\N
2025-12-02 18:01:01.700957+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	\N	\N	\N
2025-12-02 18:01:01.701027+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	\N	\N	\N
2025-12-02 18:02:01.711611+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	\N	\N	\N
2025-12-02 18:03:01.736467+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	\N	\N	\N
2025-12-02 18:03:01.736588+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	\N	\N	\N
2025-12-02 18:04:01.750815+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	609	7	19788	19788	\N	\N	\N
2025-12-02 18:05:01.753405+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	623	7	19788	19788	\N	\N	\N
2025-12-02 18:06:01.734082+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	\N	\N	\N
2025-12-02 18:06:01.734153+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	\N	\N	\N
2025-12-02 18:07:01.747275+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	\N	\N	\N
2025-12-02 18:08:01.72586+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	\N	\N	\N
2025-12-02 18:08:01.725895+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	\N	\N	\N
2025-12-02 18:09:01.75495+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	609	7	19788	19788	\N	\N	\N
2025-12-02 18:10:01.71019+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	706	8	19788	19788	\N	\N	\N
2025-12-02 18:11:01.744673+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	\N	\N	\N
2025-12-02 18:11:01.744761+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	\N	\N	\N
2025-12-02 18:12:01.731733+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	\N	\N	\N
2025-12-02 18:13:01.729174+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	\N	\N	\N
2025-12-02 18:13:01.729266+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	\N	\N	\N
2025-12-02 18:14:01.699958+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	\N	\N	\N
2025-12-02 18:15:01.707904+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	\N	\N	\N
2025-12-02 18:16:01.7324+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	\N	\N	\N
2025-12-02 18:16:01.732494+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	\N	\N	\N
2025-12-02 18:17:01.750386+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	360	4	19788	19788	\N	\N	\N
2025-12-02 18:18:01.76162+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	\N	\N	\N
2025-12-02 18:18:01.761703+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	540	6	19788	19788	\N	\N	\N
2025-12-02 18:19:01.758115+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	\N	\N	\N
2025-12-02 18:20:01.717451+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	\N	\N	\N
2025-12-02 18:21:01.729707+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	\N	\N	\N
2025-12-02 18:21:01.729741+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	\N	\N	\N
2025-12-02 18:22:01.719516+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	\N	\N	\N
2025-12-02 18:23:01.745849+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	\N	\N	\N
2025-12-02 18:23:01.745953+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	\N	\N	\N
2025-12-02 18:24:01.72952+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	\N	\N	\N
2025-12-02 18:25:01.745862+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	\N	\N	\N
2025-12-02 18:26:01.758215+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	\N	\N	\N
2025-12-02 18:26:01.75829+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	\N	\N	\N
2025-12-02 18:27:01.757022+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	\N	\N	\N
2025-12-02 18:28:01.765268+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	\N	\N	\N
2025-12-02 18:28:01.765302+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	\N	\N	\N
2025-12-02 18:29:01.762563+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	360	4	19788	19788	\N	\N	\N
2025-12-02 18:30:01.723845+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	706	8	19788	19788	\N	\N	\N
2025-12-02 18:31:01.742304+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	\N	\N	\N
2025-12-02 18:31:01.74234+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	\N	\N	\N
2025-12-02 18:32:01.77263+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	\N	\N	\N
2025-12-02 18:33:01.760309+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	\N	\N	\N
2025-12-02 18:33:01.760452+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	\N	\N	\N
2025-12-02 18:34:01.739016+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	\N	\N	\N
2025-12-02 18:35:01.772862+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	\N	\N	\N
2025-12-02 18:36:01.773956+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	\N	\N	\N
2025-12-02 18:36:01.773989+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	\N	\N	\N
2025-12-02 18:37:01.720683+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	\N	\N	\N
2025-12-02 18:38:01.755532+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	\N	\N	\N
2025-12-02 18:38:01.755565+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	\N	\N	\N
2025-12-02 18:39:01.782273+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	\N	\N	\N
2025-12-02 18:40:01.772733+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	\N	\N	\N
2025-12-02 18:41:01.933431+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	\N	\N	\N
2025-12-02 18:41:01.933575+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	360	4	19788	19788	\N	\N	\N
2025-12-02 18:42:01.777701+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	623	7	19788	19788	\N	\N	\N
2025-12-02 18:43:01.740418+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	\N	\N	\N
2025-12-02 18:43:01.740468+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	609	7	19788	19788	\N	\N	\N
2025-12-02 18:44:01.776198+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	789	9	19788	19788	\N	\N	\N
2025-12-02 18:45:01.743207+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	\N	\N	\N
2025-12-02 18:46:01.728831+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	\N	\N	\N
2025-12-02 18:46:01.729067+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	609	7	19788	19788	\N	\N	\N
2025-12-02 18:47:01.742918+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	789	9	19788	19788	\N	\N	\N
2025-12-02 18:48:01.779351+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	\N	\N	\N
2025-12-02 18:48:01.779667+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	443	5	19788	19788	\N	\N	\N
2025-12-02 18:49:01.788173+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	\N	\N	\N
2025-12-02 18:49:01.788517+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	540	6	19788	19788	\N	\N	\N
2025-12-02 18:49:01.788666+01	purge	myubu1	ff02::2	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	48	1	0	0	\N	\N	\N
2025-12-02 18:50:01.723861+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	\N	\N	\N
2025-12-02 18:51:01.735216+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	360	4	19788	19788	\N	\N	\N
2025-12-02 18:52:01.790164+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	\N	\N	\N
2025-12-02 18:52:01.790359+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	540	6	19788	19788	\N	\N	\N
2025-12-02 18:53:01.77994+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	\N	\N	\N
2025-12-02 18:53:01.780106+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	\N	\N	\N
2025-12-02 18:54:01.770842+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	\N	\N	\N
2025-12-02 18:55:01.755047+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	\N	\N	\N
2025-12-02 18:56:01.776872+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	\N	\N	\N
2025-12-02 18:56:01.777268+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	609	7	19788	19788	\N	\N	\N
2025-12-02 18:57:01.75955+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	789	9	19788	19788	\N	\N	\N
2025-12-02 18:58:01.760097+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	\N	\N	\N
2025-12-02 18:58:01.760161+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	\N	\N	\N
2025-12-02 18:59:01.786128+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	526	6	19788	19788	\N	\N	\N
2025-12-02 19:00:01.783341+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	540	6	19788	19788	\N	\N	\N
2025-12-02 19:01:01.771395+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	\N	\N	\N
2025-12-02 19:01:01.771431+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	\N	\N	\N
2025-12-02 19:02:01.79346+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	360	4	19788	19788	\N	\N	\N
2025-12-02 19:03:01.793827+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	\N	\N	\N
2025-12-02 19:03:01.793932+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	540	6	19788	19788	\N	\N	\N
2025-12-02 19:04:01.73016+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	360	4	19788	19788	\N	\N	\N
2025-12-02 19:05:01.807007+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	623	7	19788	19788	\N	\N	\N
2025-12-02 19:06:01.779782+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	\N	\N	\N
2025-12-02 19:06:01.779868+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	\N	\N	\N
2025-12-02 19:07:01.76661+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	\N	\N	\N
2025-12-02 19:08:01.78364+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	\N	\N	\N
2025-12-02 19:08:01.783706+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	\N	\N	\N
2025-12-02 19:09:01.791511+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	526	6	19788	19788	\N	\N	\N
2025-12-02 19:10:01.747271+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	789	9	19788	19788	\N	\N	\N
2025-12-02 19:11:01.734763+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	\N	\N	\N
2025-12-02 19:11:01.734795+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	533	6	19788	19788	\N	\N	\N
2025-12-02 19:12:01.789932+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	\N	\N	\N
2025-12-02 19:13:01.8042+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	\N	\N	\N
2025-12-02 19:13:01.804324+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	360	4	19788	19788	\N	\N	\N
2025-12-02 19:14:01.786373+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	540	6	19788	19788	\N	\N	\N
2025-12-02 19:15:01.791413+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	\N	\N	\N
2025-12-02 19:16:01.801889+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	\N	\N	\N
2025-12-02 19:16:01.801969+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	\N	\N	\N
2025-12-02 19:17:01.778544+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	\N	\N	\N
2025-12-02 19:18:01.762531+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	\N	\N	\N
2025-12-02 19:18:01.762567+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	\N	\N	\N
2025-12-02 19:19:01.812502+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	\N	\N	\N
2025-12-02 19:20:01.759615+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	\N	\N	\N
2025-12-02 19:21:01.785325+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	\N	\N	\N
2025-12-02 19:21:01.785367+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	\N	\N	\N
2025-12-02 19:22:01.753555+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	\N	\N	\N
2025-12-02 19:23:01.785736+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	\N	\N	\N
2025-12-02 19:23:01.785816+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	\N	\N	\N
2025-12-02 19:24:01.78342+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	\N	\N	\N
2025-12-02 19:25:01.757657+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	\N	\N	\N
2025-12-02 19:26:01.781728+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	\N	\N	\N
2025-12-02 19:26:01.78187+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	533	6	19788	19788	\N	\N	\N
2025-12-02 19:27:01.796975+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	\N	\N	\N
2025-12-02 19:28:01.770745+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	\N	\N	\N
2025-12-02 19:28:01.770891+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	\N	\N	\N
2025-12-02 19:29:01.800453+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	\N	\N	\N
2025-12-02 19:30:01.771448+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	\N	\N	\N
2025-12-02 19:31:01.774436+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	\N	\N	\N
2025-12-02 19:31:01.774555+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	\N	\N	\N
2025-12-02 19:32:01.779672+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	533	6	19788	19788	\N	\N	\N
2025-12-02 19:33:01.819588+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	\N	\N	\N
2025-12-02 19:33:01.81974+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	\N	\N	\N
2025-12-02 19:34:01.788801+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	\N	\N	\N
2025-12-02 19:35:01.765567+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	\N	\N	\N
2025-12-02 19:36:01.776075+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	\N	\N
2025-12-02 19:36:01.776293+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	\N	\N
2025-12-02 19:37:01.82347+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	\N	\N
2025-12-02 19:38:01.844488+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	\N	\N
2025-12-02 19:38:01.844538+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	\N	\N
2025-12-02 19:39:01.796806+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	443	5	19788	19788	5	\N	\N
2025-12-02 19:40:01.771207+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	706	8	19788	19788	8	\N	\N
2025-12-02 19:41:01.809458+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	\N	\N
2025-12-02 19:41:01.815366+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	\N	\N
2025-12-02 19:42:01.764641+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	\N	\N
2025-12-02 19:43:01.804247+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	\N	\N
2025-12-02 19:43:01.804296+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	\N	\N
2025-12-02 19:44:01.828937+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	\N	\N
2025-12-02 19:45:01.80418+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	443	5	19788	19788	5	\N	\N
2025-12-02 19:46:01.772037+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	\N	\N
2025-12-02 19:46:01.772085+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	540	6	19788	19788	6	\N	\N
2025-12-02 19:47:01.819841+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	\N	\N
2025-12-02 19:48:01.791551+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	\N	\N
2025-12-02 19:48:01.791627+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	\N	\N
2025-12-02 19:49:01.815834+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	\N	\N
2025-12-02 19:49:01.815896+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	360	4	19788	19788	4	\N	\N
2025-12-02 19:49:01.816281+01	purge	myubu1	ff02::2	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	48	1	0	0	0	\N	\N
2025-12-02 19:50:01.808259+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	540	6	19788	19788	6	\N	\N
2025-12-02 19:51:01.763693+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	360	4	19788	19788	4	\N	\N
2025-12-02 19:52:01.772814+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	\N	\N
2025-12-02 19:52:01.77286+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	540	6	19788	19788	6	\N	\N
2025-12-02 19:53:01.807689+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	\N	\N
2025-12-02 19:53:01.807745+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	360	4	19788	19788	4	\N	\N
2025-12-02 19:54:01.771862+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	706	8	19788	19788	8	\N	\N
2025-12-02 19:55:01.809215+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	\N	\N
2025-12-02 19:56:01.828346+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	\N	\N
2025-12-02 19:56:01.828401+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	\N	\N
2025-12-02 19:57:01.784969+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	\N	\N
2025-12-02 19:58:01.822236+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	\N	\N
2025-12-02 19:58:01.822288+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	\N	\N
2025-12-02 19:59:01.810331+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	\N	\N
2025-12-02 20:00:01.809977+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	360	4	19788	19788	4	\N	\N
2025-12-02 20:01:01.83642+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	\N	\N
2025-12-02 20:01:01.836553+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	540	6	19788	19788	6	\N	\N
2025-12-02 20:02:01.799007+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	\N	\N
2025-12-02 20:03:01.835186+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	\N	\N
2025-12-02 20:03:01.835245+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	\N	\N
2025-12-02 20:04:01.837589+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	443	5	19788	19788	5	\N	\N
2025-12-02 20:05:01.79001+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	789	9	19788	19788	9	\N	\N
2025-12-02 20:06:01.828689+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	\N	\N
2025-12-02 20:06:01.828784+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	\N	\N
2025-12-02 20:07:01.826958+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	\N	\N
2025-12-02 20:08:01.834411+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	\N	\N
2025-12-02 20:08:01.834467+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	\N	\N
2025-12-02 20:09:01.831099+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	\N	\N
2025-12-02 20:10:01.790763+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	533	6	19788	19788	6	\N	\N
2025-12-02 20:11:01.82348+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	\N	\N
2025-12-02 20:11:01.823516+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	\N	\N
2025-12-02 20:12:01.80136+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	\N	\N
2025-12-02 20:13:01.808532+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	\N	\N
2025-12-02 20:13:01.808733+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	\N	\N
2025-12-02 20:14:01.785283+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	526	6	19788	19788	6	\N	\N
2025-12-02 20:15:01.805702+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	789	9	19788	19788	9	\N	\N
2025-12-02 20:16:01.823473+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	\N	\N
2025-12-02 20:16:01.823511+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	\N	\N
2025-12-02 20:17:01.831939+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	609	7	19788	19788	7	\N	\N
2025-12-02 20:18:01.798722+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	\N	\N
2025-12-02 20:18:01.798758+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	706	8	19788	19788	8	\N	\N
2025-12-02 20:19:01.843756+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	609	7	19788	19788	7	\N	\N
2025-12-02 20:20:01.817102+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	540	6	19788	19788	6	\N	\N
2025-12-02 20:21:01.843611+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	\N	\N
2025-12-02 20:21:01.843692+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	360	4	19788	19788	4	\N	\N
2025-12-02 20:22:01.840563+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	540	6	19788	19788	6	\N	\N
2025-12-02 20:23:01.840214+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	\N	\N
2025-12-02 20:23:01.840317+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	\N	\N
2025-12-02 20:24:01.845089+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	\N	\N
2025-12-02 20:25:01.838969+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	360	4	19788	19788	4	\N	\N
2025-12-02 20:26:01.849855+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	\N	\N
2025-12-02 20:26:01.849942+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	540	6	19788	19788	6	\N	\N
2025-12-02 20:27:01.821717+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	360	4	19788	19788	4	\N	\N
2025-12-02 20:28:01.845802+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	\N	\N
2025-12-02 20:28:01.84589+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	540	6	19788	19788	6	\N	\N
2025-12-02 20:29:01.839443+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	\N	\N
2025-12-02 20:30:01.852054+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	\N	\N
2025-12-02 20:31:01.839056+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	\N	\N
2025-12-02 20:31:01.83909+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	\N	\N
2025-12-02 20:32:01.836618+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	609	7	19788	19788	7	\N	\N
2025-12-02 20:33:01.847614+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	\N	\N
2025-12-02 20:33:01.847653+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	706	8	19788	19788	8	\N	\N
2025-12-02 20:34:01.853398+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	609	7	19788	19788	7	\N	\N
2025-12-02 20:35:01.843276+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	540	6	19788	19788	6	\N	\N
2025-12-02 20:36:01.854509+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	\N	\N
2025-12-02 20:36:01.854542+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	\N	\N
2025-12-02 20:37:01.830423+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	\N	\N
2025-12-02 20:38:01.826187+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	\N	\N
2025-12-02 20:38:01.826415+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	609	7	19788	19788	7	\N	\N
2025-12-02 20:39:01.843424+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	789	9	19788	19788	9	\N	\N
2025-12-02 20:40:01.860492+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	\N	\N
2025-12-02 20:41:01.839687+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	\N	\N
2025-12-02 20:41:01.839725+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	\N	\N
2025-12-02 20:42:01.831539+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	360	4	19788	19788	4	\N	\N
2025-12-02 20:43:01.844412+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	\N	\N
2025-12-02 20:43:01.844512+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	540	6	19788	19788	6	\N	\N
2025-12-02 20:44:01.842812+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	\N	\N
2025-12-02 20:45:01.861345+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	360	4	19788	19788	4	\N	\N
2025-12-02 20:46:01.866193+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	\N	\N
2025-12-02 20:46:01.866339+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	\N	\N
2025-12-02 20:47:01.868757+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	540	6	19788	19788	6	\N	\N
2025-12-02 20:48:01.856523+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	\N	\N
2025-12-02 20:48:01.856556+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	\N	\N
2025-12-02 20:49:01.835547+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	\N	\N
2025-12-02 20:49:01.83558+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	360	4	19788	19788	4	\N	\N
2025-12-02 20:49:01.835603+01	purge	myubu1	ff02::2	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	48	1	0	0	0	\N	\N
2025-12-02 20:50:01.871053+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	540	6	19788	19788	6	\N	\N
2025-12-02 20:51:01.856242+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	\N	\N
2025-12-02 20:53:01.87048+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	\N	\N
2025-12-02 20:53:01.870516+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	\N	\N
2025-12-02 20:54:01.870572+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	\N	\N
2025-12-02 20:55:01.900072+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	\N	\N
2025-12-02 20:56:01.870474+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	\N	\N
2025-12-02 20:56:01.870509+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	\N	\N
2025-12-02 20:57:01.873493+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	\N	\N
2025-12-02 20:58:01.845396+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	\N	\N
2025-12-02 20:58:01.845433+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	\N	\N
2025-12-02 20:59:01.867156+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	\N	\N
2025-12-02 21:00:01.872449+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	\N	\N
2025-12-02 21:01:01.86005+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	\N	\N
2025-12-02 21:01:01.860086+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	\N	\N
2025-12-02 21:02:01.842032+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	\N	\N
2025-12-02 21:03:01.859938+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	\N	\N
2025-12-02 21:03:01.859974+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	609	7	19788	19788	7	\N	\N
2025-12-02 21:04:01.881446+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	789	9	19788	19788	9	\N	\N
2025-12-02 21:05:01.876473+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	\N	\N
2025-12-02 21:06:01.869937+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	\N	\N
2025-12-02 21:06:01.869971+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	526	6	19788	19788	6	\N	\N
2025-12-02 21:07:01.884987+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	789	9	19788	19788	9	\N	\N
2025-12-02 21:08:01.883304+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	\N	\N
2025-12-02 21:08:01.883406+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	\N	\N
2025-12-02 21:09:01.879256+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	\N	\N
2025-12-02 21:10:01.88321+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	\N	\N
2025-12-02 21:11:01.869223+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	\N	\N
2025-12-02 21:11:01.869312+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	\N	\N
2025-12-02 21:12:01.870076+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	\N	\N
2025-12-02 21:13:01.874192+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	\N	\N
2025-12-02 21:13:01.874288+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	\N	\N
2025-12-02 21:14:01.871078+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	609	7	19788	19788	7	\N	\N
2025-12-02 21:15:01.872187+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	789	9	19788	19788	9	\N	\N
2025-12-02 21:16:01.870157+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	\N	\N
2025-12-02 21:16:01.870296+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	360	4	19788	19788	4	\N	\N
2025-12-02 21:17:01.910995+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	540	6	19788	19788	6	\N	\N
2025-12-02 21:18:01.898833+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	\N	\N
2025-12-02 21:18:01.899029+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	\N	\N
2025-12-02 21:19:01.894065+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	\N	\N
2025-12-02 21:20:01.837895+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	\N	\N
2025-12-02 21:21:01.870333+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	\N	\N
2025-12-02 21:21:01.870365+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	\N	\N
2025-12-02 21:22:01.896926+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	\N	\N
2025-12-02 21:23:01.896081+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	\N	\N
2025-12-02 21:23:01.896117+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	\N	\N
2025-12-02 21:24:01.867072+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	609	7	19788	19788	7	\N	\N
2025-12-02 21:25:01.874573+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	\N	\N
2025-12-02 21:26:01.901364+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	\N	\N
2025-12-02 21:26:01.901552+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	789	9	19788	19788	9	\N	\N
2025-12-02 21:27:01.895356+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	609	7	19788	19788	7	\N	\N
2025-12-02 21:28:01.90146+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	\N	\N
2025-12-02 21:28:01.90156+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	\N	\N
2025-12-02 21:29:01.877653+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	\N	\N
2025-12-02 21:30:01.909962+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	540	6	19788	19788	6	\N	\N
2025-12-02 21:31:01.903127+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	\N	\N
2025-12-02 21:31:01.90322+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	\N	\N
2025-12-02 21:32:01.909058+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	\N	\N
2025-12-02 21:33:01.911139+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	\N	\N
2025-12-02 21:33:01.911226+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	360	4	19788	19788	4	\N	\N
2025-12-02 21:34:01.89987+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	540	6	19788	19788	6	\N	\N
2025-12-02 21:35:01.895889+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	\N	\N
2025-12-02 21:36:01.905699+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	\N	\N
2025-12-02 21:36:01.905788+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	443	5	19788	19788	5	\N	\N
2025-12-02 21:37:01.905751+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	789	9	19788	19788	9	\N	\N
2025-12-02 21:38:01.91273+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	\N	\N
2025-12-02 21:38:01.912822+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	\N	\N
2025-12-02 21:39:01.892697+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	\N	\N
2025-12-02 21:40:01.915268+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	\N	\N
2025-12-02 21:41:01.899811+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	\N	\N
2025-12-02 21:41:01.899907+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	609	7	19788	19788	7	\N	\N
2025-12-02 21:42:01.908917+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	623	7	19788	19788	7	\N	\N
2025-12-02 21:43:01.900679+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	\N	\N
2025-12-02 21:43:01.900714+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	360	4	19788	19788	4	\N	\N
2025-12-02 21:44:01.946198+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	540	6	19788	19788	6	\N	\N
2025-12-02 21:45:01.899347+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	\N	\N
2025-12-02 21:46:01.91222+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	\N	\N
2025-12-02 21:46:01.912274+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	\N	\N
2025-12-02 21:47:01.873631+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	533	6	19788	19788	6	\N	\N
2025-12-02 21:48:01.924209+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	\N	\N
2025-12-02 21:48:01.924245+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	\N	\N
2025-12-02 21:49:01.90279+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	\N	\N
2025-12-02 21:49:01.902826+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	\N	\N
2025-12-02 21:49:01.902853+01	purge	myubu1	ff02::2	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	48	1	0	0	0	\N	\N
2025-12-02 21:50:01.924523+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	\N	\N
2025-12-02 21:51:01.902151+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	\N	\N
2025-12-02 21:52:01.929117+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	\N	\N
2025-12-02 21:52:01.929211+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	\N	\N
2025-12-02 21:53:01.885035+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	\N	\N
2025-12-02 21:53:01.885125+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	533	6	19788	19788	6	\N	\N
2025-12-02 21:54:01.902415+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	\N	\N
2025-12-02 21:55:01.930452+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	\N	\N
2025-12-02 21:56:01.897326+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	\N	\N
2025-12-02 21:56:01.897362+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	\N	\N
2025-12-02 21:57:01.930403+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	\N	\N
2025-12-02 21:58:01.910859+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	\N	\N
2025-12-02 21:58:01.911045+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	\N	\N
2025-12-02 21:59:01.930981+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	\N	\N
2025-12-02 22:00:01.895701+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	609	7	19788	19788	7	\N	\N
2025-12-02 22:01:01.909055+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	\N	\N
2025-12-02 22:01:01.909171+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	789	9	19788	19788	9	\N	\N
2025-12-02 22:02:01.933987+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	\N	\N
2025-12-02 22:04:01.903177+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	\N	\N
2025-12-02 22:05:01.937268+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	\N	\N
2025-12-02 22:06:01.939136+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	\N	\N
2025-12-02 22:06:01.939223+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	360	4	19788	19788	4	\N	\N
2025-12-02 22:07:01.934169+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	540	6	19788	19788	6	\N	\N
2025-12-02 22:08:01.92593+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	\N	\N
2025-12-02 22:08:01.926013+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	360	4	19788	19788	4	\N	\N
2025-12-02 22:09:01.947299+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	540	6	19788	19788	6	\N	\N
2025-12-02 22:10:01.899647+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	\N	\N
2025-12-02 22:11:01.938125+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	\N	\N
2025-12-02 22:11:01.938214+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	\N	\N
2025-12-02 22:12:01.929763+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	\N	\N
2025-12-02 22:13:01.941407+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	\N	\N
2025-12-02 22:13:01.941489+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	\N	\N
2025-12-02 22:14:01.9432+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	\N	\N
2025-12-02 22:15:01.943982+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	\N	\N
2025-12-02 22:16:01.947559+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	\N	\N
2025-12-02 22:16:01.947688+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	\N	\N
2025-12-02 22:17:01.895551+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	\N	\N
2025-12-02 22:18:01.924496+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	\N	\N
2025-12-02 22:18:01.924551+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	\N	\N
2025-12-02 22:19:01.923624+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	\N	\N
2025-12-02 22:20:01.946502+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	\N	\N
2025-12-02 22:21:01.935027+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	\N	\N
2025-12-02 22:21:01.93506+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	\N	\N
2025-12-02 22:22:01.943644+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	609	7	19788	19788	7	\N	\N
2025-12-02 22:23:01.926397+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	\N	\N
2025-12-02 22:23:01.926483+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	789	9	19788	19788	9	\N	\N
2025-12-02 22:24:01.926901+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	\N	\N
2025-12-02 22:25:01.949534+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	609	7	19788	19788	7	\N	\N
2025-12-02 22:26:01.931138+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	\N	\N
2025-12-02 22:26:01.931213+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	706	8	19788	19788	8	\N	\N
2025-12-02 22:27:01.936403+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	\N	\N
2025-12-02 22:28:01.910804+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	\N	\N
2025-12-02 22:28:01.911111+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	360	4	19788	19788	4	\N	\N
2025-12-02 22:29:01.971291+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	540	6	19788	19788	6	\N	\N
2025-12-02 22:30:01.927216+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	\N	\N
2025-12-02 22:31:01.964521+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	\N	\N
2025-12-02 22:31:01.96466+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	\N	\N
2025-12-02 22:32:01.963585+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	360	4	19788	19788	4	\N	\N
2025-12-02 22:33:01.967833+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	\N	\N
2025-12-02 22:33:01.96787+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	540	6	19788	19788	6	\N	\N
2025-12-02 22:34:01.923158+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	\N	\N
2025-12-02 22:35:01.949841+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	\N	\N
2025-12-02 22:36:01.977892+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	\N	\N
2025-12-02 22:36:01.979522+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	\N	\N
2025-12-02 22:37:01.95543+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	\N	\N
2025-12-02 22:39:01.972061+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	789	9	19788	19788	9	\N	\N
2025-12-02 22:40:01.958615+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	\N	\N
2025-12-02 22:41:01.921041+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	\N	\N
2025-12-02 22:41:01.921093+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	\N	\N
2025-12-02 22:42:01.922659+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	\N	\N
2025-12-02 22:44:01.974171+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	540	6	19788	19788	6	\N	\N
2025-12-02 22:45:01.974969+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	609	7	19788	19788	7	\N	\N
2025-12-02 22:46:01.979865+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	\N	\N
2025-12-02 22:46:01.980225+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	789	9	19788	19788	9	\N	\N
2025-12-02 22:47:01.947709+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	\N	\N
2025-12-02 22:48:01.977997+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	\N	\N
2025-12-02 22:48:01.980539+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	\N	\N
2025-12-03 13:47:01.300076+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	\N	\N
2025-12-03 13:47:01.300164+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	\N	\N
2025-12-03 13:48:01.295218+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	\N	\N
2025-12-03 13:48:01.295314+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	360	4	19788	19788	4	\N	\N
2025-12-03 13:49:01.310061+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	540	6	19788	19788	6	\N	\N
2025-12-03 13:50:01.305984+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	609	7	19788	19788	7	\N	\N
2025-12-03 13:51:01.292923+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	\N	\N
2025-12-03 13:51:01.293175+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	706	8	19788	19788	8	\N	\N
2025-12-03 13:52:01.305521+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	\N	\N
2025-12-03 13:53:01.329104+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	\N	\N
2025-12-03 13:53:01.329275+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	\N	\N
2025-12-03 13:54:01.327476+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	\N	\N
2025-12-03 13:55:01.320676+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	\N	\N
2025-12-03 13:56:01.306326+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	\N	\N
2025-12-03 13:56:01.306383+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	\N	\N
2025-12-03 13:57:01.314896+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	\N	\N
2025-12-03 13:58:01.31884+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	\N	\N
2025-12-03 13:58:01.319118+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	360	4	19788	19788	4	\N	\N
2025-12-03 13:59:01.303566+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	\N	\N
2025-12-03 14:00:01.329622+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	540	6	19788	19788	6	\N	\N
2025-12-03 14:01:01.303953+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	\N	\N
2025-12-03 14:01:01.304078+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	\N	\N
2025-12-03 14:02:01.320113+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	\N	\N
2025-12-03 14:03:01.304615+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	\N	\N
2025-12-03 14:03:01.304741+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	\N	\N
2025-12-03 14:04:01.34212+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	609	7	19788	19788	7	\N	\N
2025-12-03 14:05:01.328862+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	789	9	19788	19788	9	\N	\N
2025-12-03 14:06:01.293384+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	\N	\N
2025-12-03 14:06:01.293473+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	\N	\N
2025-12-03 14:07:01.326876+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	\N	\N
2025-12-03 14:08:01.295934+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	\N	\N
2025-12-03 14:08:01.295988+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	\N	\N
2025-12-03 14:09:01.316278+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	526	6	19788	19788	6	\N	\N
2025-12-03 14:10:01.308837+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	540	6	19788	19788	6	\N	\N
2025-12-03 14:11:01.300558+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	\N	\N
2025-12-03 14:11:01.300598+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	360	4	19788	19788	4	\N	\N
2025-12-03 14:12:01.332393+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	540	6	19788	19788	6	\N	\N
2025-12-03 14:13:01.309826+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	\N	\N
2025-12-03 14:13:01.309955+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	\N	\N
2025-12-03 14:14:01.3197+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	\N	\N
2025-12-03 14:15:01.308481+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	\N	\N
2025-12-03 14:16:01.308839+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	\N	\N
2025-12-03 14:16:01.308959+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	\N	\N
2025-12-03 14:17:01.341413+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	\N	\N
2025-12-03 14:18:01.297881+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	\N	\N
2025-12-03 14:18:01.297955+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	\N	\N
2025-12-03 14:19:01.298313+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	\N	\N
2025-12-03 14:20:01.323725+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	\N	\N
2025-12-03 14:21:01.309082+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	\N	\N
2025-12-03 14:21:01.309202+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	\N	\N
2025-12-03 15:21:01.934542+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	\N	\N
2025-12-03 15:22:01.883372+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	\N	\N
2025-12-03 15:22:01.883429+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	\N	\N
2025-12-03 15:22:01.883557+01	purge	myubu1	fe80::3954:ec31:2fb:157d	ipv6-icmp	fe80::1c33:20ba:e616:b6df	/var/log/pmacct_otbr.json	0	0	0	0	3	0	64	1	0	0	0	\N	\N
2025-12-03 15:23:01.905501+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	\N	\N
2025-12-03 15:24:01.884305+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	208	2	0	0	0	\N	\N
2025-12-03 15:24:01.884361+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	\N	\N
2025-12-03 15:24:01.884409+01	purge	myubu1	ff02::2	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	48	1	0	0	0	\N	\N
2025-12-03 15:25:01.89645+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	\N	\N
2025-12-03 15:26:01.904174+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	\N	\N
2025-12-03 15:27:01.909655+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	\N	\N
2025-12-03 15:27:01.909728+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	526	6	19788	19788	6	\N	\N
2025-12-03 15:28:01.923845+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	540	6	19788	19788	6	\N	\N
2025-12-03 15:29:01.904048+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	\N	\N
2025-12-03 15:29:01.904086+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	360	4	19788	19788	4	\N	\N
2025-12-03 15:30:01.918806+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	540	6	19788	19788	6	\N	\N
2025-12-03 15:31:01.904734+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	\N	\N
2025-12-03 15:32:01.98678+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	\N	\N
2025-12-03 15:32:01.987072+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	\N	\N
2025-12-03 15:33:01.938905+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	\N	\N
2025-12-03 15:34:01.933588+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	\N	\N
2025-12-03 15:34:01.933678+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	\N	\N
2025-12-03 15:35:01.932295+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	\N	\N
2025-12-03 15:36:01.925991+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	\N	\N
2025-12-03 15:37:01.904778+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	\N	\N
2025-12-03 15:37:01.904812+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	360	4	19788	19788	4	\N	\N
2025-12-03 15:38:01.960492+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	540	6	19788	19788	6	\N	\N
2025-12-03 15:39:01.94316+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	\N	\N
2025-12-03 15:39:01.943227+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	\N	\N
2025-12-03 15:40:01.961645+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	\N	\N
2025-12-03 15:41:01.9318+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	\N	\N
2025-12-03 15:42:01.944687+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	\N	\N
2025-12-03 15:42:01.944781+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	\N	\N
2025-12-03 15:43:01.912875+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	360	4	19788	19788	4	\N	\N
2025-12-03 15:44:01.932968+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	\N	\N
2025-12-03 15:44:01.933059+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	540	6	19788	19788	6	\N	\N
2025-12-03 15:45:01.960554+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	533	6	19788	19788	6	0	0
2025-12-03 15:46:01.929257+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 15:47:01.9162+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 15:47:01.916243+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 15:48:01.960534+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	0	0
2025-12-03 15:49:01.952673+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 15:49:01.952723+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 15:50:01.928221+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	609	7	19788	19788	7	0	0
2025-12-03 15:51:01.943371+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	623	7	19788	19788	7	0	0
2025-12-03 15:52:01.959624+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 15:52:01.959853+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 15:53:01.940647+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 15:54:01.955801+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 15:54:01.955871+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 15:55:01.970477+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 15:56:01.934629+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 15:57:01.984217+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 15:57:01.984273+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 15:58:01.951251+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	360	4	19788	19788	4	0	0
2025-12-03 15:59:01.97697+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 15:59:01.977011+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 16:00:01.977933+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	789	9	19788	19788	9	0	0
2025-12-03 16:01:01.94613+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	526	6	19788	19788	6	0	0
2025-12-03 16:02:01.969725+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 16:02:01.969763+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 16:03:01.985672+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 16:04:01.949053+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 16:04:01.949148+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	706	8	19788	19788	8	0	0
2025-12-03 16:05:01.940034+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	443	5	19788	19788	5	0	0
2025-12-03 16:06:01.988292+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	706	8	19788	19788	8	0	0
2025-12-03 16:14:01.794337+01	purge	myubu1	ff02::2	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	996	12	19788	19788	12	0	0
2025-12-03 16:14:01.794373+01	purge	myubu1	ff02::16	0	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	0	0	0	0	1900	10	0	0	0	0	0
2025-12-03 16:14:01.794395+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	208	2	0	0	0	0	134
2025-12-03 16:14:01.794412+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	1315	11	19788	19788	14	0	0
2025-12-03 16:14:01.794441+01	purge	myubu1	ff02::2	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	144	3	0	0	0	0	133
2025-12-03 16:14:01.794458+01	purge	myubu1	fe80::3954:ec31:2fb:157d	ipv6-icmp	fe80::3f8f:389e:420e:4c2	/var/log/pmacct_otbr.json	0	0	0	0	3	0	72	1	0	0	0	0	136
2025-12-03 16:15:01.793641+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	208	2	0	0	0	0	134
2025-12-03 16:15:01.793677+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 16:16:01.84476+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 16:17:01.798711+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	360	4	19788	19788	4	0	0
2025-12-03 16:18:01.772982+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 16:18:01.773018+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	540	6	19788	19788	6	0	0
2025-12-03 16:19:01.770226+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 16:19:01.770262+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 16:20:01.783875+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	533	6	19788	19788	6	0	0
2025-12-03 16:21:01.810497+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 16:22:01.79268+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 16:22:01.792716+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	609	7	19788	19788	7	0	0
2025-12-03 16:23:01.815376+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 16:23:01.815413+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	706	8	19788	19788	8	0	0
2025-12-03 16:23:01.815438+01	purge	myubu1	ff02::2	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	48	1	0	0	0	0	133
2025-12-03 16:24:01.801447+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 16:24:01.801486+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 16:25:01.804896+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 16:26:01.809077+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	533	6	19788	19788	6	0	0
2025-12-03 16:27:01.793434+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 16:27:01.793519+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 16:28:01.807713+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 16:29:01.812329+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 16:29:01.812364+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 16:30:01.804273+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 16:31:01.803941+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 16:32:01.815036+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 16:32:01.815128+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	360	4	19788	19788	4	0	0
2025-12-03 16:33:01.805485+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	540	6	19788	19788	6	0	0
2025-12-03 16:34:01.799616+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 16:34:01.799651+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 16:35:01.810051+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	0	0
2025-12-03 16:36:01.821551+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 16:37:01.822976+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 16:37:01.823011+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 16:38:01.827083+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	0	0
2025-12-03 16:39:01.808329+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 16:39:01.808364+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 16:40:01.815816+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 16:41:01.813239+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 16:42:01.835931+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 16:42:01.836022+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 16:43:01.824977+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 16:44:01.812873+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 16:44:01.812908+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 16:45:01.828231+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 16:46:01.822994+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 16:47:01.835994+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 16:47:01.836103+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	533	6	19788	19788	6	0	0
2025-12-03 16:48:01.823426+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 16:49:01.841101+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 16:49:01.84117+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	0	0
2025-12-03 16:50:01.826759+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 16:51:01.843925+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 16:52:01.823601+01	purge	myubu1	ff02::2	ipv6-icmp	fe80::3f8f:389e:420e:4c2	/var/log/pmacct_otbr.json	0	0	0	0	3	0	160	3	0	0	0	0	133
2025-12-03 16:52:01.823704+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	312	3	0	0	0	0	134
2025-12-03 16:52:01.823729+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 16:52:01.823748+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3f8f:389e:420e:4c2	/var/log/pmacct_otbr.json	0	0	0	0	3	0	72	1	0	0	0	0	136
2025-12-03 16:52:01.823773+01	purge	myubu1	fe80::3954:ec31:2fb:157d	ipv6-icmp	fe80::3f8f:389e:420e:4c2	/var/log/pmacct_otbr.json	0	0	0	0	3	0	72	1	0	0	0	0	136
2025-12-03 16:53:01.847037+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	533	6	19788	19788	6	0	0
2025-12-03 16:54:01.84654+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 16:54:01.8466+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 16:55:01.840836+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 16:56:01.848374+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	533	6	19788	19788	6	0	0
2025-12-03 16:57:01.826523+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 16:57:01.82665+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 16:58:01.847532+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 17:00:01.851884+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	789	9	19788	19788	9	0	0
2025-12-03 17:01:01.848063+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 17:02:01.860938+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 17:02:01.860976+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	533	6	19788	19788	6	0	0
2025-12-03 17:03:01.845548+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 17:04:01.851671+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 17:04:01.851778+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 17:05:01.861994+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 17:06:01.867017+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 17:07:01.861544+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 17:07:01.861595+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 17:08:01.847268+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 17:09:01.850601+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 17:09:01.850639+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 17:10:01.864379+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	0	0
2025-12-03 17:11:01.860049+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 17:12:01.867609+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 17:12:01.867738+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	609	7	19788	19788	7	0	0
2025-12-03 17:13:01.886027+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	789	9	19788	19788	9	0	0
2025-12-03 17:14:01.871203+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 17:14:01.871239+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 17:15:01.873451+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	0	0
2025-12-03 17:16:01.867183+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 17:17:01.891615+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 17:17:01.89165+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 17:18:01.877933+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 17:19:01.856171+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 17:19:01.856206+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 17:20:01.885133+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 17:21:01.886315+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	533	6	19788	19788	6	0	0
2025-12-03 17:22:01.890603+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 17:22:01.890639+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 17:23:01.888827+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 17:23:01.888862+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 17:23:01.888888+01	purge	myubu1	ff02::2	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	48	1	0	0	0	0	133
2025-12-03 17:24:01.888623+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 17:24:01.888658+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 17:25:01.886119+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	0	0
2025-12-03 17:26:01.874438+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 17:27:01.888174+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 17:27:01.888215+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	443	5	19788	19788	5	0	0
2025-12-03 17:28:01.890766+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	540	6	19788	19788	6	0	0
2025-12-03 17:29:01.901958+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 17:29:01.902059+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 17:30:01.897662+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 17:31:01.900818+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 17:32:01.90008+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 17:32:01.90012+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 17:33:01.883343+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 17:34:01.901365+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 17:34:01.901464+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 17:35:01.887099+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	0	0
2025-12-03 17:36:01.905481+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 17:37:01.904439+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 17:37:01.90448+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	609	7	19788	19788	7	0	0
2025-12-03 17:38:01.889325+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	706	8	19788	19788	8	0	0
2025-12-03 17:39:01.887622+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 17:39:01.887659+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 17:40:01.909328+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 17:41:01.902103+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 17:42:01.889694+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 17:42:01.889861+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	0	0
2025-12-03 17:43:01.905403+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	0	0
2025-12-03 17:44:01.886718+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 17:44:01.886809+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 17:45:01.88679+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 17:46:01.88704+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 17:47:01.885268+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 17:47:01.885322+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 17:48:01.910016+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 17:49:01.911862+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 17:49:01.911896+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	360	4	19788	19788	4	0	0
2025-12-03 17:50:01.888071+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	540	6	19788	19788	6	0	0
2025-12-03 17:51:01.892255+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 17:52:01.910977+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 17:52:01.911077+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	360	4	19788	19788	4	0	0
2025-12-03 17:53:01.889286+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	540	6	19788	19788	6	0	0
2025-12-03 17:54:01.910964+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 17:54:01.911052+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 17:55:01.902107+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	0	0
2025-12-03 17:56:01.903136+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 17:57:01.944626+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 17:57:01.944717+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 17:58:01.898259+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 17:59:01.903528+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 17:59:01.903646+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	0	0
2025-12-03 18:00:01.902592+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 18:01:01.907746+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 18:02:01.970986+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 18:02:01.971021+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 18:03:01.93572+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 18:04:01.909688+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 18:04:01.909723+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 18:05:01.934856+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 18:06:01.932432+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	526	6	19788	19788	6	0	0
2025-12-03 18:07:01.903828+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 18:07:01.903864+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 18:08:01.944896+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	706	8	19788	19788	8	0	0
2025-12-03 18:09:01.938924+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 18:09:01.9391+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 18:10:01.931827+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 18:11:01.93427+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 18:12:01.930566+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 18:12:01.930602+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 18:13:01.942712+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 18:14:01.915459+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 18:14:01.915572+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 18:15:01.922088+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 18:16:01.92756+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 18:17:01.924648+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 18:17:01.924685+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	533	6	19788	19788	6	0	0
2025-12-03 18:18:01.94178+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 18:19:01.948068+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 18:19:01.948156+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	0	0
2025-12-03 18:20:01.94678+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 18:21:01.945398+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 18:22:01.942324+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 18:22:01.942362+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 18:23:01.938674+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 18:23:01.938716+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	533	6	19788	19788	6	0	0
2025-12-03 18:23:01.93875+01	purge	myubu1	ff02::2	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	48	1	0	0	0	0	133
2025-12-03 18:24:01.952663+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 18:24:01.952763+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 18:25:01.952086+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 18:26:01.928354+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	0	0
2025-12-03 18:27:01.935577+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 18:27:01.935612+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	0	0
2025-12-03 18:28:01.948576+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 18:29:01.943225+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 18:29:01.943402+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 18:30:01.960794+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 18:31:01.945301+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	609	7	19788	19788	7	0	0
2025-12-03 18:32:01.95635+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 18:32:01.956539+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	540	6	19788	19788	6	0	0
2025-12-03 18:33:01.961001+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	360	4	19788	19788	4	0	0
2025-12-03 18:34:01.95537+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 18:34:01.955404+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	540	6	19788	19788	6	0	0
2025-12-03 18:35:01.959533+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 18:36:01.948144+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 18:37:01.935639+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 18:37:01.935676+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	360	4	19788	19788	4	0	0
2025-12-03 18:38:01.968487+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	623	7	19788	19788	7	0	0
2025-12-03 18:39:01.94607+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 18:39:01.946118+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 18:40:01.996769+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 18:41:01.970515+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	0	0
2025-12-03 18:42:01.950918+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 18:42:01.950966+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 18:43:01.947605+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 18:44:01.954991+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 18:44:01.9553+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	443	5	19788	19788	5	0	0
2025-12-03 18:45:01.972736+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	540	6	19788	19788	6	0	0
2025-12-03 18:46:01.956665+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	360	4	19788	19788	4	0	0
2025-12-03 18:47:01.956656+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 18:47:01.956746+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	540	6	19788	19788	6	0	0
2025-12-03 18:48:01.977674+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 18:49:01.969574+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 18:49:01.969667+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 18:50:01.948688+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 18:51:01.967985+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 18:52:01.978565+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 18:52:01.978656+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 18:53:01.983278+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	0	0
2025-12-03 18:54:01.985823+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 18:54:01.98591+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	0	0
2025-12-03 18:55:01.989481+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 18:56:01.987839+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 18:57:01.987216+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 18:57:01.987252+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 18:58:01.98342+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	0	0
2025-12-03 18:59:01.983054+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 18:59:01.983124+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	533	6	19788	19788	6	0	0
2025-12-03 19:00:02.00949+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 19:01:02.007423+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 19:02:02.021704+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 19:02:02.021777+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	533	6	19788	19788	6	0	0
2025-12-03 19:03:02.017804+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	609	7	19788	19788	7	0	0
2025-12-03 19:04:02.025431+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 19:04:02.02551+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	789	9	19788	19788	9	0	0
2025-12-03 19:05:01.998209+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 19:06:02.022928+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	0	0
2025-12-03 19:07:02.015031+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 19:07:02.015192+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 19:08:02.020955+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	533	6	19788	19788	6	0	0
2025-12-03 19:09:01.035172+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 19:09:01.035364+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 19:10:02.018286+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 19:11:02.020098+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 19:12:01.038873+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 19:12:01.038907+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 19:13:02.032304+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 19:14:01.015745+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 19:14:01.015779+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 19:15:01.029106+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 19:16:01.046299+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 19:17:01.042842+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 19:17:01.042901+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	0	0
2025-12-03 19:18:01.044803+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 19:19:01.041657+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 19:19:01.041739+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 19:20:01.053594+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 19:21:01.024577+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	0	0
2025-12-03 19:22:01.054291+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 19:22:01.054326+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 19:23:01.052601+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 19:23:01.052635+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 19:23:01.052662+01	purge	myubu1	ff02::2	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	48	1	0	0	0	0	133
2025-12-03 19:24:01.055632+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 19:24:01.055667+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	4	0	0
2025-12-03 19:25:01.032056+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	6	0	0
2025-12-03 19:26:01.047331+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 19:27:01.056738+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 19:27:01.056773+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 19:28:01.05684+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 19:29:01.055668+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 19:29:01.05574+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	0	0
2025-12-03 19:30:01.048292+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 19:31:01.058974+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 19:32:01.057107+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 19:32:01.057185+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	0	0
2025-12-03 19:33:01.058243+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 19:34:01.031715+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 19:34:01.031767+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 19:35:01.056303+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 19:36:01.05173+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 19:37:01.040343+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 19:37:01.04042+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 19:38:01.039219+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 19:39:01.059304+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 19:39:01.059409+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 19:40:01.055426+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	533	6	19788	19788	6	0	0
2025-12-03 19:41:01.046346+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 19:42:01.058433+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 19:42:01.058537+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 19:43:01.065801+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 19:44:01.055615+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 19:44:01.055653+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 19:45:01.067052+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	0	0
2025-12-03 19:46:01.055385+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	533	6	19788	19788	6	0	0
2025-12-03 19:47:01.072277+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 19:47:01.072326+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 19:48:01.055735+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	533	6	19788	19788	6	0	0
2025-12-03 19:49:01.052849+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 19:49:01.052884+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 19:50:01.052112+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 19:51:01.060204+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	0	0
2025-12-03 19:52:01.066344+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 19:52:01.066381+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 19:53:01.07345+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 19:54:01.055334+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 19:54:01.055371+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	533	6	19788	19788	6	0	0
2025-12-03 19:55:01.081692+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 19:56:01.071614+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	360	4	19788	19788	4	0	0
2025-12-03 19:57:01.070667+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 19:57:01.070702+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	540	6	19788	19788	6	0	0
2025-12-03 19:58:01.058319+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 19:59:01.083759+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 19:59:01.083885+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 20:00:01.065736+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 20:01:01.055976+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 20:02:01.058042+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 20:02:01.058077+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 20:03:01.059383+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	0	0
2025-12-03 20:04:01.057337+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 20:04:01.05751+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 20:05:01.071509+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	0	0
2025-12-03 20:06:01.055105+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	360	4	19788	19788	4	0	0
2025-12-03 20:07:01.071963+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 20:07:01.072087+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	540	6	19788	19788	6	0	0
2025-12-03 20:08:01.172633+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 20:09:01.067661+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 20:09:01.067696+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 20:10:01.050718+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 20:11:01.054906+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 20:12:01.05868+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 20:12:01.058767+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 20:13:01.043372+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 20:14:01.065809+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 20:14:01.065847+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	533	6	19788	19788	6	0	0
2025-12-03 20:15:01.047858+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	526	6	19788	19788	6	0	0
2025-12-03 20:16:01.052708+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	789	9	19788	19788	9	0	0
2025-12-03 20:17:01.048505+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 20:17:01.048542+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 20:18:01.055575+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	609	7	19788	19788	7	0	0
2025-12-03 20:19:01.07287+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 20:19:01.072933+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	789	9	19788	19788	9	0	0
2025-12-03 20:20:01.05594+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	533	6	19788	19788	6	0	0
2025-12-03 20:21:01.064259+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 20:22:01.066334+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 20:22:01.066532+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 20:23:01.066972+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 20:23:01.067052+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	0	0
2025-12-03 20:23:01.067125+01	purge	myubu1	ff02::2	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	48	1	0	0	0	0	133
2025-12-03 20:24:01.054834+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 20:24:01.054974+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	609	7	19788	19788	7	0	0
2025-12-03 20:25:01.063857+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	789	9	19788	19788	9	0	0
2025-12-03 20:26:01.055129+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	609	7	19788	19788	7	0	0
2025-12-03 20:27:01.063318+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 20:27:01.063524+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	789	9	19788	19788	9	0	0
2025-12-03 20:28:01.058788+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	0	0
2025-12-03 20:29:01.076606+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 20:29:01.076698+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 20:30:01.044951+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	360	4	19788	19788	4	0	0
2025-12-03 20:31:01.044602+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	540	6	19788	19788	6	0	0
2025-12-03 20:32:01.055346+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 20:32:01.055383+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 20:33:01.061179+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	0	0
2025-12-03 20:34:01.052572+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 20:34:01.052618+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 20:35:01.049362+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	0	0
2025-12-03 20:36:01.052403+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 20:37:01.023271+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 20:37:01.023308+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 20:38:01.043893+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 20:39:01.027935+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 20:39:01.028038+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 20:40:01.051783+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 20:41:01.027565+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 20:42:01.040509+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 20:42:01.04059+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 20:43:01.040096+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 20:44:02.010791+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 20:44:02.010885+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 20:45:02.010432+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	0	0
2025-12-03 20:46:02.011091+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 20:47:02.006795+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 20:47:02.006859+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 20:48:02.010208+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	609	7	19788	19788	7	0	0
2025-12-03 20:49:02.01079+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 20:49:02.010824+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	706	8	19788	19788	8	0	0
2025-12-03 20:50:02.031006+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 20:51:02.010945+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 20:52:02.007135+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 20:52:02.007175+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 20:53:02.032926+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 20:54:02.012049+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 20:54:02.012157+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 20:55:02.007031+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 20:56:02.015118+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	360	4	19788	19788	4	0	0
2025-12-03 20:57:02.027842+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 20:57:02.028024+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	540	6	19788	19788	6	0	0
2025-12-03 20:58:02.029283+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 20:59:02.036475+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 20:59:02.036618+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 21:00:02.02578+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 21:01:02.014403+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 21:02:02.008739+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 21:02:02.008817+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	609	7	19788	19788	7	0	0
2025-12-03 21:03:02.007818+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	706	8	19788	19788	8	0	0
2025-12-03 21:04:02.007625+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 21:04:02.007664+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 21:05:02.007073+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 21:06:02.016724+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	0	0
2025-12-03 21:07:02.003794+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 21:07:02.003848+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 21:08:01.019213+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 21:09:01.020714+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 21:09:01.020768+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	533	6	19788	19788	6	0	0
2025-12-03 21:09:01.0212+01	purge	myubu1	fe80::3954:ec31:2fb:157d	ipv6-icmp	fe80::1c33:20ba:e616:b6df	/var/log/pmacct_otbr.json	0	0	0	0	3	0	64	1	0	0	0	0	136
2025-12-03 21:10:01.053331+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 21:11:01.032351+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	609	7	19788	19788	7	0	0
2025-12-03 21:12:01.063438+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 21:12:01.063478+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	706	8	19788	19788	8	0	0
2025-12-03 21:13:01.065759+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 21:14:01.05363+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 21:14:01.05368+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	609	7	19788	19788	7	0	0
2025-12-03 21:15:01.079393+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	623	7	19788	19788	7	0	0
2025-12-03 21:16:01.053108+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 21:17:01.084518+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 21:17:01.084561+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 21:18:01.089488+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 21:19:01.090006+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 21:19:01.090065+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 21:20:01.090563+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 21:21:01.085325+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	0	0
2025-12-03 21:22:01.089489+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 21:22:01.089528+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	609	7	19788	19788	7	0	0
2025-12-03 21:23:01.099969+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 21:23:01.100011+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	789	9	19788	19788	9	0	0
2025-12-03 21:23:01.100042+01	purge	myubu1	ff02::2	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	48	1	0	0	0	0	133
2025-12-03 21:24:01.089178+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 21:24:01.089229+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 21:25:01.105032+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	526	6	19788	19788	6	0	0
2025-12-03 21:26:01.107782+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	540	6	19788	19788	6	0	0
2025-12-03 21:27:01.093855+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 21:27:01.093955+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 21:28:01.101427+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 21:29:01.123963+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 21:29:01.124002+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 21:30:01.122517+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 21:31:01.092972+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 21:32:01.089344+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 21:32:01.089379+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 21:33:01.096789+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	0	0
2025-12-03 21:34:01.120352+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 21:34:01.120416+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 21:35:01.092833+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 21:36:01.127046+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	0	0
2025-12-03 21:37:01.126984+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 21:37:01.127067+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 21:38:01.124137+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 21:39:01.12787+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 21:39:01.128007+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 21:40:01.135682+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 21:41:01.140163+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 21:42:01.116219+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 21:42:01.116306+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 21:43:01.125088+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 21:44:01.115582+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 21:44:01.115616+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 21:45:01.094554+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 21:46:01.12851+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 21:47:01.102155+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 21:47:01.102189+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	0	0
2025-12-03 21:48:01.107153+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	609	7	19788	19788	7	0	0
2025-12-03 21:49:01.092829+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 21:49:01.092873+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	789	9	19788	19788	9	0	0
2025-12-03 21:50:01.112538+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 21:51:01.104388+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	0	0
2025-12-03 21:52:01.117612+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 21:52:01.117713+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	360	4	19788	19788	4	0	0
2025-12-03 21:53:01.12181+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	540	6	19788	19788	6	0	0
2025-12-03 21:54:01.12569+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 21:54:01.125819+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	360	4	19788	19788	4	0	0
2025-12-03 21:55:01.125755+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	540	6	19788	19788	6	0	0
2025-12-03 21:56:01.122473+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 21:57:01.102596+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 21:57:01.102653+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	0	0
2025-12-03 21:58:01.103113+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	0	0
2025-12-03 21:59:01.124083+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 21:59:01.124118+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 22:00:01.123513+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 22:01:01.123583+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 22:02:01.128832+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 22:02:01.12887+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	0	0
2025-12-03 22:03:01.102959+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	533	6	19788	19788	6	0	0
2025-12-03 22:04:01.112373+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 22:04:01.11241+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 22:05:01.114745+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 22:06:01.119215+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 22:07:01.120947+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 22:07:01.121006+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 22:08:01.115084+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	533	6	19788	19788	6	0	0
2025-12-03 22:09:01.112499+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 22:09:01.112536+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 22:10:01.120844+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 22:11:01.112215+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 22:12:01.135949+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 22:12:01.136137+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	0	0
2025-12-03 22:13:01.108548+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 22:14:01.123104+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 22:14:01.123142+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	533	6	19788	19788	6	0	0
2025-12-03 22:15:01.112191+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 22:16:01.141877+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 22:17:01.112354+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 22:17:01.11239+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 22:18:01.11201+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 22:19:01.111142+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 22:19:01.111177+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 22:20:01.11926+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	533	6	19788	19788	6	0	0
2025-12-03 22:21:01.112312+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 22:22:01.130207+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 22:22:01.130243+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 22:23:01.124793+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 22:23:01.124853+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 22:23:01.124899+01	purge	myubu1	ff02::2	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	48	1	0	0	0	0	133
2025-12-03 22:24:01.126157+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 22:24:01.126193+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	0	0
2025-12-03 22:25:01.112234+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 22:26:01.12261+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	533	6	19788	19788	6	0	0
2025-12-03 22:27:01.133367+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 22:27:01.133447+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 22:28:01.127237+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 22:29:01.122768+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 22:29:01.122805+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 22:30:01.132721+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 22:31:01.121084+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	0	0
2025-12-03 22:32:01.130861+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 22:32:01.130895+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 22:33:01.123147+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	609	7	19788	19788	7	0	0
2025-12-03 22:34:01.121072+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 22:34:01.121167+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	789	9	19788	19788	9	0	0
2025-12-03 22:35:01.112847+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	0	0
2025-12-03 22:36:01.124272+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	609	7	19788	19788	7	0	0
2025-12-03 22:37:01.12133+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 22:37:01.12142+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	540	6	19788	19788	6	0	0
2025-12-03 22:38:01.122647+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 22:39:01.144994+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 22:39:01.145043+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 22:40:01.159891+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	533	6	19788	19788	6	0	0
2025-12-03 22:41:01.152336+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 22:42:01.13164+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 22:42:01.131723+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 22:43:01.121269+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 22:44:01.144025+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 22:44:01.144165+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	0	0
2025-12-03 22:45:01.134146+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 22:46:01.142572+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	533	6	19788	19788	6	0	0
2025-12-03 22:47:01.13546+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 22:47:01.135653+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 22:48:01.128704+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 22:49:01.134643+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 22:49:01.134679+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 22:50:01.129918+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 22:51:01.124936+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	0	0
2025-12-03 22:52:01.121222+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 22:52:01.121258+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 22:53:01.113075+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 22:54:01.130655+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 22:54:01.130691+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	0	0
2025-12-03 22:55:01.120893+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 22:56:01.112318+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	609	7	19788	19788	7	0	0
2025-12-03 22:57:01.122831+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 22:57:01.122897+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	540	6	19788	19788	6	0	0
2025-12-03 22:58:01.123688+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 22:59:01.113312+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 22:59:01.113351+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 23:00:01.125299+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	360	4	19788	19788	4	0	0
2025-12-03 23:01:01.126564+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	540	6	19788	19788	6	0	0
2025-12-03 23:02:01.135438+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 23:02:01.135518+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 23:03:01.127111+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	0	0
2025-12-03 23:04:01.136498+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 23:04:01.136533+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 23:05:01.124986+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	0	0
2025-12-03 23:06:01.118093+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 23:08:01.12485+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 23:09:01.141531+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 23:09:01.141586+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 23:10:01.140152+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 23:11:01.11978+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	360	4	19788	19788	4	0	0
2025-12-03 23:12:01.146382+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 23:12:01.146844+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	540	6	19788	19788	6	0	0
2025-12-03 23:13:01.139239+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 23:15:01.240558+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::dce7:2b24:b99b:ff9	/var/log/pmacct_otbr.json	0	0	0	0	3	0	72	1	0	0	0	0	136
2025-12-03 23:15:01.24061+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	540	6	19788	19788	6	0	0
2025-12-03 23:16:01.186539+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 23:18:01.184488+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 23:18:01.184545+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 23:20:01.17328+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 23:21:01.186252+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	609	7	19788	19788	7	0	0
2025-12-03 23:22:01.207578+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 23:22:01.207614+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	706	8	19788	19788	8	0	0
2025-12-03 23:23:01.181786+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	533	6	19788	19788	6	0	0
2025-12-03 23:24:01.192008+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 23:24:01.192117+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 23:25:01.220873+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 23:26:01.213846+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 23:27:01.207252+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 23:27:01.207783+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 23:28:01.221304+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	360	4	19788	19788	4	0	0
2025-12-03 23:30:01.206381+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	540	6	19788	19788	6	0	0
2025-12-03 23:31:01.187241+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 23:32:01.200357+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 23:32:01.200628+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	533	6	19788	19788	6	0	0
2025-12-03 23:33:01.213279+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 23:34:01.206879+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 23:34:01.20692+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 23:35:01.177057+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 23:36:01.181321+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	0	0
2025-12-03 23:37:01.271147+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 23:37:01.27129+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-03 23:38:01.196403+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	533	6	19788	19788	6	0	0
2025-12-03 23:39:01.180757+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 23:39:01.18085+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	360	4	19788	19788	4	0	0
2025-12-03 23:40:01.22874+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	540	6	19788	19788	6	0	0
2025-12-03 23:41:01.227372+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 23:42:01.210842+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 23:42:01.210978+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 23:43:01.231708+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-03 23:44:01.21853+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-03 23:44:01.218633+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	533	6	19788	19788	6	0	0
2025-12-03 23:45:01.206718+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	609	7	19788	19788	7	0	0
2025-12-03 23:46:01.185211+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	706	8	19788	19788	8	0	0
\.


--
-- Data for Name: _hyper_1_2_chunk; Type: TABLE DATA; Schema: _timescaledb_internal; Owner: ipfixuser
--

COPY _timescaledb_internal._hyper_1_2_chunk ("time", event_type, host, ip_dst, ip_proto, ip_src, path, thread_dst_mac, thread_dst_net_id, thread_dst_rloc, thread_src_mac, thread_src_net_id, thread_src_rloc, bytes, packets, port_dst, port_src, thread_frame_count, icmpv6_code, icmpv6_type) FROM stdin;
2025-12-04 10:54:54.53634+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-04 10:54:54.536449+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	609	7	19788	19788	7	0	0
2025-12-04 10:56:01.559808+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-04 10:57:01.5352+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-04 10:57:01.535299+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	789	9	19788	19788	9	0	0
2025-12-04 10:58:01.562793+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	533	6	19788	19788	6	0	0
2025-12-04 10:59:01.575416+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-04 11:00:01.551837+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-04 11:00:01.551871+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-04 11:01:01.512907+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-04 11:02:01.572346+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-04 11:02:01.5724+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-04 11:03:01.509206+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-04 11:04:01.560105+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-04 11:05:01.519125+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-04 11:05:01.5192+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	0	0
2025-12-04 11:06:01.564428+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	0	0
2025-12-04 11:07:01.567977+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-04 11:07:01.568031+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-04 11:08:01.521212+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-04 11:09:01.545582+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-04 11:10:01.561983+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-04 11:10:01.562023+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-04 11:11:01.569016+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	360	4	19788	19788	4	0	0
2025-12-04 11:12:01.574216+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-04 11:12:01.574782+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	540	6	19788	19788	6	0	0
2025-12-04 11:13:01.574047+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	0	0
2025-12-04 11:14:01.57974+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-04 11:15:01.569996+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-04 11:15:01.570071+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	0	0
2025-12-04 11:16:01.571947+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	609	7	19788	19788	7	0	0
2025-12-04 11:17:01.568911+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-04 11:17:01.568992+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	789	9	19788	19788	9	0	0
2025-12-04 11:18:01.583642+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-04 11:19:01.575614+01	purge	myubu1	fe80::3954:ec31:2fb:157d	ipv6-icmp	fe80::7e4d:8fff:fefd:9957	/var/log/pmacct_otbr.json	0	0	0	0	3	0	64	1	0	0	0	0	136
2025-12-04 11:19:01.57565+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	312	3	0	0	0	0	134
2025-12-04 11:19:01.575681+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-04 11:19:01.5757+01	purge	myubu1	ff02::2	ipv6-icmp	fe80::7e4d:8fff:fefd:9957	/var/log/pmacct_otbr.json	0	0	0	0	3	0	224	4	0	0	0	0	133
2025-12-04 11:20:01.559951+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-04 11:22:01.594836+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	208	2	0	0	0	0	134
2025-12-04 11:22:01.594958+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	540	6	19788	19788	6	0	0
2025-12-04 11:22:01.595042+01	purge	myubu1	ff02::2	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	48	1	0	0	0	0	133
2025-12-04 11:23:01.605837+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-04 11:24:01.591901+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	533	6	19788	19788	6	0	0
2025-12-04 11:25:01.59505+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-04 11:25:01.595109+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-04 11:26:01.581102+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-04 11:27:01.582639+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-04 11:27:01.582749+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-04 11:28:01.59409+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	0	0
2025-12-04 11:29:01.592345+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	609	7	19788	19788	7	0	0
2025-12-04 11:30:01.635171+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-04 11:30:01.635368+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	623	7	19788	19788	7	0	0
2025-12-04 11:31:01.581369+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	360	4	19788	19788	4	0	0
2025-12-04 11:32:01.607037+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-04 11:32:01.607147+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	540	6	19788	19788	6	0	0
2025-12-04 11:33:01.594873+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-04 11:34:01.614032+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-04 11:35:01.599882+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-04 11:35:01.599932+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	533	6	19788	19788	6	0	0
2025-12-04 11:36:01.622805+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	609	7	19788	19788	7	0	0
2025-12-04 11:37:01.60854+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-04 11:37:01.608601+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	0	0
2025-12-04 11:38:01.614981+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	789	9	19788	19788	9	0	0
2025-12-04 11:39:01.596441+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	609	7	19788	19788	7	0	0
2025-12-04 11:40:01.618043+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-04 11:40:01.618125+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-04 11:41:01.743222+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	623	7	19788	19788	7	0	0
2025-12-04 11:42:01.622144+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-04 11:42:01.622184+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-04 11:43:01.58295+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-04 11:44:01.631715+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	360	4	19788	19788	4	0	0
2025-12-04 11:46:01.615493+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	540	6	19788	19788	6	0	0
2025-12-04 11:47:01.64911+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-04 11:47:01.649149+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-04 11:48:01.622197+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-04 11:49:01.742697+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	0	0
2025-12-04 11:57:01.317289+01	purge	myubu1	ff02::2	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	996	12	19788	19788	12	0	0
2025-12-04 11:57:01.317362+01	purge	myubu1	ff02::16	0	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	0	0	0	0	1880	10	0	0	0	0	0
2025-12-04 11:57:01.317418+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	208	2	0	0	0	0	134
2025-12-04 11:57:01.317462+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	1304	11	19788	19788	14	0	0
2025-12-04 11:57:01.31751+01	purge	myubu1	ff02::2	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	144	3	0	0	0	0	133
2025-12-04 11:57:01.31755+01	purge	myubu1	fe80::3954:ec31:2fb:157d	ipv6-icmp	fe80::3f8f:389e:420e:4c2	/var/log/pmacct_otbr.json	0	0	0	0	3	0	72	1	0	0	0	0	136
2025-12-04 11:58:01.325709+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	208	2	0	0	0	0	134
2025-12-04 11:58:01.325756+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-04 11:59:01.327045+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	360	4	19788	19788	4	0	0
2025-12-04 12:00:01.371003+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	540	6	19788	19788	6	0	0
2025-12-04 12:01:01.320598+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-04 12:01:01.320637+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	360	4	19788	19788	4	0	0
2025-12-04 12:02:01.388585+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-04 12:02:01.388652+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	540	6	19788	19788	6	0	0
2025-12-04 12:03:01.364748+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	360	4	19788	19788	4	0	0
2025-12-04 12:04:01.345269+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	789	9	19788	19788	9	0	0
2025-12-04 12:05:01.344082+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-04 12:05:01.344256+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-04 12:06:01.366449+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	0	0
2025-12-04 12:07:01.324971+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-04 12:07:01.325012+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-04 12:08:01.399712+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-04 12:09:01.35792+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	526	6	19788	19788	6	0	0
2025-12-04 12:10:01.340635+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-04 12:10:01.340722+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-04 12:11:01.386714+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	540	6	19788	19788	6	0	0
2025-12-04 12:12:01.363592+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-04 12:12:01.363628+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-04 12:13:01.395336+01	purge	myubu1	ff02::2	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	828	10	19788	19788	10	0	0
2025-12-04 12:13:01.39543+01	purge	myubu1	ff02::16	0	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	0	0	0	0	624	4	0	0	0	0	0
2025-12-04 12:13:01.395502+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-04 12:13:01.395562+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	564	4	19788	19788	6	0	0
2025-12-04 12:14:01.3635+01	purge	myubu1	ff02::2	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	168	2	19788	19788	2	0	0
2025-12-04 12:14:01.363567+01	purge	myubu1	ff02::2	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	330	4	19788	19788	4	0	0
2025-12-04 12:14:01.363618+01	purge	myubu1	ff02::16	0	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	0	0	0	0	1568	8	0	0	0	0	0
2025-12-04 12:14:01.363658+01	purge	myubu1	fe80::3954:ec31:2fb:157d	ipv6-icmp	fe80::7e4d:8fff:fefd:9957	/var/log/pmacct_otbr.json	0	0	0	0	3	0	64	1	0	0	0	0	136
2025-12-04 12:14:01.363711+01	purge	myubu1	fe80::f0c8:c1c1:39:5010	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	f2c8c1c100395010	1	0	5afc8db1456ee860	0	0	503	4	19788	19788	5	0	0
2025-12-04 12:14:01.36376+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	544	4	0	0	0	0	134
2025-12-04 12:14:01.363838+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	1644	14	19788	19788	17	0	0
2025-12-04 12:14:01.363954+01	purge	myubu1	ff02::2	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	144	3	0	0	0	0	133
2025-12-04 12:14:01.364096+01	purge	myubu1	fe80::58fc:8db1:456e:e860	udp	fe80::f0c8:c1c1:39:5010	/var/log/pmacct_otbr.json	5afc8db1456ee860	0	0	f2c8c1c100395010	1	0	319	3	19788	19788	3	0	0
2025-12-04 12:14:01.364176+01	purge	myubu1	fe80::ec78:f148:c750:ae2d	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	ee78f148c750ae2d	1	0	5afc8db1456ee860	0	0	337	2	19788	19788	3	0	0
2025-12-04 12:14:01.364566+01	purge	myubu1	ff02::2	udp	fe80::f0c8:c1c1:39:5010	/var/log/pmacct_otbr.json	0	0	ffff	f2c8c1c100395010	1	0	84	1	19788	19788	1	0	0
2025-12-04 12:14:01.364637+01	purge	myubu1	fe80::3954:ec31:2fb:157d	ipv6-icmp	fe80::3f8f:389e:420e:4c2	/var/log/pmacct_otbr.json	0	0	0	0	3	0	72	1	0	0	0	0	136
2025-12-04 12:14:01.364717+01	purge	myubu1	fe80::58fc:8db1:456e:e860	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	5afc8db1456ee860	0	0	ee78f148c750ae2d	1	0	114	1	19788	19788	1	0	0
2025-12-04 12:15:01.392795+01	purge	myubu1	fd07:7ed4:1ee9:1:8c67:9c07:dc48:dc00	ipv6-icmp	fd07:7ed4:1ee9:1:f13:19cf:e43b:71a5	/var/log/pmacct_otbr.json	0	1	d802	0	1	d801	56	1	0	0	1	0	129
2025-12-04 12:15:01.392885+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-04 12:15:01.39295+01	purge	myubu1	ff03::2	0	fd52:1d3b:903:57b:0:ff:fe00:d800	/var/log/pmacct_otbr.json	0	1	ffff	0	0	d800	172	2	0	0	2	0	0
2025-12-04 12:15:01.393015+01	purge	myubu1	fd52:1d3b:903:57b:0:ff:fe00:d800	udp	fd52:1d3b:903:57b:0:ff:fe00:d801	/var/log/pmacct_otbr.json	0	0	d800	0	1	d801	92	1	61631	61631	1	0	0
2025-12-04 12:15:01.393088+01	purge	myubu1	fd07:7ed4:1ee9:1:f13:19cf:e43b:71a5	ipv6-icmp	fd07:7ed4:1ee9:1:8c67:9c07:dc48:dc00	/var/log/pmacct_otbr.json	0	1	d801	0	1	d802	56	1	0	0	1	0	128
2025-12-04 12:15:01.393146+01	purge	myubu1	fd52:1d3b:903:57b:0:ff:fe00:d801	udp	fd52:1d3b:903:57b:0:ff:fe00:d800	/var/log/pmacct_otbr.json	0	1	d801	0	0	d800	54	1	61631	61631	1	0	0
2025-12-04 12:16:01.38744+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	637	7	19788	19788	7	0	0
2025-12-04 12:16:01.38752+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	727	8	19788	19788	8	0	0
2025-12-04 12:16:01.387574+01	purge	myubu1	fd52:1d3b:903:57b:0:ff:fe00:d800	udp	fd52:1d3b:903:57b:0:ff:fe00:d801	/var/log/pmacct_otbr.json	0	0	d800	0	1	d801	77	1	61631	61631	1	0	0
2025-12-04 12:16:01.387873+01	purge	myubu1	fd52:1d3b:903:57b:0:ff:fe00:d801	udp	fd52:1d3b:903:57b:0:ff:fe00:d800	/var/log/pmacct_otbr.json	0	1	d801	0	0	d800	73	1	61631	61631	1	0	0
2025-12-04 12:17:01.343893+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 12:17:01.343992+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	364	4	19788	19788	4	0	0
2025-12-04 12:18:01.329607+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 12:18:01.329641+01	purge	myubu1	fe80::f0c8:c1c1:39:5010	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	f2c8c1c100395010	1	0	5afc8db1456ee860	0	0	101	1	19788	19788	1	0	0
2025-12-04 12:18:01.329667+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	136	1	0	0	0	0	134
2025-12-04 12:18:01.329685+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	546	6	19788	19788	6	0	0
2025-12-04 12:18:01.329713+01	purge	myubu1	fe80::58fc:8db1:456e:e860	udp	fe80::f0c8:c1c1:39:5010	/var/log/pmacct_otbr.json	5afc8db1456ee860	0	0	f2c8c1c100395010	1	0	107	1	19788	19788	1	0	0
2025-12-04 12:19:01.381749+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 12:19:01.381804+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	136	1	0	0	0	0	134
2025-12-04 12:19:01.381872+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	364	4	19788	19788	4	0	0
2025-12-04 12:20:01.344976+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 12:20:01.345068+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 12:21:01.365658+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 12:21:01.366339+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	136	1	0	0	0	0	134
2025-12-04 12:21:01.366661+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 12:22:01.366133+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 12:22:01.366283+01	purge	myubu1	fe80::f0c8:c1c1:39:5010	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	f2c8c1c100395010	1	0	5afc8db1456ee860	0	0	101	1	19788	19788	1	0	0
2025-12-04 12:22:01.366426+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	136	1	0	0	0	0	134
2025-12-04 12:22:01.3665+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 12:22:01.366598+01	purge	myubu1	ff02::2	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	48	1	0	0	0	0	133
2025-12-04 12:22:01.366685+01	purge	myubu1	fe80::58fc:8db1:456e:e860	udp	fe80::f0c8:c1c1:39:5010	/var/log/pmacct_otbr.json	5afc8db1456ee860	0	0	f2c8c1c100395010	1	0	107	1	19788	19788	1	0	0
2025-12-04 12:23:01.385377+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	538	6	19788	19788	6	0	0
2025-12-04 12:23:01.385466+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 12:24:01.383943+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 12:24:01.384016+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	136	1	0	0	0	0	134
2025-12-04 12:24:01.384068+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 12:24:01.384102+01	purge	myubu1	fd07:7ed4:1ee9:1:6a45:c279:9f77:d930	ipv6-icmp	fd07:7ed4:1ee9:1:8c67:9c07:dc48:dc00	/var/log/pmacct_otbr.json	0	0	d800	0	1	d802	56	1	0	0	1	0	128
2025-12-04 12:24:01.384241+01	purge	myubu1	fd07:7ed4:1ee9:1:8c67:9c07:dc48:dc00	ipv6-icmp	fd07:7ed4:1ee9:1:6a45:c279:9f77:d930	/var/log/pmacct_otbr.json	0	1	d802	0	0	d800	56	1	0	0	1	0	129
2025-12-04 12:25:01.374307+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 12:25:01.374371+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 12:26:01.378563+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 12:26:01.378703+01	purge	myubu1	fd07:7ed4:1ee9:1:8c67:9c07:dc48:dc00	ipv6-icmp	fd9b:46a2:fe7d:4634:7c61:c6a8:712d:6848	/var/log/pmacct_otbr.json	0	1	d802	0	3	d800	336	3	0	0	3	0	128
2025-12-04 12:26:01.378802+01	purge	myubu1	fe80::f0c8:c1c1:39:5010	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	f2c8c1c100395010	1	0	5afc8db1456ee860	0	0	101	1	19788	19788	1	0	0
2025-12-04 12:26:01.378859+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	795	9	19788	19788	9	0	0
2025-12-04 12:26:01.378921+01	purge	myubu1	fd9b:46a2:fe7d:4634:7c61:c6a8:712d:6848	ipv6-icmp	fd07:7ed4:1ee9:1:8c67:9c07:dc48:dc00	/var/log/pmacct_otbr.json	0	3	d800	0	1	d802	336	3	0	0	3	0	129
2025-12-04 12:26:01.379001+01	purge	myubu1	fe80::58fc:8db1:456e:e860	udp	fe80::f0c8:c1c1:39:5010	/var/log/pmacct_otbr.json	5afc8db1456ee860	0	0	f2c8c1c100395010	1	0	107	1	19788	19788	1	0	0
2025-12-04 12:26:01.379434+01	purge	myubu1	fe80::3954:ec31:2fb:157d	ipv6-icmp	fe80::3f8f:389e:420e:4c2	/var/log/pmacct_otbr.json	0	0	0	0	3	0	72	1	0	0	0	0	136
2025-12-04 12:27:01.317816+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 12:27:01.317897+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	136	1	0	0	0	0	134
2025-12-04 12:27:01.317947+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	613	7	19788	19788	7	0	0
2025-12-04 12:28:01.374199+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 12:28:01.374275+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	621	7	19788	19788	7	0	0
2025-12-04 12:29:01.382502+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 12:29:01.382605+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	136	1	0	0	0	0	134
2025-12-04 12:29:01.382714+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 12:30:01.37596+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 12:30:01.376046+01	purge	myubu1	fe80::f0c8:c1c1:39:5010	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	f2c8c1c100395010	1	0	5afc8db1456ee860	0	0	101	1	19788	19788	1	0	0
2025-12-04 12:30:01.376116+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	621	7	19788	19788	7	0	0
2025-12-04 12:30:01.376153+01	purge	myubu1	fe80::58fc:8db1:456e:e860	udp	fe80::f0c8:c1c1:39:5010	/var/log/pmacct_otbr.json	5afc8db1456ee860	0	0	f2c8c1c100395010	1	0	107	1	19788	19788	1	0	0
2025-12-04 12:31:01.34027+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 12:31:01.340417+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	546	6	19788	19788	6	0	0
2025-12-04 12:32:01.370517+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 12:32:01.3706+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	136	1	0	0	0	0	134
2025-12-04 12:32:01.370698+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	530	6	19788	19788	6	0	0
2025-12-04 12:33:01.326853+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	546	6	19788	19788	6	0	0
2025-12-04 12:33:01.326924+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 12:34:01.319398+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	364	4	19788	19788	4	0	0
2025-12-04 12:34:01.319457+01	purge	myubu1	fe80::f0c8:c1c1:39:5010	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	f2c8c1c100395010	1	0	5afc8db1456ee860	0	0	101	1	19788	19788	1	0	0
2025-12-04 12:34:01.319493+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	136	1	0	0	0	0	134
2025-12-04 12:34:01.319521+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	621	7	19788	19788	7	0	0
2025-12-04 12:34:01.319563+01	purge	myubu1	fe80::58fc:8db1:456e:e860	udp	fe80::f0c8:c1c1:39:5010	/var/log/pmacct_otbr.json	5afc8db1456ee860	0	0	f2c8c1c100395010	1	0	107	1	19788	19788	1	0	0
2025-12-04 12:35:01.341614+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	546	6	19788	19788	6	0	0
2025-12-04 12:35:01.341721+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 12:36:01.325686+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	364	4	19788	19788	4	0	0
2025-12-04 12:36:01.325788+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	136	1	0	0	0	0	134
2025-12-04 12:36:01.325845+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	795	9	19788	19788	9	0	0
2025-12-04 12:37:01.332722+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	538	6	19788	19788	6	0	0
2025-12-04 12:37:01.332773+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	613	7	19788	19788	7	0	0
2025-12-04 12:38:01.365469+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 12:38:01.365599+01	purge	myubu1	fe80::f0c8:c1c1:39:5010	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	f2c8c1c100395010	1	0	5afc8db1456ee860	0	0	101	1	19788	19788	1	0	0
2025-12-04 12:38:01.365707+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 12:38:01.365778+01	purge	myubu1	fe80::58fc:8db1:456e:e860	udp	fe80::f0c8:c1c1:39:5010	/var/log/pmacct_otbr.json	5afc8db1456ee860	0	0	f2c8c1c100395010	1	0	107	1	19788	19788	1	0	0
2025-12-04 12:39:01.372893+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 12:39:01.372973+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	136	1	0	0	0	0	134
2025-12-04 12:39:01.373169+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 12:40:01.369692+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 12:40:01.369781+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	546	6	19788	19788	6	0	0
2025-12-04 12:41:01.331074+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 12:41:01.331137+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	136	1	0	0	0	0	134
2025-12-04 12:41:01.333801+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	364	4	19788	19788	4	0	0
2025-12-04 12:41:01.333923+01	purge	myubu1	ff02::2	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	48	1	0	0	0	0	133
2025-12-04 12:42:01.431214+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 12:42:01.431249+01	purge	myubu1	fe80::f0c8:c1c1:39:5010	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	f2c8c1c100395010	1	0	5afc8db1456ee860	0	0	101	1	19788	19788	1	0	0
2025-12-04 12:42:01.43128+01	purge	myubu1	fe80::3954:ec31:2fb:157d	ipv6-icmp	fe80::7e4d:8fff:fefd:9957	/var/log/pmacct_otbr.json	0	0	0	0	3	0	64	1	0	0	0	0	136
2025-12-04 12:42:01.431301+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 12:42:01.43134+01	purge	myubu1	fe80::58fc:8db1:456e:e860	udp	fe80::f0c8:c1c1:39:5010	/var/log/pmacct_otbr.json	5afc8db1456ee860	0	0	f2c8c1c100395010	1	0	107	1	19788	19788	1	0	0
2025-12-04 12:43:01.383209+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	546	6	19788	19788	6	0	0
2025-12-04 12:43:01.383276+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	546	6	19788	19788	6	0	0
2025-12-04 12:44:01.327973+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	364	4	19788	19788	4	0	0
2025-12-04 12:44:01.328008+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-04 12:44:01.328035+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	364	4	19788	19788	4	0	0
2025-12-04 12:45:01.327576+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	546	6	19788	19788	6	0	0
2025-12-04 12:45:01.327621+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 12:46:01.367971+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	364	4	19788	19788	4	0	0
2025-12-04 12:46:01.368062+01	purge	myubu1	fe80::f0c8:c1c1:39:5010	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	f2c8c1c100395010	1	0	5afc8db1456ee860	0	0	101	1	19788	19788	1	0	0
2025-12-04 12:46:01.368132+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 12:46:01.368184+01	purge	myubu1	fe80::58fc:8db1:456e:e860	udp	fe80::f0c8:c1c1:39:5010	/var/log/pmacct_otbr.json	5afc8db1456ee860	0	0	f2c8c1c100395010	1	0	107	1	19788	19788	1	0	0
2025-12-04 12:47:01.375815+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 12:47:01.376086+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-04 12:47:01.376254+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	538	6	19788	19788	6	0	0
2025-12-04 12:48:01.326732+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	538	6	19788	19788	6	0	0
2025-12-04 12:48:01.326766+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 12:49:01.329204+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	546	6	19788	19788	6	0	0
2025-12-04 12:49:01.32926+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-04 12:49:01.3293+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 12:50:01.490458+01	purge	myubu1	fe80::f0c8:c1c1:39:5010	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	f2c8c1c100395010	1	0	5afc8db1456ee860	0	0	101	1	19788	19788	1	0	0
2025-12-04 12:50:01.490494+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	364	4	19788	19788	4	0	0
2025-12-04 12:50:01.490518+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	712	8	19788	19788	8	0	0
2025-12-04 12:50:01.490534+01	purge	myubu1	fe80::58fc:8db1:456e:e860	udp	fe80::f0c8:c1c1:39:5010	/var/log/pmacct_otbr.json	5afc8db1456ee860	0	0	f2c8c1c100395010	1	0	107	1	19788	19788	1	0	0
2025-12-04 12:51:01.388003+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 12:51:01.38804+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	613	7	19788	19788	7	0	0
2025-12-04 12:52:01.367342+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 12:52:01.367452+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-04 12:52:01.367546+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 12:53:01.39219+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	546	6	19788	19788	6	0	0
2025-12-04 12:53:01.39227+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	538	6	19788	19788	6	0	0
2025-12-04 12:54:01.112623+01	purge	myubu1	ff02::2	ipv6-icmp	fe80::dce7:2b24:b99b:ff9	/var/log/pmacct_otbr.json	0	0	0	0	3	0	160	3	0	0	0	0	133
2025-12-04 12:54:01.112682+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 12:54:01.112735+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	416	4	0	0	0	0	134
2025-12-04 12:54:01.112773+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::dce7:2b24:b99b:ff9	/var/log/pmacct_otbr.json	0	0	0	0	3	0	72	1	0	0	0	0	136
2025-12-04 12:54:01.112831+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 12:55:01.097587+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 12:55:01.097642+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-04 12:55:01.097693+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 12:56:01.107432+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 12:56:01.107551+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 12:57:01.114716+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 12:57:01.114786+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 12:58:01.111852+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 12:58:01.112026+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-04 12:58:01.112151+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	621	7	19788	19788	7	0	0
2025-12-04 12:59:01.099306+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	538	6	19788	19788	6	0	0
2025-12-04 12:59:01.099562+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 13:00:01.093402+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 13:00:01.093445+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-04 13:00:01.09348+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 13:01:01.117591+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 13:01:01.117661+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 13:02:01.140176+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 13:02:01.140294+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	621	7	19788	19788	7	0	0
2025-12-04 13:03:01.168813+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 13:03:01.169025+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-04 13:03:01.169179+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 13:04:01.133025+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 13:04:01.133061+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 13:05:01.160484+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 13:05:01.160616+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-04 13:05:01.161271+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 13:06:01.14672+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 13:06:01.146756+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 13:07:01.142844+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 13:07:01.142882+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 13:08:01.148228+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 13:08:01.148268+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-04 13:08:01.148293+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	621	7	19788	19788	7	0	0
2025-12-04 13:09:01.147766+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 13:09:01.147963+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 13:10:01.137511+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	538	6	19788	19788	6	0	0
2025-12-04 13:10:01.137546+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-04 13:10:01.137572+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 13:52:59.093637+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 13:52:59.093704+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 13:54:01.094779+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 13:54:01.094899+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 13:55:01.09799+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 13:55:01.098023+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-04 13:55:01.09805+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	621	7	19788	19788	7	0	0
2025-12-04 13:56:01.106046+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 13:56:01.106086+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 13:57:01.08638+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 13:57:01.086416+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-04 13:57:01.086443+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 13:58:01.090782+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 13:58:01.090817+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 13:59:01.092961+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 13:59:01.093328+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 14:00:01.081032+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 14:00:01.081067+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-04 14:00:01.081093+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 14:01:01.085852+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 14:01:01.086062+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 14:02:01.069291+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 14:02:01.069325+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-04 14:02:01.069382+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	538	6	19788	19788	6	0	0
2025-12-04 14:03:01.086576+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	538	6	19788	19788	6	0	0
2025-12-04 14:03:01.086637+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 14:04:01.072683+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 14:04:01.07272+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 14:04:01.072745+01	purge	myubu1	fe80::3954:ec31:2fb:157d	ipv6-icmp	fe80::1c33:20ba:e616:b6df	/var/log/pmacct_otbr.json	0	0	0	0	3	0	72	1	0	0	0	0	136
2025-12-04 14:05:01.090259+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 14:05:01.090292+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-04 14:05:01.090318+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 14:06:01.067224+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 14:06:01.067273+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 14:07:01.086684+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 14:07:01.086723+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-04 14:07:01.08675+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	621	7	19788	19788	7	0	0
2025-12-04 14:08:01.094499+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 14:08:01.094533+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	538	6	19788	19788	6	0	0
2025-12-04 14:09:01.076006+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 14:09:01.076041+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 14:10:01.082138+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 14:10:01.082362+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-04 14:10:01.082444+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 14:11:01.08476+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 14:11:01.08502+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 14:12:01.074629+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 14:12:01.074664+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-04 14:12:01.074691+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 14:13:01.094756+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	538	6	19788	19788	6	0	0
2025-12-04 14:13:01.094797+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 14:14:01.098697+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 14:14:01.09873+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 14:15:01.101518+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 14:15:01.101552+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-04 14:15:01.101579+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 14:16:01.100683+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 14:16:01.100718+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	621	7	19788	19788	7	0	0
2025-12-04 14:17:01.10742+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 14:17:01.107457+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-04 14:17:01.107484+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 14:18:01.11548+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 14:18:01.115514+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 14:19:01.128025+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 14:19:01.128063+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 14:20:01.113362+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 14:20:01.11342+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-04 14:20:01.113471+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	621	7	19788	19788	7	0	0
2025-12-04 14:21:01.13196+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 14:21:01.132165+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 14:22:01.123255+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 14:22:01.12329+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-04 14:22:01.123315+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 14:23:01.122664+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 14:23:01.1227+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 14:24:01.136236+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	538	6	19788	19788	6	0	0
2025-12-04 14:24:01.136274+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 14:25:01.139679+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 14:25:01.139714+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-04 14:25:01.139739+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	621	7	19788	19788	7	0	0
2025-12-04 14:26:01.149283+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 14:26:01.149319+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 14:27:01.138122+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 14:27:01.138212+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-04 14:27:01.138264+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 14:28:01.148059+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 14:28:01.148279+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 14:30:01.148056+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 14:30:01.148176+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-04 14:30:01.148968+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 14:31:01.140348+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 14:31:01.140416+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 14:32:01.147236+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 14:32:01.147273+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	208	2	0	0	0	0	134
2025-12-04 14:32:01.147295+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 14:32:01.147311+01	purge	myubu1	ff02::2	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	48	1	0	0	0	0	133
2025-12-04 14:33:01.15705+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 14:33:01.157091+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 14:34:01.162677+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 14:34:01.163154+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 14:35:01.155579+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 14:35:01.155615+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-04 14:35:01.155642+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 14:36:01.1607+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 14:36:01.160735+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 14:37:01.16727+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	538	6	19788	19788	6	0	0
2025-12-04 14:37:01.167306+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-04 14:37:01.16733+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 14:38:01.16545+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 14:38:01.165486+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 14:39:01.184929+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 14:39:01.185002+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 14:40:01.165899+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 14:40:01.165955+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-04 14:40:01.166006+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 14:41:01.15255+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 14:41:01.152602+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	621	7	19788	19788	7	0	0
2025-12-04 14:42:01.501817+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 14:42:01.501877+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-04 14:42:01.501935+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	621	7	19788	19788	7	0	0
2025-12-04 14:43:01.168874+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 14:43:01.168931+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 14:44:01.213449+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 14:44:01.21358+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 14:45:01.168562+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	538	6	19788	19788	6	0	0
2025-12-04 14:45:01.168631+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-04 14:45:01.168713+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 14:46:01.158817+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 14:46:01.158871+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 14:47:01.177307+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 14:47:01.177407+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-04 14:47:01.177509+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 14:48:01.159374+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 14:48:01.159429+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 14:49:01.180529+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 14:49:01.1806+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 14:50:01.159641+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 14:50:01.159702+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-04 14:50:01.159762+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 14:51:01.164006+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 14:51:01.164068+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 14:52:01.154622+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 14:52:01.154658+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-04 14:52:01.154684+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 14:53:01.172805+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 14:53:01.172864+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	621	7	19788	19788	7	0	0
2025-12-04 14:54:01.16388+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 14:54:01.16397+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	621	7	19788	19788	7	0	0
2025-12-04 14:55:01.183118+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 14:55:01.183179+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-04 14:55:01.183231+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 14:56:01.167956+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 14:56:01.168086+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 14:57:01.193617+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 14:57:01.19366+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-04 14:57:01.193717+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 14:58:01.171341+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 14:58:01.171426+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 14:59:01.176815+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	538	6	19788	19788	6	0	0
2025-12-04 14:59:01.176884+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 15:00:01.157583+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 15:00:01.157617+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-04 15:00:01.157643+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 15:01:01.170108+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 15:01:01.170269+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	538	6	19788	19788	6	0	0
2025-12-04 15:02:01.16103+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 15:02:01.1611+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-04 15:02:01.161136+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	621	7	19788	19788	7	0	0
2025-12-04 15:03:01.161111+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 15:03:01.161171+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 15:04:01.17911+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 15:04:01.179308+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 15:05:01.164912+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 15:05:01.164991+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-04 15:05:01.165052+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 15:06:01.164537+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 15:06:01.164587+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	621	7	19788	19788	7	0	0
2025-12-04 15:07:01.195485+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 15:07:01.19555+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-04 15:07:01.195651+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	621	7	19788	19788	7	0	0
2025-12-04 15:08:01.166822+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 15:08:01.166888+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 15:09:01.162516+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 15:09:01.162566+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 15:10:01.164132+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 15:10:01.164223+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-04 15:10:01.164372+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 15:11:01.173538+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 15:11:01.173573+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 15:12:01.175337+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 15:12:01.177333+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-04 15:12:01.1778+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 15:13:01.16316+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	538	6	19788	19788	6	0	0
2025-12-04 15:13:01.16321+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 15:14:01.184438+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 15:14:01.184522+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	538	6	19788	19788	6	0	0
2025-12-04 15:15:01.17358+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 15:15:01.173637+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-04 15:15:01.173733+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 15:16:01.171192+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 15:16:01.171275+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	621	7	19788	19788	7	0	0
2025-12-04 15:17:01.16681+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 15:17:01.166845+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-04 15:17:01.166869+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 15:18:01.168068+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 15:18:01.168129+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 15:19:01.172914+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 15:19:01.17295+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 15:20:01.166572+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 15:20:01.166629+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-04 15:20:01.166681+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	538	6	19788	19788	6	0	0
2025-12-04 15:21:01.166483+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 15:21:01.166534+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 15:22:01.172641+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 15:22:01.172753+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-04 15:22:01.172838+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 15:23:01.185604+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	538	6	19788	19788	6	0	0
2025-12-04 15:23:01.185767+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 15:24:01.16608+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 15:24:01.166166+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 15:25:01.171959+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 15:25:01.172081+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-04 15:25:01.172205+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 15:26:01.163055+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 15:26:01.163103+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	621	7	19788	19788	7	0	0
2025-12-04 15:27:01.163495+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 15:27:01.163528+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-04 15:27:01.163552+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	621	7	19788	19788	7	0	0
2025-12-04 15:28:01.171101+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 15:28:01.171142+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 15:29:01.175213+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 15:29:01.175272+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 15:30:01.157893+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 15:30:01.157954+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-04 15:30:01.158+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 15:31:01.159629+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 15:31:01.159677+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 15:32:01.16429+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 15:32:01.164331+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	208	2	0	0	0	0	134
2025-12-04 15:32:01.164354+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 15:32:01.16437+01	purge	myubu1	ff02::2	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	48	1	0	0	0	0	133
2025-12-04 15:33:01.179151+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 15:33:01.179194+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 15:34:01.164369+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	538	6	19788	19788	6	0	0
2025-12-04 15:34:01.164469+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 15:35:01.162502+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 15:35:01.162536+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-04 15:35:01.16256+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 15:36:01.169709+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 15:36:01.170496+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 15:37:01.172189+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 15:37:01.172224+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-04 15:37:01.172251+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 15:38:01.174727+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 15:38:01.174785+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 15:39:01.16668+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 15:39:01.166789+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 15:40:01.168364+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 15:40:01.16841+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-04 15:40:01.168439+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	621	7	19788	19788	7	0	0
2025-12-04 15:41:01.173289+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 15:41:01.173377+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	621	7	19788	19788	7	0	0
2025-12-04 15:42:01.175772+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 15:42:01.175833+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-04 15:42:01.175868+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 15:43:01.184221+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 15:43:01.184255+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 15:45:01.173755+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 15:45:01.173807+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-04 15:45:01.173852+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 15:46:01.176546+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	538	6	19788	19788	6	0	0
2025-12-04 15:46:01.176824+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 15:47:01.181905+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 15:47:01.182011+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-04 15:47:01.182081+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	621	7	19788	19788	7	0	0
2025-12-04 15:48:01.177599+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 15:48:01.177729+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 15:49:01.18431+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 15:49:01.184378+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 15:50:01.185605+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 15:50:01.185693+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-04 15:50:01.185784+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	621	7	19788	19788	7	0	0
2025-12-04 15:51:01.18023+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 15:51:01.180264+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 15:52:01.181909+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 15:52:01.182005+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-04 15:52:01.182068+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 15:53:01.184137+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 15:53:01.184182+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 15:54:01.187933+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 15:54:01.187973+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 15:55:01.181412+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 15:55:01.181451+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-04 15:55:01.181479+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 15:56:01.223518+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 15:56:01.223575+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 15:57:01.190252+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 15:57:01.190305+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-04 15:57:01.190337+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 15:58:01.193312+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 15:58:01.193372+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 15:59:01.183905+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	538	6	19788	19788	6	0	0
2025-12-04 15:59:01.183981+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 16:00:01.180763+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 16:00:01.180802+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-04 16:00:01.180835+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	621	7	19788	19788	7	0	0
2025-12-04 16:01:01.18451+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 16:01:01.184546+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 16:02:01.178025+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 16:02:01.17806+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-04 16:02:01.178085+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 16:03:01.202911+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 16:03:01.20295+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 16:04:01.181827+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 16:04:01.181882+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	621	7	19788	19788	7	0	0
2025-12-04 16:05:01.196032+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 16:05:01.196122+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-04 16:05:01.196202+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 16:06:01.188092+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 16:06:01.188162+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 16:07:01.186666+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 16:07:01.186726+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-04 16:07:01.186778+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 16:08:01.192814+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 16:08:01.192857+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 16:09:01.187102+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 16:09:01.187137+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 16:10:01.19417+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	538	6	19788	19788	6	0	0
2025-12-04 16:10:01.194249+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	1	0	0	0	0	134
2025-12-04 16:10:01.194297+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	621	7	19788	19788	7	0	0
2025-12-04 16:18:01.286455+01	purge	myubu1	fd52:1d3b:903:57b:0:ff:fe00:d800	udp	fd52:1d3b:903:57b:0:ff:fe00:fc00	/var/log/pmacct_otbr.json	0	0	d800	0	1	2c00	162	3	61631	61631	3	0	0
2025-12-04 16:18:01.286514+01	purge	myubu1	ff02::2	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	330	4	19788	19788	4	0	0
2025-12-04 16:18:01.286543+01	purge	myubu1	fd52:1d3b:903:57b:0:ff:fe00:2c03	udp	fd52:1d3b:903:57b:0:ff:fe00:2c00	/var/log/pmacct_otbr.json	0	0	2c03	0	1	2c00	73	1	61631	61631	1	0	0
2025-12-04 16:18:01.286563+01	purge	myubu1	fd52:1d3b:903:57b:0:ff:fe00:fc00	udp	fd52:1d3b:903:57b:0:ff:fe00:d800	/var/log/pmacct_otbr.json	0	1	2c00	0	0	d800	403	3	61631	61631	4	0	0
2025-12-04 16:18:01.286585+01	purge	myubu1	ff02::16	0	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	0	0	0	0	2292	12	0	0	0	0	0
2025-12-04 16:18:01.286604+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	1062	9	19788	19788	12	0	0
2025-12-04 16:18:01.286624+01	purge	myubu1	fd52:1d3b:903:57b:0:ff:fe00:2c00	udp	fd52:1d3b:903:57b:0:ff:fe00:2c03	/var/log/pmacct_otbr.json	0	1	2c00	0	0	2c03	77	1	61631	61631	1	0	0
2025-12-04 16:18:01.286642+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	832	8	0	0	0	0	134
2025-12-04 16:18:01.286668+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	1154	10	19788	19788	13	0	0
2025-12-04 16:18:01.286686+01	purge	myubu1	ff02::2	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	288	6	0	0	0	0	133
2025-12-04 16:18:01.286709+01	purge	myubu1	fe80::ec78:f148:c750:ae2d	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	ee78f148c750ae2d	1	0	5afc8db1456ee860	0	0	114	1	19788	19788	1	0	0
2025-12-04 16:18:01.286728+01	purge	myubu1	fe80::58fc:8db1:456e:e860	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	5afc8db1456ee860	0	0	ee78f148c750ae2d	1	0	257	2	19788	19788	2	0	0
2025-12-04 16:18:01.286752+01	purge	myubu1	fe80::3954:ec31:2fb:157d	ipv6-icmp	fe80::3f8f:389e:420e:4c2	/var/log/pmacct_otbr.json	0	0	0	0	3	0	72	1	0	0	0	0	136
2025-12-04 16:19:01.276012+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	364	4	19788	19788	4	0	0
2025-12-04 16:19:01.276206+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 16:20:01.263135+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 16:20:01.263172+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 16:21:01.296301+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	538	6	19788	19788	6	0	0
2025-12-04 16:21:01.296334+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 16:22:01.266606+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 16:22:01.266658+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-04 16:22:01.2667+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 16:23:01.265277+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 16:23:01.26531+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-04 16:23:01.265336+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 16:24:01.27022+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	364	4	19788	19788	4	0	0
2025-12-04 16:24:01.270272+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	364	4	19788	19788	4	0	0
2025-12-04 16:25:01.67613+01	purge	myubu1	fd52:1d3b:903:57b:0:ff:fe00:d800	udp	fd52:1d3b:903:57b:0:ff:fe00:fc00	/var/log/pmacct_otbr.json	0	0	d800	0	1	2c00	270	5	61631	61631	5	0	0
2025-12-04 16:25:01.676166+01	purge	myubu1	ff02::2	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	82	1	19788	19788	1	0	0
2025-12-04 16:25:01.676188+01	purge	myubu1	fd52:1d3b:903:57b:0:ff:fe00:fc00	udp	fd52:1d3b:903:57b:0:ff:fe00:d800	/var/log/pmacct_otbr.json	0	1	2c00	0	0	d800	572	5	61631	61631	6	0	0
2025-12-04 16:25:01.676205+01	purge	myubu1	ff02::16	0	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	0	0	0	0	2292	12	0	0	0	0	0
2025-12-04 16:25:01.676226+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	1229	10	19788	19788	13	0	0
2025-12-04 16:25:01.676242+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	832	8	0	0	0	0	134
2025-12-04 16:25:01.676261+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	1149	10	19788	19788	13	0	0
2025-12-04 16:25:01.676278+01	purge	myubu1	ff02::2	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	288	6	0	0	0	0	133
2025-12-04 16:25:01.676302+01	purge	myubu1	fe80::ec78:f148:c750:ae2d	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	ee78f148c750ae2d	1	0	5afc8db1456ee860	0	0	77	1	19788	19788	1	0	0
2025-12-04 16:25:01.676319+01	purge	myubu1	fe80::58fc:8db1:456e:e860	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	5afc8db1456ee860	0	0	ee78f148c750ae2d	1	0	316	2	19788	19788	3	0	0
2025-12-04 16:25:01.67634+01	purge	myubu1	fe80::3954:ec31:2fb:157d	ipv6-icmp	fe80::3f8f:389e:420e:4c2	/var/log/pmacct_otbr.json	0	0	0	0	3	0	72	1	0	0	0	0	136
2025-12-04 16:26:01.678557+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 16:26:01.678605+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 16:27:01.684102+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 16:27:01.684221+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 16:28:01.684909+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	538	6	19788	19788	6	0	0
2025-12-04 16:28:01.68496+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-04 16:28:01.684991+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 16:29:01.686784+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 16:29:01.686862+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 16:30:01.675211+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 16:30:01.675245+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-04 16:30:01.67527+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	546	6	19788	19788	6	0	0
2025-12-04 16:31:01.676335+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 16:31:01.676386+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 16:32:01.673773+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 16:32:01.673827+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-04 16:32:01.673865+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	364	4	19788	19788	4	0	0
2025-12-04 16:32:01.673892+01	purge	myubu1	ff02::2	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	48	1	0	0	0	0	133
2025-12-04 16:33:01.672709+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 16:33:01.67277+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	795	9	19788	19788	9	0	0
2025-12-04 16:34:01.679018+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 16:34:01.679053+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	613	7	19788	19788	7	0	0
2025-12-04 16:35:01.672152+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 16:35:01.672185+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-04 16:35:01.672215+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	795	9	19788	19788	9	0	0
2025-12-04 16:36:01.670141+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 16:36:01.67019+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	621	7	19788	19788	7	0	0
2025-12-04 16:37:01.668407+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 16:37:01.668441+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 16:38:01.673597+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 16:38:01.673649+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-04 16:38:01.673691+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	621	7	19788	19788	7	0	0
2025-12-04 16:39:01.669599+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 16:39:01.669752+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	364	4	19788	19788	4	0	0
2025-12-04 16:40:01.660335+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 16:40:01.660371+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-04 16:40:01.660395+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	546	6	19788	19788	6	0	0
2025-12-04 16:41:01.666056+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 16:41:01.66612+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	364	4	19788	19788	4	0	0
2025-12-04 16:42:01.661686+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 16:42:01.661731+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	629	7	19788	19788	7	0	0
2025-12-04 16:43:01.666926+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 16:43:01.666959+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-04 16:43:01.666985+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	621	7	19788	19788	7	0	0
2025-12-04 16:44:01.679771+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 16:44:01.679823+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 16:45:01.671053+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	538	6	19788	19788	6	0	0
2025-12-04 16:45:01.671091+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-04 16:45:01.671116+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	613	7	19788	19788	7	0	0
2025-12-04 16:46:01.671711+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 16:46:01.671875+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	795	9	19788	19788	9	0	0
2025-12-04 16:47:01.666292+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 16:47:01.666338+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	530	6	19788	19788	6	0	0
2025-12-04 16:48:01.658491+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 16:48:01.658525+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-04 16:48:01.658552+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	621	7	19788	19788	7	0	0
2025-12-04 16:49:01.658625+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 16:49:01.658659+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	546	6	19788	19788	6	0	0
2025-12-04 16:50:01.669047+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 16:50:01.669082+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-04 16:50:01.669107+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 16:51:01.658389+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	538	6	19788	19788	6	0	0
2025-12-04 16:51:01.658441+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	364	4	19788	19788	4	0	0
2025-12-04 16:52:01.659437+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 16:52:01.659472+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-04 16:52:01.659499+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 16:53:01.668642+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 16:53:01.668678+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 16:54:01.665949+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 16:54:01.665987+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 16:55:01.66487+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 16:55:01.664922+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-04 16:55:01.664966+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	629	7	19788	19788	7	0	0
2025-12-04 16:56:01.671664+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 16:56:01.671698+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	613	7	19788	19788	7	0	0
2025-12-04 16:58:01.668011+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 16:58:01.668046+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 16:59:01.667977+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 16:59:01.668209+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	621	7	19788	19788	7	0	0
2025-12-04 17:00:01.672258+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 17:00:01.672342+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-04 17:00:01.672408+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	795	9	19788	19788	9	0	0
2025-12-04 17:01:01.673317+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 17:01:01.673357+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	538	6	19788	19788	6	0	0
2025-12-04 17:02:01.660237+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 17:02:01.660273+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 17:03:01.672894+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 17:03:01.672958+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-04 17:03:01.673012+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 17:04:01.666543+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	538	6	19788	19788	6	0	0
2025-12-04 17:04:01.666597+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 17:05:01.674632+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 17:05:01.674726+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-04 17:05:01.67477+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 17:06:01.67114+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 17:06:01.6712+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	364	4	19788	19788	4	0	0
2025-12-04 17:07:01.677751+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 17:07:01.677803+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-04 17:07:01.677871+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	546	6	19788	19788	6	0	0
2025-12-04 17:08:01.68429+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	364	4	19788	19788	4	0	0
2025-12-04 17:08:01.68435+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 17:10:01.681908+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 17:10:01.681942+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-04 17:10:01.681967+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	613	7	19788	19788	7	0	0
2025-12-04 17:11:01.683905+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 17:11:01.683978+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	712	8	19788	19788	8	0	0
2025-12-04 17:12:01.796623+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 17:12:01.796743+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 17:13:01.685759+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 17:13:01.685797+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-04 17:13:01.685824+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	613	7	19788	19788	7	0	0
2025-12-04 17:14:01.697949+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 17:14:01.69808+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	712	8	19788	19788	8	0	0
2025-12-04 17:15:01.689871+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 17:15:01.689908+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-04 17:15:01.689934+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 17:16:01.684887+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 17:16:01.684923+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	364	4	19788	19788	4	0	0
2025-12-04 17:17:01.689708+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 17:17:01.689743+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	546	6	19788	19788	6	0	0
2025-12-04 17:18:01.699079+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 17:18:01.699115+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-04 17:18:01.69914+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 17:19:01.692759+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	538	6	19788	19788	6	0	0
2025-12-04 17:19:01.692796+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	364	4	19788	19788	4	0	0
2025-12-04 17:20:01.697857+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 17:20:01.698106+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-04 17:20:01.698224+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	546	6	19788	19788	6	0	0
2025-12-04 17:21:01.697409+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 17:21:01.697443+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	447	5	19788	19788	5	0	0
2025-12-04 17:29:01.116593+01	purge	myubu1	ff02::2	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	330	4	19788	19788	4	0	0
2025-12-04 17:29:01.116629+01	purge	myubu1	fd52:1d3b:903:57b:0:ff:fe00:2c04	udp	fd52:1d3b:903:57b:0:ff:fe00:fc00	/var/log/pmacct_otbr.json	0	0	2c04	0	1	2c00	216	4	61631	61631	4	0	0
2025-12-04 17:29:01.116651+01	purge	myubu1	ff02::16	0	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	0	0	0	0	1704	9	0	0	0	0	0
2025-12-04 17:29:01.116668+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	1021	9	19788	19788	11	0	0
2025-12-04 17:29:01.116688+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	832	8	0	0	0	0	134
2025-12-04 17:29:01.116703+01	purge	myubu1	ff02::2	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	288	6	0	0	0	0	133
2025-12-04 17:29:01.116727+01	purge	myubu1	fd52:1d3b:903:57b:0:ff:fe00:fc00	udp	fd52:1d3b:903:57b:0:ff:fe00:2c04	/var/log/pmacct_otbr.json	0	1	2c00	0	0	2c04	419	4	61631	61631	4	0	0
2025-12-04 17:29:01.116743+01	purge	myubu1	fe80::ec78:f148:c750:ae2d	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	ee78f148c750ae2d	1	0	5afc8db1456ee860	0	0	114	1	19788	19788	1	0	0
2025-12-04 17:29:01.116771+01	purge	myubu1	fe80::58fc:8db1:456e:e860	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	5afc8db1456ee860	0	0	ee78f148c750ae2d	1	0	257	2	19788	19788	2	0	0
2025-12-04 17:30:01.090786+01	purge	myubu1	fd52:1d3b:903:57b:0:ff:fe00:d800	udp	fd52:1d3b:903:57b:0:ff:fe00:fc00	/var/log/pmacct_otbr.json	0	0	d800	0	1	2c00	108	2	61631	61631	2	0	0
2025-12-04 17:30:01.090908+01	purge	myubu1	fd52:1d3b:903:57b:0:ff:fe00:fc00	udp	fd52:1d3b:903:57b:0:ff:fe00:d800	/var/log/pmacct_otbr.json	0	1	2c00	0	0	d800	296	2	61631	61631	4	0	0
2025-12-04 17:30:01.091012+01	purge	myubu1	ff02::16	0	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	0	0	0	0	1372	7	0	0	0	0	0
2025-12-04 17:30:01.091087+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	1115	10	19788	19788	12	0	0
2025-12-04 17:30:01.091171+01	purge	myubu1	fd52:1d3b:903:57b:0:ff:fe00:2c04	udp	fd52:1d3b:903:57b:0:ff:fe00:2c00	/var/log/pmacct_otbr.json	0	0	2c04	0	1	2c00	73	1	61631	61631	1	0	0
2025-12-04 17:30:01.091354+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-04 17:30:01.091467+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	1005	9	19788	19788	11	0	0
2025-12-04 17:30:01.091538+01	purge	myubu1	fd52:1d3b:903:57b:0:ff:fe00:2c00	udp	fd52:1d3b:903:57b:0:ff:fe00:2c04	/var/log/pmacct_otbr.json	0	1	2c00	0	0	2c04	77	1	61631	61631	1	0	0
2025-12-04 17:31:01.10537+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 17:31:01.105457+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 17:32:01.113256+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	546	6	19788	19788	6	0	0
2025-12-04 17:32:01.113345+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 17:33:01.116912+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 17:33:01.116948+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-04 17:33:01.116969+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 17:33:01.116986+01	purge	myubu1	ff02::2	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	48	1	0	0	0	0	133
2025-12-04 17:34:01.117326+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	364	4	19788	19788	4	0	0
2025-12-04 17:34:01.117452+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-04 17:34:01.117557+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 17:35:01.110754+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 17:35:01.110854+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 17:36:01.112696+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	546	6	19788	19788	6	0	0
2025-12-04 17:36:01.112731+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	538	6	19788	19788	6	0	0
2025-12-04 17:37:01.121368+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 17:37:01.121404+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-04 17:37:01.12143+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	613	7	19788	19788	7	0	0
2025-12-04 17:38:01.09591+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 17:38:01.095943+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	795	9	19788	19788	9	0	0
2025-12-04 17:39:01.117961+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 17:39:01.117995+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-04 17:39:01.118019+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 17:40:01.11664+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 17:40:01.116885+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 17:41:01.114782+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 17:41:01.114817+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	621	7	19788	19788	7	0	0
2025-12-04 17:42:01.130317+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 17:42:01.130417+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-04 17:42:01.130521+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	538	6	19788	19788	6	0	0
2025-12-04 17:43:01.110242+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	538	6	19788	19788	6	0	0
2025-12-04 17:43:01.110279+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 17:44:01.085248+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 17:44:01.085337+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-04 17:44:01.085413+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 17:45:01.09492+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 17:45:01.095018+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 17:47:01.103588+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 17:47:01.103697+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-04 17:47:01.103796+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 17:48:01.130645+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	364	4	19788	19788	4	0	0
2025-12-04 17:48:01.130702+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 17:49:01.107876+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	546	6	19788	19788	6	0	0
2025-12-04 17:49:01.107915+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-04 17:49:01.107944+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 17:50:01.127883+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	364	4	19788	19788	4	0	0
2025-12-04 17:50:01.127919+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 17:51:01.133128+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 17:51:01.133162+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	364	4	19788	19788	4	0	0
2025-12-04 17:52:01.103638+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	546	6	19788	19788	6	0	0
2025-12-04 17:52:01.103699+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-04 17:52:01.103738+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	629	7	19788	19788	7	0	0
2025-12-04 17:53:01.116042+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	538	6	19788	19788	6	0	0
2025-12-04 17:53:01.116126+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 17:54:01.110323+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	364	4	19788	19788	4	0	0
2025-12-04 17:54:01.110358+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-04 17:54:01.110382+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	530	6	19788	19788	6	0	0
2025-12-04 17:55:01.128664+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	546	6	19788	19788	6	0	0
2025-12-04 17:55:01.128754+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	795	9	19788	19788	9	0	0
2025-12-04 17:56:01.132172+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 17:56:01.132217+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 17:57:01.110699+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 17:57:01.11075+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-04 17:57:01.110796+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 17:58:01.10759+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 17:58:01.107651+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	538	6	19788	19788	6	0	0
2025-12-04 17:59:01.138807+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	364	4	19788	19788	4	0	0
2025-12-04 17:59:01.138848+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-04 17:59:01.138878+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 18:00:01.104578+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	546	6	19788	19788	6	0	0
2025-12-04 18:00:01.104637+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	364	4	19788	19788	4	0	0
2025-12-04 18:01:01.102763+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 18:01:01.102797+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	546	6	19788	19788	6	0	0
2025-12-04 18:02:01.185981+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	538	6	19788	19788	6	0	0
2025-12-04 18:02:01.186028+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-04 18:02:01.186053+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 18:03:01.102463+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 18:03:01.102567+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 18:04:01.122308+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 18:04:01.122373+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-04 18:04:01.122428+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	613	7	19788	19788	7	0	0
2025-12-04 18:05:01.115931+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 18:05:01.116041+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	795	9	19788	19788	9	0	0
2025-12-04 18:06:01.114583+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 18:06:01.114679+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 18:07:01.118421+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	364	4	19788	19788	4	0	0
2025-12-04 18:07:01.118459+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-04 18:07:01.118488+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 18:08:01.123978+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	546	6	19788	19788	6	0	0
2025-12-04 18:08:01.124015+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	621	7	19788	19788	7	0	0
2025-12-04 18:09:01.152547+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 18:09:01.152755+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-04 18:09:01.152962+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	621	7	19788	19788	7	0	0
2025-12-04 18:10:01.146637+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	364	4	19788	19788	4	0	0
2025-12-04 18:10:01.146705+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 18:11:01.145301+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	546	6	19788	19788	6	0	0
2025-12-04 18:11:01.145352+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 18:12:01.11442+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 18:12:01.114453+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-04 18:12:01.114477+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 18:13:01.144844+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 18:13:01.144878+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	613	7	19788	19788	7	0	0
2025-12-04 18:14:01.122221+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	538	6	19788	19788	6	0	0
2025-12-04 18:14:01.122257+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-04 18:14:01.122281+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	712	8	19788	19788	8	0	0
2025-12-04 18:15:01.145199+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	364	4	19788	19788	4	0	0
2025-12-04 18:15:01.145234+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 18:17:01.116494+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 18:17:01.116529+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-04 18:17:01.116554+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 18:18:01.155294+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 18:18:01.155425+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 18:19:01.158856+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 18:19:01.1589+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-04 18:19:01.158936+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 18:20:01.168504+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 18:20:01.168539+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 18:21:01.257156+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 18:21:01.257212+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 18:23:01.135409+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	546	6	19788	19788	6	0	0
2025-12-04 18:23:01.135443+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	538	6	19788	19788	6	0	0
2025-12-04 18:24:01.17769+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 18:24:01.177923+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-04 18:24:01.178043+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	621	7	19788	19788	7	0	0
2025-12-04 18:25:01.170339+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	538	6	19788	19788	6	0	0
2025-12-04 18:25:01.170378+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	613	7	19788	19788	7	0	0
2025-12-04 18:26:01.136897+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 18:26:01.136988+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	795	9	19788	19788	9	0	0
2025-12-04 18:27:01.168593+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 18:27:01.168634+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-04 18:27:01.16866+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 18:28:01.177605+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 18:28:01.177639+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 18:29:01.142055+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	364	4	19788	19788	4	0	0
2025-12-04 18:29:01.142088+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-04 18:29:01.142137+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	538	6	19788	19788	6	0	0
2025-12-04 18:30:01.168308+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	546	6	19788	19788	6	0	0
2025-12-04 18:30:01.168346+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	364	4	19788	19788	4	0	0
2025-12-04 18:31:01.135011+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 18:31:01.13513+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	546	6	19788	19788	6	0	0
2025-12-04 18:32:01.168337+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	364	4	19788	19788	4	0	0
2025-12-04 18:32:01.168402+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-04 18:32:01.168433+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	364	4	19788	19788	4	0	0
2025-12-04 18:33:01.182904+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 18:33:01.182939+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-04 18:33:01.182963+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	546	6	19788	19788	6	0	0
2025-12-04 18:33:01.182981+01	purge	myubu1	ff02::2	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	48	1	0	0	0	0	133
2025-12-04 18:34:01.167991+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	546	6	19788	19788	6	0	0
2025-12-04 18:34:01.168026+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-04 18:34:01.168055+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 18:35:01.167914+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 18:35:01.167955+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 18:36:01.171265+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 18:36:01.171298+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 18:37:01.146461+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 18:37:01.146598+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-04 18:37:01.147223+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	530	6	19788	19788	6	0	0
2025-12-04 18:38:01.167411+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	538	6	19788	19788	6	0	0
2025-12-04 18:38:01.167673+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	795	9	19788	19788	9	0	0
2025-12-04 18:39:01.145255+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 18:39:01.145299+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-04 18:39:01.145333+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 18:40:01.1675+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 18:40:01.167543+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	621	7	19788	19788	7	0	0
2025-12-04 18:41:01.162523+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 18:41:01.162567+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 18:42:01.165957+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	364	4	19788	19788	4	0	0
2025-12-04 18:42:01.166034+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-04 18:42:01.166098+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 18:49:01.23421+01	purge	myubu1	ff02::2	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	330	4	19788	19788	4	0	0
2025-12-04 18:49:01.23433+01	purge	myubu1	ff02::16	0	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	0	0	0	0	1760	10	0	0	0	0	0
2025-12-04 18:49:01.234428+01	purge	myubu1	fd52:1d3b:903:57b:0:ff:fe00:2c05	udp	fd52:1d3b:903:57b:0:ff:fe00:fc00	/var/log/pmacct_otbr.json	0	0	2c05	0	1	2c00	216	4	61631	61631	4	0	0
2025-12-04 18:49:01.2345+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	931	8	19788	19788	10	0	0
2025-12-04 18:49:01.234581+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	624	6	0	0	0	0	134
2025-12-04 18:49:01.234652+01	purge	myubu1	ff02::2	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	288	6	0	0	0	0	133
2025-12-04 18:49:01.234952+01	purge	myubu1	fe80::ec78:f148:c750:ae2d	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	ee78f148c750ae2d	1	0	5afc8db1456ee860	0	0	114	1	19788	19788	1	0	0
2025-12-04 18:49:01.235037+01	purge	myubu1	fd52:1d3b:903:57b:0:ff:fe00:fc00	udp	fd52:1d3b:903:57b:0:ff:fe00:2c05	/var/log/pmacct_otbr.json	0	1	2c00	0	0	2c05	419	4	61631	61631	4	0	0
2025-12-04 18:49:01.235163+01	purge	myubu1	fe80::58fc:8db1:456e:e860	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	5afc8db1456ee860	0	0	ee78f148c750ae2d	1	0	257	2	19788	19788	2	0	0
2025-12-04 18:50:01.242665+01	purge	myubu1	fd52:1d3b:903:57b:0:ff:fe00:d800	udp	fd52:1d3b:903:57b:0:ff:fe00:fc00	/var/log/pmacct_otbr.json	0	0	d800	0	1	2c00	108	2	61631	61631	2	0	0
2025-12-04 18:50:01.242734+01	purge	myubu1	fd52:1d3b:903:57b:0:ff:fe00:fc00	udp	fd52:1d3b:903:57b:0:ff:fe00:d800	/var/log/pmacct_otbr.json	0	1	2c00	0	0	d800	296	2	61631	61631	4	0	0
2025-12-04 18:50:01.242788+01	purge	myubu1	fd52:1d3b:903:57b:0:ff:fe00:2c05	udp	fd52:1d3b:903:57b:0:ff:fe00:2c00	/var/log/pmacct_otbr.json	0	0	2c05	0	1	2c00	73	1	61631	61631	1	0	0
2025-12-04 18:50:01.24283+01	purge	myubu1	ff02::16	0	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	0	0	0	0	1372	7	0	0	0	0	0
2025-12-04 18:50:01.242876+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	1206	11	19788	19788	13	0	0
2025-12-04 18:50:01.242911+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	416	4	0	0	0	0	134
2025-12-04 18:50:01.242957+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	1117	10	19788	19788	11	0	0
2025-12-04 18:50:01.242996+01	purge	myubu1	fd52:1d3b:903:57b:0:ff:fe00:2c00	udp	fd52:1d3b:903:57b:0:ff:fe00:2c05	/var/log/pmacct_otbr.json	0	1	2c00	0	0	2c05	77	1	61631	61631	1	0	0
2025-12-04 18:51:01.239774+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 18:51:01.23981+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 18:51:01.239836+01	purge	myubu1	fe80::3954:ec31:2fb:157d	ipv6-icmp	fe80::1c33:20ba:e616:b6df	/var/log/pmacct_otbr.json	0	0	0	0	3	0	64	1	0	0	0	0	136
2025-12-04 18:52:01.234131+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 18:52:01.234279+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 18:53:01.238348+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 18:53:01.238764+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-04 18:53:01.238933+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 18:54:01.242573+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 18:54:01.242609+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-04 18:54:01.242635+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 18:55:01.248649+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 18:55:01.248688+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 18:56:01.232302+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 18:56:01.232337+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 18:57:01.248796+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 18:57:01.248914+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-04 18:57:01.249008+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	538	6	19788	19788	6	0	0
2025-12-04 18:58:01.233303+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	538	6	19788	19788	6	0	0
2025-12-04 18:58:01.233338+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 18:59:01.244111+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 18:59:01.244549+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-04 18:59:01.244715+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 19:00:01.240921+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 19:00:01.241037+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 19:01:01.248016+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 19:01:01.248084+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	621	7	19788	19788	7	0	0
2025-12-04 19:02:01.238807+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 19:02:01.238956+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-04 19:02:01.239136+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 19:03:01.245807+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 19:03:01.245864+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	538	6	19788	19788	6	0	0
2025-12-04 19:04:01.236258+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 19:04:01.236308+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-04 19:04:01.236353+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 19:05:01.241102+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 19:05:01.241228+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 19:06:01.242046+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 19:06:01.242091+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 19:07:01.261538+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 19:07:01.261574+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-04 19:07:01.261598+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 19:08:01.255037+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 19:08:01.255073+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	621	7	19788	19788	7	0	0
2025-12-04 19:09:01.25421+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 19:09:01.254292+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-04 19:09:01.25436+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 19:10:01.3595+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 19:10:01.359535+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 19:11:01.256461+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 19:11:01.256808+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 19:12:01.271011+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 19:12:01.27105+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-04 19:12:01.271083+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	621	7	19788	19788	7	0	0
2025-12-04 19:13:01.244445+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	538	6	19788	19788	6	0	0
2025-12-04 19:13:01.244482+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 19:14:01.25013+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 19:14:01.250167+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-04 19:14:01.250194+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 19:15:01.266151+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 19:15:01.266192+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 19:16:01.260038+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 19:16:01.260073+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 19:17:01.266054+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 19:17:01.266089+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-04 19:17:01.266115+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 19:18:01.274433+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 19:18:01.274738+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 19:19:01.27279+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 19:19:01.27289+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-04 19:19:01.272972+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	621	7	19788	19788	7	0	0
2025-12-04 19:20:01.268014+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 19:20:01.268049+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 19:21:01.380946+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	538	6	19788	19788	6	0	0
2025-12-04 19:21:01.381143+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	621	7	19788	19788	7	0	0
2025-12-04 19:22:01.273746+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 19:22:01.273824+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-04 19:22:01.273997+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 19:23:01.268953+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 19:23:01.268986+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 19:24:01.280733+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 19:24:01.280919+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-04 19:24:01.28103+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 19:25:01.265516+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 19:25:01.265551+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 19:26:01.279066+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 19:26:01.279185+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 19:27:01.271303+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 19:27:01.271394+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-04 19:27:01.271427+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 19:28:01.283262+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 19:28:01.283328+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 19:29:01.28599+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 19:29:01.286048+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-04 19:29:01.28608+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 19:30:01.28842+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 19:30:01.288484+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 19:31:01.283136+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 19:31:01.283198+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 19:32:01.278452+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 19:32:01.278491+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	416	4	0	0	0	0	134
2025-12-04 19:32:01.278514+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 19:32:01.27853+01	purge	myubu1	ff02::2	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	48	1	0	0	0	0	133
2025-12-04 19:33:01.283221+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 19:33:01.283412+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	538	6	19788	19788	6	0	0
2025-12-04 19:34:01.281537+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 19:34:01.281572+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-04 19:34:01.281599+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 19:35:01.276012+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 19:35:01.276048+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 19:36:01.323447+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	538	6	19788	19788	6	0	0
2025-12-04 19:36:01.323538+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 19:37:01.298071+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 19:37:01.298111+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-04 19:37:01.298135+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 19:38:01.290341+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 19:38:01.290453+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	621	7	19788	19788	7	0	0
2025-12-04 19:39:01.302987+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 19:39:01.303104+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-04 19:39:01.303211+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	538	6	19788	19788	6	0	0
2025-12-04 19:40:01.293006+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 19:40:01.29304+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 19:41:01.296778+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 19:41:01.296866+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 19:42:01.296683+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 19:42:01.296728+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-04 19:42:01.296761+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 19:43:01.293825+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 19:43:01.293862+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 19:44:01.297323+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 19:44:01.29741+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-04 19:44:01.297486+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	538	6	19788	19788	6	0	0
2025-12-04 19:45:01.298459+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 19:45:01.298553+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 19:46:01.287544+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	538	6	19788	19788	6	0	0
2025-12-04 19:46:01.28759+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 19:47:01.296097+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 19:47:01.296155+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-04 19:47:01.296206+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	621	7	19788	19788	7	0	0
2025-12-04 19:48:01.288519+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 19:48:01.288552+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 19:50:01.301041+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 19:50:01.301082+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	538	6	19788	19788	6	0	0
2025-12-04 19:51:01.306971+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 19:51:01.307006+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 19:52:01.307342+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 19:52:01.30738+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-04 19:52:01.307406+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 19:53:01.316435+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 19:53:01.316671+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 20:01:01.99317+01	purge	myubu1	fd52:1d3b:903:57b:0:ff:fe00:d800	udp	fd52:1d3b:903:57b:0:ff:fe00:fc00	/var/log/pmacct_otbr.json	0	0	d800	0	1	2c00	216	4	61631	61631	4	0	0
2025-12-04 20:01:01.993214+01	purge	myubu1	ff02::2	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	330	4	19788	19788	4	0	0
2025-12-04 20:01:01.993245+01	purge	myubu1	fd52:1d3b:903:57b:0:ff:fe00:fc00	udp	fd52:1d3b:903:57b:0:ff:fe00:d800	/var/log/pmacct_otbr.json	0	1	2c00	0	0	d800	482	4	61631	61631	5	0	0
2025-12-04 20:01:01.993267+01	purge	myubu1	ff02::16	0	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	0	0	0	0	2292	12	0	0	0	0	0
2025-12-04 20:01:01.993294+01	purge	myubu1	fd52:1d3b:903:57b:0:ff:fe00:2c06	udp	fd52:1d3b:903:57b:0:ff:fe00:2c00	/var/log/pmacct_otbr.json	0	0	2c06	0	1	2c00	73	1	61631	61631	1	0	0
2025-12-04 20:01:01.993316+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	1270	11	19788	19788	14	0	0
2025-12-04 20:01:01.99334+01	purge	myubu1	fd52:1d3b:903:57b:0:ff:fe00:2c00	udp	fd52:1d3b:903:57b:0:ff:fe00:2c06	/var/log/pmacct_otbr.json	0	1	2c00	0	0	2c06	77	1	61631	61631	1	0	0
2025-12-04 20:01:01.993361+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	624	6	0	0	0	0	134
2025-12-04 20:01:01.993393+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	1292	11	19788	19788	15	0	0
2025-12-04 20:01:01.993415+01	purge	myubu1	ff02::2	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	288	6	0	0	0	0	133
2025-12-04 20:01:01.993439+01	purge	myubu1	fe80::ec78:f148:c750:ae2d	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	ee78f148c750ae2d	1	0	5afc8db1456ee860	0	0	114	1	19788	19788	1	0	0
2025-12-04 20:01:01.993461+01	purge	myubu1	fe80::58fc:8db1:456e:e860	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	5afc8db1456ee860	0	0	ee78f148c750ae2d	1	0	257	2	19788	19788	2	0	0
2025-12-04 20:01:01.993492+01	purge	myubu1	fe80::3954:ec31:2fb:157d	ipv6-icmp	fe80::3f8f:389e:420e:4c2	/var/log/pmacct_otbr.json	0	0	0	0	3	0	72	1	0	0	0	0	136
2025-12-04 20:02:01.983905+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 20:02:01.983987+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-04 20:02:01.984056+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 20:03:01.981169+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 20:03:01.981219+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 20:04:02.008072+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 20:04:02.008105+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 20:05:01.993513+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 20:05:01.993559+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-04 20:05:01.993597+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 20:06:01.983085+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 20:06:01.983137+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-04 20:06:01.983167+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 20:07:01.992778+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 20:07:01.992834+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 20:08:02.004296+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 20:08:02.004331+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	538	6	19788	19788	6	0	0
2025-12-04 20:09:02.000419+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	538	6	19788	19788	6	0	0
2025-12-04 20:09:02.000453+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-04 20:09:02.000477+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 20:10:01.992346+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 20:10:01.992381+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 20:11:02.011155+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 20:11:02.011263+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-04 20:11:02.011369+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	621	7	19788	19788	7	0	0
2025-12-04 20:12:02.00659+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	364	4	19788	19788	4	0	0
2025-12-04 20:12:02.006655+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 20:13:02.009354+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 20:13:02.009389+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 20:14:02.020245+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 20:14:02.020284+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-04 20:14:02.020309+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	538	6	19788	19788	6	0	0
2025-12-04 20:15:02.009559+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 20:15:02.009606+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 20:16:01.153762+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 20:16:01.153926+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-04 20:16:01.154226+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 20:17:02.015099+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 20:17:02.015133+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 20:18:02.007805+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 20:18:02.007843+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 20:19:02.018533+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	364	4	19788	19788	4	0	0
2025-12-04 20:19:02.018605+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-04 20:19:02.018633+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 20:20:02.013517+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 20:20:02.013577+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 20:21:02.022468+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	538	6	19788	19788	6	0	0
2025-12-04 20:21:02.022545+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-04 20:21:02.022575+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	621	7	19788	19788	7	0	0
2025-12-04 20:22:02.02157+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 20:22:02.021607+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 20:23:02.018822+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 20:23:02.018938+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 20:24:02.016803+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 20:24:02.016856+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-04 20:24:02.016902+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 20:25:02.017537+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 20:25:02.01757+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	621	7	19788	19788	7	0	0
2025-12-04 20:26:02.020863+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 20:26:02.020935+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-04 20:26:02.020994+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 20:27:02.024749+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 20:27:02.024793+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 20:28:01.01193+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 20:28:01.011966+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 20:29:02.020846+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 20:29:02.02093+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-04 20:29:02.021003+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 20:30:02.005974+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 20:30:02.006009+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 20:31:02.028985+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	538	6	19788	19788	6	0	0
2025-12-04 20:31:02.029047+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-04 20:31:02.029102+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 20:32:02.016504+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	364	4	19788	19788	4	0	0
2025-12-04 20:32:02.01654+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-04 20:32:02.016562+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 20:32:02.016579+01	purge	myubu1	ff02::2	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	48	1	0	0	0	0	133
2025-12-04 20:33:02.011812+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 20:33:02.011866+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	621	7	19788	19788	7	0	0
2025-12-04 20:34:02.01324+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 20:34:02.013275+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	621	7	19788	19788	7	0	0
2025-12-04 20:35:02.02409+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 20:35:02.024145+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 20:36:02.012863+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 20:36:02.012901+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	416	4	0	0	0	0	134
2025-12-04 20:36:02.012927+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 20:37:02.028064+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 20:37:02.028153+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 20:38:02.020667+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 20:38:02.020728+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	621	7	19788	19788	7	0	0
2025-12-04 20:39:02.015846+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	364	4	19788	19788	4	0	0
2025-12-04 20:39:02.015893+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-04 20:39:02.015929+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	538	6	19788	19788	6	0	0
2025-12-04 20:40:01.043107+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 20:40:01.04316+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 20:41:02.011429+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	364	4	19788	19788	4	0	0
2025-12-04 20:41:02.011578+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-04 20:41:02.011702+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 20:42:02.02736+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	538	6	19788	19788	6	0	0
2025-12-04 20:42:02.027566+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	621	7	19788	19788	7	0	0
2025-12-04 20:43:02.034988+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	364	4	19788	19788	4	0	0
2025-12-04 20:43:02.035021+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 20:44:01.034302+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 20:44:01.034343+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-04 20:44:01.034373+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 20:45:02.030641+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 20:45:02.031039+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	621	7	19788	19788	7	0	0
2025-12-04 20:46:02.041728+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 20:46:02.04197+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-04 20:46:02.042243+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 20:47:01.02261+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 20:47:01.022673+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 20:48:01.007759+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 20:48:01.007823+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 20:49:01.018883+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 20:49:01.018946+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-04 20:49:01.018982+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 20:50:01.038116+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 20:50:01.038193+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 20:51:01.026513+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 20:51:01.026548+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-04 20:51:01.026572+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 20:52:01.035886+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 20:52:01.036026+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 20:54:01.786511+01	purge	myubu1	ff02::2	ipv6-icmp	fe80::dce7:2b24:b99b:ff9	/var/log/pmacct_otbr.json	0	0	0	0	3	0	104	2	0	0	0	0	133
2025-12-04 20:54:01.786567+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 20:54:01.786609+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	416	4	0	0	0	0	134
2025-12-04 20:54:01.786644+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::dce7:2b24:b99b:ff9	/var/log/pmacct_otbr.json	0	0	0	0	3	0	72	1	0	0	0	0	136
2025-12-04 20:54:01.786684+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 20:55:01.64827+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 20:55:01.648316+01	purge	myubu1	fe80::3954:ec31:2fb:157d	ipv6-icmp	fe80::7e4d:8fff:fefd:9957	/var/log/pmacct_otbr.json	0	0	0	0	3	0	64	1	0	0	0	0	136
2025-12-04 20:55:01.648346+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	832	8	0	0	0	0	134
2025-12-04 20:55:01.648373+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 20:55:01.648405+01	purge	myubu1	ff02::2	ipv6-icmp	fe80::7e4d:8fff:fefd:9957	/var/log/pmacct_otbr.json	0	0	0	0	3	0	280	5	0	0	0	0	133
2025-12-04 20:56:01.668734+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 20:56:01.668797+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 20:57:01.689211+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 20:57:01.689301+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 20:58:01.680044+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 20:58:01.680103+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-04 20:58:01.680147+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 20:59:01.66494+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 20:59:01.66505+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 21:00:01.689767+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	538	6	19788	19788	6	0	0
2025-12-04 21:00:01.689821+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	538	6	19788	19788	6	0	0
2025-12-04 21:01:01.701061+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 21:01:01.701134+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-04 21:01:01.70118+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 21:02:01.658768+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 21:02:01.658835+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 21:03:01.668018+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 21:03:01.668397+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-04 21:03:01.668747+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 21:04:01.697806+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 21:04:01.697852+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	621	7	19788	19788	7	0	0
2025-12-04 21:05:01.678034+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 21:05:01.678132+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 21:07:01.716847+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	364	4	19788	19788	4	0	0
2025-12-04 21:07:01.716968+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 21:08:01.656513+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 21:08:01.656587+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-04 21:08:01.656655+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 21:09:01.669463+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	538	6	19788	19788	6	0	0
2025-12-04 21:09:01.669514+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 21:10:01.675016+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 21:10:01.675076+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-04 21:11:01.678063+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 21:11:01.67815+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-04 21:11:01.678235+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	538	6	19788	19788	6	0	0
2025-12-04 21:12:01.679199+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 21:12:01.679263+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 21:13:01.709046+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 21:13:01.709179+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-04 21:13:01.710695+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-04 21:14:01.693015+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-04 21:14:01.693072+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-06 17:08:01.971436+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-06 17:08:01.985198+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-06 17:09:01.957952+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-06 17:09:01.958009+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-06 17:10:01.948879+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-06 17:11:01.965903+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	0	0
2025-12-06 17:12:01.046427+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-06 17:12:01.046514+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-06 17:13:01.952648+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-06 17:14:01.949142+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-06 17:14:01.949176+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-06 17:15:01.948088+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-06 17:16:01.952132+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	0	0
2025-12-06 17:17:01.963593+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-06 17:17:01.963646+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-06 17:18:01.948621+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-06 17:19:01.955278+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-06 17:19:01.955454+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-06 17:20:01.97117+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-06 17:21:01.946907+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-06 17:22:01.961513+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-06 17:22:01.961658+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-06 17:23:01.961323+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-06 17:24:01.969957+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	416	4	0	0	0	0	134
2025-12-06 17:24:01.970049+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	0	0
2025-12-06 17:24:01.970315+01	purge	myubu1	ff02::2	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	48	1	0	0	0	0	133
2025-12-06 17:25:01.954807+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-06 17:26:01.958003+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-06 17:27:01.955687+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-06 17:27:01.95577+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	0	0
2025-12-06 17:28:01.944625+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-06 17:29:01.946389+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-06 17:29:01.946452+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-06 17:30:01.953656+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-06 17:31:01.958575+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-06 17:33:01.957415+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-06 17:34:01.943232+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-06 17:34:01.943268+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-06 17:35:01.955881+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-06 17:36:01.958674+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-06 17:37:01.948424+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-06 17:37:01.948551+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-06 17:38:01.948729+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	0	0
2025-12-06 17:39:01.95516+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-06 17:39:01.955399+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-06 17:40:01.960665+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-06 17:41:01.967548+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	0	0
2025-12-06 17:42:01.971076+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-06 17:42:01.971201+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-06 17:43:01.975297+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-06 17:44:01.967025+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-06 17:44:01.967062+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-06 17:45:01.966336+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-06 17:46:01.96019+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-06 17:47:01.973279+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-06 17:47:01.973378+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-06 17:48:01.977995+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-06 17:49:01.97014+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-06 17:49:01.970185+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-06 17:50:01.98091+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-06 17:51:01.977016+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-06 17:52:01.973556+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-06 17:52:01.973615+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	0	0
2025-12-06 17:53:01.978595+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-06 17:54:01.989462+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-06 17:54:01.989613+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-06 17:55:01.988212+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	0	0
2025-12-06 17:56:01.979837+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-06 17:57:01.994656+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-06 17:57:01.994983+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-06 17:58:01.977678+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-06 17:59:01.980967+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-06 17:59:01.981027+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-06 18:00:01.992671+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	533	6	19788	19788	6	0	0
2025-12-06 18:01:01.979765+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	609	7	19788	19788	7	0	0
2025-12-06 18:02:01.999917+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-06 18:02:01.999954+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	789	9	19788	19788	9	0	0
2025-12-06 18:03:01.975914+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	526	6	19788	19788	6	0	0
2025-12-06 18:04:01.982124+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-06 18:04:01.982159+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	789	9	19788	19788	9	0	0
2025-12-06 18:05:01.982643+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-06 18:06:01.996554+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	533	6	19788	19788	6	0	0
2025-12-06 18:07:01.996597+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-06 18:07:01.996743+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-06 18:08:01.983798+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-06 18:09:01.981518+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-06 18:09:01.981581+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-06 18:10:01.992256+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-06 18:11:01.998692+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	0	0
2025-12-06 18:12:01.996324+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-06 18:12:01.996361+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	0	0
2025-12-06 18:13:02.000202+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-06 18:14:02.002204+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-06 18:14:02.002389+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-06 18:15:02.001524+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	609	7	19788	19788	7	0	0
2025-12-06 18:16:02.00921+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	789	9	19788	19788	9	0	0
2025-12-06 18:17:02.006545+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-06 18:17:02.006645+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-06 18:18:02.006986+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-06 18:19:02.011256+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-06 18:19:02.011493+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-06 18:20:01.998294+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	0	0
2025-12-06 18:21:02.010168+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-06 18:22:02.012506+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-06 18:22:02.012624+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	609	7	19788	19788	7	0	0
2025-12-06 18:23:02.014428+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	706	8	19788	19788	8	0	0
2025-12-06 18:24:02.011306+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	416	4	0	0	0	0	134
2025-12-06 18:24:02.011617+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-06 18:24:02.011918+01	purge	myubu1	ff02::2	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	48	1	0	0	0	0	133
2025-12-06 18:25:02.016564+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-06 18:27:02.006962+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-06 18:27:02.007006+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-06 18:28:02.006078+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-06 18:29:02.018703+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-06 18:29:02.0191+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-06 18:30:02.034989+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-06 18:31:02.008553+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-06 18:32:02.070733+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-06 18:32:02.070788+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-06 18:33:02.013895+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-06 18:34:02.019815+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-06 18:34:02.019958+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-06 18:35:02.008956+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	0	0
2025-12-06 18:36:02.004077+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-06 18:37:02.021726+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-06 18:37:02.021965+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-06 18:38:02.011218+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-06 18:39:02.01234+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-06 18:39:02.012378+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	0	0
2025-12-06 18:40:02.012081+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	360	4	19788	19788	4	0	0
2025-12-06 18:41:02.012043+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	540	6	19788	19788	6	0	0
2025-12-06 18:42:02.022236+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-06 18:42:02.022423+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-06 18:43:02.008568+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-06 18:44:02.009525+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-06 18:44:02.009565+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-06 18:45:01.048555+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-06 18:46:02.011287+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	533	6	19788	19788	6	0	0
2025-12-06 18:47:02.010572+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-06 18:47:02.010617+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-06 18:48:02.027856+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	0	0
2025-12-06 18:49:01.018305+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-06 18:49:01.018351+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-06 18:50:01.017394+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-06 18:51:01.026241+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-06 18:52:01.020194+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-06 18:52:01.020241+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	533	6	19788	19788	6	0	0
2025-12-06 18:53:01.025702+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-06 18:54:01.024068+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-06 18:54:01.024124+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-06 18:55:01.025068+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-06 18:56:01.024534+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-06 18:57:01.023473+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-06 18:57:01.02353+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-06 18:58:01.030782+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	443	5	19788	19788	5	0	0
2025-12-06 18:59:01.029705+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-06 18:59:01.029744+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	789	9	19788	19788	9	0	0
2025-12-06 19:00:01.067688+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-06 19:01:01.028183+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	0	0
2025-12-06 19:02:01.044062+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-06 19:02:01.044119+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-06 19:03:01.031222+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-06 19:04:01.032246+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-06 19:04:01.032308+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	533	6	19788	19788	6	0	0
2025-12-06 19:05:01.030831+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-06 19:06:01.025538+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	0	0
2025-12-06 19:07:01.029317+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-06 19:07:01.029353+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-06 19:08:01.032009+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-06 19:09:01.031632+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-06 19:09:01.03167+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-06 19:10:01.028104+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-06 19:11:01.027709+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	0	0
2025-12-06 19:12:01.047272+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-06 19:12:01.04731+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-06 19:13:01.032439+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-06 19:15:01.034337+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-06 19:16:01.033545+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-06 19:17:01.033189+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-06 19:17:01.033245+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-06 19:18:01.031034+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	0	0
2025-12-06 19:19:01.03521+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-06 19:19:01.035308+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-06 19:20:01.028534+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-06 19:21:01.047137+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-06 19:22:01.036403+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-06 19:22:01.036598+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	0	0
2025-12-06 19:23:01.037504+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	360	4	19788	19788	4	0	0
2025-12-06 19:24:01.043101+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	416	4	0	0	0	0	134
2025-12-06 19:24:01.043207+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	540	6	19788	19788	6	0	0
2025-12-06 19:24:01.043256+01	purge	myubu1	ff02::2	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	48	1	0	0	0	0	133
2025-12-06 19:25:01.046833+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-06 19:26:01.039536+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-06 19:27:01.041106+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-06 19:27:01.041188+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-06 19:28:01.034973+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-06 19:29:01.040094+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-06 19:29:01.040219+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-06 19:30:01.032543+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-06 19:31:01.056496+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-06 19:32:01.038801+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-06 19:32:01.03885+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-06 19:33:01.039379+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	0	0
2025-12-06 19:34:01.037181+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-06 19:34:01.037241+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	609	7	19788	19788	7	0	0
2025-12-06 19:35:01.040548+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	789	9	19788	19788	9	0	0
2025-12-06 19:36:01.042329+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-06 19:37:01.046987+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-06 19:37:01.047059+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	0	0
2025-12-06 19:38:01.112508+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-06 19:39:01.051207+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-06 19:39:01.051268+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-06 19:40:01.056151+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-06 19:41:01.055237+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-06 19:42:01.059099+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-06 19:42:01.059154+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-06 19:43:01.060311+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	0	0
2025-12-06 19:44:01.060546+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-06 19:44:01.06061+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-06 19:45:01.063483+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-06 19:46:01.075268+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	0	0
2025-12-06 19:47:01.065429+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-06 19:47:01.065516+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-06 19:48:01.066729+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-06 19:49:01.066873+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-06 19:49:01.066918+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-06 19:50:01.069286+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-06 19:51:01.073708+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-06 19:52:01.072974+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-06 19:52:01.073017+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	533	6	19788	19788	6	0	0
2025-12-06 19:53:01.07085+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-06 19:54:01.07499+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-06 19:54:01.075032+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-06 19:55:01.076006+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-06 19:56:01.077576+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	0	0
2025-12-06 19:57:01.077194+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-06 19:57:01.077233+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	609	7	19788	19788	7	0	0
2025-12-06 19:58:01.071784+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	623	7	19788	19788	7	0	0
2025-12-06 19:59:01.081259+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-06 19:59:01.081297+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-06 20:00:01.091204+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-06 20:01:01.086943+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-06 20:02:01.084717+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-06 20:02:01.085094+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	360	4	19788	19788	4	0	0
2025-12-06 20:03:01.092637+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	540	6	19788	19788	6	0	0
2025-12-06 20:04:01.089368+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-06 20:04:01.089566+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-06 20:05:01.087389+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	533	6	19788	19788	6	0	0
2025-12-06 20:06:01.089713+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-06 20:07:01.090045+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-06 20:07:01.090082+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	0	0
2025-12-06 20:08:01.093482+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-06 20:09:01.094806+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-06 20:09:01.09521+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-06 20:10:01.090938+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	609	7	19788	19788	7	0	0
2025-12-06 20:11:01.098013+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	623	7	19788	19788	7	0	0
2025-12-06 20:12:01.095942+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-06 20:12:01.095999+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	360	4	19788	19788	4	0	0
2025-12-06 20:13:01.093459+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	540	6	19788	19788	6	0	0
2025-12-06 20:14:01.09292+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-06 20:14:01.092981+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-06 20:15:01.090017+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-06 20:16:01.096696+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-06 20:17:01.094679+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-06 20:17:01.094717+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	0	0
2025-12-06 20:18:01.095654+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-06 20:19:01.095849+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-06 20:19:01.095893+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-06 20:20:01.096254+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-06 20:21:01.098449+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	0	0
2025-12-06 20:22:01.093538+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-06 20:22:01.093575+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-06 20:23:01.09972+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-06 20:24:01.105718+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	416	4	0	0	0	0	134
2025-12-06 20:24:01.105812+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	360	4	19788	19788	4	0	0
2025-12-06 20:24:01.105901+01	purge	myubu1	ff02::2	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	48	1	0	0	0	0	133
2025-12-06 20:25:01.100178+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	540	6	19788	19788	6	0	0
2025-12-06 20:26:01.101383+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	360	4	19788	19788	4	0	0
2025-12-06 20:27:01.109065+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-06 20:27:01.109119+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	540	6	19788	19788	6	0	0
2025-12-06 20:28:01.105304+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	533	6	19788	19788	6	0	0
2025-12-06 20:29:01.110613+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-06 20:29:01.110655+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	0	0
2025-12-06 20:30:01.104386+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-06 20:31:01.102278+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-06 20:32:01.10603+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-06 20:32:01.106064+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-06 20:33:01.102905+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-06 20:34:01.104505+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-06 20:34:01.104564+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	533	6	19788	19788	6	0	0
2025-12-06 20:35:01.10494+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-06 20:36:01.10734+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-06 20:37:01.105642+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-06 20:37:01.10568+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	0	0
2025-12-06 20:38:01.105781+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-06 20:39:01.106329+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-06 20:39:01.10639+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-06 20:40:01.105364+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-06 20:41:01.109069+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-06 20:42:01.105493+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-06 20:42:01.105649+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	0	0
2025-12-06 20:43:01.104889+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-06 20:44:01.110101+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-06 20:44:01.110167+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-06 20:45:01.1071+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-06 20:46:01.106776+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-06 20:47:01.111563+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-06 20:47:01.111599+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	360	4	19788	19788	4	0	0
2025-12-06 20:48:01.111569+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	540	6	19788	19788	6	0	0
2025-12-06 20:49:01.112628+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-06 20:49:01.112664+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-06 20:50:01.110923+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-06 20:51:01.111664+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	533	6	19788	19788	6	0	0
2025-12-06 20:52:01.113374+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-06 20:52:01.11341+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-06 20:53:01.113118+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	0	0
2025-12-06 20:54:01.112342+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-06 20:54:01.112376+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-06 20:55:01.113538+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-06 20:56:01.116012+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-06 20:57:01.118206+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-06 20:57:01.118299+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	533	6	19788	19788	6	0	0
2025-12-06 20:58:01.115691+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-06 20:59:01.119252+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-06 20:59:01.119338+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-06 21:00:01.127383+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-06 21:01:01.124299+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-06 21:02:01.116274+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-06 21:02:01.116373+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-06 21:03:01.135349+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	0	0
2025-12-06 21:04:01.120867+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-06 21:04:01.120907+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-06 21:05:01.115882+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	0	0
2025-12-06 21:06:01.118674+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-06 21:07:01.116325+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-06 21:07:01.116377+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-06 21:08:01.120834+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-06 21:09:01.117727+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-06 21:09:01.117808+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-06 21:10:01.118397+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-06 21:11:01.120339+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-06 21:12:01.120037+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-06 21:12:01.120071+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-06 21:13:01.125706+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-06 21:14:01.125389+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-06 21:14:01.125517+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-06 21:15:01.127647+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-06 21:16:01.125222+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-06 21:17:01.127666+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-06 21:17:01.127716+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	0	0
2025-12-06 21:18:01.129026+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-06 21:19:01.131457+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-06 21:19:01.13251+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-06 21:20:01.126329+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	0	0
2025-12-06 21:21:01.130816+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-06 21:22:01.130838+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-06 21:22:01.130878+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	360	4	19788	19788	4	0	0
2025-12-06 21:23:01.125255+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	540	6	19788	19788	6	0	0
2025-12-06 21:24:01.132903+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	416	4	0	0	0	0	134
2025-12-06 21:24:01.132966+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-06 21:24:01.133194+01	purge	myubu1	ff02::2	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	48	1	0	0	0	0	133
2025-12-06 21:25:01.136222+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-06 21:26:01.13576+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-06 21:27:01.138127+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-06 21:27:01.138203+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-06 21:28:01.135589+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-06 21:29:01.135491+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-06 21:29:01.135529+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-06 21:30:01.137084+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	526	6	19788	19788	6	0	0
2025-12-06 21:31:01.138457+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	789	9	19788	19788	9	0	0
2025-12-06 21:32:01.14742+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-06 21:32:01.147517+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-06 21:33:01.135757+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	0	0
2025-12-06 21:34:01.140121+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-06 21:34:01.140161+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-06 21:35:01.135122+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-06 21:36:01.142156+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-06 21:37:01.142374+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-06 21:37:01.142624+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	609	7	19788	19788	7	0	0
2025-12-06 21:38:01.144286+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	789	9	19788	19788	9	0	0
2025-12-06 21:39:01.147574+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-06 21:39:01.147651+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	0	0
2025-12-06 21:40:01.149262+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-06 21:41:01.15172+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	699	8	19788	19788	8	0	0
2025-12-06 21:42:01.151748+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-06 21:42:01.151839+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	616	7	19788	19788	7	0	0
2025-12-06 21:43:01.158004+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	450	5	19788	19788	5	0	0
2025-12-06 21:44:01.151345+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-06 21:44:01.151407+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	360	4	19788	19788	4	0	0
2025-12-06 21:45:01.147713+01	purge	myubu1	ff02::2	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	410	5	19788	19788	5	0	0
2025-12-06 21:45:01.148159+01	purge	myubu1	ff02::16	0	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	0	0	0	0	1016	6	0	0	0	0	0
2025-12-06 21:45:01.148401+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-06 21:45:01.148644+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	744	6	19788	19788	8	0	0
2025-12-06 21:46:01.165069+01	purge	myubu1	ff02::2	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	586	7	19788	19788	7	0	0
2025-12-06 21:46:01.165131+01	purge	myubu1	ff02::16	0	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	0	0	0	0	1372	7	0	0	0	0	0
2025-12-06 21:46:01.165191+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	1088	8	0	0	0	0	134
2025-12-06 21:46:01.165221+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	1649	14	19788	19788	18	0	0
2025-12-06 21:46:01.165245+01	purge	myubu1	ff02::2	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	288	6	0	0	0	0	133
2025-12-06 21:46:01.165272+01	purge	myubu1	fe80::3954:ec31:2fb:157d	ipv6-icmp	fe80::3f8f:389e:420e:4c2	/var/log/pmacct_otbr.json	0	0	0	0	3	0	72	1	0	0	0	0	136
2025-12-06 21:47:01.156381+01	purge	myubu1	ff02::2	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	82	1	19788	19788	1	0	0
2025-12-06 21:47:01.156463+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	360	4	19788	19788	4	0	0
2025-12-06 21:48:01.158338+01	purge	myubu1	ff02::2	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	494	6	19788	19788	6	0	0
2025-12-06 21:48:01.15838+01	purge	myubu1	fde1:b698:79d9:f55d:0:ff:fe00:d800	udp	fde1:b698:79d9:f55d:0:ff:fe00:d801	/var/log/pmacct_otbr.json	0	0	d800	0	1	d801	77	1	61631	61631	1	0	0
2025-12-06 21:48:01.158413+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	546	6	19788	19788	6	0	0
2025-12-06 21:48:01.15849+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	726	8	19788	19788	8	0	0
2025-12-06 21:48:01.158544+01	purge	myubu1	fde1:b698:79d9:f55d:0:ff:fe00:d801	udp	fde1:b698:79d9:f55d:0:ff:fe00:d800	/var/log/pmacct_otbr.json	0	1	d801	0	0	d800	73	1	61631	61631	1	0	0
2025-12-06 21:48:01.15857+01	purge	myubu1	fe80::ec78:f148:c750:ae2d	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	ee78f148c750ae2d	1	0	5afc8db1456ee860	0	0	337	2	19788	19788	3	0	0
2025-12-06 21:48:01.158591+01	purge	myubu1	fe80::58fc:8db1:456e:e860	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	5afc8db1456ee860	0	0	ee78f148c750ae2d	1	0	114	1	19788	19788	1	0	0
2025-12-06 21:49:01.156377+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-06 21:49:01.156414+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	364	4	19788	19788	4	0	0
2025-12-06 21:50:01.163315+01	purge	myubu1	fde1:b698:79d9:f55d:0:ff:fe00:d800	ipv6-icmp	fde1:b698:79d9:f55d:0:ff:fe00:2c00	/var/log/pmacct_otbr.json	0	0	d800	0	1	2c00	56	1	0	0	1	0	128
2025-12-06 21:50:01.163373+01	purge	myubu1	fde1:b698:79d9:f55d:0:ff:fe00:2c00	ipv6-icmp	fde1:b698:79d9:f55d:0:ff:fe00:d800	/var/log/pmacct_otbr.json	0	1	2c00	0	0	d800	56	1	0	0	1	0	129
2025-12-06 21:50:01.16342+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	546	6	19788	19788	6	0	0
2025-12-06 21:50:01.163451+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	272	2	0	0	0	0	134
2025-12-06 21:50:01.163498+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-06 21:51:01.158334+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-06 21:51:01.158371+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	272	2	0	0	0	0	134
2025-12-06 21:51:01.158409+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-06 21:52:01.159475+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	364	4	19788	19788	4	0	0
2025-12-06 21:52:01.159586+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-06 21:53:01.158807+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-06 21:53:01.158962+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	621	7	19788	19788	7	0	0
2025-12-06 21:54:01.159522+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	546	6	19788	19788	6	0	0
2025-12-06 21:54:01.15957+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	272	2	0	0	0	0	134
2025-12-06 21:54:01.159615+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-06 21:55:01.176132+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-06 21:55:01.176231+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	712	8	19788	19788	8	0	0
2025-12-06 21:57:01.176479+01	purge	myubu1	fde1:b698:79d9:f55d:0:ff:fe00:d800	ipv6-icmp	fde1:b698:79d9:f55d:0:ff:fe00:2c00	/var/log/pmacct_otbr.json	0	0	d800	0	1	2c00	56	1	0	0	1	0	128
2025-12-06 21:57:01.176527+01	purge	myubu1	fde1:b698:79d9:f55d:0:ff:fe00:2c00	ipv6-icmp	fde1:b698:79d9:f55d:0:ff:fe00:d800	/var/log/pmacct_otbr.json	0	1	2c00	0	0	d800	56	1	0	0	1	0	129
2025-12-06 21:57:01.176562+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	546	6	19788	19788	6	0	0
2025-12-06 21:57:01.176587+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-06 21:58:01.171016+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	364	4	19788	19788	4	0	0
2025-12-06 21:58:01.171078+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	795	9	19788	19788	9	0	0
2025-12-06 21:59:01.174312+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-06 21:59:01.174433+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	272	2	0	0	0	0	134
2025-12-06 21:59:01.174517+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	364	4	19788	19788	4	0	0
2025-12-06 22:00:01.167449+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-06 22:00:01.167486+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	546	6	19788	19788	6	0	0
2025-12-06 22:01:01.167185+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-06 22:01:01.167246+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	272	2	0	0	0	0	134
2025-12-06 22:01:01.16729+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-06 22:02:01.175402+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	364	4	19788	19788	4	0	0
2025-12-06 22:02:01.175983+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	364	4	19788	19788	4	0	0
2025-12-06 22:03:01.189181+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	546	6	19788	19788	6	0	0
2025-12-06 22:03:01.189215+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-06 22:04:01.183133+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	364	4	19788	19788	4	0	0
2025-12-06 22:04:01.183213+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	272	2	0	0	0	0	134
2025-12-06 22:04:01.183271+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-06 22:05:01.176063+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-06 22:05:01.176159+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	546	6	19788	19788	6	0	0
2025-12-06 22:06:01.169659+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	546	6	19788	19788	6	0	0
2025-12-06 22:06:01.169863+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	272	2	0	0	0	0	134
2025-12-06 22:06:01.169961+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	364	4	19788	19788	4	0	0
2025-12-06 22:07:01.174259+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	364	4	19788	19788	4	0	0
2025-12-06 22:07:01.174298+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	546	6	19788	19788	6	0	0
2025-12-06 22:07:01.174323+01	purge	myubu1	fde1:b698:79d9:f55d:0:ff:fe00:d800	udp	fde1:b698:79d9:f55d:0:ff:fe00:2c00	/var/log/pmacct_otbr.json	0	0	d800	0	1	2c00	343	1	7777	49154	4	0	0
2025-12-06 22:08:01.182076+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-06 22:08:01.182131+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	272	2	0	0	0	0	134
2025-12-06 22:08:01.182172+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	447	5	19788	19788	5	0	0
2025-12-06 22:09:01.181693+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	546	6	19788	19788	6	0	0
2025-12-06 22:09:01.181806+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	795	9	19788	19788	9	0	0
2025-12-06 22:10:01.182155+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	447	5	19788	19788	5	0	0
2025-12-06 22:10:01.182214+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-06 22:11:01.182623+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-06 22:11:01.182676+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	272	2	0	0	0	0	134
2025-12-06 22:11:01.182832+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	530	6	19788	19788	6	0	0
2025-12-06 22:12:01.195157+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-06 22:12:01.195221+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
2025-12-06 22:13:01.186127+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-06 22:13:01.18629+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	272	2	0	0	0	0	134
2025-12-06 22:13:01.186467+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	795	9	19788	19788	9	0	0
2025-12-06 22:13:01.186516+01	purge	myubu1	ff02::2	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	0	0	0	3	0	48	1	0	0	0	0	133
2025-12-06 22:14:01.184925+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-06 22:14:01.184989+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	538	6	19788	19788	6	0	0
2025-12-06 22:15:01.185804+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	546	6	19788	19788	6	0	0
2025-12-06 22:15:01.186528+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	364	4	19788	19788	4	0	0
2025-12-06 22:16:01.185928+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-06 22:16:01.185967+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-06 22:16:01.185996+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	546	6	19788	19788	6	0	0
2025-12-06 22:17:01.18745+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	364	4	19788	19788	4	0	0
2025-12-06 22:17:01.187514+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-06 22:18:01.192754+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	364	4	19788	19788	4	0	0
2025-12-06 22:18:01.192981+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	455	5	19788	19788	5	0	0
2025-12-06 22:19:01.19142+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-06 22:19:01.19165+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-06 22:19:01.191725+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	364	4	19788	19788	4	0	0
2025-12-06 22:20:01.186526+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-06 22:20:01.18661+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	621	7	19788	19788	7	0	0
2025-12-06 22:21:01.191646+01	purge	myubu1	ff02::1	udp	fe80::ec78:f148:c750:ae2d	/var/log/pmacct_otbr.json	0	0	ffff	ee78f148c750ae2d	1	0	455	5	19788	19788	5	0	0
2025-12-06 22:21:01.191706+01	purge	myubu1	ff02::1	ipv6-icmp	fe80::3954:ec31:2fb:157d	/var/log/pmacct_otbr.json	0	3	0	0	0	0	208	2	0	0	0	0	134
2025-12-06 22:21:01.191771+01	purge	myubu1	ff02::1	udp	fe80::58fc:8db1:456e:e860	/var/log/pmacct_otbr.json	0	1	ffff	5afc8db1456ee860	0	0	704	8	19788	19788	8	0	0
\.


--
-- Data for Name: pmacct_flows; Type: TABLE DATA; Schema: ipfix; Owner: ipfixuser
--

COPY ipfix.pmacct_flows ("time", event_type, host, ip_dst, ip_proto, ip_src, path, thread_dst_mac, thread_dst_net_id, thread_dst_rloc, thread_src_mac, thread_src_net_id, thread_src_rloc, bytes, packets, port_dst, port_src, thread_frame_count, icmpv6_code, icmpv6_type) FROM stdin;
\.


--
-- Name: chunk_column_stats_id_seq; Type: SEQUENCE SET; Schema: _timescaledb_catalog; Owner: postgres
--

SELECT pg_catalog.setval('_timescaledb_catalog.chunk_column_stats_id_seq', 1, false);


--
-- Name: chunk_constraint_name; Type: SEQUENCE SET; Schema: _timescaledb_catalog; Owner: postgres
--

SELECT pg_catalog.setval('_timescaledb_catalog.chunk_constraint_name', 1, false);


--
-- Name: chunk_id_seq; Type: SEQUENCE SET; Schema: _timescaledb_catalog; Owner: postgres
--

SELECT pg_catalog.setval('_timescaledb_catalog.chunk_id_seq', 2, true);


--
-- Name: continuous_agg_migrate_plan_step_step_id_seq; Type: SEQUENCE SET; Schema: _timescaledb_catalog; Owner: postgres
--

SELECT pg_catalog.setval('_timescaledb_catalog.continuous_agg_migrate_plan_step_step_id_seq', 1, false);


--
-- Name: dimension_id_seq; Type: SEQUENCE SET; Schema: _timescaledb_catalog; Owner: postgres
--

SELECT pg_catalog.setval('_timescaledb_catalog.dimension_id_seq', 1, true);


--
-- Name: dimension_slice_id_seq; Type: SEQUENCE SET; Schema: _timescaledb_catalog; Owner: postgres
--

SELECT pg_catalog.setval('_timescaledb_catalog.dimension_slice_id_seq', 2, true);


--
-- Name: hypertable_id_seq; Type: SEQUENCE SET; Schema: _timescaledb_catalog; Owner: postgres
--

SELECT pg_catalog.setval('_timescaledb_catalog.hypertable_id_seq', 1, true);


--
-- Name: bgw_job_id_seq; Type: SEQUENCE SET; Schema: _timescaledb_config; Owner: postgres
--

SELECT pg_catalog.setval('_timescaledb_config.bgw_job_id_seq', 1000, false);


--
-- Name: _hyper_1_1_chunk_pmacct_flows_time_idx; Type: INDEX; Schema: _timescaledb_internal; Owner: ipfixuser
--

CREATE INDEX _hyper_1_1_chunk_pmacct_flows_time_idx ON _timescaledb_internal._hyper_1_1_chunk USING btree ("time" DESC);


--
-- Name: _hyper_1_2_chunk_pmacct_flows_time_idx; Type: INDEX; Schema: _timescaledb_internal; Owner: ipfixuser
--

CREATE INDEX _hyper_1_2_chunk_pmacct_flows_time_idx ON _timescaledb_internal._hyper_1_2_chunk USING btree ("time" DESC);


--
-- Name: pmacct_flows_time_idx; Type: INDEX; Schema: ipfix; Owner: ipfixuser
--

CREATE INDEX pmacct_flows_time_idx ON ipfix.pmacct_flows USING btree ("time" DESC);


--
-- Name: pmacct_flows ts_insert_blocker; Type: TRIGGER; Schema: ipfix; Owner: ipfixuser
--

CREATE TRIGGER ts_insert_blocker BEFORE INSERT ON ipfix.pmacct_flows FOR EACH ROW EXECUTE FUNCTION _timescaledb_functions.insert_blocker();


--
-- PostgreSQL database dump complete
--

\unrestrict eXH1Ht6M5qOhpg5fB11MLi7bhJgGdcTbefKXe5hWl56UkmwnynG9FLzHznCU2EK

