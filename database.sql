--
-- PostgreSQL database dump
--

\restrict ycIj8PLH78rB67UQyBojIUDhlPh7O09PGIpBUN3KWKFPQc5BGNWeRAQgqxRiiwI

-- Dumped from database version 16.14 (Ubuntu 16.14-0ubuntu0.24.04.1)
-- Dumped by pg_dump version 16.14 (Ubuntu 16.14-0ubuntu0.24.04.1)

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
-- Name: campaigns; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.campaigns (
    id integer NOT NULL,
    client_id integer,
    name character varying(100),
    status character varying(50),
    created_at date
);


ALTER TABLE public.campaigns OWNER TO postgres;

--
-- Name: campaigns_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.campaigns_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.campaigns_id_seq OWNER TO postgres;

--
-- Name: campaigns_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.campaigns_id_seq OWNED BY public.campaigns.id;


--
-- Name: clients; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.clients (
    id integer NOT NULL,
    name character varying(100),
    email character varying(100),
    password character varying(100)
);


ALTER TABLE public.clients OWNER TO postgres;

--
-- Name: clients_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.clients_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.clients_id_seq OWNER TO postgres;

--
-- Name: clients_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.clients_id_seq OWNED BY public.clients.id;


--
-- Name: content_published; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.content_published (
    id integer NOT NULL,
    client_id integer,
    title character varying(100),
    type character varying(50),
    created_at date
);


ALTER TABLE public.content_published OWNER TO postgres;

--
-- Name: content_published_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.content_published_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.content_published_id_seq OWNER TO postgres;

--
-- Name: content_published_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.content_published_id_seq OWNED BY public.content_published.id;


--
-- Name: leads; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.leads (
    id integer NOT NULL,
    client_id integer,
    source character varying(100),
    count integer,
    created_at date
);


ALTER TABLE public.leads OWNER TO postgres;

--
-- Name: leads_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.leads_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.leads_id_seq OWNER TO postgres;

--
-- Name: leads_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.leads_id_seq OWNED BY public.leads.id;


--
-- Name: campaigns id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.campaigns ALTER COLUMN id SET DEFAULT nextval('public.campaigns_id_seq'::regclass);


--
-- Name: clients id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.clients ALTER COLUMN id SET DEFAULT nextval('public.clients_id_seq'::regclass);


--
-- Name: content_published id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.content_published ALTER COLUMN id SET DEFAULT nextval('public.content_published_id_seq'::regclass);


--
-- Name: leads id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.leads ALTER COLUMN id SET DEFAULT nextval('public.leads_id_seq'::regclass);


--
-- Data for Name: campaigns; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.campaigns (id, client_id, name, status, created_at) FROM stdin;
1	1	Summer Sale 2025	completed	2025-01-10
2	1	Brand Awareness Q1	completed	2025-02-15
3	1	Product Launch	active	2025-03-20
4	1	Email Blast April	completed	2025-04-05
5	1	Retargeting May	active	2025-05-01
6	1	Summer Sale 2025	completed	2025-01-10
7	1	Brand Awareness Q1	completed	2025-02-15
8	1	Product Launch	active	2025-03-20
9	1	Email Blast April	completed	2025-04-05
10	1	Retargeting May	active	2025-05-01
\.


--
-- Data for Name: clients; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.clients (id, name, email, password) FROM stdin;
1	Acme Corp	acme@client.com	password123
2	Nova Digital	nova@client.com	password123
3	Acme Corp	acme@client.com	password123
4	Nova Digital	nova@client.com	password123
\.


--
-- Data for Name: content_published; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.content_published (id, client_id, title, type, created_at) FROM stdin;
1	1	Top 10 Marketing Tips	Blog	2025-01-20
2	1	Brand Video Q1	Video	2025-02-10
3	1	Instagram Campaign	Social	2025-03-05
4	1	Newsletter April	Email	2025-04-01
5	1	LinkedIn Article	Blog	2025-05-22
6	1	Top 10 Marketing Tips	Blog	2025-01-20
7	1	Brand Video Q1	Video	2025-02-10
8	1	Instagram Campaign	Social	2025-03-05
9	1	Newsletter April	Email	2025-04-01
10	1	LinkedIn Article	Blog	2025-05-22
\.


--
-- Data for Name: leads; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.leads (id, client_id, source, count, created_at) FROM stdin;
1	1	Facebook	120	2025-01-15
2	1	Google Ads	200	2025-02-20
3	1	Email	85	2025-03-10
4	1	Organic	150	2025-04-12
5	1	Referral	95	2025-05-18
6	1	Facebook	120	2025-01-15
7	1	Google Ads	200	2025-02-20
8	1	Email	85	2025-03-10
9	1	Organic	150	2025-04-12
10	1	Referral	95	2025-05-18
\.


--
-- Name: campaigns_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.campaigns_id_seq', 10, true);


--
-- Name: clients_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.clients_id_seq', 4, true);


--
-- Name: content_published_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.content_published_id_seq', 10, true);


--
-- Name: leads_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.leads_id_seq', 10, true);


--
-- Name: campaigns campaigns_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.campaigns
    ADD CONSTRAINT campaigns_pkey PRIMARY KEY (id);


--
-- Name: clients clients_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.clients
    ADD CONSTRAINT clients_pkey PRIMARY KEY (id);


--
-- Name: content_published content_published_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.content_published
    ADD CONSTRAINT content_published_pkey PRIMARY KEY (id);


--
-- Name: leads leads_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.leads
    ADD CONSTRAINT leads_pkey PRIMARY KEY (id);


--
-- Name: campaigns campaigns_client_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.campaigns
    ADD CONSTRAINT campaigns_client_id_fkey FOREIGN KEY (client_id) REFERENCES public.clients(id);


--
-- Name: content_published content_published_client_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.content_published
    ADD CONSTRAINT content_published_client_id_fkey FOREIGN KEY (client_id) REFERENCES public.clients(id);


--
-- Name: leads leads_client_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.leads
    ADD CONSTRAINT leads_client_id_fkey FOREIGN KEY (client_id) REFERENCES public.clients(id);


--
-- Name: SCHEMA public; Type: ACL; Schema: -; Owner: pg_database_owner
--

GRANT ALL ON SCHEMA public TO demo_user;


--
-- Name: TABLE campaigns; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.campaigns TO demo_user;


--
-- Name: SEQUENCE campaigns_id_seq; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON SEQUENCE public.campaigns_id_seq TO demo_user;


--
-- Name: TABLE clients; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.clients TO demo_user;


--
-- Name: SEQUENCE clients_id_seq; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON SEQUENCE public.clients_id_seq TO demo_user;


--
-- Name: TABLE content_published; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.content_published TO demo_user;


--
-- Name: SEQUENCE content_published_id_seq; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON SEQUENCE public.content_published_id_seq TO demo_user;


--
-- Name: TABLE leads; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON TABLE public.leads TO demo_user;


--
-- Name: SEQUENCE leads_id_seq; Type: ACL; Schema: public; Owner: postgres
--

GRANT ALL ON SEQUENCE public.leads_id_seq TO demo_user;


--
-- PostgreSQL database dump complete
--

\unrestrict ycIj8PLH78rB67UQyBojIUDhlPh7O09PGIpBUN3KWKFPQc5BGNWeRAQgqxRiiwI

