--
-- PostgreSQL database dump
--

\restrict 2ssaGzFesS93SlzIrfZ2Lsyp3A3ga5zM3k3tmCVBd6Yt7Tb1c0pWEZbB6ehQNFe

-- Dumped from database version 18.3
-- Dumped by pg_dump version 18.3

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

SET default_table_access_method = heap;

--
-- Name: attendance; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.attendance (
    id bigint NOT NULL,
    gym_id bigint NOT NULL,
    member_id bigint NOT NULL,
    visit_date date DEFAULT CURRENT_DATE,
    check_in timestamp with time zone DEFAULT now()
);


--
-- Name: attendance_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.attendance ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.attendance_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: gyms; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.gyms (
    id bigint NOT NULL,
    name text NOT NULL
);


--
-- Name: gyms_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.gyms ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.gyms_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: members; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.members (
    id bigint NOT NULL,
    gym_id bigint NOT NULL,
    name text NOT NULL,
    phone text NOT NULL,
    email text,
    created_at timestamp with time zone DEFAULT now(),
    deleted_at timestamp with time zone,
    trainer_id bigint
);


--
-- Name: members_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.members ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.members_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: payments; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.payments (
    id bigint NOT NULL,
    gym_id bigint NOT NULL,
    subscription_id bigint NOT NULL,
    amount numeric(12,2) NOT NULL,
    method text NOT NULL,
    paid_at timestamp with time zone DEFAULT now(),
    CONSTRAINT payments_amount_check CHECK ((amount > (0)::numeric)),
    CONSTRAINT payments_method_check CHECK ((method = ANY (ARRAY['Cash'::text, 'UPI'::text, 'Card'::text])))
);


--
-- Name: payments_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.payments ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.payments_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: plans; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.plans (
    id bigint NOT NULL,
    gym_id bigint NOT NULL,
    name text NOT NULL,
    duration_days integer NOT NULL,
    price numeric(12,2) NOT NULL,
    CONSTRAINT plans_duration_days_check CHECK ((duration_days > 0)),
    CONSTRAINT plans_price_check CHECK ((price >= (0)::numeric))
);


--
-- Name: plans_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.plans ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.plans_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: subscriptions; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.subscriptions (
    id bigint NOT NULL,
    gym_id bigint NOT NULL,
    member_id bigint NOT NULL,
    plan_id bigint NOT NULL,
    start_date date NOT NULL,
    end_date date NOT NULL,
    price numeric(12,2) NOT NULL,
    CONSTRAINT subscriptions_check CHECK ((end_date > start_date)),
    CONSTRAINT subscriptions_price_check CHECK ((price >= (0)::numeric))
);


--
-- Name: subscriptions_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.subscriptions ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.subscriptions_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: trainers; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.trainers (
    id bigint NOT NULL,
    gym_id bigint NOT NULL,
    name text NOT NULL,
    phone text NOT NULL,
    specialization text NOT NULL,
    active boolean DEFAULT true NOT NULL
);


--
-- Name: trainers_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.trainers ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.trainers_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: users; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.users (
    id bigint NOT NULL,
    gym_id bigint NOT NULL,
    email text NOT NULL,
    password_hash text NOT NULL,
    role text DEFAULT 'owner'::text NOT NULL,
    active boolean DEFAULT true NOT NULL,
    CONSTRAINT users_role_check CHECK ((role = ANY (ARRAY['owner'::text, 'manager'::text, 'receptionist'::text, 'trainer'::text])))
);


--
-- Name: users_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.users ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.users_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Data for Name: attendance; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.attendance (id, gym_id, member_id, visit_date, check_in) FROM stdin;
1	1	1	2026-12-08	2026-12-08 20:48:03.291803+05:30
4	1	2	2026-12-09	2026-12-09 22:26:01.93306+05:30
5	1	3	2026-12-10	2026-12-10 22:57:36.05744+05:30
6	1	2	2026-12-10	2026-12-10 22:57:39.353027+05:30
\.


