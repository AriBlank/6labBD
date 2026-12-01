--
-- PostgreSQL database dump
--

\restrict Xb6TqiYzewcPP1zzfCUtTZHckZM7aRVBtgvy5BiYYK4HblicrcoAkfbtvAgbEf1

-- Dumped from database version 18.6 (Debian 18.6-1.pgdg13+2)
-- Dumped by pg_dump version 18.6 (Debian 18.6-1.pgdg13+2)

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

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: _prisma_migrations; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public._prisma_migrations (
    id character varying(36) NOT NULL,
    checksum character varying(64) NOT NULL,
    finished_at timestamp with time zone,
    migration_name character varying(255) NOT NULL,
    logs text,
    rolled_back_at timestamp with time zone,
    started_at timestamp with time zone DEFAULT now() NOT NULL,
    applied_steps_count integer DEFAULT 0 NOT NULL
);


ALTER TABLE public._prisma_migrations OWNER TO postgres;

--
-- Name: customer; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.customer (
    customerid integer NOT NULL,
    customerfirstname character varying(100) CONSTRAINT customer_customername_not_null NOT NULL,
    customerphone character varying(30) NOT NULL,
    customeremail character varying(150) NOT NULL,
    customerpassword character varying(250) NOT NULL,
    customerlastname character varying(100) DEFAULT ''::character varying NOT NULL
);


ALTER TABLE public.customer OWNER TO postgres;

--
-- Name: customer_customerid_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.customer_customerid_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.customer_customerid_seq OWNER TO postgres;

--
-- Name: customer_customerid_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.customer_customerid_seq OWNED BY public.customer.customerid;


--
-- Name: good; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.good (
    goodid integer NOT NULL,
    goodname character varying(150) NOT NULL,
    goodprice bigint NOT NULL,
    goodstatus character varying(50) DEFAULT 'In Stock'::character varying NOT NULL,
    gooddescription text,
    goodquantity integer NOT NULL,
    CONSTRAINT good_goodprice_check CHECK ((goodprice > 0)),
    CONSTRAINT good_goodquantity_check CHECK ((goodquantity >= 0)),
    CONSTRAINT good_goodstatus_check CHECK (((goodstatus)::text = ANY ((ARRAY['In Stock'::character varying, 'Out of Stock'::character varying, 'Discontinued'::character varying])::text[])))
);


ALTER TABLE public.good OWNER TO postgres;

--
-- Name: good_goodid_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.good_goodid_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.good_goodid_seq OWNER TO postgres;

--
-- Name: good_goodid_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.good_goodid_seq OWNED BY public.good.goodid;


--
-- Name: order; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."order" (
    orderid integer NOT NULL,
    customerid integer NOT NULL,
    orderdeliveryplace character varying(255) NOT NULL,
    postcode character varying(20) DEFAULT ''::character varying NOT NULL
);


ALTER TABLE public."order" OWNER TO postgres;

--
-- Name: order_orderid_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.order_orderid_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.order_orderid_seq OWNER TO postgres;

--
-- Name: order_orderid_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.order_orderid_seq OWNED BY public."order".orderid;


--
-- Name: orderitem; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.orderitem (
    orderid integer NOT NULL,
    goodid integer NOT NULL,
    quantity integer NOT NULL,
    priceatpurchase bigint NOT NULL,
    CONSTRAINT orderitem_priceatpurchase_check CHECK ((priceatpurchase > 0)),
    CONSTRAINT orderitem_quantity_check CHECK ((quantity >= 0))
);


ALTER TABLE public.orderitem OWNER TO postgres;

--
-- Name: payment; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.payment (
    paymentid integer NOT NULL,
    orderid integer NOT NULL,
    paymentprice bigint NOT NULL,
    paymentdate date DEFAULT CURRENT_DATE NOT NULL,
    paymentmethod character varying(50) NOT NULL,
    paymentstatus character varying(50) NOT NULL,
    CONSTRAINT payment_paymentmethod_check CHECK (((paymentmethod)::text = ANY ((ARRAY['Card'::character varying, 'Cash'::character varying, 'Paypal'::character varying, 'ApplePay'::character varying, 'GooglePay'::character varying])::text[]))),
    CONSTRAINT payment_paymentprice_check CHECK ((paymentprice >= 0)),
    CONSTRAINT payment_paymentstatus_check CHECK (((paymentstatus)::text = ANY ((ARRAY['Unpaid'::character varying, 'Paid'::character varying])::text[])))
);


ALTER TABLE public.payment OWNER TO postgres;

--
-- Name: payment_paymentid_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.payment_paymentid_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.payment_paymentid_seq OWNER TO postgres;

--
-- Name: payment_paymentid_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.payment_paymentid_seq OWNED BY public.payment.paymentid;


--
-- Name: review; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.review (
    customerid integer NOT NULL,
    goodid integer NOT NULL,
    reviewtext text,
    reviewgrade integer,
    CONSTRAINT review_reviewgrade_check CHECK (((reviewgrade >= 1) AND (reviewgrade <= 5)))
);


ALTER TABLE public.review OWNER TO postgres;

--
-- Name: customer customerid; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.customer ALTER COLUMN customerid SET DEFAULT nextval('public.customer_customerid_seq'::regclass);


--
-- Name: good goodid; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.good ALTER COLUMN goodid SET DEFAULT nextval('public.good_goodid_seq'::regclass);


--
-- Name: order orderid; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."order" ALTER COLUMN orderid SET DEFAULT nextval('public.order_orderid_seq'::regclass);


