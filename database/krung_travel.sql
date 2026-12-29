--
-- PostgreSQL database dump
--

\restrict YER7hcJ9uhiKmh5RI6lOB72HR4j6dYisNV57ZhHR0FdGrJkWVtDr1Jgm7l0Bk6I

-- Dumped from database version 19.0
-- Dumped by pg_dump version 19.0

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

ALTER TABLE IF EXISTS ONLY public.travel_wishlist DROP CONSTRAINT IF EXISTS travel_wishlist_user_id_63a0c307_fk_auth_user_id;
ALTER TABLE IF EXISTS ONLY public.travel_wishlist DROP CONSTRAINT IF EXISTS travel_wishlist_property_id_472d3d89_fk_travel_property_id;
ALTER TABLE IF EXISTS ONLY public.travel_userprofile DROP CONSTRAINT IF EXISTS travel_userprofile_user_id_3b8d178d_fk_auth_user_id;
ALTER TABLE IF EXISTS ONLY public.travel_room DROP CONSTRAINT IF EXISTS travel_room_property_id_c68980d0_fk_travel_property_id;
ALTER TABLE IF EXISTS ONLY public.travel_review DROP CONSTRAINT IF EXISTS travel_review_user_id_a42f7446_fk_auth_user_id;
ALTER TABLE IF EXISTS ONLY public.travel_review DROP CONSTRAINT IF EXISTS travel_review_property_id_492d58f0_fk_travel_property_id;
ALTER TABLE IF EXISTS ONLY public.travel_review DROP CONSTRAINT IF EXISTS travel_review_booking_id_b7fee267_fk_travel_booking_id;
ALTER TABLE IF EXISTS ONLY public.travel_payment DROP CONSTRAINT IF EXISTS travel_payment_user_id_175568a4_fk_auth_user_id;
ALTER TABLE IF EXISTS ONLY public.travel_payment DROP CONSTRAINT IF EXISTS travel_payment_booking_id_688af171_fk_travel_booking_id;
ALTER TABLE IF EXISTS ONLY public.travel_booking DROP CONSTRAINT IF EXISTS travel_booking_user_id_6ee9dd68_fk_auth_user_id;
ALTER TABLE IF EXISTS ONLY public.travel_booking DROP CONSTRAINT IF EXISTS travel_booking_room_id_33d793e7_fk_travel_room_id;
ALTER TABLE IF EXISTS ONLY public.travel_booking DROP CONSTRAINT IF EXISTS travel_booking_property_id_09f728d3_fk_travel_property_id;
ALTER TABLE IF EXISTS ONLY public.django_admin_log DROP CONSTRAINT IF EXISTS django_admin_log_user_id_c564eba6_fk_auth_user_id;
ALTER TABLE IF EXISTS ONLY public.django_admin_log DROP CONSTRAINT IF EXISTS django_admin_log_content_type_id_c4bce8eb_fk_django_co;
ALTER TABLE IF EXISTS ONLY public.auth_user_user_permissions DROP CONSTRAINT IF EXISTS auth_user_user_permissions_user_id_a95ead1b_fk_auth_user_id;
ALTER TABLE IF EXISTS ONLY public.auth_user_user_permissions DROP CONSTRAINT IF EXISTS auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm;
ALTER TABLE IF EXISTS ONLY public.auth_user_groups DROP CONSTRAINT IF EXISTS auth_user_groups_user_id_6a12ed8b_fk_auth_user_id;
ALTER TABLE IF EXISTS ONLY public.auth_user_groups DROP CONSTRAINT IF EXISTS auth_user_groups_group_id_97559544_fk_auth_group_id;
ALTER TABLE IF EXISTS ONLY public.auth_permission DROP CONSTRAINT IF EXISTS auth_permission_content_type_id_2f476e4b_fk_django_co;
ALTER TABLE IF EXISTS ONLY public.auth_group_permissions DROP CONSTRAINT IF EXISTS auth_group_permissions_group_id_b120cbf9_fk_auth_group_id;
ALTER TABLE IF EXISTS ONLY public.auth_group_permissions DROP CONSTRAINT IF EXISTS auth_group_permissio_permission_id_84c5c92e_fk_auth_perm;
DROP INDEX IF EXISTS public.travel_wishlist_user_id_63a0c307;
DROP INDEX IF EXISTS public.travel_wishlist_property_id_472d3d89;
DROP INDEX IF EXISTS public.travel_room_property_id_c68980d0;
DROP INDEX IF EXISTS public.travel_review_user_id_a42f7446;
DROP INDEX IF EXISTS public.travel_review_property_id_492d58f0;
DROP INDEX IF EXISTS public.travel_review_booking_id_b7fee267;
DROP INDEX IF EXISTS public.travel_property_slug_f3f8f4ed_like;
DROP INDEX IF EXISTS public.travel_payment_user_id_175568a4;
DROP INDEX IF EXISTS public.travel_payment_razorpay_order_id_b29cfd5c_like;
DROP INDEX IF EXISTS public.travel_booking_user_id_6ee9dd68;
DROP INDEX IF EXISTS public.travel_booking_room_id_33d793e7;
DROP INDEX IF EXISTS public.travel_booking_property_id_09f728d3;
DROP INDEX IF EXISTS public.travel_booking_booking_reference_dc06ef84_like;
DROP INDEX IF EXISTS public.travel_book_user_id_69d77e_idx;
DROP INDEX IF EXISTS public.travel_book_room_id_526870_idx;
DROP INDEX IF EXISTS public.django_session_session_key_c0390e0f_like;
DROP INDEX IF EXISTS public.django_session_expire_date_a5c62663;
DROP INDEX IF EXISTS public.django_admin_log_user_id_c564eba6;
DROP INDEX IF EXISTS public.django_admin_log_content_type_id_c4bce8eb;
DROP INDEX IF EXISTS public.auth_user_username_6821ab7c_like;
DROP INDEX IF EXISTS public.auth_user_user_permissions_user_id_a95ead1b;
DROP INDEX IF EXISTS public.auth_user_user_permissions_permission_id_1fbb5f2c;
DROP INDEX IF EXISTS public.auth_user_groups_user_id_6a12ed8b;
DROP INDEX IF EXISTS public.auth_user_groups_group_id_97559544;
DROP INDEX IF EXISTS public.auth_permission_content_type_id_2f476e4b;
DROP INDEX IF EXISTS public.auth_group_permissions_permission_id_84c5c92e;
DROP INDEX IF EXISTS public.auth_group_permissions_group_id_b120cbf9;
DROP INDEX IF EXISTS public.auth_group_name_a6ea08ec_like;
ALTER TABLE IF EXISTS ONLY public.travel_wishlist DROP CONSTRAINT IF EXISTS travel_wishlist_user_id_property_id_12d3dfdd_uniq;
ALTER TABLE IF EXISTS ONLY public.travel_wishlist DROP CONSTRAINT IF EXISTS travel_wishlist_pkey;
ALTER TABLE IF EXISTS ONLY public.travel_userprofile DROP CONSTRAINT IF EXISTS travel_userprofile_user_id_key;
ALTER TABLE IF EXISTS ONLY public.travel_userprofile DROP CONSTRAINT IF EXISTS travel_userprofile_pkey;
ALTER TABLE IF EXISTS ONLY public.travel_room DROP CONSTRAINT IF EXISTS travel_room_pkey;
ALTER TABLE IF EXISTS ONLY public.travel_review DROP CONSTRAINT IF EXISTS travel_review_pkey;
ALTER TABLE IF EXISTS ONLY public.travel_property DROP CONSTRAINT IF EXISTS travel_property_slug_key;
ALTER TABLE IF EXISTS ONLY public.travel_property DROP CONSTRAINT IF EXISTS travel_property_pkey;
ALTER TABLE IF EXISTS ONLY public.travel_payment DROP CONSTRAINT IF EXISTS travel_payment_razorpay_order_id_key;
ALTER TABLE IF EXISTS ONLY public.travel_payment DROP CONSTRAINT IF EXISTS travel_payment_pkey;
ALTER TABLE IF EXISTS ONLY public.travel_payment DROP CONSTRAINT IF EXISTS travel_payment_booking_id_key;
ALTER TABLE IF EXISTS ONLY public.travel_booking DROP CONSTRAINT IF EXISTS travel_booking_pkey;
ALTER TABLE IF EXISTS ONLY public.travel_booking DROP CONSTRAINT IF EXISTS travel_booking_booking_reference_key;
ALTER TABLE IF EXISTS ONLY public.django_session DROP CONSTRAINT IF EXISTS django_session_pkey;
ALTER TABLE IF EXISTS ONLY public.django_migrations DROP CONSTRAINT IF EXISTS django_migrations_pkey;
ALTER TABLE IF EXISTS ONLY public.django_content_type DROP CONSTRAINT IF EXISTS django_content_type_pkey;
ALTER TABLE IF EXISTS ONLY public.django_content_type DROP CONSTRAINT IF EXISTS django_content_type_app_label_model_76bd3d3b_uniq;
ALTER TABLE IF EXISTS ONLY public.django_admin_log DROP CONSTRAINT IF EXISTS django_admin_log_pkey;
ALTER TABLE IF EXISTS ONLY public.auth_user DROP CONSTRAINT IF EXISTS auth_user_username_key;
ALTER TABLE IF EXISTS ONLY public.auth_user_user_permissions DROP CONSTRAINT IF EXISTS auth_user_user_permissions_user_id_permission_id_14a6b632_uniq;
ALTER TABLE IF EXISTS ONLY public.auth_user_user_permissions DROP CONSTRAINT IF EXISTS auth_user_user_permissions_pkey;
ALTER TABLE IF EXISTS ONLY public.auth_user DROP CONSTRAINT IF EXISTS auth_user_pkey;
ALTER TABLE IF EXISTS ONLY public.auth_user_groups DROP CONSTRAINT IF EXISTS auth_user_groups_user_id_group_id_94350c0c_uniq;
ALTER TABLE IF EXISTS ONLY public.auth_user_groups DROP CONSTRAINT IF EXISTS auth_user_groups_pkey;
ALTER TABLE IF EXISTS ONLY public.auth_permission DROP CONSTRAINT IF EXISTS auth_permission_pkey;
ALTER TABLE IF EXISTS ONLY public.auth_permission DROP CONSTRAINT IF EXISTS auth_permission_content_type_id_codename_01ab375a_uniq;
ALTER TABLE IF EXISTS ONLY public.auth_group DROP CONSTRAINT IF EXISTS auth_group_pkey;
ALTER TABLE IF EXISTS ONLY public.auth_group_permissions DROP CONSTRAINT IF EXISTS auth_group_permissions_pkey;
ALTER TABLE IF EXISTS ONLY public.auth_group_permissions DROP CONSTRAINT IF EXISTS auth_group_permissions_group_id_permission_id_0cd325b0_uniq;
ALTER TABLE IF EXISTS ONLY public.auth_group DROP CONSTRAINT IF EXISTS auth_group_name_key;
DROP TABLE IF EXISTS public.travel_wishlist;
DROP TABLE IF EXISTS public.travel_userprofile;
DROP TABLE IF EXISTS public.travel_room;
DROP TABLE IF EXISTS public.travel_review;
DROP TABLE IF EXISTS public.travel_property;
DROP TABLE IF EXISTS public.travel_payment;
DROP TABLE IF EXISTS public.travel_booking;
DROP TABLE IF EXISTS public.django_session;
DROP TABLE IF EXISTS public.django_migrations;
DROP TABLE IF EXISTS public.django_content_type;
DROP TABLE IF EXISTS public.django_admin_log;
DROP TABLE IF EXISTS public.auth_user_user_permissions;
DROP TABLE IF EXISTS public.auth_user_groups;
DROP TABLE IF EXISTS public.auth_user;
DROP TABLE IF EXISTS public.auth_permission;
DROP TABLE IF EXISTS public.auth_group_permissions;
DROP TABLE IF EXISTS public.auth_group;
SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: auth_group; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.auth_group (
    id integer NOT NULL,
    name character varying(150) NOT NULL
);


--
-- Name: auth_group_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.auth_group ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.auth_group_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: auth_group_permissions; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.auth_group_permissions (
    id bigint NOT NULL,
    group_id integer NOT NULL,
    permission_id integer NOT NULL
);