--
-- Data for Name: gyms; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.gyms (id, name) FROM stdin;
1	xyz
2	new
\.


--
-- Data for Name: members; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.members (id, gym_id, name, phone, email, created_at, deleted_at, trainer_id) FROM stdin;
1	1	Adarsh Sahu (yaar adarsh)	6393521586	addudx@gmail.com	2026-12-08 20:45:34.141942+05:30	2026-12-09 22:21:22.373133+05:30	\N
2	1	Rishi	8090509318	adarshsahu1310@gmail.com	2026-12-08 20:49:06.283057+05:30	\N	1
3	1	Harshit Sahu	7652037644	harshitsahu@gmail.com	2026-12-10 22:53:35.325189+05:30	\N	2
\.


--
-- Data for Name: payments; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.payments (id, gym_id, subscription_id, amount, method, paid_at) FROM stdin;
1	1	1	2000.00	UPI	2026-12-08 20:47:51.180278+05:30
2	1	2	3000.00	Cash	2026-12-09 22:25:34.512369+05:30
3	1	3	5000.00	Cash	2026-12-10 22:57:28.943251+05:30
\.


--
-- Data for Name: plans; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.plans (id, gym_id, name, duration_days, price) FROM stdin;
2	1	Yearly	365	10000.00
3	1	6-Months	180	5500.00
1	1	Monthly	90	1000.00
\.


--
-- Data for Name: subscriptions; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.subscriptions (id, gym_id, member_id, plan_id, start_date, end_date, price) FROM stdin;
1	1	1	1	2026-12-08	2027-03-08	3000.00
2	1	2	1	2026-12-09	2027-03-09	3000.00
3	1	3	2	2026-12-10	2027-12-10	10000.00
\.


--
-- Data for Name: trainers; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.trainers (id, gym_id, name, phone, specialization, active) FROM stdin;
1	1	Ayush	1234567890	Full Body	t
2	1	Ashwin	9876543210	Back Body	t
\.


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.users (id, gym_id, email, password_hash, role, active) FROM stdin;
1	1	addudx@gmail.com	$2b$12$Y9TO3jt/h/DsL2Clsv0oI.M4NXWUvAuFuxZtUNgFCefotEOMa0cA2	owner	t
2	2	xyz@gmail.com	$2b$12$mOnByc48.ejIhhFDZC2d4.NYssemp5dktzt6tF5SvYLYUO5d6/tbC	owner	t
4	1	reception@gmail.com	$2b$12$XKtacg3o5dEH2WysyCKMburDDyoQ7xK2QVVXq/Hqla28WniQUtiBS	receptionist	t
3	1	staff@gmail.com	$2b$12$NAKAe6L6ho0t26KLd2X5c.CpDcAAReb5/3A0DMqnS5421bKmfwOmm	manager	f
\.


--
-- Name: attendance_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.attendance_id_seq', 7, true);


--
-- Name: gyms_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.gyms_id_seq', 2, true);


--
-- Name: members_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.members_id_seq', 3, true);


--
-- Name: payments_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.payments_id_seq', 3, true);


--
-- Name: plans_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.plans_id_seq', 3, true);


--
-- Name: subscriptions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.subscriptions_id_seq', 3, true);


--
-- Name: trainers_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.trainers_id_seq', 2, true);


--
-- Name: users_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.users_id_seq', 4, true);


--
-- Name: attendance attendance_gym_id_member_id_visit_date_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.attendance
    ADD CONSTRAINT attendance_gym_id_member_id_visit_date_key UNIQUE (gym_id, member_id, visit_date);


--
-- Name: attendance attendance_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.attendance
    ADD CONSTRAINT attendance_pkey PRIMARY KEY (id);


--
-- Name: gyms gyms_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.gyms
    ADD CONSTRAINT gyms_pkey PRIMARY KEY (id);


