--
-- PostgreSQL database dump
--

\restrict VajP6tmBgXUafyhLdjdCttP4Cv3TR0PjrUYpeEngL8sqQVp30oH9JSJy5S398Hg

-- Dumped from database version 18.4
-- Dumped by pg_dump version 18.4

-- Started on 2026-06-18 18:03:04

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
-- TOC entry 220 (class 1259 OID 17367)
-- Name: categories; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.categories (
    category_id integer NOT NULL,
    category_name text NOT NULL
);


ALTER TABLE public.categories OWNER TO postgres;

--
-- TOC entry 222 (class 1259 OID 17385)
-- Name: manufacturers; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.manufacturers (
    manufacturer_id integer NOT NULL,
    manufacturer_name text NOT NULL
);


ALTER TABLE public.manufacturers OWNER TO postgres;

--
-- TOC entry 224 (class 1259 OID 17403)
-- Name: order_statuses; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.order_statuses (
    status_id integer NOT NULL,
    status_name text NOT NULL
);


ALTER TABLE public.order_statuses OWNER TO postgres;

--
-- TOC entry 228 (class 1259 OID 17472)
-- Name: orders; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.orders (
    order_id integer NOT NULL,
    creation_date date NOT NULL,
    delivery_date date NOT NULL,
    point_id integer,
    user_id integer,
    code integer NOT NULL,
    status_id integer
);


ALTER TABLE public.orders OWNER TO postgres;

--
-- TOC entry 229 (class 1259 OID 17496)
-- Name: orders_items; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.orders_items (
    item_id integer NOT NULL,
    order_id integer,
    article text,
    quantity integer NOT NULL
);


ALTER TABLE public.orders_items OWNER TO postgres;

--
-- TOC entry 225 (class 1259 OID 17412)
-- Name: pickup_points; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.pickup_points (
    point_id integer NOT NULL,
    post_index text,
    city text,
    street text,
    house_num text
);


ALTER TABLE public.pickup_points OWNER TO postgres;

--
-- TOC entry 227 (class 1259 OID 17440)
-- Name: products; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.products (
    article text NOT NULL,
    name text NOT NULL,
    unit_id integer,
    price numeric(10,2) NOT NULL,
    supplier_id integer,
    manufacturer_id integer,
    category_id integer,
    discount integer DEFAULT 0,
    stock_quantity integer DEFAULT 0,
    description text,
    photo text
);


ALTER TABLE public.products OWNER TO postgres;

--
-- TOC entry 219 (class 1259 OID 17358)
-- Name: roles; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.roles (
    role_id integer NOT NULL,
    role_name text NOT NULL
);


ALTER TABLE public.roles OWNER TO postgres;

--
-- TOC entry 221 (class 1259 OID 17376)
-- Name: suppliers; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.suppliers (
    supplier_id integer NOT NULL,
    supplier_name text NOT NULL
);


ALTER TABLE public.suppliers OWNER TO postgres;

--
-- TOC entry 223 (class 1259 OID 17394)
-- Name: units; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.units (
    unit_id integer NOT NULL,
    unit_name text NOT NULL
);


ALTER TABLE public.units OWNER TO postgres;

--
-- TOC entry 226 (class 1259 OID 17420)
-- Name: users; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.users (
    user_id integer NOT NULL,
    surname text NOT NULL,
    name text NOT NULL,
    patronymic text NOT NULL,
    login text NOT NULL,
    password text NOT NULL,
    role_id integer
);


ALTER TABLE public.users OWNER TO postgres;

--
-- TOC entry 5079 (class 0 OID 17367)
-- Dependencies: 220
-- Data for Name: categories; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.categories (category_id, category_name) FROM stdin;
1	Общестроительные материалы
2	Стеновые и фасадные материалы
3	Сухие строительные смеси и гидроизоляция
4	Ручной инструмент
5	Защита лица, глаз, головы
\.