--
-- Name: auth_group_permissions_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.auth_group_permissions ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.auth_group_permissions_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: auth_permission; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.auth_permission (
    id integer NOT NULL,
    name character varying(255) NOT NULL,
    content_type_id integer NOT NULL,
    codename character varying(100) NOT NULL
);


--
-- Name: auth_permission_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.auth_permission ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.auth_permission_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: auth_user; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.auth_user (
    id integer NOT NULL,
    password character varying(128) NOT NULL,
    last_login timestamp with time zone,
    is_superuser boolean NOT NULL,
    username character varying(150) NOT NULL,
    first_name character varying(150) NOT NULL,
    last_name character varying(150) NOT NULL,
    email character varying(254) NOT NULL,
    is_staff boolean NOT NULL,
    is_active boolean NOT NULL,
    date_joined timestamp with time zone NOT NULL
);


--
-- Name: auth_user_groups; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.auth_user_groups (
    id bigint NOT NULL,
    user_id integer NOT NULL,
    group_id integer NOT NULL
);


--
-- Name: auth_user_groups_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.auth_user_groups ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.auth_user_groups_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: auth_user_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.auth_user ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.auth_user_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: auth_user_user_permissions; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.auth_user_user_permissions (
    id bigint NOT NULL,
    user_id integer NOT NULL,
    permission_id integer NOT NULL
);


--
-- Name: auth_user_user_permissions_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.auth_user_user_permissions ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.auth_user_user_permissions_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: django_admin_log; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.django_admin_log (
    id integer NOT NULL,
    action_time timestamp with time zone NOT NULL,
    object_id text,
    object_repr character varying(200) NOT NULL,
    action_flag smallint NOT NULL,
    change_message text NOT NULL,
    content_type_id integer,
    user_id integer NOT NULL,
    CONSTRAINT django_admin_log_action_flag_check CHECK ((action_flag >= 0))
);


--
-- Name: django_admin_log_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.django_admin_log ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.django_admin_log_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: django_content_type; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.django_content_type (
    id integer NOT NULL,
    app_label character varying(100) NOT NULL,
    model character varying(100) NOT NULL
);


--
-- Name: django_content_type_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.django_content_type ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.django_content_type_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: django_migrations; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.django_migrations (
    id bigint NOT NULL,
    app character varying(255) NOT NULL,
    name character varying(255) NOT NULL,
    applied timestamp with time zone NOT NULL
);


--
-- Name: django_migrations_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.django_migrations ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.django_migrations_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: django_session; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.django_session (
    session_key character varying(40) NOT NULL,
    session_data text NOT NULL,
    expire_date timestamp with time zone NOT NULL
);


--
-- Name: travel_booking; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.travel_booking (
    id bigint NOT NULL,
    booking_reference character varying(24) NOT NULL,
    check_in date NOT NULL,
    check_out date NOT NULL,
    adults smallint NOT NULL,
    children smallint NOT NULL,
    total_nights smallint NOT NULL,
    nightly_rate numeric(10,2) NOT NULL,
    taxes_and_fees numeric(10,2) NOT NULL,
    total_amount numeric(10,2) NOT NULL,
    status character varying(24) NOT NULL,
    guest_name character varying(150) NOT NULL,
    guest_email character varying(254) NOT NULL,
    guest_phone character varying(32) NOT NULL,
    special_requests text NOT NULL,
    created_at timestamp with time zone NOT NULL,
    updated_at timestamp with time zone NOT NULL,
    user_id integer NOT NULL,
    property_id bigint NOT NULL,
    room_id bigint NOT NULL,
    CONSTRAINT travel_booking_adults_check CHECK ((adults >= 0)),
    CONSTRAINT travel_booking_children_check CHECK ((children >= 0)),
    CONSTRAINT travel_booking_total_nights_check CHECK ((total_nights >= 0))
);


--
-- Name: travel_booking_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.travel_booking ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.travel_booking_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: travel_payment; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.travel_payment (
    id bigint NOT NULL,
    razorpay_order_id character varying(120) NOT NULL,
    razorpay_payment_id character varying(120) NOT NULL,
    razorpay_signature character varying(256) NOT NULL,
    amount numeric(10,2) NOT NULL,
    currency character varying(8) NOT NULL,
    status character varying(20) NOT NULL,
    payment_method character varying(40) NOT NULL,
    gateway_mode character varying(20) NOT NULL,
    raw_payload jsonb NOT NULL,
    created_at timestamp with time zone NOT NULL,
    paid_at timestamp with time zone,
    booking_id bigint NOT NULL,
    user_id integer NOT NULL
);


--
-- Name: travel_payment_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.travel_payment ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.travel_payment_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: travel_property; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.travel_property (
    id bigint NOT NULL,
    slug character varying(120) NOT NULL,
    name character varying(160) NOT NULL,
    area character varying(160) NOT NULL,
    category character varying(60) NOT NULL,
    price_per_night numeric(10,2) NOT NULL,
    image_url_700 character varying(500) NOT NULL,
    image_url_1400 character varying(500) NOT NULL,
    interior_images jsonb NOT NULL,
    host_name character varying(120) NOT NULL,
    host_avatar_url character varying(500) NOT NULL,
    description text NOT NULL,
    amenities jsonb NOT NULL,
    base_rating numeric(3,2) NOT NULL,
    base_review_count integer NOT NULL,
    rating numeric(3,1) NOT NULL,
    review_count integer NOT NULL,
    max_guests smallint NOT NULL,
    display_order smallint NOT NULL,
    is_active boolean NOT NULL,
    created_at timestamp with time zone NOT NULL,
    updated_at timestamp with time zone NOT NULL,
    city character varying(80) NOT NULL,
    country character varying(80) NOT NULL,
    tagline character varying(160) NOT NULL,
    CONSTRAINT travel_property_base_review_count_check CHECK ((base_review_count >= 0)),
    CONSTRAINT travel_property_display_order_check CHECK ((display_order >= 0)),
    CONSTRAINT travel_property_max_guests_check CHECK ((max_guests >= 0)),
    CONSTRAINT travel_property_review_count_check CHECK ((review_count >= 0))
);


--
-- Name: travel_property_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.travel_property ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.travel_property_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: travel_review; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.travel_review (
    id bigint NOT NULL,
    rating smallint NOT NULL,
    title character varying(120) NOT NULL,
    comment text NOT NULL,
    reviewer_avatar_url character varying(500) NOT NULL,
    created_at timestamp with time zone NOT NULL,
    booking_id bigint,
    property_id bigint NOT NULL,
    user_id integer NOT NULL,
    CONSTRAINT travel_review_rating_check CHECK ((rating >= 0))
);


--
-- Name: travel_review_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.travel_review ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.travel_review_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: travel_room; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.travel_room (
    id bigint NOT NULL,
    name character varying(140) NOT NULL,
    room_type character varying(32) NOT NULL,
    price_per_night numeric(10,2) NOT NULL,
    max_guests smallint NOT NULL,
    total_units smallint NOT NULL,
    bed_config character varying(120) NOT NULL,
    size_sqm smallint NOT NULL,
    description text NOT NULL,
    is_active boolean NOT NULL,
    property_id bigint NOT NULL,
    CONSTRAINT travel_room_max_guests_check CHECK ((max_guests >= 0)),
    CONSTRAINT travel_room_size_sqm_check CHECK ((size_sqm >= 0)),
    CONSTRAINT travel_room_total_units_check CHECK ((total_units >= 0))
);


--
-- Name: travel_room_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.travel_room ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.travel_room_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: travel_userprofile; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.travel_userprofile (
    id bigint NOT NULL,
    phone character varying(32) NOT NULL,
    city character varying(80) NOT NULL,
    country character varying(80) NOT NULL,
    bio text NOT NULL,
    avatar_url character varying(500) NOT NULL,
    preferred_guests smallint NOT NULL,
    is_host boolean NOT NULL,
    created_at timestamp with time zone NOT NULL,
    updated_at timestamp with time zone NOT NULL,
    user_id integer NOT NULL,
    CONSTRAINT travel_userprofile_preferred_guests_check CHECK ((preferred_guests >= 0))
);


--
-- Name: travel_userprofile_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.travel_userprofile ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.travel_userprofile_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: travel_wishlist; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.travel_wishlist (
    id bigint NOT NULL,
    created_at timestamp with time zone NOT NULL,
    property_id bigint NOT NULL,
    user_id integer NOT NULL
);


--
-- Name: travel_wishlist_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.travel_wishlist ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.travel_wishlist_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Data for Name: auth_group; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.auth_group (id, name) FROM stdin;
\.


--
-- Data for Name: auth_group_permissions; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.auth_group_permissions (id, group_id, permission_id) FROM stdin;
\.


--
-- Data for Name: auth_permission; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.auth_permission (id, name, content_type_id, codename) FROM stdin;
1	Can add log entry	1	add_logentry
2	Can change log entry	1	change_logentry
3	Can delete log entry	1	delete_logentry
4	Can view log entry	1	view_logentry
5	Can add permission	3	add_permission
6	Can change permission	3	change_permission
7	Can delete permission	3	delete_permission
8	Can view permission	3	view_permission
9	Can add group	2	add_group
10	Can change group	2	change_group
11	Can delete group	2	delete_group
12	Can view group	2	view_group
13	Can add user	4	add_user
14	Can change user	4	change_user
15	Can delete user	4	delete_user
16	Can view user	4	view_user
17	Can add content type	5	add_contenttype
18	Can change content type	5	change_contenttype
19	Can delete content type	5	delete_contenttype
20	Can view content type	5	view_contenttype
21	Can add session	6	add_session
22	Can change session	6	change_session
23	Can delete session	6	delete_session
24	Can view session	6	view_session
25	Can add property	9	add_property
26	Can change property	9	change_property
27	Can delete property	9	delete_property
28	Can view property	9	view_property
29	Can add booking	7	add_booking
30	Can change booking	7	change_booking
31	Can delete booking	7	delete_booking
32	Can view booking	7	view_booking
33	Can add payment	8	add_payment
34	Can change payment	8	change_payment
35	Can delete payment	8	delete_payment
36	Can view payment	8	view_payment
37	Can add review	10	add_review
38	Can change review	10	change_review
39	Can delete review	10	delete_review
40	Can view review	10	view_review
41	Can add room	11	add_room
42	Can change room	11	change_room
43	Can delete room	11	delete_room
44	Can view room	11	view_room
45	Can add user profile	12	add_userprofile
46	Can change user profile	12	change_userprofile
47	Can delete user profile	12	delete_userprofile
48	Can view user profile	12	view_userprofile
49	Can add wishlist	13	add_wishlist
50	Can change wishlist	13	change_wishlist
51	Can delete wishlist	13	delete_wishlist
52	Can view wishlist	13	view_wishlist
\.


--
-- Data for Name: auth_user; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.auth_user (id, password, last_login, is_superuser, username, first_name, last_name, email, is_staff, is_active, date_joined) FROM stdin;
1	pbkdf2_sha256$1500000$RTaMc0UI94Ad7df2brpUcV$Lf0qL++hyedQxKosKtr3a/ds8q3g2YCxKCuClYq0Quw=	\N	t	admin	Ploy	Sirikul	admin@krungtravel.com	t	t	2026-12-26 14:40:44.851951+05:30
3	pbkdf2_sha256$1500000$NZLOiLEP38pnyOvTQKZIVB$J0iu9CjvT7xxhyqUDX3uIUAXDywuK9eU300eubqxLu4=	\N	f	maya_lin	Maya	Lin	maya@krungtravel.com	f	t	2026-12-26 14:40:45.2885+05:30
4	pbkdf2_sha256$1500000$U7SWAKqd4sVuQhef6hOmAx$UTtRppD0bxsK1tZddnRVM8BipO9HQ9CsK566HSd0adc=	\N	f	arjun_rao	Arjun	Rao	arjun@krungtravel.com	f	t	2026-12-26 14:40:45.494926+05:30
2	pbkdf2_sha256$1500000$jt9X2JiECzGsk1zXxakzk4$ul7989rVIC45Xo9tUy8x9JmpHJoBSdPg5R1cuH14VcE=	2026-12-27 20:38:26.088392+05:30	f	ananda	Ananda	Chaiyawat	ananda@krungtravel.com	f	t	2026-12-26 14:40:45.080163+05:30
\.