--
-- Name: members members_gym_id_id_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.members
    ADD CONSTRAINT members_gym_id_id_key UNIQUE (gym_id, id);


--
-- Name: members members_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.members
    ADD CONSTRAINT members_pkey PRIMARY KEY (id);


--
-- Name: payments payments_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.payments
    ADD CONSTRAINT payments_pkey PRIMARY KEY (id);


--
-- Name: plans plans_gym_id_id_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.plans
    ADD CONSTRAINT plans_gym_id_id_key UNIQUE (gym_id, id);


--
-- Name: plans plans_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.plans
    ADD CONSTRAINT plans_pkey PRIMARY KEY (id);


--
-- Name: subscriptions subscriptions_gym_id_id_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.subscriptions
    ADD CONSTRAINT subscriptions_gym_id_id_key UNIQUE (gym_id, id);


--
-- Name: subscriptions subscriptions_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.subscriptions
    ADD CONSTRAINT subscriptions_pkey PRIMARY KEY (id);


--
-- Name: trainers trainers_gym_id_id_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.trainers
    ADD CONSTRAINT trainers_gym_id_id_key UNIQUE (gym_id, id);


--
-- Name: trainers trainers_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.trainers
    ADD CONSTRAINT trainers_pkey PRIMARY KEY (id);


--
-- Name: users users_email_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_email_key UNIQUE (email);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- Name: payments_gym_id_paid_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX payments_gym_id_paid_at_idx ON public.payments USING btree (gym_id, paid_at);


--
-- Name: subscriptions_gym_id_end_date_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX subscriptions_gym_id_end_date_idx ON public.subscriptions USING btree (gym_id, end_date);


--
-- Name: attendance attendance_gym_id_member_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.attendance
    ADD CONSTRAINT attendance_gym_id_member_id_fkey FOREIGN KEY (gym_id, member_id) REFERENCES public.members(gym_id, id);


--
-- Name: members members_gym_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.members
    ADD CONSTRAINT members_gym_id_fkey FOREIGN KEY (gym_id) REFERENCES public.gyms(id);


--
-- Name: members members_trainer_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.members
    ADD CONSTRAINT members_trainer_fk FOREIGN KEY (gym_id, trainer_id) REFERENCES public.trainers(gym_id, id);


--
-- Name: payments payments_gym_id_subscription_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.payments
    ADD CONSTRAINT payments_gym_id_subscription_id_fkey FOREIGN KEY (gym_id, subscription_id) REFERENCES public.subscriptions(gym_id, id);


--
-- Name: plans plans_gym_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.plans
    ADD CONSTRAINT plans_gym_id_fkey FOREIGN KEY (gym_id) REFERENCES public.gyms(id);


--
-- Name: subscriptions subscriptions_gym_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.subscriptions
    ADD CONSTRAINT subscriptions_gym_id_fkey FOREIGN KEY (gym_id) REFERENCES public.gyms(id);


--
-- Name: subscriptions subscriptions_gym_id_member_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.subscriptions
    ADD CONSTRAINT subscriptions_gym_id_member_id_fkey FOREIGN KEY (gym_id, member_id) REFERENCES public.members(gym_id, id);


--
-- Name: subscriptions subscriptions_gym_id_plan_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.subscriptions
    ADD CONSTRAINT subscriptions_gym_id_plan_id_fkey FOREIGN KEY (gym_id, plan_id) REFERENCES public.plans(gym_id, id);


--
-- Name: trainers trainers_gym_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.trainers
    ADD CONSTRAINT trainers_gym_id_fkey FOREIGN KEY (gym_id) REFERENCES public.gyms(id);


--
-- Name: users users_gym_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_gym_id_fkey FOREIGN KEY (gym_id) REFERENCES public.gyms(id);


--
-- PostgreSQL database dump complete
--

\unrestrict 2ssaGzFesS93SlzIrfZ2Lsyp3A3ga5zM3k3tmCVBd6Yt7Tb1c0pWEZbB6ehQNFe