--
-- TOC entry 5081 (class 0 OID 17385)
-- Dependencies: 222
-- Data for Name: manufacturers; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.manufacturers (manufacturer_id, manufacturer_name) FROM stdin;
1	М500
2	Изостронг
3	Knauf
4	MixMaster
5	ЛСР
6	ВОЛМА
7	Vinylon
8	Павловский завод 
9	Weber
10	Hesler
11	Armero
12	Wenzo Roma
13	KILIMGRIN
14	Исток
15	RUIZ
16	Husqvarna
17	Delta
\.


--
-- TOC entry 5083 (class 0 OID 17403)
-- Dependencies: 224
-- Data for Name: order_statuses; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.order_statuses (status_id, status_name) FROM stdin;
1	Новый 
2	Завершен
\.


--
-- TOC entry 5087 (class 0 OID 17472)
-- Dependencies: 228
-- Data for Name: orders; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.orders (order_id, creation_date, delivery_date, point_id, user_id, code, status_id) FROM stdin;
1	2025-02-27	2025-04-20	1	7	901	2
2	2024-09-28	2025-04-21	11	8	902	2
3	2025-03-21	2025-04-22	2	9	903	2
4	2025-02-20	2025-04-23	11	10	904	2
5	2025-03-17	2025-04-24	2	7	905	2
6	2025-03-01	2025-04-25	15	8	906	2
7	2025-02-28	2025-04-26	3	9	907	2
8	2025-03-31	2025-04-27	19	10	908	1
9	2025-04-02	2025-04-28	5	9	909	1
10	2025-04-03	2025-04-29	19	10	910	1
\.


--
-- TOC entry 5088 (class 0 OID 17496)
-- Dependencies: 229
-- Data for Name: orders_items; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.orders_items (item_id, order_id, article, quantity) FROM stdin;
1	1	PMEZMH	2
2	2	JVL42J	1
3	3	3XBOTN	10
4	4	S72AM3	5
5	5	MIO8YV	2
6	6	ZR70B4	1
7	7	LQ48MW	10
8	8	M26EXW	5
9	9	ASPXSG	5
10	10	4WZEOT	5
11	1	BPV4MM	2
12	2	F895RB	1
13	3	3L7RCZ	10
14	4	2G3280	4
15	5	UER2QD	2
16	6	LPDDM4	1
17	7	O43COU	10
18	8	K0YACK	4
19	9	ZKQ5FF	1
20	10	4JR1HN	5
\.


--
-- TOC entry 5084 (class 0 OID 17412)
-- Dependencies: 225
-- Data for Name: pickup_points; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.pickup_points (point_id, post_index, city, street, house_num) FROM stdin;
1	420151	Лесной	Вишневая	32
2	125061	Лесной	Подгорная	8
3	630370	Лесной	Шоссейная	24
4	400562	Лесной	Зеленая	32
5	614510	Лесной	Маяковского	47
6	410542	Лесной	Светлая	46
7	620839	Лесной	Цветочная	8
8	443890	Лесной	Коммунистическая	1
9	603379	Лесной	Спортивная	46
10	603721	Лесной	Гоголя	41
11	410172	Лесной	Северная	13
12	614611	Лесной	Молодежная	50
13	454311	Лесной	Новая	19
14	660007	Лесной	Октябрьская	19
15	603036	Лесной	Садовая	4
16	394060	Лесной	Фрунзе	43
17	410661	Лесной	Школьная	50
18	625590	Лесной	Коммунистическая	20
19	625683	Лесной	8 Марта	\N
20	450983	Лесной	Комсомольская	26
21	394782	Лесной	Чехова	3
22	603002	Лесной	Дзержинского	28
23	450558	Лесной	Набережная	30
24	344288	Лесной	Чехова	1
25	614164	Лесной	Степная	30
26	394242	Лесной	Коммунистическая	43
27	660540	Лесной	Солнечная	25
28	125837	Лесной	Шоссейная	40
29	125703	Лесной	Партизанская	49
30	625283	Лесной	Победы	46
31	614753	Лесной	Полевая	35
32	426030	Лесной	Маяковского	44
33	450375	Лесной	Клубная	44
34	625560	Лесной	Некрасова	12
35	630201	Лесной	Комсомольская	17
36	190949	Лесной	Мичурина	26
\.