--
-- Data for Name: auth_user_groups; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.auth_user_groups (id, user_id, group_id) FROM stdin;
\.


--
-- Data for Name: auth_user_user_permissions; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.auth_user_user_permissions (id, user_id, permission_id) FROM stdin;
\.


--
-- Data for Name: django_admin_log; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.django_admin_log (id, action_time, object_id, object_repr, action_flag, change_message, content_type_id, user_id) FROM stdin;
\.


--
-- Data for Name: django_content_type; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.django_content_type (id, app_label, model) FROM stdin;
1	admin	logentry
2	auth	group
3	auth	permission
4	auth	user
5	contenttypes	contenttype
6	sessions	session
7	travel	booking
8	travel	payment
9	travel	property
10	travel	review
11	travel	room
12	travel	userprofile
13	travel	wishlist
\.


--
-- Data for Name: django_migrations; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.django_migrations (id, app, name, applied) FROM stdin;
1	contenttypes	0001_initial	2026-12-26 14:40:42.928296+05:30
2	auth	0001_initial	2026-12-26 14:40:43.034362+05:30
3	admin	0001_initial	2026-12-26 14:40:43.065614+05:30
4	admin	0002_logentry_remove_auto_add	2026-12-26 14:40:43.070958+05:30
5	admin	0003_logentry_add_action_flag_choices	2026-12-26 14:40:43.075852+05:30
6	contenttypes	0002_remove_content_type_name	2026-12-26 14:40:43.089947+05:30
7	auth	0002_alter_permission_name_max_length	2026-12-26 14:40:43.098298+05:30
8	auth	0003_alter_user_email_max_length	2026-12-26 14:40:43.104456+05:30
9	auth	0004_alter_user_username_opts	2026-12-26 14:40:43.108587+05:30
10	auth	0005_alter_user_last_login_null	2026-12-26 14:40:43.115237+05:30
11	auth	0006_require_contenttypes_0002	2026-12-26 14:40:43.116324+05:30
12	auth	0007_alter_validators_add_error_messages	2026-12-26 14:40:43.12012+05:30
13	auth	0008_alter_user_username_max_length	2026-12-26 14:40:43.139156+05:30
14	auth	0009_alter_user_last_name_max_length	2026-12-26 14:40:43.14702+05:30
15	auth	0010_alter_group_name_max_length	2026-12-26 14:40:43.153051+05:30
16	auth	0011_update_proxy_permissions	2026-12-26 14:40:43.157454+05:30
17	auth	0012_alter_user_first_name_max_length	2026-12-26 14:40:43.163579+05:30
18	sessions	0001_initial	2026-12-26 14:40:43.180012+05:30
19	travel	0001_initial	2026-12-26 14:40:43.42732+05:30
20	travel	0002_alter_property_host_avatar_url_and_more	2026-12-27 18:32:14.982514+05:30
21	travel	0003_property_city_property_country_property_tagline	2026-12-27 19:15:46.098293+05:30
22	travel	0004_unique_property_interiors	2026-12-27 20:14:22.096177+05:30
\.


--
-- Data for Name: django_session; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.django_session (session_key, session_data, expire_date) FROM stdin;
\.


--
-- Data for Name: travel_booking; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.travel_booking (id, booking_reference, check_in, check_out, adults, children, total_nights, nightly_rate, taxes_and_fees, total_amount, status, guest_name, guest_email, guest_phone, special_requests, created_at, updated_at, user_id, property_id, room_id) FROM stdin;
1	KRG-2026-78DBE5	2026-12-22	2026-12-27	2	0	5	1200.00	600.00	6600.00	confirmed	Ananda Chaiyawat	ananda@krungtravel.com	123456789	dfjkvfh	2026-12-26 15:08:06.213902+05:30	2026-12-26 15:08:09.877827+05:30	2	2	3
5	KRG-2026-33031A	2026-12-28	2027-01-02	2	0	5	210.00	105.00	1155.00	pending_payment	Ananda Chaiyawat	ananda@krungtravel.com	1234567890	kelambakkam	2026-12-27 20:55:20.939593+05:30	2026-12-27 20:55:20.939615+05:30	2	9	17
\.


--
-- Data for Name: travel_payment; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.travel_payment (id, razorpay_order_id, razorpay_payment_id, razorpay_signature, amount, currency, status, payment_method, gateway_mode, raw_payload, created_at, paid_at, booking_id, user_id) FROM stdin;
1	order_krg_872ea84b764442	pay_krg_f9d334eecd4e41	5da97151af02dc96e16ec2edeac0bc416599599c4bcb4b066faa09b35a8b5203	6600.00	USD	paid	card	sandbox	{"id": "order_krg_872ea84b764442", "amount": 660000, "status": "created", "receipt": "KRG-2026-78DBE5", "currency": "USD"}	2026-12-26 15:08:06.216906+05:30	2026-12-26 15:08:09.87616+05:30	1	2
5	order_UH7Tn1x2dQjR0k			1155.00	USD	created		live	{"id": "order_UH7Tn1x2dQjR0k", "notes": {"room": "Temple View Teak Sanctuary", "check_in": "2026-12-28", "property": "Ayutthaya River Teak House", "check_out": "2027-01-02"}, "amount": 115500, "entity": "order", "status": "created", "receipt": "KRG-2026-33031A", "attempts": 0, "currency": "USD", "offer_id": null, "amount_due": 115500, "created_at": 1798385121, "amount_paid": 0}	2026-12-27 20:55:21.539815+05:30	\N	5	2
\.