--
-- Name: payment paymentid; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.payment ALTER COLUMN paymentid SET DEFAULT nextval('public.payment_paymentid_seq'::regclass);


--
-- Data for Name: _prisma_migrations; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public._prisma_migrations (id, checksum, finished_at, migration_name, logs, rolled_back_at, started_at, applied_steps_count) FROM stdin;
6b523f4f-eefb-48de-8867-b4be08ea8787	e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855	2026-12-01 20:46:21.90311+00	0_init		\N	2026-12-01 20:46:21.90311+00	0
\.


--
-- Data for Name: customer; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.customer (customerid, customerfirstname, customerphone, customeremail, customerpassword, customerlastname) FROM stdin;
1	Alice	+380501112233	alice@example.com	pass123	Johnson
2	Bob	+380502223344	bob@example.com	pass456	Smith
3	Carol	+380503334455	carol@example.com	pass789	Williams
4	David	+380504445566	david@example.com	pass000	Brown
5	Rin	+380991234567	rin@example.com	securepass123	Davis
\.


--
-- Data for Name: good; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.good (goodid, goodname, goodprice, goodstatus, gooddescription, goodquantity) FROM stdin;
2	Ноутбук	20250	In Stock	Потужний ноутбук	5
3	Книга SQL	365	In Stock	Посібник для початківців	20
4	Футболка	284	Out of Stock	Зручна футболка	0
1	Смартфон	10935	In Stock	Сучасний смартфон	10
7	Мікрофон	13770	In Stock	Динамічний мікрофон	10
\.


--
-- Data for Name: order; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."order" (orderid, customerid, orderdeliveryplace, postcode) FROM stdin;
1	1	Ukraine	01001
2	1	Ukraine	01001
3	2	Ukraine	79008
6	5	Ukraine	10014
7	1	Київ, Хрещатик 1	
\.


--
-- Data for Name: orderitem; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.orderitem (orderid, goodid, quantity, priceatpurchase) FROM stdin;
1	1	1	15000
2	3	1	450
3	2	2	25000
3	4	2	350
6	1	1	20000
7	2	4	25000
\.


--
-- Data for Name: payment; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.payment (paymentid, orderid, paymentprice, paymentdate, paymentmethod, paymentstatus) FROM stdin;
1	1	15000	2026-10-01	Card	Paid
2	2	450	2026-10-01	Cash	Paid
3	3	25000	2026-10-01	Card	Unpaid
\.


--
-- Data for Name: review; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.review (customerid, goodid, reviewtext, reviewgrade) FROM stdin;
1	1	Чудовий смартфон!	5
2	2	Ноутбук швидкий.	5
\.


--
-- Name: customer_customerid_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.customer_customerid_seq', 5, true);


--
-- Name: good_goodid_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.good_goodid_seq', 7, true);


--
-- Name: order_orderid_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.order_orderid_seq', 7, true);


--
-- Name: payment_paymentid_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.payment_paymentid_seq', 3, true);


--
-- Name: _prisma_migrations _prisma_migrations_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public._prisma_migrations
    ADD CONSTRAINT _prisma_migrations_pkey PRIMARY KEY (id);


--
-- Name: customer customer_customeremail_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.customer
    ADD CONSTRAINT customer_customeremail_key UNIQUE (customeremail);


--
-- Name: customer customer_customerphone_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.customer
    ADD CONSTRAINT customer_customerphone_key UNIQUE (customerphone);


--
-- Name: customer customer_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.customer
    ADD CONSTRAINT customer_pkey PRIMARY KEY (customerid);


--
-- Name: good good_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.good
    ADD CONSTRAINT good_pkey PRIMARY KEY (goodid);


--
-- Name: order order_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."order"
    ADD CONSTRAINT order_pkey PRIMARY KEY (orderid);


--
-- Name: orderitem orderitem_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orderitem
    ADD CONSTRAINT orderitem_pkey PRIMARY KEY (orderid, goodid);


--
-- Name: payment payment_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.payment
    ADD CONSTRAINT payment_pkey PRIMARY KEY (paymentid);


--
-- Name: review review_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.review
    ADD CONSTRAINT review_pkey PRIMARY KEY (customerid, goodid);


--
-- Name: order order_customerid_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."order"
    ADD CONSTRAINT order_customerid_fkey FOREIGN KEY (customerid) REFERENCES public.customer(customerid);


--
-- Name: orderitem orderitem_goodid_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orderitem
    ADD CONSTRAINT orderitem_goodid_fkey FOREIGN KEY (goodid) REFERENCES public.good(goodid);


--
-- Name: orderitem orderitem_orderid_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orderitem
    ADD CONSTRAINT orderitem_orderid_fkey FOREIGN KEY (orderid) REFERENCES public."order"(orderid);


--
-- Name: payment payment_orderid_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.payment
    ADD CONSTRAINT payment_orderid_fkey FOREIGN KEY (orderid) REFERENCES public."order"(orderid);


--
-- Name: review review_customerid_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.review
    ADD CONSTRAINT review_customerid_fkey FOREIGN KEY (customerid) REFERENCES public.customer(customerid);


--
-- Name: review review_goodid_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.review
    ADD CONSTRAINT review_goodid_fkey FOREIGN KEY (goodid) REFERENCES public.good(goodid);


--
-- PostgreSQL database dump complete
--

\unrestrict Xb6TqiYzewcPP1zzfCUtTZHckZM7aRVBtgvy5BiYYK4HblicrcoAkfbtvAgbEf1