--
-- TOC entry 5086 (class 0 OID 17440)
-- Dependencies: 227
-- Data for Name: products; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.products (article, name, unit_id, price, supplier_id, manufacturer_id, category_id, discount, stock_quantity, description, photo) FROM stdin;
PMEZMH	Цемент	1	440.00	1	1	1	8	34	Цемент Евроцемент М500 Д0 ЦЕМ I 42,5 50 кг	Res/PMEZMH.jpg
BPV4MM	Пленка техническая	1	8.00	2	2	1	8	2	Пленка техническая полиэтиленовая Изостронг 60 мк 3 м рукав 1,5 м, пог.м	Res/BPV4MM.jpg
JVL42J	Пленка техническая	1	13.00	2	2	1	4	34	Пленка техническая полиэтиленовая Изостронг 100 мк 3 м рукав 1,5 м, пог.м	Res/JVL42J.jpg
F895RB	Песок строительный	1	102.00	3	3	1	6	7	Песок строительный 50 кг	Res/F895RB.jpg
3XBOTN	Керамзит фракция	1	110.00	4	4	1	5	21	Керамзит фракция 10-20 мм 0,05 куб.м	Res/3XBOTN.jpg
3L7RCZ	Газобетон	1	7400.00	5	5	2	2	20	Газобетон ЛСР 100х250х625 мм D400	Res/3L7RCZ.jpg
S72AM3	Пазогребневая плита 	1	500.00	6	6	2	5	35	Пазогребневая плита ВОЛМА Гидро 667х500х80 мм полнотелая	Res/S72AM3.jpg
2G3280	Угол наружный	1	795.00	7	7	2	9	20	Угол наружный Vinylon 3050 мм серо-голубой	Res/2G3280.jpg
MIO8YV	Кирпич	1	30.00	6	6	2	9	31	Кирпич рядовой Боровичи полнотелый М150 250х120х65 мм 1NF	Res/MIO8YV.jpg
UER2QD	Скоба для пазогребневой плиты	1	25.00	3	3	2	8	27	Скоба для пазогребневой плиты Knauf С1 120х100 мм	Res/UER2QD.jpg
ZR70B4	Кирпич	1	16.00	8	8	2	3	0	Кирпич рядовой силикатный Павловский завод полнотелый М200 250х120х65 мм 1NF	\N
LPDDM4	Штукатурка гипсовая	1	500.00	3	3	3	6	38	Штукатурка гипсовая Knauf Ротбанд 30 кг	\N
LQ48MW	Штукатурка гипсовая	1	462.00	9	9	3	6	33	Штукатурка гипсовая Knauf МП-75 машинная 30 кг	\N
O43COU	Шпаклевка	1	750.00	6	6	3	1	16	Шпаклевка полимерная Weber.vetonit LR + для сухих помещений белая 20 кг	\N
M26EXW	Клей для плитки, керамогранита и камня	1	340.00	3	3	3	8	0	Клей для плитки, керамогранита и камня Крепс Усиленный серый (класс С1) 25 кг	\N
K0YACK	Смесь цементно-песчаная	1	160.00	4	4	3	8	19	Смесь цементно-песчаная (ЦПС) 300 по ТУ MixMaster Универсал 25 кг	\N
ASPXSG	Ровнитель	1	711.00	9	9	3	10	20	Ровнитель (наливной пол) финишный Weber.vetonit 4100 самовыравнивающийся высокопрочный 20 кг	\N
ZKQ5FF	Лезвие для ножа 	1	65.00	10	10	4	6	6	Лезвие для ножа Hesler 18 мм прямое (10 шт.)	\N
4WZEOT	Лезвие для ножа 	1	110.00	11	11	4	6	17	Лезвие для ножа Armero 18 мм прямое (10 шт.)	\N
4JR1HN	Шпатель	1	26.00	10	10	4	6	7	Шпатель малярный 100 мм с пластиковой ручкой	\N
Z3XFSP	Нож строительный 	1	63.00	10	10	4	8	5	Нож строительный Hesler 18 мм с ломающимся лезвием пластиковый корпус	\N
I6MH89	Валик	1	326.00	12	12	4	12	3	Валик Wenzo Roma полиакрил 250 мм ворс 18 мм для красок грунтов и антисептиков на водной основе с рукояткой	\N
83M5ME	Кисть	1	122.00	11	11	4	9	26	Кисть плоская смешанная щетина 100х12 мм для красок и антисептиков на водной основе	\N
61PGH3	Очки защитные	1	184.00	13	13	5	6	25	Очки защитные Delta Plus KILIMANDJARO (KILIMGRIN) открытые с прозрачными линзами	\N
GN6ICZ	Каска защитная 	1	154.00	14	14	5	15	8	Каска защитная Исток (КАС001О) оранжевая	\N
Z3LO0U	Очки защитные 	1	228.00	15	15	5	9	11	Очки защитные Delta Plus RUIZ (RUIZ1VI) закрытые с прозрачными линзами	\N
QHNOKR	Маска защитная	1	251.00	14	14	5	2	22	Маска защитная Исток (ЩИТ001) ударопрочная и термостойкая	\N
EQ6RKO	Подшлемник	1	36.00	16	16	5	17	22	Подшлемник для каски одноразовый	\N
81F1WG	Каска защитная	1	1500.00	17	17	5	2	13	Каска защитная Delta Plus BASEBALL DIAMOND V UP (DIAM5UPBCFLBS) белая	\N
0YGHZ7	Очки защитные 	1	700.00	16	16	5	9	36	Очки защитные Husqvarna Clear (5449638-01) открытые с прозрачными линзами	\N
\.