--
-- Data for Name: travel_property; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.travel_property (id, slug, name, area, category, price_per_night, image_url_700, image_url_1400, interior_images, host_name, host_avatar_url, description, amenities, base_rating, base_review_count, rating, review_count, max_guests, display_order, is_active, created_at, updated_at, city, country, tagline) FROM stdin;
2	baan-suan-teak-house	Baan Suan Teak House	Thonburi, Bangkok	Villas	1200.00	/static/travel/images/property-baan-suan-teak-house.webp	/static/travel/images/property-baan-suan-teak-house.webp	["/static/travel/images/interiors/interior-08.webp", "/static/travel/images/interiors/interior-09.webp", "/static/travel/images/interiors/interior-10.webp"]	Ploy Sirikul	/static/travel/images/avatar-1.webp	Set along the quiet canals of Thonburi near Thonburi, Bangkok, Baan Suan Teak House pairs hand-carved golden teak architecture with effortless access to the Grand Palace, Wat Arun, and longtail river ferries bound for Chinatown street food. Unwind each evening on a lantern-lit teak terrace as the Chao Phraya glows at sunset.	["Wi-Fi", "Personal Bar", "Private Pier", "Superhost", "Own Cinema", "Room Service"]	4.80	125	4.8	128	6	2	t	2026-12-26 14:40:45.726085+05:30	2026-12-27 20:14:23.488175+05:30	Bangkok	Thailand	
1	riverside-teak-villa	Riverside Teak Villa	Khlong San, Bangkok	Villas	1300.00	/static/travel/images/property-riverside-teak-villa.webp	/static/travel/images/property-riverside-teak-villa.webp	["/static/travel/images/interiors/interior-01.webp", "/static/travel/images/interiors/interior-02.webp", "/static/travel/images/interiors/interior-03.webp"]	Ploy Sirikul	/static/travel/images/avatar-1.webp	Set along the quiet canals of Thonburi near Khlong San, Bangkok, Riverside Teak Villa pairs hand-carved golden teak architecture with effortless access to the Grand Palace, Wat Arun, and longtail river ferries bound for Chinatown street food. Unwind each evening on a lantern-lit teak terrace as the Chao Phraya glows at sunset.	["Wi-Fi", "Personal Bar", "Private Pier", "Superhost", "Own Cinema", "Room Service"]	4.80	125	4.8	128	6	1	t	2026-12-26 14:40:45.708134+05:30	2026-12-27 20:38:43.717605+05:30	Bangkok	Thailand	
10	chiang-mai-nimman-villa	Nimman Garden Villa	Nimman, Chiang Mai	Villas	240.00	/static/travel/images/city-chiang-mai.webp	/static/travel/images/city-chiang-mai.webp	["/static/travel/images/interiors/interior-04.webp", "/static/travel/images/interiors/interior-05.webp", "/static/travel/images/interiors/interior-06.webp"]	Ploy Sirikul	/static/travel/images/avatar-1.webp	A calm garden villa in Nimman's cafe lanes with Doi Suthep on the horizon. Walk to design shops and night markets, then return to a mountain-view pool and slow Lanna evenings.	["Wi-Fi", "Personal Bar", "Private Pier", "Superhost", "Own Cinema", "Room Service"]	4.80	125	4.8	128	6	10	t	2026-12-27 19:15:47.647307+05:30	2026-12-27 20:14:23.548588+05:30	Chiang Mai	Thailand	Cafes, culture & mountains
4	velvet-night-suite	Velvet Night Suite	Silom, Bangkok	Villas	120.00	/static/travel/images/property-velvet-night-suite.webp	/static/travel/images/property-velvet-night-suite.webp	["/static/travel/images/interiors/interior-22.webp", "/static/travel/images/interiors/interior-23.webp", "/static/travel/images/interiors/interior-24.webp"]	Ploy Sirikul	/static/travel/images/avatar-1.webp	Set along the quiet canals of Thonburi near Silom, Bangkok, Velvet Night Suite pairs hand-carved golden teak architecture with effortless access to the Grand Palace, Wat Arun, and longtail river ferries bound for Chinatown street food. Unwind each evening on a lantern-lit teak terrace as the Chao Phraya glows at sunset.	["Wi-Fi", "Personal Bar", "Private Pier", "Superhost", "Own Cinema", "Room Service"]	4.80	125	4.8	128	4	4	t	2026-12-26 14:40:45.738705+05:30	2026-12-27 20:14:23.504412+05:30	Bangkok	Thailand	
6	skyline-pool-cabana	Skyline Pool Cabana	Sukhumvit, Bangkok	Villas	105.00	/static/travel/images/property-skyline-pool-cabana.webp	/static/travel/images/property-skyline-pool-cabana.webp	["/static/travel/images/interiors/interior-06.webp", "/static/travel/images/interiors/interior-07.webp", "/static/travel/images/interiors/interior-08.webp"]	Ploy Sirikul	/static/travel/images/avatar-1.webp	Set along the quiet canals of Thonburi near Sukhumvit, Bangkok, Skyline Pool Cabana pairs hand-carved golden teak architecture with effortless access to the Grand Palace, Wat Arun, and longtail river ferries bound for Chinatown street food. Unwind each evening on a lantern-lit teak terrace as the Chao Phraya glows at sunset.	["Wi-Fi", "Personal Bar", "Private Pier", "Superhost", "Own Cinema", "Room Service"]	4.80	125	4.8	128	4	6	t	2026-12-26 14:40:45.749524+05:30	2026-12-27 20:14:23.5205+05:30	Bangkok	Thailand	
11	phuket-old-town-house	Phuket Old Town Sino House	Phuket Old Town, Phuket	Canal Houses	180.00	/static/travel/images/city-phuket.webp	/static/travel/images/city-phuket.webp	["/static/travel/images/interiors/interior-11.webp", "/static/travel/images/interiors/interior-12.webp", "/static/travel/images/interiors/interior-13.webp"]	Ploy Sirikul	/static/travel/images/avatar-1.webp	A colourful Sino-Portuguese townhouse in Phuket Old Town, steps from Thalang Road cafes and shrines, with island beaches a short drive away and sunset boat trips from the pier.	["Wi-Fi", "Personal Bar", "Private Pier", "Superhost", "Own Cinema", "Room Service"]	4.80	125	4.8	128	4	11	t	2026-12-27 19:15:47.656567+05:30	2026-12-27 20:14:23.554918+05:30	Phuket	Thailand	Beach + old town charm
3	sathorn-sky-condo	Sathorn Sky Condo	Sathorn, Bangkok	Villas	170.00	/static/travel/images/property-sathorn-sky-condo.webp	/static/travel/images/property-sathorn-sky-condo.webp	["/static/travel/images/interiors/interior-15.webp", "/static/travel/images/interiors/interior-16.webp", "/static/travel/images/interiors/interior-17.webp"]	Ploy Sirikul	/static/travel/images/avatar-1.webp	Set along the quiet canals of Thonburi near Sathorn, Bangkok, Sathorn Sky Condo pairs hand-carved golden teak architecture with effortless access to the Grand Palace, Wat Arun, and longtail river ferries bound for Chinatown street food. Unwind each evening on a lantern-lit teak terrace as the Chao Phraya glows at sunset.	["Wi-Fi", "Personal Bar", "Private Pier", "Superhost", "Own Cinema", "Room Service"]	4.80	125	4.8	128	4	3	t	2026-12-26 14:40:45.732742+05:30	2026-12-27 20:14:23.496131+05:30	Bangkok	Thailand	
8	palm-court-resort	Palm Court Resort	Bang Na, Bangkok	Villas	1200.00	/static/travel/images/property-palm-court-resort.webp	/static/travel/images/property-palm-court-resort.webp	["/static/travel/images/interiors/interior-20.webp", "/static/travel/images/interiors/interior-21.webp", "/static/travel/images/interiors/interior-22.webp"]	Ploy Sirikul	/static/travel/images/avatar-1.webp	Set along the quiet canals of Thonburi near Bang Na, Bangkok, Palm Court Resort pairs hand-carved golden teak architecture with effortless access to the Grand Palace, Wat Arun, and longtail river ferries bound for Chinatown street food. Unwind each evening on a lantern-lit teak terrace as the Chao Phraya glows at sunset.	["Wi-Fi", "Personal Bar", "Private Pier", "Superhost", "Own Cinema", "Room Service"]	4.80	125	4.8	128	6	8	t	2026-12-26 14:40:45.761316+05:30	2026-12-27 20:14:23.534928+05:30	Bangkok	Thailand	
9	ayutthaya-river-teak-house	Ayutthaya River Teak House	Historic Island, Ayutthaya	Teak Houses	210.00	/static/travel/images/city-ayutthaya.webp	/static/travel/images/city-ayutthaya.webp	["/static/travel/images/interiors/interior-27.webp", "/static/travel/images/interiors/interior-28.webp", "/static/travel/images/interiors/interior-29.webp"]	Ploy Sirikul	/static/travel/images/avatar-1.webp	A teak house on the Chao Phraya in the old capital, minutes from Wat Mahathat and riverside temples. Cycle past ancient ruins by day and dine on a lantern-lit terrace as longtail boats drift by at sunset.	["Wi-Fi", "Personal Bar", "Private Pier", "Superhost", "Own Cinema", "Room Service"]	4.80	125	4.8	128	6	9	t	2026-12-27 19:15:47.6178+05:30	2026-12-27 20:14:23.542313+05:30	Ayutthaya	Thailand	Old temples & river stays
7	grand-river-residence	Grand River Residence	Charoen Krung, Bangkok	Villas	1300.00	/static/travel/images/property-grand-river-residence.webp	/static/travel/images/property-grand-river-residence.webp	["/static/travel/images/interiors/interior-13.webp", "/static/travel/images/interiors/interior-14.webp", "/static/travel/images/interiors/interior-15.webp"]	Ploy Sirikul	/static/travel/images/avatar-1.webp	Set along the quiet canals of Thonburi near Charoen Krung, Bangkok, Grand River Residence pairs hand-carved golden teak architecture with effortless access to the Grand Palace, Wat Arun, and longtail river ferries bound for Chinatown street food. Unwind each evening on a lantern-lit teak terrace as the Chao Phraya glows at sunset.	["Wi-Fi", "Personal Bar", "Private Pier", "Superhost", "Own Cinema", "Room Service"]	4.80	125	4.8	128	8	7	t	2026-12-26 14:40:45.754968+05:30	2026-12-27 20:14:23.528082+05:30	Bangkok	Thailand	
14	pattaya-jomtien-condo	Jomtien Sky Pool Condo	Jomtien, Pattaya	Sky Condos	150.00	/static/travel/images/city-pattaya.webp	/static/travel/images/city-pattaya.webp	["/static/travel/images/interiors/interior-02.webp", "/static/travel/images/interiors/interior-03.webp", "/static/travel/images/interiors/interior-04.webp"]	Ploy Sirikul	/static/travel/images/avatar-1.webp	A bright sky condo above Jomtien Beach with a rooftop pool and curved bay views. Beach mornings, beach-road cafes and Pattaya's lively nights are minutes away.	["Wi-Fi", "Personal Bar", "Private Pier", "Superhost", "Own Cinema", "Room Service"]	4.80	125	4.8	128	4	14	t	2026-12-27 19:15:47.684232+05:30	2026-12-27 20:14:23.57465+05:30	Pattaya	Thailand	Beach city nights
15	hanoi-old-quarter-house	Hanoi Old Quarter House	Old Quarter, Hanoi	Canal Houses	190.00	/static/travel/images/city-hanoi.webp	/static/travel/images/city-hanoi.webp	["/static/travel/images/interiors/interior-09.webp", "/static/travel/images/interiors/interior-10.webp", "/static/travel/images/interiors/interior-11.webp"]	Ploy Sirikul	/static/travel/images/avatar-1.webp	A heritage house in Hanoi's Old Quarter near Hoan Kiem Lake, with a balcony over yellow shophouses and temple lanes, street-food mornings and coffee at dawn.	["Wi-Fi", "Personal Bar", "Private Pier", "Superhost", "Own Cinema", "Room Service"]	4.80	125	4.8	128	4	15	t	2026-12-27 19:15:47.69487+05:30	2026-12-27 20:14:23.581207+05:30	Hanoi	Vietnam	Old Quarter lanes & lakeside calm
16	da-nang-my-khe-villa	My Khe Beach Villa	My Khe, Da Nang	Pool Cabanas	280.00	/static/travel/images/city-da-nang.webp	/static/travel/images/city-da-nang.webp	["/static/travel/images/interiors/interior-16.webp", "/static/travel/images/interiors/interior-17.webp", "/static/travel/images/interiors/interior-18.webp"]	Ploy Sirikul	/static/travel/images/avatar-1.webp	A beach villa facing My Khe's long golden curve in Da Nang, with a private pool, sunrise swims and the Son Tra peninsula and Marble Mountains on the horizon.	["Wi-Fi", "Personal Bar", "Private Pier", "Superhost", "Own Cinema", "Room Service"]	4.80	125	4.8	128	8	16	t	2026-12-27 19:15:47.703189+05:30	2026-12-27 20:14:23.587418+05:30	Da Nang	Vietnam	Sunrise beach & Marble Mountains
5	lantern-deck-house	Lantern Deck House	Bang Rak, Bangkok	Villas	70.00	/static/travel/images/property-lantern-deck-house.webp	/static/travel/images/property-lantern-deck-house.webp	["/static/travel/images/interiors/interior-29.webp", "/static/travel/images/interiors/interior-30.webp", "/static/travel/images/interiors/interior-01.webp"]	Ploy Sirikul	/static/travel/images/avatar-1.webp	Set along the quiet canals of Thonburi near Bang Rak, Bangkok, Lantern Deck House pairs hand-carved golden teak architecture with effortless access to the Grand Palace, Wat Arun, and longtail river ferries bound for Chinatown street food. Unwind each evening on a lantern-lit teak terrace as the Chao Phraya glows at sunset.	["Wi-Fi", "Personal Bar", "Private Pier", "Superhost", "Own Cinema", "Room Service"]	4.80	125	4.8	128	4	5	t	2026-12-26 14:40:45.743962+05:30	2026-12-27 20:14:23.512162+05:30	Bangkok	Thailand	
12	hua-hin-beach-resort	Hua Hin Beachfront Resort	Hua Hin Beach, Hua Hin	Boutique Resorts	320.00	/static/travel/images/city-hua-hin.webp	/static/travel/images/city-hua-hin.webp	["/static/travel/images/interiors/interior-18.webp", "/static/travel/images/interiors/interior-19.webp", "/static/travel/images/interiors/interior-20.webp"]	Ploy Sirikul	/static/travel/images/avatar-1.webp	Beachfront resort suites under palms in Hua Hin, with an infinity pool facing the Gulf of Thailand, night-market seafood nearby and royal seaside calm all day.	["Wi-Fi", "Personal Bar", "Private Pier", "Superhost", "Own Cinema", "Room Service"]	4.80	125	4.8	128	8	12	t	2026-12-27 19:15:47.66522+05:30	2026-12-27 20:14:23.561434+05:30	Hua Hin	Thailand	Beach resort living
13	kanchanaburi-river-resort	River Kwai Jungle Resort	River Kwai, Kanchanaburi	River Residences	260.00	/static/travel/images/city-kanchanaburi.webp	/static/travel/images/city-kanchanaburi.webp	["/static/travel/images/interiors/interior-25.webp", "/static/travel/images/interiors/interior-26.webp", "/static/travel/images/interiors/interior-27.webp"]	Ploy Sirikul	/static/travel/images/avatar-1.webp	Riverside teak residences on the River Kwai wrapped in jungle and mountains. Wake to mist on the water, raft to waterfalls, and unwind on a bamboo terrace at golden hour.	["Wi-Fi", "Personal Bar", "Private Pier", "Superhost", "Own Cinema", "Room Service"]	4.80	125	4.8	128	6	13	t	2026-12-27 19:15:47.676182+05:30	2026-12-27 20:14:23.568235+05:30	Kanchanaburi	Thailand	River, jungle & nature
17	saigon-district1-suite	Saigon District 1 Rooftop Suite	District 1, Ho Chi Minh City	Suites	170.00	/static/travel/images/city-ho-chi-minh.webp	/static/travel/images/city-ho-chi-minh.webp	["/static/travel/images/interiors/interior-23.webp", "/static/travel/images/interiors/interior-24.webp", "/static/travel/images/interiors/interior-25.webp"]	Ploy Sirikul	/static/travel/images/avatar-1.webp	A rooftop suite in District 1 overlooking the Saigon River and Bitexco Tower, steps from Ben Thanh Market, with a plunge pool above the city's evening lights.	["Wi-Fi", "Personal Bar", "Private Pier", "Superhost", "Own Cinema", "Room Service"]	4.80	125	4.8	128	4	17	t	2026-12-27 19:15:47.713012+05:30	2026-12-27 20:14:23.593964+05:30	Ho Chi Minh City	Vietnam	River skyline & city energy
18	kl-bukit-bintang-condo	Bukit Bintang Sky Condo	Bukit Bintang, Kuala Lumpur	Sky Condos	160.00	/static/travel/images/city-kuala-lumpur.webp	/static/travel/images/city-kuala-lumpur.webp	["/static/travel/images/interiors/interior-30.webp", "/static/travel/images/interiors/interior-01.webp", "/static/travel/images/interiors/interior-02.webp"]	Ploy Sirikul	/static/travel/images/avatar-1.webp	A sky condo in Bukit Bintang facing the Petronas Towers, with a tower-view pool deck, Jalan Alor food street below and KL's malls and monorail at your door.	["Wi-Fi", "Personal Bar", "Private Pier", "Superhost", "Own Cinema", "Room Service"]	4.80	125	4.8	128	4	18	t	2026-12-27 19:15:47.721928+05:30	2026-12-27 20:14:23.601221+05:30	Kuala Lumpur	Malaysia	Petronas views & mall nights
19	penang-george-town-house	George Town Heritage House	George Town, Penang	Teak Houses	140.00	/static/travel/images/city-penang.webp	/static/travel/images/city-penang.webp	["/static/travel/images/interiors/interior-07.webp", "/static/travel/images/interiors/interior-08.webp", "/static/travel/images/interiors/interior-09.webp"]	Ploy Sirikul	/static/travel/images/avatar-1.webp	A heritage house in George Town among colourful shophouses and street art, with a tropical courtyard pool and Penang's famous food streets around every corner.	["Wi-Fi", "Personal Bar", "Private Pier", "Superhost", "Own Cinema", "Room Service"]	4.80	125	4.8	128	4	19	t	2026-12-27 19:15:47.730001+05:30	2026-12-27 20:14:23.606992+05:30	Penang	Malaysia	Street art & heritage lanes
20	taipei-datong-suite	Taipei Datong Lantern Suite	Datong, Taipei	Suites	180.00	/static/travel/images/city-taipei.webp	/static/travel/images/city-taipei.webp	["/static/travel/images/interiors/interior-14.webp", "/static/travel/images/interiors/interior-15.webp", "/static/travel/images/interiors/interior-16.webp"]	Ploy Sirikul	/static/travel/images/avatar-1.webp	A lantern-lit suite in Datong, Taipei's oldest district, near Longshan Temple and night markets, with Taipei 101 glowing on the horizon after dark.	["Wi-Fi", "Personal Bar", "Private Pier", "Superhost", "Own Cinema", "Room Service"]	4.80	125	4.8	128	4	20	t	2026-12-27 19:15:47.739204+05:30	2026-12-27 20:14:23.613144+05:30	Taipei	Taiwan	Temples, markets & Taipei 101
21	hong-kong-sheung-wan-loft	Sheung Wan Harbour Loft	Sheung Wan, Hong Kong	Sky Condos	310.00	/static/travel/images/city-hong-kong.webp	/static/travel/images/city-hong-kong.webp	["/static/travel/images/interiors/interior-21.webp", "/static/travel/images/interiors/interior-22.webp", "/static/travel/images/interiors/interior-23.webp"]	Ploy Sirikul	/static/travel/images/avatar-1.webp	A harbour-view loft in Sheung Wan, where trams pass historic shophouses below and Victoria Harbour sunsets turn the skyline gold. Cafes, galleries and ferries surround you.	["Wi-Fi", "Personal Bar", "Private Pier", "Superhost", "Own Cinema", "Room Service"]	4.80	125	4.8	128	4	21	t	2026-12-27 19:15:47.747925+05:30	2026-12-27 20:14:23.619842+05:30	Hong Kong	Hong Kong	Trams, harbour & old lanes
22	singapore-tiong-bahru-house	Tiong Bahru Garden House	Tiong Bahru, Singapore	Canal Houses	340.00	/static/travel/images/city-singapore.webp	/static/travel/images/city-singapore.webp	["/static/travel/images/interiors/interior-28.webp", "/static/travel/images/interiors/interior-29.webp", "/static/travel/images/interiors/interior-30.webp"]	Ploy Sirikul	/static/travel/images/avatar-1.webp	A boutique garden house in Tiong Bahru's Art Deco streets, with a tropical courtyard pool, neighbourhood cafes and books around the corner in Singapore's calmest heritage enclave.	["Wi-Fi", "Personal Bar", "Private Pier", "Superhost", "Own Cinema", "Room Service"]	4.80	125	4.8	128	6	22	t	2026-12-27 19:15:47.760164+05:30	2026-12-27 20:14:23.625904+05:30	Singapore	Singapore	Heritage shophouses & garden calm
23	bali-canggu-villa	Canggu Rice Terrace Villa	Canggu, Bali	Pool Cabanas	300.00	/static/travel/images/city-bali.webp	/static/travel/images/city-bali.webp	["/static/travel/images/interiors/interior-05.webp", "/static/travel/images/interiors/interior-06.webp", "/static/travel/images/interiors/interior-07.webp"]	Ploy Sirikul	/static/travel/images/avatar-1.webp	An open-air villa between Canggu's surf beach and Ubud's rice terraces, with an infinity pool over palm jungle, sunrise yoga decks and volcano views at golden hour.	["Wi-Fi", "Personal Bar", "Private Pier", "Superhost", "Own Cinema", "Room Service"]	4.80	125	4.8	128	8	23	t	2026-12-27 19:15:47.77095+05:30	2026-12-27 20:14:23.632526+05:30	Bali	Indonesia	Surf beach & jungle calm
\.


--
-- Data for Name: travel_review; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.travel_review (id, rating, title, comment, reviewer_avatar_url, created_at, booking_id, property_id, user_id) FROM stdin;
18	4	Effortless Bangkok sanctuary	Minutes from historic temples yet remarkably serene. Room service and private pier transfers ran like clockwork.	/static/travel/images/avatar-3.webp	2026-12-26 14:40:45.75204+05:30	\N	6	4
24	4	Effortless Bangkok sanctuary	Minutes from historic temples yet remarkably serene. Room service and private pier transfers ran like clockwork.	/static/travel/images/avatar-3.webp	2026-12-26 14:40:45.763968+05:30	\N	8	4
23	5	Warm teak craftsmanship and calm	Every detail feels thoughtfully curated, from the scent of jasmine at check-in to the cinema room and quiet courtyard.	/static/travel/images/avatar-2.webp	2026-12-26 14:40:45.763966+05:30	\N	8	3
22	5	Golden sunset over the river	Watching longtail boats drift past Wat Arun from the lantern terrace was unforgettable. Ploy arranged a private ferry straight to Chinatown.	/static/travel/images/avatar-1.webp	2026-12-26 14:40:45.763958+05:30	\N	8	2
21	4	Effortless Bangkok sanctuary	Minutes from historic temples yet remarkably serene. Room service and private pier transfers ran like clockwork.	/static/travel/images/avatar-3.webp	2026-12-26 14:40:45.757542+05:30	\N	7	4
20	5	Warm teak craftsmanship and calm	Every detail feels thoughtfully curated, from the scent of jasmine at check-in to the cinema room and quiet courtyard.	/static/travel/images/avatar-2.webp	2026-12-26 14:40:45.75754+05:30	\N	7	3
19	5	Golden sunset over the river	Watching longtail boats drift past Wat Arun from the lantern terrace was unforgettable. Ploy arranged a private ferry straight to Chinatown.	/static/travel/images/avatar-1.webp	2026-12-26 14:40:45.757534+05:30	\N	7	2
17	5	Warm teak craftsmanship and calm	Every detail feels thoughtfully curated, from the scent of jasmine at check-in to the cinema room and quiet courtyard.	/static/travel/images/avatar-2.webp	2026-12-26 14:40:45.752038+05:30	\N	6	3
16	5	Golden sunset over the river	Watching longtail boats drift past Wat Arun from the lantern terrace was unforgettable. Ploy arranged a private ferry straight to Chinatown.	/static/travel/images/avatar-1.webp	2026-12-26 14:40:45.752031+05:30	\N	6	2
15	4	Effortless Bangkok sanctuary	Minutes from historic temples yet remarkably serene. Room service and private pier transfers ran like clockwork.	/static/travel/images/avatar-3.webp	2026-12-26 14:40:45.74627+05:30	\N	5	4
14	5	Warm teak craftsmanship and calm	Every detail feels thoughtfully curated, from the scent of jasmine at check-in to the cinema room and quiet courtyard.	/static/travel/images/avatar-2.webp	2026-12-26 14:40:45.746267+05:30	\N	5	3
13	5	Golden sunset over the river	Watching longtail boats drift past Wat Arun from the lantern terrace was unforgettable. Ploy arranged a private ferry straight to Chinatown.	/static/travel/images/avatar-1.webp	2026-12-26 14:40:45.746257+05:30	\N	5	2
12	4	Effortless Bangkok sanctuary	Minutes from historic temples yet remarkably serene. Room service and private pier transfers ran like clockwork.	/static/travel/images/avatar-3.webp	2026-12-26 14:40:45.741048+05:30	\N	4	4
11	5	Warm teak craftsmanship and calm	Every detail feels thoughtfully curated, from the scent of jasmine at check-in to the cinema room and quiet courtyard.	/static/travel/images/avatar-2.webp	2026-12-26 14:40:45.741046+05:30	\N	4	3
10	5	Golden sunset over the river	Watching longtail boats drift past Wat Arun from the lantern terrace was unforgettable. Ploy arranged a private ferry straight to Chinatown.	/static/travel/images/avatar-1.webp	2026-12-26 14:40:45.74104+05:30	\N	4	2
9	4	Effortless Bangkok sanctuary	Minutes from historic temples yet remarkably serene. Room service and private pier transfers ran like clockwork.	/static/travel/images/avatar-3.webp	2026-12-26 14:40:45.735746+05:30	\N	3	4
8	5	Warm teak craftsmanship and calm	Every detail feels thoughtfully curated, from the scent of jasmine at check-in to the cinema room and quiet courtyard.	/static/travel/images/avatar-2.webp	2026-12-26 14:40:45.735744+05:30	\N	3	3
7	5	Golden sunset over the river	Watching longtail boats drift past Wat Arun from the lantern terrace was unforgettable. Ploy arranged a private ferry straight to Chinatown.	/static/travel/images/avatar-1.webp	2026-12-26 14:40:45.735738+05:30	\N	3	2
6	4	Effortless Bangkok sanctuary	Minutes from historic temples yet remarkably serene. Room service and private pier transfers ran like clockwork.	/static/travel/images/avatar-3.webp	2026-12-26 14:40:45.729602+05:30	\N	2	4
5	5	Warm teak craftsmanship and calm	Every detail feels thoughtfully curated, from the scent of jasmine at check-in to the cinema room and quiet courtyard.	/static/travel/images/avatar-2.webp	2026-12-26 14:40:45.729598+05:30	\N	2	3
4	5	Golden sunset over the river	Watching longtail boats drift past Wat Arun from the lantern terrace was unforgettable. Ploy arranged a private ferry straight to Chinatown.	/static/travel/images/avatar-1.webp	2026-12-26 14:40:45.729589+05:30	\N	2	2
52	5	Golden sunset over the river	Staying near Bukit Bintang, Kuala Lumpur was unforgettable — golden-hour views, warm local hospitality and seamless transfers from check-in to checkout.	/static/travel/images/avatar-1.webp	2026-12-27 19:15:47.72576+05:30	\N	18	2
53	5	Warm teak craftsmanship and calm	Every detail feels thoughtfully curated, from the scent of jasmine at check-in to the cinema room and quiet courtyard.	/static/travel/images/avatar-2.webp	2026-12-27 19:15:47.725768+05:30	\N	18	3
54	4	Effortless Bangkok sanctuary	Minutes from historic temples yet remarkably serene. Room service and private pier transfers ran like clockwork.	/static/travel/images/avatar-3.webp	2026-12-27 19:15:47.725771+05:30	\N	18	4
55	5	Golden sunset over the river	Staying near George Town, Penang was unforgettable — golden-hour views, warm local hospitality and seamless transfers from check-in to checkout.	/static/travel/images/avatar-1.webp	2026-12-27 19:15:47.733993+05:30	\N	19	2
56	5	Warm teak craftsmanship and calm	Every detail feels thoughtfully curated, from the scent of jasmine at check-in to the cinema room and quiet courtyard.	/static/travel/images/avatar-2.webp	2026-12-27 19:15:47.734001+05:30	\N	19	3
57	4	Effortless Bangkok sanctuary	Minutes from historic temples yet remarkably serene. Room service and private pier transfers ran like clockwork.	/static/travel/images/avatar-3.webp	2026-12-27 19:15:47.734004+05:30	\N	19	4
58	5	Golden sunset over the river	Staying near Datong, Taipei was unforgettable — golden-hour views, warm local hospitality and seamless transfers from check-in to checkout.	/static/travel/images/avatar-1.webp	2026-12-27 19:15:47.74338+05:30	\N	20	2
59	5	Warm teak craftsmanship and calm	Every detail feels thoughtfully curated, from the scent of jasmine at check-in to the cinema room and quiet courtyard.	/static/travel/images/avatar-2.webp	2026-12-27 19:15:47.74339+05:30	\N	20	3
60	4	Effortless Bangkok sanctuary	Minutes from historic temples yet remarkably serene. Room service and private pier transfers ran like clockwork.	/static/travel/images/avatar-3.webp	2026-12-27 19:15:47.743392+05:30	\N	20	4
61	5	Golden sunset over the river	Staying near Sheung Wan, Hong Kong was unforgettable — golden-hour views, warm local hospitality and seamless transfers from check-in to checkout.	/static/travel/images/avatar-1.webp	2026-12-27 19:15:47.755585+05:30	\N	21	2
3	4	Effortless Bangkok sanctuary	Minutes from historic temples yet remarkably serene. Room service and private pier transfers ran like clockwork.	/static/travel/images/avatar-3.webp	2026-12-26 14:40:45.71853+05:30	\N	1	4
2	5	Warm teak craftsmanship and calm	Every detail feels thoughtfully curated, from the scent of jasmine at check-in to the cinema room and quiet courtyard.	/static/travel/images/avatar-2.webp	2026-12-26 14:40:45.718527+05:30	\N	1	3
1	5	Golden sunset over the river	Watching longtail boats drift past Wat Arun from the lantern terrace was unforgettable. Ploy arranged a private ferry straight to Chinatown.	/static/travel/images/avatar-1.webp	2026-12-26 14:40:45.718516+05:30	\N	1	2
25	5	Golden sunset over the river	Staying near Historic Island, Ayutthaya was unforgettable — golden-hour views, warm local hospitality and seamless transfers from check-in to checkout.	/static/travel/images/avatar-1.webp	2026-12-27 19:15:47.634446+05:30	\N	9	2
26	5	Warm teak craftsmanship and calm	Every detail feels thoughtfully curated, from the scent of jasmine at check-in to the cinema room and quiet courtyard.	/static/travel/images/avatar-2.webp	2026-12-27 19:15:47.634464+05:30	\N	9	3
27	4	Effortless Bangkok sanctuary	Minutes from historic temples yet remarkably serene. Room service and private pier transfers ran like clockwork.	/static/travel/images/avatar-3.webp	2026-12-27 19:15:47.634466+05:30	\N	9	4
28	5	Golden sunset over the river	Staying near Nimman, Chiang Mai was unforgettable — golden-hour views, warm local hospitality and seamless transfers from check-in to checkout.	/static/travel/images/avatar-1.webp	2026-12-27 19:15:47.651484+05:30	\N	10	2
29	5	Warm teak craftsmanship and calm	Every detail feels thoughtfully curated, from the scent of jasmine at check-in to the cinema room and quiet courtyard.	/static/travel/images/avatar-2.webp	2026-12-27 19:15:47.651492+05:30	\N	10	3
30	4	Effortless Bangkok sanctuary	Minutes from historic temples yet remarkably serene. Room service and private pier transfers ran like clockwork.	/static/travel/images/avatar-3.webp	2026-12-27 19:15:47.651496+05:30	\N	10	4
31	5	Golden sunset over the river	Staying near Phuket Old Town, Phuket was unforgettable — golden-hour views, warm local hospitality and seamless transfers from check-in to checkout.	/static/travel/images/avatar-1.webp	2026-12-27 19:15:47.660223+05:30	\N	11	2
32	5	Warm teak craftsmanship and calm	Every detail feels thoughtfully curated, from the scent of jasmine at check-in to the cinema room and quiet courtyard.	/static/travel/images/avatar-2.webp	2026-12-27 19:15:47.66023+05:30	\N	11	3
33	4	Effortless Bangkok sanctuary	Minutes from historic temples yet remarkably serene. Room service and private pier transfers ran like clockwork.	/static/travel/images/avatar-3.webp	2026-12-27 19:15:47.660233+05:30	\N	11	4
34	5	Golden sunset over the river	Staying near Hua Hin Beach, Hua Hin was unforgettable — golden-hour views, warm local hospitality and seamless transfers from check-in to checkout.	/static/travel/images/avatar-1.webp	2026-12-27 19:15:47.669012+05:30	\N	12	2
35	5	Warm teak craftsmanship and calm	Every detail feels thoughtfully curated, from the scent of jasmine at check-in to the cinema room and quiet courtyard.	/static/travel/images/avatar-2.webp	2026-12-27 19:15:47.669022+05:30	\N	12	3
36	4	Effortless Bangkok sanctuary	Minutes from historic temples yet remarkably serene. Room service and private pier transfers ran like clockwork.	/static/travel/images/avatar-3.webp	2026-12-27 19:15:47.669026+05:30	\N	12	4
37	5	Golden sunset over the river	Staying near River Kwai, Kanchanaburi was unforgettable — golden-hour views, warm local hospitality and seamless transfers from check-in to checkout.	/static/travel/images/avatar-1.webp	2026-12-27 19:15:47.679595+05:30	\N	13	2
38	5	Warm teak craftsmanship and calm	Every detail feels thoughtfully curated, from the scent of jasmine at check-in to the cinema room and quiet courtyard.	/static/travel/images/avatar-2.webp	2026-12-27 19:15:47.679604+05:30	\N	13	3
39	4	Effortless Bangkok sanctuary	Minutes from historic temples yet remarkably serene. Room service and private pier transfers ran like clockwork.	/static/travel/images/avatar-3.webp	2026-12-27 19:15:47.679607+05:30	\N	13	4
40	5	Golden sunset over the river	Staying near Jomtien, Pattaya was unforgettable — golden-hour views, warm local hospitality and seamless transfers from check-in to checkout.	/static/travel/images/avatar-1.webp	2026-12-27 19:15:47.688344+05:30	\N	14	2
41	5	Warm teak craftsmanship and calm	Every detail feels thoughtfully curated, from the scent of jasmine at check-in to the cinema room and quiet courtyard.	/static/travel/images/avatar-2.webp	2026-12-27 19:15:47.688391+05:30	\N	14	3
42	4	Effortless Bangkok sanctuary	Minutes from historic temples yet remarkably serene. Room service and private pier transfers ran like clockwork.	/static/travel/images/avatar-3.webp	2026-12-27 19:15:47.68844+05:30	\N	14	4
43	5	Golden sunset over the river	Staying near Old Quarter, Hanoi was unforgettable — golden-hour views, warm local hospitality and seamless transfers from check-in to checkout.	/static/travel/images/avatar-1.webp	2026-12-27 19:15:47.698561+05:30	\N	15	2
44	5	Warm teak craftsmanship and calm	Every detail feels thoughtfully curated, from the scent of jasmine at check-in to the cinema room and quiet courtyard.	/static/travel/images/avatar-2.webp	2026-12-27 19:15:47.698569+05:30	\N	15	3
45	4	Effortless Bangkok sanctuary	Minutes from historic temples yet remarkably serene. Room service and private pier transfers ran like clockwork.	/static/travel/images/avatar-3.webp	2026-12-27 19:15:47.698572+05:30	\N	15	4
46	5	Golden sunset over the river	Staying near My Khe, Da Nang was unforgettable — golden-hour views, warm local hospitality and seamless transfers from check-in to checkout.	/static/travel/images/avatar-1.webp	2026-12-27 19:15:47.707415+05:30	\N	16	2
47	5	Warm teak craftsmanship and calm	Every detail feels thoughtfully curated, from the scent of jasmine at check-in to the cinema room and quiet courtyard.	/static/travel/images/avatar-2.webp	2026-12-27 19:15:47.707424+05:30	\N	16	3
48	4	Effortless Bangkok sanctuary	Minutes from historic temples yet remarkably serene. Room service and private pier transfers ran like clockwork.	/static/travel/images/avatar-3.webp	2026-12-27 19:15:47.707426+05:30	\N	16	4
49	5	Golden sunset over the river	Staying near District 1, Ho Chi Minh City was unforgettable — golden-hour views, warm local hospitality and seamless transfers from check-in to checkout.	/static/travel/images/avatar-1.webp	2026-12-27 19:15:47.716601+05:30	\N	17	2
50	5	Warm teak craftsmanship and calm	Every detail feels thoughtfully curated, from the scent of jasmine at check-in to the cinema room and quiet courtyard.	/static/travel/images/avatar-2.webp	2026-12-27 19:15:47.716609+05:30	\N	17	3
51	4	Effortless Bangkok sanctuary	Minutes from historic temples yet remarkably serene. Room service and private pier transfers ran like clockwork.	/static/travel/images/avatar-3.webp	2026-12-27 19:15:47.716612+05:30	\N	17	4
62	5	Warm teak craftsmanship and calm	Every detail feels thoughtfully curated, from the scent of jasmine at check-in to the cinema room and quiet courtyard.	/static/travel/images/avatar-2.webp	2026-12-27 19:15:47.755596+05:30	\N	21	3
63	4	Effortless Bangkok sanctuary	Minutes from historic temples yet remarkably serene. Room service and private pier transfers ran like clockwork.	/static/travel/images/avatar-3.webp	2026-12-27 19:15:47.755599+05:30	\N	21	4
64	5	Golden sunset over the river	Staying near Tiong Bahru, Singapore was unforgettable — golden-hour views, warm local hospitality and seamless transfers from check-in to checkout.	/static/travel/images/avatar-1.webp	2026-12-27 19:15:47.76415+05:30	\N	22	2
65	5	Warm teak craftsmanship and calm	Every detail feels thoughtfully curated, from the scent of jasmine at check-in to the cinema room and quiet courtyard.	/static/travel/images/avatar-2.webp	2026-12-27 19:15:47.764158+05:30	\N	22	3
66	4	Effortless Bangkok sanctuary	Minutes from historic temples yet remarkably serene. Room service and private pier transfers ran like clockwork.	/static/travel/images/avatar-3.webp	2026-12-27 19:15:47.764162+05:30	\N	22	4
67	5	Golden sunset over the river	Staying near Canggu, Bali was unforgettable — golden-hour views, warm local hospitality and seamless transfers from check-in to checkout.	/static/travel/images/avatar-1.webp	2026-12-27 19:15:47.775138+05:30	\N	23	2
68	5	Warm teak craftsmanship and calm	Every detail feels thoughtfully curated, from the scent of jasmine at check-in to the cinema room and quiet courtyard.	/static/travel/images/avatar-2.webp	2026-12-27 19:15:47.775146+05:30	\N	23	3
69	4	Effortless Bangkok sanctuary	Minutes from historic temples yet remarkably serene. Room service and private pier transfers ran like clockwork.	/static/travel/images/avatar-3.webp	2026-12-27 19:15:47.77515+05:30	\N	23	4
\.