--
-- TOC entry 5078 (class 0 OID 17358)
-- Dependencies: 219
-- Data for Name: roles; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.roles (role_id, role_name) FROM stdin;
1	Администратор
2	Менеджер
3	Авторизированный клиент
\.


--
-- TOC entry 5080 (class 0 OID 17376)
-- Dependencies: 221
-- Data for Name: suppliers; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.suppliers (supplier_id, supplier_name) FROM stdin;
1	М500
2	Изостронг
3	Knauf
4	MixMaster
5	ЛСР
6	ВОЛМА
7	Vinylon
8	Павловский завод 
9	Weber
10	Hesler
11	Armero
12	Wenzo Roma
13	KILIMGRIN
14	Исток
15	RUIZ
16	Husqvarna
17	Delta
\.


--
-- TOC entry 5082 (class 0 OID 17394)
-- Dependencies: 223
-- Data for Name: units; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.units (unit_id, unit_name) FROM stdin;
1	шт.
\.


--
-- TOC entry 5085 (class 0 OID 17420)
-- Dependencies: 226
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.users (user_id, surname, name, patronymic, login, password, role_id) FROM stdin;
1	Ворсин	Петр	Евгеньевич	94d5ous@gmail.com	uzWC67	1
2	Старикова	Елена	Павловна	uth4iz@mail.com	2L6KZG	1
3	Одинцов	Серафим	Артёмович	yzls62@outlook.com	JlFRCZ	1
4	Степанов	Михаил	Артёмович	1diph5e@tutanota.com	8ntwUp	2
5	Ворсин	Петр	Евгеньевич	tjde7c@yahoo.com	YOyhfR	2
6	Старикова	Елена	Павловна	wpmrc3do@tutanota.com	RSbvHv	2
7	Михайлюк	Анна	Вячеславовна	5d4zbu@tutanota.com	rwVDh9	3
8	Ситдикова	Елена	Анатольевна	ptec8ym@yahoo.com	LdNyos	3
9	Никифорова	Весения	Николаевна	1qz4kw@mail.com	gynQMT	3
10	Сазонов	Руслан	Германович	4np6se@mail.com	AtnDjr	3
\.


--
-- TOC entry 4900 (class 2606 OID 17375)
-- Name: categories categories_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.categories
    ADD CONSTRAINT categories_pkey PRIMARY KEY (category_id);


--
-- TOC entry 4904 (class 2606 OID 17393)
-- Name: manufacturers manufacturers_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.manufacturers
    ADD CONSTRAINT manufacturers_pkey PRIMARY KEY (manufacturer_id);