--
-- Data for Name: travel_room; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.travel_room (id, name, room_type, price_per_night, max_guests, total_units, bed_config, size_sqm, description, is_active, property_id) FROM stdin;
1	Lantern Teak Sanctuary	villa	1300.00	6	3	1 King Bed + Riverfront Lounge	115	Primary signature residence with private river terrace and curated bar.	t	1
2	Chao Phraya Heritage Suite	suite	1534.00	8	2	2 King Beds · Private Pier Access	165	Expansive multi-room heritage suite with private cinema and butler service.	t	1
3	Lantern Teak Sanctuary	villa	1200.00	6	3	1 King Bed + Riverfront Lounge	115	Primary signature residence with private river terrace and curated bar.	t	2
4	Chao Phraya Heritage Suite	suite	1416.00	8	2	2 King Beds · Private Pier Access	165	Expansive multi-room heritage suite with private cinema and butler service.	t	2
5	Lantern Teak Sanctuary	villa	170.00	4	3	1 King Bed + Riverfront Lounge	115	Primary signature residence with private river terrace and curated bar.	t	3
6	Chao Phraya Heritage Suite	suite	201.00	6	2	2 King Beds · Private Pier Access	165	Expansive multi-room heritage suite with private cinema and butler service.	t	3
7	Lantern Teak Sanctuary	villa	120.00	4	3	1 King Bed + Riverfront Lounge	115	Primary signature residence with private river terrace and curated bar.	t	4
8	Chao Phraya Heritage Suite	suite	142.00	6	2	2 King Beds · Private Pier Access	165	Expansive multi-room heritage suite with private cinema and butler service.	t	4
9	Lantern Teak Sanctuary	villa	70.00	4	3	1 King Bed + Riverfront Lounge	115	Primary signature residence with private river terrace and curated bar.	t	5
10	Chao Phraya Heritage Suite	suite	83.00	6	2	2 King Beds · Private Pier Access	165	Expansive multi-room heritage suite with private cinema and butler service.	t	5
11	Lantern Teak Sanctuary	villa	105.00	4	3	1 King Bed + Riverfront Lounge	115	Primary signature residence with private river terrace and curated bar.	t	6
12	Chao Phraya Heritage Suite	suite	124.00	6	2	2 King Beds · Private Pier Access	165	Expansive multi-room heritage suite with private cinema and butler service.	t	6
13	Lantern Teak Sanctuary	villa	1300.00	8	3	1 King Bed + Riverfront Lounge	115	Primary signature residence with private river terrace and curated bar.	t	7
14	Chao Phraya Heritage Suite	suite	1534.00	10	2	2 King Beds · Private Pier Access	165	Expansive multi-room heritage suite with private cinema and butler service.	t	7
15	Lantern Teak Sanctuary	villa	1200.00	6	3	1 King Bed + Riverfront Lounge	115	Primary signature residence with private river terrace and curated bar.	t	8
16	Chao Phraya Heritage Suite	suite	1416.00	8	2	2 King Beds · Private Pier Access	165	Expansive multi-room heritage suite with private cinema and butler service.	t	8
17	Temple View Teak Sanctuary	villa	210.00	6	3	1 King Bed + Riverfront Lounge	115	Primary signature residence with private river terrace and curated bar.	t	9
18	Chao Phraya Heritage Suite	suite	248.00	8	2	2 King Beds · Private Pier Access	165	Expansive multi-room heritage suite with private cinema and butler service.	t	9
19	Doi View Garden Suite	villa	240.00	6	3	1 King Bed + Riverfront Lounge	115	Primary signature residence with private river terrace and curated bar.	t	10
20	Chao Phraya Heritage Suite	suite	283.00	8	2	2 King Beds · Private Pier Access	165	Expansive multi-room heritage suite with private cinema and butler service.	t	10
21	Shophouse Heritage Suite	villa	180.00	4	3	1 King Bed + Riverfront Lounge	115	Primary signature residence with private river terrace and curated bar.	t	11
22	Chao Phraya Heritage Suite	suite	212.00	6	2	2 King Beds · Private Pier Access	165	Expansive multi-room heritage suite with private cinema and butler service.	t	11
23	Gulf View Beach Suite	villa	320.00	8	3	1 King Bed + Riverfront Lounge	115	Primary signature residence with private river terrace and curated bar.	t	12
24	Chao Phraya Heritage Suite	suite	378.00	10	2	2 King Beds · Private Pier Access	165	Expansive multi-room heritage suite with private cinema and butler service.	t	12
25	River Kwai Terrace Suite	villa	260.00	6	3	1 King Bed + Riverfront Lounge	115	Primary signature residence with private river terrace and curated bar.	t	13
26	Chao Phraya Heritage Suite	suite	307.00	8	2	2 King Beds · Private Pier Access	165	Expansive multi-room heritage suite with private cinema and butler service.	t	13
27	Bay View Sky Suite	villa	150.00	4	3	1 King Bed + Riverfront Lounge	115	Primary signature residence with private river terrace and curated bar.	t	14
28	Chao Phraya Heritage Suite	suite	177.00	6	2	2 King Beds · Private Pier Access	165	Expansive multi-room heritage suite with private cinema and butler service.	t	14
29	Lake View Heritage Room	villa	190.00	4	3	1 King Bed + Riverfront Lounge	115	Primary signature residence with private river terrace and curated bar.	t	15
30	Chao Phraya Heritage Suite	suite	224.00	6	2	2 King Beds · Private Pier Access	165	Expansive multi-room heritage suite with private cinema and butler service.	t	15
31	Beachfront Pool Villa Suite	villa	280.00	8	3	1 King Bed + Riverfront Lounge	115	Primary signature residence with private river terrace and curated bar.	t	16
32	Chao Phraya Heritage Suite	suite	330.00	10	2	2 King Beds · Private Pier Access	165	Expansive multi-room heritage suite with private cinema and butler service.	t	16
33	Skyline Rooftop Suite	villa	170.00	4	3	1 King Bed + Riverfront Lounge	115	Primary signature residence with private river terrace and curated bar.	t	17
34	Chao Phraya Heritage Suite	suite	201.00	6	2	2 King Beds · Private Pier Access	165	Expansive multi-room heritage suite with private cinema and butler service.	t	17
35	Petronas View Sky Suite	villa	160.00	4	3	1 King Bed + Riverfront Lounge	115	Primary signature residence with private river terrace and curated bar.	t	18
36	Chao Phraya Heritage Suite	suite	189.00	6	2	2 King Beds · Private Pier Access	165	Expansive multi-room heritage suite with private cinema and butler service.	t	18
37	Courtyard Heritage Suite	villa	140.00	4	3	1 King Bed + Riverfront Lounge	115	Primary signature residence with private river terrace and curated bar.	t	19
38	Chao Phraya Heritage Suite	suite	165.00	6	2	2 King Beds · Private Pier Access	165	Expansive multi-room heritage suite with private cinema and butler service.	t	19
39	Lantern Market Suite	villa	180.00	4	3	1 King Bed + Riverfront Lounge	115	Primary signature residence with private river terrace and curated bar.	t	20
40	Chao Phraya Heritage Suite	suite	212.00	6	2	2 King Beds · Private Pier Access	165	Expansive multi-room heritage suite with private cinema and butler service.	t	20
41	Harbour View Loft Suite	villa	310.00	4	3	1 King Bed + Riverfront Lounge	115	Primary signature residence with private river terrace and curated bar.	t	21
42	Chao Phraya Heritage Suite	suite	366.00	6	2	2 King Beds · Private Pier Access	165	Expansive multi-room heritage suite with private cinema and butler service.	t	21
43	Garden Courtyard Suite	villa	340.00	6	3	1 King Bed + Riverfront Lounge	115	Primary signature residence with private river terrace and curated bar.	t	22
44	Chao Phraya Heritage Suite	suite	401.00	8	2	2 King Beds · Private Pier Access	165	Expansive multi-room heritage suite with private cinema and butler service.	t	22
45	Rice Terrace Pool Villa	villa	300.00	8	3	1 King Bed + Riverfront Lounge	115	Primary signature residence with private river terrace and curated bar.	t	23
46	Chao Phraya Heritage Suite	suite	354.00	10	2	2 King Beds · Private Pier Access	165	Expansive multi-room heritage suite with private cinema and butler service.	t	23
\.


--
-- Data for Name: travel_userprofile; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.travel_userprofile (id, phone, city, country, bio, avatar_url, preferred_guests, is_host, created_at, updated_at, user_id) FROM stdin;
1		Bangkok	Thailand		/static/travel/images/avatar-2.webp	2	f	2026-12-26 14:40:44.856022+05:30	2026-12-26 14:40:44.85603+05:30	1
3		Bangkok	Thailand		/static/travel/images/avatar-1.webp	2	f	2026-12-26 14:40:45.289657+05:30	2026-12-26 14:40:45.289663+05:30	3
4		Bangkok	Thailand		/static/travel/images/avatar-2.webp	2	f	2026-12-26 14:40:45.496268+05:30	2026-12-26 14:40:45.496274+05:30	4
2		Bangkok	Thailand		/static/travel/images/avatar-3.webp	2	t	2026-12-26 14:40:45.08168+05:30	2026-12-27 19:35:06.273467+05:30	2
\.


--
-- Data for Name: travel_wishlist; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.travel_wishlist (id, created_at, property_id, user_id) FROM stdin;
\.


--
-- Name: auth_group_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.auth_group_id_seq', 1, false);


--
-- Name: auth_group_permissions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.auth_group_permissions_id_seq', 1, false);


--
-- Name: auth_permission_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.auth_permission_id_seq', 52, true);


--
-- Name: auth_user_groups_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.auth_user_groups_id_seq', 1, false);


--
-- Name: auth_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.auth_user_id_seq', 4, true);


--
-- Name: auth_user_user_permissions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.auth_user_user_permissions_id_seq', 1, false);


--
-- Name: django_admin_log_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.django_admin_log_id_seq', 1, false);


--
-- Name: django_content_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.django_content_type_id_seq', 13, true);


--
-- Name: django_migrations_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.django_migrations_id_seq', 22, true);


--
-- Name: travel_booking_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.travel_booking_id_seq', 5, true);


--
-- Name: travel_payment_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.travel_payment_id_seq', 5, true);


--
-- Name: travel_property_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.travel_property_id_seq', 23, true);


--
-- Name: travel_review_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.travel_review_id_seq', 72, true);


--
-- Name: travel_room_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.travel_room_id_seq', 46, true);


--
-- Name: travel_userprofile_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.travel_userprofile_id_seq', 4, true);


--
-- Name: travel_wishlist_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.travel_wishlist_id_seq', 4, true);


--
-- Name: auth_group auth_group_name_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.auth_group
    ADD CONSTRAINT auth_group_name_key UNIQUE (name);


--
-- Name: auth_group_permissions auth_group_permissions_group_id_permission_id_0cd325b0_uniq; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.auth_group_permissions
    ADD CONSTRAINT auth_group_permissions_group_id_permission_id_0cd325b0_uniq UNIQUE (group_id, permission_id);


--
-- Name: auth_group_permissions auth_group_permissions_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.auth_group_permissions
    ADD CONSTRAINT auth_group_permissions_pkey PRIMARY KEY (id);


--
-- Name: auth_group auth_group_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.auth_group
    ADD CONSTRAINT auth_group_pkey PRIMARY KEY (id);


--
-- Name: auth_permission auth_permission_content_type_id_codename_01ab375a_uniq; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.auth_permission
    ADD CONSTRAINT auth_permission_content_type_id_codename_01ab375a_uniq UNIQUE (content_type_id, codename);


--
-- Name: auth_permission auth_permission_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.auth_permission
    ADD CONSTRAINT auth_permission_pkey PRIMARY KEY (id);


--
-- Name: auth_user_groups auth_user_groups_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.auth_user_groups
    ADD CONSTRAINT auth_user_groups_pkey PRIMARY KEY (id);


--
-- Name: auth_user_groups auth_user_groups_user_id_group_id_94350c0c_uniq; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.auth_user_groups
    ADD CONSTRAINT auth_user_groups_user_id_group_id_94350c0c_uniq UNIQUE (user_id, group_id);


--
-- Name: auth_user auth_user_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.auth_user
    ADD CONSTRAINT auth_user_pkey PRIMARY KEY (id);


--
-- Name: auth_user_user_permissions auth_user_user_permissions_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.auth_user_user_permissions
    ADD CONSTRAINT auth_user_user_permissions_pkey PRIMARY KEY (id);


--
-- Name: auth_user_user_permissions auth_user_user_permissions_user_id_permission_id_14a6b632_uniq; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.auth_user_user_permissions
    ADD CONSTRAINT auth_user_user_permissions_user_id_permission_id_14a6b632_uniq UNIQUE (user_id, permission_id);


--
-- Name: auth_user auth_user_username_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.auth_user
    ADD CONSTRAINT auth_user_username_key UNIQUE (username);


--
-- Name: django_admin_log django_admin_log_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.django_admin_log
    ADD CONSTRAINT django_admin_log_pkey PRIMARY KEY (id);


--
-- Name: django_content_type django_content_type_app_label_model_76bd3d3b_uniq; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.django_content_type
    ADD CONSTRAINT django_content_type_app_label_model_76bd3d3b_uniq UNIQUE (app_label, model);


--
-- Name: django_content_type django_content_type_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.django_content_type
    ADD CONSTRAINT django_content_type_pkey PRIMARY KEY (id);


--
-- Name: django_migrations django_migrations_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.django_migrations
    ADD CONSTRAINT django_migrations_pkey PRIMARY KEY (id);


--
-- Name: django_session django_session_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.django_session
    ADD CONSTRAINT django_session_pkey PRIMARY KEY (session_key);


--
-- Name: travel_booking travel_booking_booking_reference_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.travel_booking
    ADD CONSTRAINT travel_booking_booking_reference_key UNIQUE (booking_reference);


--
-- Name: travel_booking travel_booking_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.travel_booking
    ADD CONSTRAINT travel_booking_pkey PRIMARY KEY (id);


--
-- Name: travel_payment travel_payment_booking_id_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.travel_payment
    ADD CONSTRAINT travel_payment_booking_id_key UNIQUE (booking_id);