--
-- TOC entry 4908 (class 2606 OID 17411)
-- Name: order_statuses order_statuses_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.order_statuses
    ADD CONSTRAINT order_statuses_pkey PRIMARY KEY (status_id);


--
-- TOC entry 4920 (class 2606 OID 17504)
-- Name: orders_items orders_items_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orders_items
    ADD CONSTRAINT orders_items_pkey PRIMARY KEY (item_id);


--
-- TOC entry 4918 (class 2606 OID 17480)
-- Name: orders orders_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_pkey PRIMARY KEY (order_id);


--
-- TOC entry 4910 (class 2606 OID 17419)
-- Name: pickup_points pickup_points_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pickup_points
    ADD CONSTRAINT pickup_points_pkey PRIMARY KEY (point_id);


--
-- TOC entry 4916 (class 2606 OID 17451)
-- Name: products products_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_pkey PRIMARY KEY (article);


--
-- TOC entry 4898 (class 2606 OID 17366)
-- Name: roles roles_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.roles
    ADD CONSTRAINT roles_pkey PRIMARY KEY (role_id);


--
-- TOC entry 4902 (class 2606 OID 17384)
-- Name: suppliers suppliers_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.suppliers
    ADD CONSTRAINT suppliers_pkey PRIMARY KEY (supplier_id);


--
-- TOC entry 4906 (class 2606 OID 17402)
-- Name: units units_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.units
    ADD CONSTRAINT units_pkey PRIMARY KEY (unit_id);


--
-- TOC entry 4912 (class 2606 OID 17434)
-- Name: users users_login_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_login_key UNIQUE (login);


--
-- TOC entry 4914 (class 2606 OID 17432)
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (user_id);


--
-- TOC entry 4929 (class 2606 OID 17510)
-- Name: orders_items orders_items_article_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orders_items
    ADD CONSTRAINT orders_items_article_fkey FOREIGN KEY (article) REFERENCES public.products(article);


--
-- TOC entry 4930 (class 2606 OID 17505)
-- Name: orders_items orders_items_order_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orders_items
    ADD CONSTRAINT orders_items_order_id_fkey FOREIGN KEY (order_id) REFERENCES public.orders(order_id) ON DELETE CASCADE;


--
-- TOC entry 4926 (class 2606 OID 17481)
-- Name: orders orders_point_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_point_id_fkey FOREIGN KEY (point_id) REFERENCES public.pickup_points(point_id);


--
-- TOC entry 4927 (class 2606 OID 17491)
-- Name: orders orders_status_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_status_id_fkey FOREIGN KEY (status_id) REFERENCES public.order_statuses(status_id);


--
-- TOC entry 4928 (class 2606 OID 17486)
-- Name: orders orders_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(user_id);


--
-- TOC entry 4922 (class 2606 OID 17467)
-- Name: products products_category_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_category_id_fkey FOREIGN KEY (category_id) REFERENCES public.categories(category_id);


--
-- TOC entry 4923 (class 2606 OID 17462)
-- Name: products products_manufacturer_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_manufacturer_id_fkey FOREIGN KEY (manufacturer_id) REFERENCES public.manufacturers(manufacturer_id);


--
-- TOC entry 4924 (class 2606 OID 17457)
-- Name: products products_supplier_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_supplier_id_fkey FOREIGN KEY (supplier_id) REFERENCES public.suppliers(supplier_id);


--
-- TOC entry 4925 (class 2606 OID 17452)
-- Name: products products_unit_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_unit_id_fkey FOREIGN KEY (unit_id) REFERENCES public.units(unit_id);


--
-- TOC entry 4921 (class 2606 OID 17435)
-- Name: users users_role_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_role_id_fkey FOREIGN KEY (role_id) REFERENCES public.roles(role_id);


-- Completed on 2026-06-18 18:03:05

--
-- PostgreSQL database dump complete
--

\unrestrict VajP6tmBgXUafyhLdjdCttP4Cv3TR0PjrUYpeEngL8sqQVp30oH9JSJy5S398Hg