--
-- Name: travel_payment travel_payment_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.travel_payment
    ADD CONSTRAINT travel_payment_pkey PRIMARY KEY (id);


--
-- Name: travel_payment travel_payment_razorpay_order_id_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.travel_payment
    ADD CONSTRAINT travel_payment_razorpay_order_id_key UNIQUE (razorpay_order_id);


--
-- Name: travel_property travel_property_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.travel_property
    ADD CONSTRAINT travel_property_pkey PRIMARY KEY (id);


--
-- Name: travel_property travel_property_slug_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.travel_property
    ADD CONSTRAINT travel_property_slug_key UNIQUE (slug);


--
-- Name: travel_review travel_review_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.travel_review
    ADD CONSTRAINT travel_review_pkey PRIMARY KEY (id);


--
-- Name: travel_room travel_room_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.travel_room
    ADD CONSTRAINT travel_room_pkey PRIMARY KEY (id);


--
-- Name: travel_userprofile travel_userprofile_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.travel_userprofile
    ADD CONSTRAINT travel_userprofile_pkey PRIMARY KEY (id);


--
-- Name: travel_userprofile travel_userprofile_user_id_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.travel_userprofile
    ADD CONSTRAINT travel_userprofile_user_id_key UNIQUE (user_id);


--
-- Name: travel_wishlist travel_wishlist_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.travel_wishlist
    ADD CONSTRAINT travel_wishlist_pkey PRIMARY KEY (id);


--
-- Name: travel_wishlist travel_wishlist_user_id_property_id_12d3dfdd_uniq; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.travel_wishlist
    ADD CONSTRAINT travel_wishlist_user_id_property_id_12d3dfdd_uniq UNIQUE (user_id, property_id);


--
-- Name: auth_group_name_a6ea08ec_like; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX auth_group_name_a6ea08ec_like ON public.auth_group USING btree (name varchar_pattern_ops);


--
-- Name: auth_group_permissions_group_id_b120cbf9; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX auth_group_permissions_group_id_b120cbf9 ON public.auth_group_permissions USING btree (group_id);


--
-- Name: auth_group_permissions_permission_id_84c5c92e; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX auth_group_permissions_permission_id_84c5c92e ON public.auth_group_permissions USING btree (permission_id);


--
-- Name: auth_permission_content_type_id_2f476e4b; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX auth_permission_content_type_id_2f476e4b ON public.auth_permission USING btree (content_type_id);


--
-- Name: auth_user_groups_group_id_97559544; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX auth_user_groups_group_id_97559544 ON public.auth_user_groups USING btree (group_id);


--
-- Name: auth_user_groups_user_id_6a12ed8b; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX auth_user_groups_user_id_6a12ed8b ON public.auth_user_groups USING btree (user_id);


--
-- Name: auth_user_user_permissions_permission_id_1fbb5f2c; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX auth_user_user_permissions_permission_id_1fbb5f2c ON public.auth_user_user_permissions USING btree (permission_id);


--
-- Name: auth_user_user_permissions_user_id_a95ead1b; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX auth_user_user_permissions_user_id_a95ead1b ON public.auth_user_user_permissions USING btree (user_id);


--
-- Name: auth_user_username_6821ab7c_like; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX auth_user_username_6821ab7c_like ON public.auth_user USING btree (username varchar_pattern_ops);


--
-- Name: django_admin_log_content_type_id_c4bce8eb; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX django_admin_log_content_type_id_c4bce8eb ON public.django_admin_log USING btree (content_type_id);


--
-- Name: django_admin_log_user_id_c564eba6; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX django_admin_log_user_id_c564eba6 ON public.django_admin_log USING btree (user_id);


--
-- Name: django_session_expire_date_a5c62663; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX django_session_expire_date_a5c62663 ON public.django_session USING btree (expire_date);


--
-- Name: django_session_session_key_c0390e0f_like; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX django_session_session_key_c0390e0f_like ON public.django_session USING btree (session_key varchar_pattern_ops);


--
-- Name: travel_book_room_id_526870_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX travel_book_room_id_526870_idx ON public.travel_booking USING btree (room_id, check_in, check_out, status);


--
-- Name: travel_book_user_id_69d77e_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX travel_book_user_id_69d77e_idx ON public.travel_booking USING btree (user_id, status);


--
-- Name: travel_booking_booking_reference_dc06ef84_like; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX travel_booking_booking_reference_dc06ef84_like ON public.travel_booking USING btree (booking_reference varchar_pattern_ops);


--
-- Name: travel_booking_property_id_09f728d3; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX travel_booking_property_id_09f728d3 ON public.travel_booking USING btree (property_id);


--
-- Name: travel_booking_room_id_33d793e7; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX travel_booking_room_id_33d793e7 ON public.travel_booking USING btree (room_id);


--
-- Name: travel_booking_user_id_6ee9dd68; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX travel_booking_user_id_6ee9dd68 ON public.travel_booking USING btree (user_id);


--
-- Name: travel_payment_razorpay_order_id_b29cfd5c_like; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX travel_payment_razorpay_order_id_b29cfd5c_like ON public.travel_payment USING btree (razorpay_order_id varchar_pattern_ops);


--
-- Name: travel_payment_user_id_175568a4; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX travel_payment_user_id_175568a4 ON public.travel_payment USING btree (user_id);


--
-- Name: travel_property_slug_f3f8f4ed_like; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX travel_property_slug_f3f8f4ed_like ON public.travel_property USING btree (slug varchar_pattern_ops);


--
-- Name: travel_review_booking_id_b7fee267; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX travel_review_booking_id_b7fee267 ON public.travel_review USING btree (booking_id);


--
-- Name: travel_review_property_id_492d58f0; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX travel_review_property_id_492d58f0 ON public.travel_review USING btree (property_id);


--
-- Name: travel_review_user_id_a42f7446; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX travel_review_user_id_a42f7446 ON public.travel_review USING btree (user_id);


--
-- Name: travel_room_property_id_c68980d0; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX travel_room_property_id_c68980d0 ON public.travel_room USING btree (property_id);


--
-- Name: travel_wishlist_property_id_472d3d89; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX travel_wishlist_property_id_472d3d89 ON public.travel_wishlist USING btree (property_id);


--
-- Name: travel_wishlist_user_id_63a0c307; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX travel_wishlist_user_id_63a0c307 ON public.travel_wishlist USING btree (user_id);


--
-- Name: auth_group_permissions auth_group_permissio_permission_id_84c5c92e_fk_auth_perm; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.auth_group_permissions
    ADD CONSTRAINT auth_group_permissio_permission_id_84c5c92e_fk_auth_perm FOREIGN KEY (permission_id) REFERENCES public.auth_permission(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: auth_group_permissions auth_group_permissions_group_id_b120cbf9_fk_auth_group_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.auth_group_permissions
    ADD CONSTRAINT auth_group_permissions_group_id_b120cbf9_fk_auth_group_id FOREIGN KEY (group_id) REFERENCES public.auth_group(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: auth_permission auth_permission_content_type_id_2f476e4b_fk_django_co; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.auth_permission
    ADD CONSTRAINT auth_permission_content_type_id_2f476e4b_fk_django_co FOREIGN KEY (content_type_id) REFERENCES public.django_content_type(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: auth_user_groups auth_user_groups_group_id_97559544_fk_auth_group_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.auth_user_groups
    ADD CONSTRAINT auth_user_groups_group_id_97559544_fk_auth_group_id FOREIGN KEY (group_id) REFERENCES public.auth_group(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: auth_user_groups auth_user_groups_user_id_6a12ed8b_fk_auth_user_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.auth_user_groups
    ADD CONSTRAINT auth_user_groups_user_id_6a12ed8b_fk_auth_user_id FOREIGN KEY (user_id) REFERENCES public.auth_user(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: auth_user_user_permissions auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.auth_user_user_permissions
    ADD CONSTRAINT auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm FOREIGN KEY (permission_id) REFERENCES public.auth_permission(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: auth_user_user_permissions auth_user_user_permissions_user_id_a95ead1b_fk_auth_user_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.auth_user_user_permissions
    ADD CONSTRAINT auth_user_user_permissions_user_id_a95ead1b_fk_auth_user_id FOREIGN KEY (user_id) REFERENCES public.auth_user(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: django_admin_log django_admin_log_content_type_id_c4bce8eb_fk_django_co; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.django_admin_log
    ADD CONSTRAINT django_admin_log_content_type_id_c4bce8eb_fk_django_co FOREIGN KEY (content_type_id) REFERENCES public.django_content_type(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: django_admin_log django_admin_log_user_id_c564eba6_fk_auth_user_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.django_admin_log
    ADD CONSTRAINT django_admin_log_user_id_c564eba6_fk_auth_user_id FOREIGN KEY (user_id) REFERENCES public.auth_user(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: travel_booking travel_booking_property_id_09f728d3_fk_travel_property_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.travel_booking
    ADD CONSTRAINT travel_booking_property_id_09f728d3_fk_travel_property_id FOREIGN KEY (property_id) REFERENCES public.travel_property(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: travel_booking travel_booking_room_id_33d793e7_fk_travel_room_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.travel_booking
    ADD CONSTRAINT travel_booking_room_id_33d793e7_fk_travel_room_id FOREIGN KEY (room_id) REFERENCES public.travel_room(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: travel_booking travel_booking_user_id_6ee9dd68_fk_auth_user_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.travel_booking
    ADD CONSTRAINT travel_booking_user_id_6ee9dd68_fk_auth_user_id FOREIGN KEY (user_id) REFERENCES public.auth_user(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: travel_payment travel_payment_booking_id_688af171_fk_travel_booking_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.travel_payment
    ADD CONSTRAINT travel_payment_booking_id_688af171_fk_travel_booking_id FOREIGN KEY (booking_id) REFERENCES public.travel_booking(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: travel_payment travel_payment_user_id_175568a4_fk_auth_user_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.travel_payment
    ADD CONSTRAINT travel_payment_user_id_175568a4_fk_auth_user_id FOREIGN KEY (user_id) REFERENCES public.auth_user(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: travel_review travel_review_booking_id_b7fee267_fk_travel_booking_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.travel_review
    ADD CONSTRAINT travel_review_booking_id_b7fee267_fk_travel_booking_id FOREIGN KEY (booking_id) REFERENCES public.travel_booking(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: travel_review travel_review_property_id_492d58f0_fk_travel_property_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.travel_review
    ADD CONSTRAINT travel_review_property_id_492d58f0_fk_travel_property_id FOREIGN KEY (property_id) REFERENCES public.travel_property(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: travel_review travel_review_user_id_a42f7446_fk_auth_user_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.travel_review
    ADD CONSTRAINT travel_review_user_id_a42f7446_fk_auth_user_id FOREIGN KEY (user_id) REFERENCES public.auth_user(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: travel_room travel_room_property_id_c68980d0_fk_travel_property_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.travel_room
    ADD CONSTRAINT travel_room_property_id_c68980d0_fk_travel_property_id FOREIGN KEY (property_id) REFERENCES public.travel_property(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: travel_userprofile travel_userprofile_user_id_3b8d178d_fk_auth_user_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.travel_userprofile
    ADD CONSTRAINT travel_userprofile_user_id_3b8d178d_fk_auth_user_id FOREIGN KEY (user_id) REFERENCES public.auth_user(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: travel_wishlist travel_wishlist_property_id_472d3d89_fk_travel_property_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.travel_wishlist
    ADD CONSTRAINT travel_wishlist_property_id_472d3d89_fk_travel_property_id FOREIGN KEY (property_id) REFERENCES public.travel_property(id) DEFERRABLE INITIALLY DEFERRED;


--
-- Name: travel_wishlist travel_wishlist_user_id_63a0c307_fk_auth_user_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.travel_wishlist
    ADD CONSTRAINT travel_wishlist_user_id_63a0c307_fk_auth_user_id FOREIGN KEY (user_id) REFERENCES public.auth_user(id) DEFERRABLE INITIALLY DEFERRED;


--
-- PostgreSQL database dump complete
--

\unrestrict YER7hcJ9uhiKmh5RI6lOB72HR4j6dYisNV57ZhHR0FdGrJkWVtDr1Jgm7l0Bk6I

