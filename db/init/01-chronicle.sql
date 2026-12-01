--
-- PostgreSQL database dump
--

\restrict xxOsnYR3ANBuFcaMnvPWSKLie6qngavjauQqJ8oRrDs8iVeh4Srk7eb6DhANIww

-- Dumped from database version 17.11
-- Dumped by pg_dump version 17.11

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
-- Name: drizzle; Type: SCHEMA; Schema: -; Owner: -
--

CREATE SCHEMA drizzle;


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: __drizzle_migrations; Type: TABLE; Schema: drizzle; Owner: -
--

CREATE TABLE drizzle.__drizzle_migrations (
    id integer NOT NULL,
    hash text NOT NULL,
    created_at bigint
);


--
-- Name: __drizzle_migrations_id_seq; Type: SEQUENCE; Schema: drizzle; Owner: -
--

CREATE SEQUENCE drizzle.__drizzle_migrations_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: __drizzle_migrations_id_seq; Type: SEQUENCE OWNED BY; Schema: drizzle; Owner: -
--

ALTER SEQUENCE drizzle.__drizzle_migrations_id_seq OWNED BY drizzle.__drizzle_migrations.id;


--
-- Name: eras; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.eras (
    id integer NOT NULL,
    slug text NOT NULL,
    title text NOT NULL,
    start_year integer NOT NULL,
    end_year integer NOT NULL,
    sort_order integer DEFAULT 0 NOT NULL,
    blurb text,
    cover_image_url text
);


--
-- Name: eras_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.eras_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: eras_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.eras_id_seq OWNED BY public.eras.id;


--
-- Name: lessons; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.lessons (
    id integer NOT NULL,
    topic_id integer,
    sort_order integer DEFAULT 0 NOT NULL,
    title text NOT NULL,
    summary text,
    youtube_video_id text NOT NULL,
    channel_name text NOT NULL,
    duration_seconds integer,
    start_seconds integer DEFAULT 0 NOT NULL,
    end_seconds integer,
    status text DEFAULT 'draft'::text NOT NULL,
    last_checked_at timestamp without time zone,
    transcript_text text,
    thumbnail_url text
);


--
-- Name: lessons_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.lessons_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: lessons_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.lessons_id_seq OWNED BY public.lessons.id;


--
-- Name: playback_state; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.playback_state (
    lesson_id integer NOT NULL,
    position_seconds integer DEFAULT 0 NOT NULL,
    updated_at timestamp without time zone DEFAULT now() NOT NULL
);


--
-- Name: topics; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.topics (
    id integer NOT NULL,
    era_id integer NOT NULL,
    slug text NOT NULL,
    title text NOT NULL,
    sort_order integer DEFAULT 0 NOT NULL,
    blurb text
);


--
-- Name: topics_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.topics_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: topics_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.topics_id_seq OWNED BY public.topics.id;


--
-- Name: __drizzle_migrations id; Type: DEFAULT; Schema: drizzle; Owner: -
--

ALTER TABLE ONLY drizzle.__drizzle_migrations ALTER COLUMN id SET DEFAULT nextval('drizzle.__drizzle_migrations_id_seq'::regclass);


--
-- Name: eras id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.eras ALTER COLUMN id SET DEFAULT nextval('public.eras_id_seq'::regclass);


--
-- Name: lessons id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.lessons ALTER COLUMN id SET DEFAULT nextval('public.lessons_id_seq'::regclass);


--
-- Name: topics id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.topics ALTER COLUMN id SET DEFAULT nextval('public.topics_id_seq'::regclass);


--
-- Data for Name: __drizzle_migrations; Type: TABLE DATA; Schema: drizzle; Owner: -
--

COPY drizzle.__drizzle_migrations (id, hash, created_at) FROM stdin;
1	7e92df43c56fbeae344927afee41329fc17e6f5d1c1b6ee750e958c72e7dac0d	1788468635433
2	574ad4f1c0a9a9d9d654fd53729e04085a24d67e445693563f8990dbd457a404	1788469925360
3	239d015cc979e36de2d97aa8987c5728126946be3b055fa107c04bafa2bd5bf1	1788471703500
4	28710e27bf224f3f8fef65496bb7d3ec3a01631e9fa5988d457d9d10cea57e63	1788473242890
5	98084795999d77e9f9a9fa0eacd88f801ffe900ea817a4f10a058f8d3dccf88e	1788473271219
\.


--
-- Data for Name: eras; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.eras (id, slug, title, start_year, end_year, sort_order, blurb, cover_image_url) FROM stdin;
13	ancient-mesopotamia	Ancient Mesopotamia	-3500	-609	0	Sumer, Akkad, Babylon and Assyria: the world's first cities, empires and law codes.	\N
4	ancient-egypt	Ancient Egypt	-3100	-30	1	From the unification of Upper and Lower Egypt to Cleopatra and the Roman conquest.	\N
5	ancient-greece	Ancient Greece	-800	-146	2	City-states, philosophy, and the wars that shaped the Greek world, from Sparta and Athens to Alexander's conquests.	\N
8	ancient-china	Ancient China	-800	400	3	From the earliest armies of the Zhou era through the Han Dynasty to the Three Kingdoms.	\N
1	ancient-rome	Ancient Rome	-753	476	4	From a legendary founding on the Palatine Hill to the fall of the Western Empire.	\N
14	ancient-persia	Ancient Persia	-550	-330	5	Cyrus to Darius III: the rise and fall of the first Persian superpower.	\N
20	byzantine-empire	The Byzantine Empire	330	1453	6	The Eastern Roman Empire: Justinian's reconquests, near-collapse and revival, and the sack of Constantinople.	\N
3	medieval-europe	Medieval Europe	500	1500	7	From the fall of Rome to the eve of the Renaissance.	\N
9	vikings	The Viking Age	750	1100	8	Raiders, traders and settlers who reshaped Europe from Scandinavia to the Volga.	\N
7	british-history	British History	800	1901	9	From the Anglo-Saxon kingdoms to the height of empire.	\N
10	mongol-empire	The Mongol Empire	1162	1368	10	Genghis Khan and the largest contiguous land empire in history.	\N
21	ottoman-empire	The Ottoman Empire	1299	1922	11	From a frontier beylik in Anatolia to the conquerors of Constantinople and masters of the Middle East.	\N
22	hundred-years-war	The Hundred Years' War	1337	1453	12	England and France fight for the French crown: Crécy, Agincourt, Joan of Arc and the end of English France.	\N
11	renaissance	The Renaissance	1350	1600	13	Florence, the Medici, and the rebirth of art and learning in Europe.	\N
23	feudal-japan	Feudal Japan	1467	1615	14	The Sengoku Jidai: a century of warring samurai clans, ended by Nobunaga, Hideyoshi and Tokugawa Ieyasu.	\N
15	conquest-of-the-americas	Conquest of the Americas	1519	1572	15	The fall of the Aztec and Inca empires to a handful of Spanish conquistadors.	\N
12	american-history	American History	1754	1865	16	From the Seven Years War through independence to the Civil War.	\N
18	french-revolution	The French Revolution	1789	1799	17	From the fall of the Bastille to the rise of Napoleon.	\N
16	napoleonic-wars	The Napoleonic Wars	1800	1815	18	Napoleon's campaigns from Marengo to the Peninsular War.	\N
6	world-war-1	World War I	1914	1918	19	The Great War: the conflict that redrew Europe and set the stage for an even larger one.	\N
2	world-war-2	World War II	1939	1945	20	The deadliest conflict in history, fought across every inhabited continent.	\N
17	cold-war	The Cold War	1945	1991	21	The nuclear-age standoff between the US and USSR, fought through proxy wars around the world.	\N
19	roofing-skills	Building & Roofing Skills	2015	2026	22	Practical, present-day reference on UK roof types, materials and repair — not history, but useful to know.	\N
\.


--
-- Data for Name: lessons; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.lessons (id, topic_id, sort_order, title, summary, youtube_video_id, channel_name, duration_seconds, start_seconds, end_seconds, status, last_checked_at, transcript_text, thumbnail_url) FROM stdin;
1	1	0	The Founding of Rome	The legend of Romulus and Remus, and the traditional 753 BC founding date.	e4GkV2192SI	Mr Allsop History Clips	171	0	\N	published	\N	\N	https://i.ytimg.com/vi/e4GkV2192SI/mqdefault.jpg
2	1	1	509 BC: The Kings Are Expelled	The overthrow of the Roman monarchy and the birth of the Republic, clipped from a longer overview.	2huuq4H5CRY	Knowledgia	8368	300	660	published	\N	\N	https://i.ytimg.com/vi/2huuq4H5CRY/mqdefault.jpg
3	1	2	264 BC: The First Punic War Begins	Rome and Carthage go to war over Sicily, the opening round of a century-long rivalry.	yRmOWcWdQAo	OverSimplified	1654	0	\N	published	\N	\N	https://i.ytimg.com/vi/yRmOWcWdQAo/mqdefault.jpg
425	21	0	This Is The Face Of The World's Best Preserved Mummy	\N	dHSvcHgKsME	Unearthed History - Archaeology Documentaries	3067	0	\N	published	\N	\N	https://i.ytimg.com/vi/dHSvcHgKsME/mqdefault.jpg
426	21	1	Jinsha: The Most Shocking Archeological Find Of The Century | Mysteries of China | Unearthed History	\N	zlNHc3KYja4	Unearthed History - Archaeology Documentaries	3012	0	\N	published	\N	\N	https://i.ytimg.com/vi/zlNHc3KYja4/mqdefault.jpg
427	21	2	The World's Best Preserved Mummy & Other Ancient Mysteries That Baffle Archaeologists	\N	tPaFkC12RO0	Unearthed History - Archaeology Documentaries	9132	0	\N	published	\N	\N	https://i.ytimg.com/vi/tPaFkC12RO0/mqdefault.jpg
428	21	3	China's Mega Tombs That Rival Those In Ancient Egypt | China's Lost Pyramids | Unearthed History	\N	ETAjw5yPP98	Unearthed History - Archaeology Documentaries	3023	0	\N	published	\N	\N	https://i.ytimg.com/vi/ETAjw5yPP98/mqdefault.jpg
429	21	4	The Mysterious Hanging Coffins Of Ancient China | Unearthed History	\N	VhgBMT73qtM	Unearthed History - Archaeology Documentaries	3187	0	\N	published	\N	\N	https://i.ytimg.com/vi/VhgBMT73qtM/mqdefault.jpg
430	21	5	The Ancient Tomb From China's Most Legendary War | Mysteries Of China | Unearthed History	\N	E-lgongu3tE	Unearthed History - Archaeology Documentaries	2660	0	\N	published	\N	\N	https://i.ytimg.com/vi/E-lgongu3tE/mqdefault.jpg
443	24	0	GENGHIS KHAN AND THE RISE OF THE MONGOL EMPIRE - Episode 1: The Boy Temujin – Forged in the Steppe	\N	RBoVfwjJHt0	Echoes of Empires	443	0	\N	published	\N	\N	https://i.ytimg.com/vi/RBoVfwjJHt0/mqdefault.jpg
442	24	1	GENGHIS KHAN AND THE RISE OF THE MONGOL EMPIRE -Episode 2: Unifying the Tribes–The Birth of a Nation	\N	CfHmirjI800	Echoes of Empires	656	0	\N	published	\N	\N	https://i.ytimg.com/vi/CfHmirjI800/mqdefault.jpg
441	24	2	GENGHIS KHAN AND THE RISE OF THE MONGOL EMPIRE - Episode 3: Genghis Khan – Architect of Conquest	\N	xAFv98tv36M	Echoes of Empires	469	0	\N	published	\N	\N	https://i.ytimg.com/vi/xAFv98tv36M/mqdefault.jpg
106	11	0	How and Why the Peloponnesian War Started - Ancient History DOCUMENTARY	\N	2lr8yAfjcDA	Kings and Generals	1257	0	\N	published	\N	\N	https://i.ytimg.com/vi/2lr8yAfjcDA/mqdefault.jpg
107	11	1	Plataea 429-427 BC - Peloponnesian War DOCUMENTARY	\N	iI5Gp9Eyo-c	Kings and Generals	1162	0	\N	published	\N	\N	https://i.ytimg.com/vi/iI5Gp9Eyo-c/mqdefault.jpg
108	11	2	Battle of Pylos 425 BC - Peloponnesian War #3 History 4K DOCUMENTARY	\N	GhQufEEzYdA	Kings and Generals	1133	0	\N	published	\N	\N	https://i.ytimg.com/vi/GhQufEEzYdA/mqdefault.jpg
537	30	0	Aztecs: Arrival of Cortes and the Conquistadors	\N	suRAVIndO4Y	Kings and Generals	846	0	\N	published	\N	\N	https://i.ytimg.com/vi/suRAVIndO4Y/mqdefault.jpg
538	30	1	Fall of Tenochtitlan (1521) - Spanish-Aztec War DOCUMENTARY	\N	391JhiSsByI	Kings and Generals	901	0	\N	published	\N	\N	https://i.ytimg.com/vi/391JhiSsByI/mqdefault.jpg
491	31	4	Napoleonic Wars: Battles of Jena - Auerstedt 1806 DOCUMENTARY	\N	bhtO3Ha0ToQ	Kings and Generals	686	0	\N	published	\N	\N	https://i.ytimg.com/vi/bhtO3Ha0ToQ/mqdefault.jpg
492	31	5	Napoleonic Wars: Battle of Eylau 1807 DOCUMENTARY	\N	E8lzv_Elwjg	Kings and Generals	567	0	\N	published	\N	\N	https://i.ytimg.com/vi/E8lzv_Elwjg/mqdefault.jpg
493	31	6	Napoleonic Wars: Battle of Friedland 1807 DOCUMENTARY	\N	nXforxAjuQo	Kings and Generals	574	0	\N	published	\N	\N	https://i.ytimg.com/vi/nXforxAjuQo/mqdefault.jpg
494	31	7	Napoleonic Wars: from Trafalgar to Friedland - Season 1 FULL	\N	iJ6dIGHpZOw	Kings and Generals	2936	0	\N	published	\N	\N	https://i.ytimg.com/vi/iJ6dIGHpZOw/mqdefault.jpg
504	31	8	Why Napoleon's Blockade of Britain Failed DOCUMENTARY	\N	_boI-x4_QDI	Kings and Generals	1081	0	\N	published	\N	\N	https://i.ytimg.com/vi/_boI-x4_QDI/mqdefault.jpg
495	31	9	Napoleonic Wars: Battle of Vimeiro (1808) - Peninsular War DOCUMENTARY	\N	k0eDQCuSjmA	Kings and Generals	905	0	\N	published	\N	\N	https://i.ytimg.com/vi/k0eDQCuSjmA/mqdefault.jpg
496	31	10	Napoleonic Wars: Siege of Zaragoza (1808) - Peninsular War DOCUMENTARY	\N	pvD0VqF9saY	Kings and Generals	734	0	\N	published	\N	\N	https://i.ytimg.com/vi/pvD0VqF9saY/mqdefault.jpg
497	31	11	Battles of Bailen and Tudela 1808 - Napoleonic Wars DOCUMENTARY	\N	5chi6G1GWgg	Kings and Generals	964	0	\N	published	\N	\N	https://i.ytimg.com/vi/5chi6G1GWgg/mqdefault.jpg
498	31	12	Battles of Somosierra and Corunna 1808-1809 - Napoleonic Wars DOCUMENTARY	\N	EFLOJZoln38	Kings and Generals	992	0	\N	published	\N	\N	https://i.ytimg.com/vi/EFLOJZoln38/mqdefault.jpg
499	31	13	Napoleonic Wars - Battle of Eckmühl 1809 DOCUMENTARY	\N	k9h4jOerIdc	Kings and Generals	980	0	\N	published	\N	\N	https://i.ytimg.com/vi/k9h4jOerIdc/mqdefault.jpg
500	31	14	Napoleonic Wars - Battle of Aspern-Essling 1809 DOCUMENTARY	\N	tPmYpSVsLto	Kings and Generals	1030	0	\N	published	\N	\N	https://i.ytimg.com/vi/tPmYpSVsLto/mqdefault.jpg
505	31	15	How Russia Prepared for Napoleon's Invasion - Fatal Trap	\N	PN8SNBW330E	Kings and Generals	1177	0	\N	published	\N	\N	https://i.ytimg.com/vi/PN8SNBW330E/mqdefault.jpg
502	31	16	Was Napoleon a Military Tyrant or a Reformer? Kings and Generals Documentary	\N	age2DRFN-Lc	Kings and Generals	1130	0	\N	published	\N	\N	https://i.ytimg.com/vi/age2DRFN-Lc/mqdefault.jpg
484	27	1	The American Civil War - OverSimplified (Part 1)	\N	tsxmyL7TUJg	OverSimplified	1793	0	\N	published	\N	\N	https://i.ytimg.com/vi/tsxmyL7TUJg/mqdefault.jpg
485	27	3	The American Civil War  - OverSimplified (Part 2)	\N	sV6uuMAnJUE	OverSimplified	1363	0	\N	published	\N	\N	https://i.ytimg.com/vi/sV6uuMAnJUE/mqdefault.jpg
522	28	0	Rise of Sumer: Cradle of Civilization DOCUMENTARY	\N	MHpmLrWBjnM	Kings and Generals	826	0	\N	published	\N	\N	https://i.ytimg.com/vi/MHpmLrWBjnM/mqdefault.jpg
525	28	1	Rise and Fall of the Akkadian Empire	\N	evhDGp1KvPM	Kings and Generals	973	0	\N	published	\N	\N	https://i.ytimg.com/vi/evhDGp1KvPM/mqdefault.jpg
524	28	2	Amorite Kingdoms and the Sumerian Renaissance - Ancient Mesopotamia DOCUMENTARY	\N	bX9SVkixxtk	Kings and Generals	885	0	\N	published	\N	\N	https://i.ytimg.com/vi/bX9SVkixxtk/mqdefault.jpg
4	1	3	The First Punic War - OverSimplified (Part 2)	\N	hRSGxw2AQnk	OverSimplified	1325	0	\N	published	\N	\N	https://i.ytimg.com/vi/hRSGxw2AQnk/mqdefault.jpg
5	1	4	RECAP: First Punic War	\N	805SIqgDZIE	OverSimplified	128	0	\N	published	\N	\N	https://i.ytimg.com/vi/805SIqgDZIE/mqdefault.jpg
6	1	5	The Second Punic War - OverSimplified (Part 1)	\N	lsbcN9-jU1Y	OverSimplified	1695	0	\N	published	\N	\N	https://i.ytimg.com/vi/lsbcN9-jU1Y/mqdefault.jpg
7	1	6	The Second Punic War - OverSimplified (Part 2)	\N	Q-nWA0WeF98	OverSimplified	2257	0	\N	published	\N	\N	https://i.ytimg.com/vi/Q-nWA0WeF98/mqdefault.jpg
8	1	7	The Second Punic War  - OverSimplified (Part 3)	\N	1BVJzaXv3rk	OverSimplified	2946	0	\N	published	\N	\N	https://i.ytimg.com/vi/1BVJzaXv3rk/mqdefault.jpg
9	2	0	WW2 - OverSimplified (Part 1)	\N	_uk_6vfqwTA	OverSimplified	826	0	\N	published	\N	\N	https://i.ytimg.com/vi/_uk_6vfqwTA/mqdefault.jpg
10	2	1	WW2 - OverSimplified (Part 2)	\N	fo2Rb9h788s	OverSimplified	935	0	\N	published	\N	\N	https://i.ytimg.com/vi/fo2Rb9h788s/mqdefault.jpg
11	3	0	Crusade Before The Crusades? // Sardinia Expedition (1015-1017)	\N	VlEQBxCMIZI	History Time	1989	0	\N	published	\N	\N	https://i.ytimg.com/vi/VlEQBxCMIZI/mqdefault.jpg
12	3	1	The Turks Enter Anatolia (1016-1071)	\N	YirWYMurJn4	History Time	2524	0	\N	published	\N	\N	https://i.ytimg.com/vi/YirWYMurJn4/mqdefault.jpg
13	3	2	The Norman Conquest of Sicily (1061-1091) Medieval History Documentary / Roger The Great Count	\N	WWJr03XX-nI	History Time	1807	0	\N	published	\N	\N	https://i.ytimg.com/vi/WWJr03XX-nI/mqdefault.jpg
14	3	3	Roussel de Bailleul & The Norman Invasion of Anatolia	\N	41Dot2JWjmw	History Time	799	0	\N	published	\N	\N	https://i.ytimg.com/vi/41Dot2JWjmw/mqdefault.jpg
15	3	4	Lords of the Mountains: The Foundation of the Armenian Kingdom of Cilicia	\N	H5Zu08tKzs4	History Time	924	0	\N	published	\N	\N	https://i.ytimg.com/vi/H5Zu08tKzs4/mqdefault.jpg
16	3	5	Tzachas: The Man Who Would Be Emperor	\N	2okaZhJbYl4	History Time	1401	0	\N	published	\N	\N	https://i.ytimg.com/vi/2okaZhJbYl4/mqdefault.jpg
25	3	6	Venice & the Crusades (1090-1125)	\N	QiVcjvnlJBs	History Time	1977	0	\N	published	\N	\N	https://i.ytimg.com/vi/QiVcjvnlJBs/mqdefault.jpg
24	3	7	Ilghazi & the Rise of the Artuqids (1091-1122) // Seljuk Turks Documentary	\N	HtohAef_Npg	History Time	1694	0	\N	published	\N	\N	https://i.ytimg.com/vi/HtohAef_Npg/mqdefault.jpg
17	3	8	Tutush, Kerbogha & the Fall of the Great Seljuk Empire	\N	MridMw5doyI	History Time	1681	0	\N	published	\N	\N	https://i.ytimg.com/vi/MridMw5doyI/mqdefault.jpg
18	3	9	Bohemond of Taranto & the First Crusade	\N	syB2Y5MF-aM	History Time	1141	0	\N	published	\N	\N	https://i.ytimg.com/vi/syB2Y5MF-aM/mqdefault.jpg
19	3	10	Tancred, The First Crusade & The Rise of the Principality of Antioch (1096-1112)	\N	aqsnNUlx1gc	History Time	2508	0	\N	published	\N	\N	https://i.ytimg.com/vi/aqsnNUlx1gc/mqdefault.jpg
20	3	11	King Sigurd & The Norwegian Crusade	\N	r6fjID6J--Q	History Time	633	0	\N	published	\N	\N	https://i.ytimg.com/vi/r6fjID6J--Q/mqdefault.jpg
21	3	12	The Battle of Tell Danith (1115) War For Aleppo #1 // CRUSADES DOCUMENTARY	\N	CEoabnZrtvo	History Time	1518	0	\N	published	\N	\N	https://i.ytimg.com/vi/CEoabnZrtvo/mqdefault.jpg
22	3	13	The Field of Blood (1119) War for Aleppo #2 // CRUSADES DOCUMENTARY	\N	KOm1fx9OxA4	History Time	1833	0	\N	published	\N	\N	https://i.ytimg.com/vi/KOm1fx9OxA4/mqdefault.jpg
23	3	14	Hughes de Payens & the birth of the Knights Templar	\N	0DAUN6V4brA	History Time	425	0	\N	published	\N	\N	https://i.ytimg.com/vi/0DAUN6V4brA/mqdefault.jpg
26	3	15	The Rise of Zengi & The Fall of Edessa (1095-1146) // Crusades Documentary	\N	oSB-rogZgF4	History Time	1959	0	\N	published	\N	\N	https://i.ytimg.com/vi/oSB-rogZgF4/mqdefault.jpg
30	4	0	Secrets Of Giza (FULL DOCUMENTARY) The Pyramids Of Ancient Egypt	\N	jymftwQovt0	Curtis Ryan Woodside	6547	0	\N	published	\N	\N	https://i.ytimg.com/vi/jymftwQovt0/mqdefault.jpg
31	4	1	Inside The Grand Egyptian Museum (Full Documentary) Explore The Entire Ancient Egyptian Collection	\N	M3g39UZpjnY	Curtis Ryan Woodside	3125	0	\N	published	\N	\N	https://i.ytimg.com/vi/M3g39UZpjnY/mqdefault.jpg
71	4	2	Inside Egyptian Temples (FULL DOCUMENTARY) MEGA EPISODE	\N	9N4vYYY0-hI	Curtis Ryan Woodside	6441	0	\N	published	\N	\N	https://i.ytimg.com/vi/9N4vYYY0-hI/mqdefault.jpg
79	4	3	Pyramids Of Egypt (FULL DOCUMENTARY) MEGA EPISODE MARATHON	\N	EMIf2SyVaz0	Curtis Ryan Woodside	8245	0	\N	published	\N	\N	https://i.ytimg.com/vi/EMIf2SyVaz0/mqdefault.jpg
81	4	4	The Gods Of Egypt (FULL DOCUMENTARY) MEGA EPISODE MARATHON	\N	hV-htgy4z-A	Curtis Ryan Woodside	8083	0	\N	published	\N	\N	https://i.ytimg.com/vi/hV-htgy4z-A/mqdefault.jpg
33	4	5	Revealing The Mythology of Cat Worship in Ancient Egypt (FULL DOCUMENTARY) With Salima Ikram	\N	IzzUCy3Ap70	Curtis Ryan Woodside	2724	0	\N	published	\N	\N	https://i.ytimg.com/vi/IzzUCy3Ap70/mqdefault.jpg
521	28	3	Rise of Babylon and Hammurabi - Ancient Mesopotamia DOCUMENTARY	\N	gJF_lYSREgc	Kings and Generals	1071	0	\N	published	\N	\N	https://i.ytimg.com/vi/gJF_lYSREgc/mqdefault.jpg
523	28	4	Rise of the Neo-Assyrian Empire - Ancient Mesopotamia DOCUMENTARY	\N	PDP6A1LA_5I	Kings and Generals	1223	0	\N	published	\N	\N	https://i.ytimg.com/vi/PDP6A1LA_5I/mqdefault.jpg
506	29	0	CYRUS THE GREAT - PERSIA RISES PART 1 - ACHAEMENID PERSIAN EMPIRE	\N	jrGzXG1gBCQ	Yore History	637	0	\N	published	\N	\N	https://i.ytimg.com/vi/jrGzXG1gBCQ/mqdefault.jpg
32	4	6	Ancient Egypt's Lady Of Turquoise: Hathor (Full Documentary) Serabit El-Khadim Expedition	\N	FgrmhNWYLps	Curtis Ryan Woodside	3206	0	\N	published	\N	\N	https://i.ytimg.com/vi/FgrmhNWYLps/mqdefault.jpg
76	4	7	The Mysterious Goddesses Of Ancient Egypt: Hathor & Bastet (FULL DOCUMENTARY) MEGA EPISODE MARATHON	\N	Y597xJGIraA	Curtis Ryan Woodside	7576	0	\N	published	\N	\N	https://i.ytimg.com/vi/Y597xJGIraA/mqdefault.jpg
72	4	8	Ancient Egyptian Crocodile God Sobek: Close Encounter (Documentary Clip)	\N	SV9h2SzQU18	Curtis Ryan Woodside	844	0	\N	published	\N	\N	https://i.ytimg.com/vi/SV9h2SzQU18/mqdefault.jpg
39	4	9	Egyptian Secrets Of Siwa (FULL DOCUMENTARY) Ancient Oasis Of The Oracle: SIWA	\N	tlk9tyNwcXM	Curtis Ryan Woodside	2872	0	\N	published	\N	\N	https://i.ytimg.com/vi/tlk9tyNwcXM/mqdefault.jpg
48	4	10	Egypts Ancient Oasis: Wonders of Fayum (FULL DOCUMENTARY)	\N	mGPIgnVeutk	Curtis Ryan Woodside	3691	0	\N	published	\N	\N	https://i.ytimg.com/vi/mGPIgnVeutk/mqdefault.jpg
67	4	11	Secrets Of The Desert: Egypt’s Oases (FULL DOCUMENTARY) MEGA EPISODE	\N	ZfnFc1fmrvA	Curtis Ryan Woodside	6560	0	\N	published	\N	\N	https://i.ytimg.com/vi/ZfnFc1fmrvA/mqdefault.jpg
42	4	12	Egyptian Secrets At The Vatican (FULL DOCUMENTARY)	\N	tweUTRE1smM	Curtis Ryan Woodside	1886	0	\N	published	\N	\N	https://i.ytimg.com/vi/tweUTRE1smM/mqdefault.jpg
284	20	12	Besieged by the Zulus: Eshowe 1879	\N	mJaHbFpOAWQ	The History Chap	1409	0	\N	published	\N	\N	https://i.ytimg.com/vi/mJaHbFpOAWQ/mqdefault.jpg
53	4	13	Ancient Egyptian Secrets At The Monastery (FULL DOCUMENTARY) Catholic Church Treasure Collection!	\N	BGheoLZ3U-k	Curtis Ryan Woodside	2027	0	\N	published	\N	\N	https://i.ytimg.com/vi/BGheoLZ3U-k/mqdefault.jpg
54	4	14	Did Ancient Egyptians Live At Pompeii? (FULL DOCUMENTARY) Egyptian Secrets At Pompeii	\N	WnF2X0GcXz4	Curtis Ryan Woodside	2488	0	\N	published	\N	\N	https://i.ytimg.com/vi/WnF2X0GcXz4/mqdefault.jpg
52	4	15	Stolen From Egypt (FULL DOCUMENTARY) Neues Museum Berlin	\N	SBMwMktzbTk	Curtis Ryan Woodside	3607	0	\N	published	\N	\N	https://i.ytimg.com/vi/SBMwMktzbTk/mqdefault.jpg
51	4	16	Forgotten Treasures of EGYPT (FULL DOCUMENTARY)	\N	tDFJzIkCgZ8	Curtis Ryan Woodside	5541	0	\N	published	\N	\N	https://i.ytimg.com/vi/tDFJzIkCgZ8/mqdefault.jpg
69	4	17	Ancient Egyptian Secrets Of The Church (FULL DOCUMENTARY) MEGA EPISODE	\N	KsVvcb_C3Ng	Curtis Ryan Woodside	3870	0	\N	published	\N	\N	https://i.ytimg.com/vi/KsVvcb_C3Ng/mqdefault.jpg
60	4	18	Pharaohs Ship Captain, Who was the Egyptian?	\N	jmQuXSsA8ZE	Curtis Ryan Woodside	577	0	\N	published	\N	\N	https://i.ytimg.com/vi/jmQuXSsA8ZE/mqdefault.jpg
77	4	19	3 Hours Inside Egyptian Tombs! (FULL DOCUMENTARY) MEGA EPISODE MARATHON	\N	KgMlgyTRrAM	Curtis Ryan Woodside	9738	0	\N	published	\N	\N	https://i.ytimg.com/vi/KgMlgyTRrAM/mqdefault.jpg
56	4	20	Expedition Egypt (FULL DOCUMENTARY)	\N	WqtlCkX5OTU	Curtis Ryan Woodside	6001	0	\N	published	\N	\N	https://i.ytimg.com/vi/WqtlCkX5OTU/mqdefault.jpg
57	4	21	DISCOVER EGYPT | Full Documentary	\N	cZu8-lxodTg	Curtis Ryan Woodside	5166	0	\N	published	\N	\N	https://i.ytimg.com/vi/cZu8-lxodTg/mqdefault.jpg
58	4	22	Egypt Through The Ages (FULL DOCUMENTARY FILM VERSION)	\N	W_9pAtlLKUo	Curtis Ryan Woodside	11333	0	\N	published	\N	\N	https://i.ytimg.com/vi/W_9pAtlLKUo/mqdefault.jpg
66	4	23	Ancient Egypt And Beyond (FULL DOCUMENTARY) MEGA EPISODE	\N	XUeM0QmJkk8	Curtis Ryan Woodside	16108	0	\N	published	\N	\N	https://i.ytimg.com/vi/XUeM0QmJkk8/mqdefault.jpg
35	5	0	The First Confirmed Female Pharaoh: Sobekneferu (FULL DOCUMENTARY) The Crocodile Princess	\N	hzJEcPWSpBw	Curtis Ryan Woodside	4892	0	\N	published	\N	\N	https://i.ytimg.com/vi/hzJEcPWSpBw/mqdefault.jpg
82	5	1	Queen Hatshepsut: HER STORY | EPISODE 1 (FULL DOCUMENTARY) Ancient Egypt's Greatest Female Ruler	\N	3V-IaFFaIJo	Curtis Ryan Woodside	3408	0	\N	published	\N	\N	https://i.ytimg.com/vi/3V-IaFFaIJo/mqdefault.jpg
83	5	2	Queen Hatshepsut: HER STORY | EPISODE 2 (FULL DOCUMENTARY) Ancient Egypt's Greatest Female Ruler	\N	tpVOgoFKV-c	Curtis Ryan Woodside	3597	0	\N	published	\N	\N	https://i.ytimg.com/vi/tpVOgoFKV-c/mqdefault.jpg
84	5	3	Queen Hatshepsut: HER STORY | EPISODE 3 (FULL DOCUMENTARY) Ancient Egypt's Greatest Female Ruler	\N	VxAJT6RASmU	Curtis Ryan Woodside	3490	0	\N	published	\N	\N	https://i.ytimg.com/vi/VxAJT6RASmU/mqdefault.jpg
38	5	4	Ancient Egypts Greatest Pharaoh Queen: Hatshepsut (FULL DOCUMENTARY) HER STORY & NEW DISCOVERIES	\N	iPeLPvcpBR0	Curtis Ryan Woodside	9987	0	\N	published	\N	\N	https://i.ytimg.com/vi/iPeLPvcpBR0/mqdefault.jpg
55	5	5	Ancient Egyptian Family Feud (FULL DOCUMENTARY) Female Pharaoh Vs. Stepson	\N	PFQKn335-fI	Curtis Ryan Woodside	3053	0	\N	published	\N	\N	https://i.ytimg.com/vi/PFQKn335-fI/mqdefault.jpg
62	5	6	Ancient Egyptian Queens: Their Lives & Deaths (FULL DOCUMENTARY) MEGA EPISODE	\N	jfyNR-Qc65U	Curtis Ryan Woodside	14090	0	\N	published	\N	\N	https://i.ytimg.com/vi/jfyNR-Qc65U/mqdefault.jpg
63	5	7	Egypts Lost Queens - 3 Female Pharaohs & Their Secrets (FULL DOCUMENTARY) MEGA EPISODE	\N	C_tnkvE0TJU	Curtis Ryan Woodside	11423	0	\N	published	\N	\N	https://i.ytimg.com/vi/C_tnkvE0TJU/mqdefault.jpg
80	5	8	Ancient Egyptian Princes & Princesses: Their Lives & Deaths (FULL DOCUMENTARY) MEGA EPISODE MARATHON	\N	sQS9o5zlIP4	Curtis Ryan Woodside	10907	0	\N	published	\N	\N	https://i.ytimg.com/vi/sQS9o5zlIP4/mqdefault.jpg
36	6	0	The Secrets Of Pharaoh Akhenaten's Tomb (Full Documentary) Akhenaten's Afterlife in Ancient Egypt	\N	w0VpHs7K8Gg	Curtis Ryan Woodside	6780	0	\N	published	\N	\N	https://i.ytimg.com/vi/w0VpHs7K8Gg/mqdefault.jpg
86	6	1	Discover Akhenaten's Tomb (Full Documentary) Clip	\N	tmKiuWlcxaU	Curtis Ryan Woodside	1473	0	\N	published	\N	\N	https://i.ytimg.com/vi/tmKiuWlcxaU/mqdefault.jpg
44	6	2	Nefertiti's Daughters & Tutankhamun’s Sisters (FULL DOCUMENTARY)	\N	URwdcKBVWEE	Curtis Ryan Woodside	2011	0	\N	published	\N	\N	https://i.ytimg.com/vi/URwdcKBVWEE/mqdefault.jpg
49	6	3	Mummy Of Nefertiti Discovered? (FULL DOCUMENTARY)	\N	MTPN4hjnqdM	Curtis Ryan Woodside	2864	0	\N	published	\N	\N	https://i.ytimg.com/vi/MTPN4hjnqdM/mqdefault.jpg
75	6	4	Life & Death Story of Nefertiti The Queen Of Ancient Egypt (FULL DOCUMENTARY) MEGA EPISODE MARATHON	\N	cUb18j52EdM	Curtis Ryan Woodside	9974	0	\N	published	\N	\N	https://i.ytimg.com/vi/cUb18j52EdM/mqdefault.jpg
61	7	0	The discovery of Tutankhamun  (FULL Mini DOCUMENTARY)	\N	el3o193t4zM	Curtis Ryan Woodside	566	0	\N	published	\N	\N	https://i.ytimg.com/vi/el3o193t4zM/mqdefault.jpg
43	7	1	Tutankhamun’s Great Grandparents: TUYA & YUYA (FULL DOCUMENTARY) Royal Family Of Ancient Egypt	\N	lZRTpxgrmD8	Curtis Ryan Woodside	3157	0	\N	published	\N	\N	https://i.ytimg.com/vi/lZRTpxgrmD8/mqdefault.jpg
50	7	2	The Daughters Of Tutankhamun (FULL DOCUMENTARY)	\N	pq03lvSCttk	Curtis Ryan Woodside	3105	0	\N	published	\N	\N	https://i.ytimg.com/vi/pq03lvSCttk/mqdefault.jpg
64	7	3	Pharaoh Tutankhamun's Family (FULL DOCUMENTARY) MEGA EPISODE	\N	6Qxa9czwkRY	Curtis Ryan Woodside	13175	0	\N	published	\N	\N	https://i.ytimg.com/vi/6Qxa9czwkRY/mqdefault.jpg
59	7	4	100 YEARS OF TUTANKHAMUN: Egyptologists Share Their Thoughts (FULL SHOWCASE)	\N	a2KT7FNvl-A	Curtis Ryan Woodside	3100	0	\N	published	\N	\N	https://i.ytimg.com/vi/a2KT7FNvl-A/mqdefault.jpg
46	8	0	Ancient Egypt's Fairy Tale Pharaoh: AHMOSE (FULL DOCUMENTARY) The Real Story Of Cinderella/Rhodopis	\N	2AyB0H_mZSU	Curtis Ryan Woodside	1871	0	\N	published	\N	\N	https://i.ytimg.com/vi/2AyB0H_mZSU/mqdefault.jpg
28	8	1	The Great Life Of Ramses (FULL DOCUMENTARY) Pharaoh Ramesses II Of Ancient Egypt	\N	BOJYzJsvv2w	Curtis Ryan Woodside	15268	0	\N	published	\N	\N	https://i.ytimg.com/vi/BOJYzJsvv2w/mqdefault.jpg
74	8	2	Inside The Tomb Of Ramses The Great (Full Documentary Clip)	\N	SHkQhoLIob8	Curtis Ryan Woodside	1505	0	\N	published	\N	\N	https://i.ytimg.com/vi/SHkQhoLIob8/mqdefault.jpg
34	8	3	New Discoveries On Ancient Egypt's Greatest Queen: NEFERTARI (FULL DOCUMENTARY) Her Life & Death	\N	dea1hCH5J3k	Curtis Ryan Woodside	3933	0	\N	published	\N	\N	https://i.ytimg.com/vi/dea1hCH5J3k/mqdefault.jpg
47	8	4	NEFERTARI: The Secrets Of An Egyptian Queen (FULL DOCUMENTARY)	\N	bEr1vWsobDw	Curtis Ryan Woodside	3726	0	\N	published	\N	\N	https://i.ytimg.com/vi/bEr1vWsobDw/mqdefault.jpg
283	20	11	General Grenfell Defeats Mahdist Invasion of Egypt 1889	\N	fg8642cfSg8	The History Chap	940	0	\N	published	\N	\N	https://i.ytimg.com/vi/fg8642cfSg8/mqdefault.jpg
40	9	0	The Nubian Woman Who Ruled Egypt: Amenirdis (FULL DOCUMENTARY) The Ancient 25th Dynasty!	\N	pl2DGJKPtPQ	Curtis Ryan Woodside	3535	0	\N	published	\N	\N	https://i.ytimg.com/vi/pl2DGJKPtPQ/mqdefault.jpg
37	9	1	Discover The Lost Treasures Of Ancient Egypt And Nubia by Sailing Lake Nasser (FULL DOCUMENTARY)	\N	7XGqVcYXUC8	Curtis Ryan Woodside	6671	0	\N	published	\N	\N	https://i.ytimg.com/vi/7XGqVcYXUC8/mqdefault.jpg
45	9	2	Explore Egypt’s Forgotten South (FULL DOCUMENTARY) Ancient Nubia and Beyond	\N	w28L-m8b7Pc	Curtis Ryan Woodside	3613	0	\N	published	\N	\N	https://i.ytimg.com/vi/w28L-m8b7Pc/mqdefault.jpg
65	9	3	Ancient Egypt & Nubia's Forgotten History On The Nile (FULL DOCUMENTARY) MEGA EPISODE	\N	kzKQLIP-x8s	Curtis Ryan Woodside	10288	0	\N	published	\N	\N	https://i.ytimg.com/vi/kzKQLIP-x8s/mqdefault.jpg
85	9	4	Ancient Egypt's Valley Of The Golden Mummies: Bahariya & Beyond (FULL DOCUMENTARY)	\N	1Ez6G1gQqBM	Curtis Ryan Woodside	3493	0	\N	published	\N	\N	https://i.ytimg.com/vi/1Ez6G1gQqBM/mqdefault.jpg
41	10	0	Alexander the Great Pharaoh (FULL DOCUMENTARY) The Untold Story Of Alexander the Great In Egypt!	\N	qu9KYHvAzMQ	Curtis Ryan Woodside	3018	0	\N	published	\N	\N	https://i.ytimg.com/vi/qu9KYHvAzMQ/mqdefault.jpg
68	10	1	Alexander To Cleopatra: Ptolemaic Egypt (FULL DOCUMENTARY) MEGA EPISODE	\N	4kuZcxB8hzY	Curtis Ryan Woodside	8207	0	\N	published	\N	\N	https://i.ytimg.com/vi/4kuZcxB8hzY/mqdefault.jpg
78	10	2	Complete History Of The Greeks In Ancient Egypt (FULL DOCUMENTARY) MEGA EPISODE MARATHON	\N	6y4-QcPofOs	Curtis Ryan Woodside	13963	0	\N	published	\N	\N	https://i.ytimg.com/vi/6y4-QcPofOs/mqdefault.jpg
29	10	3	CLEOPATRA: The Story of the Queen of Egypt (FULL DOCUMENTARY) Her Real Story	\N	zdGThahx5sE	Curtis Ryan Woodside	5217	0	\N	published	\N	\N	https://i.ytimg.com/vi/zdGThahx5sE/mqdefault.jpg
486	26	2	The American Revolution  - OverSimplified (Part 1)	\N	gzALIXcY4pg	OverSimplified	908	0	\N	published	\N	\N	https://i.ytimg.com/vi/gzALIXcY4pg/mqdefault.jpg
487	26	4	The American Revolution - OverSimplified (Part 2)	\N	rtYC2jx1LM0	OverSimplified	881	0	\N	published	\N	\N	https://i.ytimg.com/vi/rtYC2jx1LM0/mqdefault.jpg
507	29	1	CAMBYSES II - PERSIA RISES PART 2 - ACHAEMENID PERSIAN EMPIRE	\N	k4yvKImv3DM	Yore History	631	0	\N	published	\N	\N	https://i.ytimg.com/vi/k4yvKImv3DM/mqdefault.jpg
508	29	2	DARIUS THE GREAT - PERSIA RISES PART 3 - ACHAEMENID PERSIAN EMPIRE	\N	xtyYHIIkPVU	Yore History	632	0	\N	published	\N	\N	https://i.ytimg.com/vi/xtyYHIIkPVU/mqdefault.jpg
509	29	3	XERXES I - PERSIA RISES PART 4 - ACHAEMENID PERSIAN EMPIRE	\N	ZrU3NKUtzn0	Yore History	808	0	\N	published	\N	\N	https://i.ytimg.com/vi/ZrU3NKUtzn0/mqdefault.jpg
510	29	4	ARTAXERXES I - PERSIA RISES PART 5 - ACHAEMENID PERSIAN EMPIRE	\N	c9HpQSpFRyo	Yore History	565	0	\N	published	\N	\N	https://i.ytimg.com/vi/c9HpQSpFRyo/mqdefault.jpg
511	29	5	DARIUS II - ARTAXERXES II - PERSIA RISES PART 6 - ACHAEMENID PERSIAN EMPIRE	\N	orh4wzDzdFo	Yore History	1082	0	\N	published	\N	\N	https://i.ytimg.com/vi/orh4wzDzdFo/mqdefault.jpg
512	29	6	ARTAXERXES III - PERSIA RISES PART 7 - ACHAEMENID PERSIAN EMPIRE	\N	7pGOc17-k4Y	Yore History	572	0	\N	published	\N	\N	https://i.ytimg.com/vi/7pGOc17-k4Y/mqdefault.jpg
513	29	7	DARIUS III - PERSIA RISES PART 8 - ALEXANDER ARRIVES - ACHAEMENID PERSIAN EMPIRE	\N	-A-5KUcHEAM	Yore History	931	0	\N	published	\N	\N	https://i.ytimg.com/vi/-A-5KUcHEAM/mqdefault.jpg
514	29	8	Alexander of Macedon Invades Persia - Persian Achaemenid Empire - (Part 9)	\N	24KTlQ-Maeo	Yore History	1006	0	\N	published	\N	\N	https://i.ytimg.com/vi/24KTlQ-Maeo/mqdefault.jpg
515	30	2	How 168 Men Conquered The Incan Empire | Fall of the Incas EP 1	\N	soJt4dzOeD0	The Rest Is History	4179	0	\N	published	\N	\N	https://i.ytimg.com/vi/soJt4dzOeD0/mqdefault.jpg
516	30	3	The Most Unbelievable Battle In All History | Fall of the Incas EP 2	\N	ajLfreJos20	The Rest Is History	3590	0	\N	published	\N	\N	https://i.ytimg.com/vi/ajLfreJos20/mqdefault.jpg
517	30	4	The Fall of the Incas: Death to the Emperor | EP 3	\N	v7oBKxeBb8Y	The Rest Is History	3650	0	\N	published	\N	\N	https://i.ytimg.com/vi/v7oBKxeBb8Y/mqdefault.jpg
518	30	5	The Biggest Ever Gold Heist | Fall of the Incas EP 4	\N	bpcHrsJqIxA	The Rest Is History	3888	0	\N	published	\N	\N	https://i.ytimg.com/vi/bpcHrsJqIxA/mqdefault.jpg
519	30	6	The Most Unbelievable Siege You've Never Heard Of	\N	9uUkzyC1oww	The Rest Is History	3858	0	\N	published	\N	\N	https://i.ytimg.com/vi/9uUkzyC1oww/mqdefault.jpg
520	30	7	The Conquest That Ended in Murder | EP 6	\N	esgjrcwWg2Y	The Rest Is History	3906	0	\N	published	\N	\N	https://i.ytimg.com/vi/esgjrcwWg2Y/mqdefault.jpg
501	31	0	How Napoleon Subverted the Revolution - Animated Early Modern History	\N	t4ZwHPWFwkE	Kings and Generals	914	0	\N	published	\N	\N	https://i.ytimg.com/vi/t4ZwHPWFwkE/mqdefault.jpg
488	31	1	Napoleonic Wars: Battle of Marengo 1800 DOCUMENTARY	\N	e6GHyf1R5BM	Kings and Generals	667	0	\N	published	\N	\N	https://i.ytimg.com/vi/e6GHyf1R5BM/mqdefault.jpg
489	31	2	Napoleonic Wars: Battle of Trafalgar 1805 DOCUMENTARY	\N	sRtUrvmok-c	Kings and Generals	713	0	\N	published	\N	\N	https://i.ytimg.com/vi/sRtUrvmok-c/mqdefault.jpg
239	14	1	WW1 - Oversimplified (Part 2)	\N	Mun1dKkc_As	OverSimplified	461	0	\N	published	\N	\N	https://i.ytimg.com/vi/Mun1dKkc_As/mqdefault.jpg
448	22	0	Earliest Chinese Armies - Armies and Tactics DOCUMENTARY	\N	VG6C9x2Ve90	Kings and Generals	1018	0	\N	published	\N	\N	https://i.ytimg.com/vi/VG6C9x2Ve90/mqdefault.jpg
449	22	1	Emperor Han Wudi - Ancient China's Greatest Conqueror	\N	fEY1ljrE88M	Kings and Generals	1332	0	\N	published	\N	\N	https://i.ytimg.com/vi/fEY1ljrE88M/mqdefault.jpg
450	22	2	Battle of Mobei 119 BC - Han–Xiongnu War DOCUMENTARY	\N	iQ7jDwF2Z2w	Kings and Generals	661	0	\N	published	\N	\N	https://i.ytimg.com/vi/iQ7jDwF2Z2w/mqdefault.jpg
452	22	3	The Greco-Chinese War Over the Heavenly Horses	\N	g6Rphg_lwwM	Kings and Generals	756	0	\N	published	\N	\N	https://i.ytimg.com/vi/g6Rphg_lwwM/mqdefault.jpg
453	22	4	What Tactics Did the Ancient Chinese Use?	\N	VyHhGEUhcms	Kings and Generals	940	0	\N	published	\N	\N	https://i.ytimg.com/vi/VyHhGEUhcms/mqdefault.jpg
444	22	5	Sun Ce and Establishment of Eastern Wu - Three Kingdoms DOCUMENTARY	\N	IsjKqvpZH2E	Kings and Generals	909	0	\N	published	\N	\N	https://i.ytimg.com/vi/IsjKqvpZH2E/mqdefault.jpg
445	22	6	Battle of Guandu 200 - Three Kingdoms DOCUMENTARY	\N	YOGkH_8K_xg	Kings and Generals	886	0	\N	published	\N	\N	https://i.ytimg.com/vi/YOGkH_8K_xg/mqdefault.jpg
446	22	7	Red Cliffs and Jiangling 208 - THREE KINGDOMS DOCUMENTARY	\N	a1n0yNDODJI	Kings and Generals	1036	0	\N	published	\N	\N	https://i.ytimg.com/vi/a1n0yNDODJI/mqdefault.jpg
451	22	8	Nanman: the Lost Tribe of South China DOCUMENTARY	\N	JQl-MfNc4aQ	Kings and Generals	1215	0	\N	published	\N	\N	https://i.ytimg.com/vi/JQl-MfNc4aQ/mqdefault.jpg
447	22	9	Rise of Jin and the War of the Eight Princes DOCUMENTARY	\N	RaQ4sSe-dGM	Kings and Generals	900	0	\N	published	\N	\N	https://i.ytimg.com/vi/RaQ4sSe-dGM/mqdefault.jpg
458	23	0	Why the Viking Longship Dominated Medieval Europe	\N	RH8pQwIzLt8	Kings and Generals	1150	0	\N	published	\N	\N	https://i.ytimg.com/vi/RH8pQwIzLt8/mqdefault.jpg
454	23	1	Why Did the Saxons Lose to the Vikings? Medieval Animated DOCUMENTARY	\N	VTouKSYSsss	Kings and Generals	921	0	\N	published	\N	\N	https://i.ytimg.com/vi/VTouKSYSsss/mqdefault.jpg
459	23	2	Battle of Ashdown 871 - Vikings Invade Britain ANIMATED DOCUMENTARY	\N	du_6kx_ceXQ	Kings and Generals	1202	0	\N	published	\N	\N	https://i.ytimg.com/vi/du_6kx_ceXQ/mqdefault.jpg
462	23	3	Vikings: Great Heathen Army - Battle of Ashdown 871 DOCUMENTARY	\N	dS569FQq8ww	Kings and Generals	724	0	\N	published	\N	\N	https://i.ytimg.com/vi/dS569FQq8ww/mqdefault.jpg
460	23	4	Daily life in the Danelaw - Vikings DOCUMENTARY	\N	hfuP12uAoCQ	Kings and Generals	1032	0	\N	published	\N	\N	https://i.ytimg.com/vi/hfuP12uAoCQ/mqdefault.jpg
456	23	5	Viking Colonization of England	\N	vZtsaUigoOw	Kings and Generals	1099	0	\N	published	\N	\N	https://i.ytimg.com/vi/vZtsaUigoOw/mqdefault.jpg
464	23	6	How England Was Forged by War - Medieval History DOCUMENTARY	\N	vWvl0acIbsk	Kings and Generals	1413	0	\N	published	\N	\N	https://i.ytimg.com/vi/vWvl0acIbsk/mqdefault.jpg
467	23	7	Brother and Sister vs the Vikings - Edward and Æthelflæd Reconquer	\N	ntFv0-Y-5lQ	Kings and Generals	1245	0	\N	published	\N	\N	https://i.ytimg.com/vi/ntFv0-Y-5lQ/mqdefault.jpg
463	23	8	Stamford Bridge 1066 - Anglo-Saxons vs. Vikings DOCUMENTARY	\N	9t6F30Eykrw	Kings and Generals	1192	0	\N	published	\N	\N	https://i.ytimg.com/vi/9t6F30Eykrw/mqdefault.jpg
455	23	9	Wales during the Viking Age - Medieval Celts DOCUMENTARY	\N	fSbbrTMsohg	Kings and Generals	1176	0	\N	published	\N	\N	https://i.ytimg.com/vi/fSbbrTMsohg/mqdefault.jpg
457	23	10	How the Norse Became Christian - Christianization of Scandinavia DOCUMENTARY	\N	10lUYwfPG_k	Kings and Generals	980	0	\N	published	\N	\N	https://i.ytimg.com/vi/10lUYwfPG_k/mqdefault.jpg
461	23	11	Slavs and Vikings: Medieval Russia and the Origins of the Kievan Rus	\N	W3CvfrmHpt4	Kings and Generals	908	0	\N	published	\N	\N	https://i.ytimg.com/vi/W3CvfrmHpt4/mqdefault.jpg
468	23	12	A Tour of the Viking Age - full documentary	\N	9tK4tFx7-sg	Real Crusades History	4400	0	\N	published	\N	\N	https://i.ytimg.com/vi/9tK4tFx7-sg/mqdefault.jpg
469	23	13	Norsemen: The Complete History Of The Viking Age | Last Journey Of The Vikings | Chronicle	\N	6oRriqcQWNk	Chronicle - Medieval History Documentaries	11543	0	\N	published	\N	\N	https://i.ytimg.com/vi/6oRriqcQWNk/mqdefault.jpg
440	24	3	GENGHIS KHAN AND THE RISE OF THE MONGOL EMPIRE - Episode 4: The Great Khwarezmian War–Fury Unleashed	\N	9BpmtypcTrs	Echoes of Empires	618	0	\N	published	\N	\N	https://i.ytimg.com/vi/9BpmtypcTrs/mqdefault.jpg
439	24	4	GENGHIS KHAN AND THE RISE OF THE MONGOL EMPIRE - Episode 5: The Master Strategists –Jebe and Subutai	\N	6zi3yJpnxng	Echoes of Empires	428	0	\N	published	\N	\N	https://i.ytimg.com/vi/6zi3yJpnxng/mqdefault.jpg
438	24	5	GENGHIS KHAN AND THE RISE OF THE MONGOL EMPIRE- E6: Conquering the Jin Dynasty The Dragon's Fall	\N	6wsHhe01Ahw	Echoes of Empires	655	0	\N	published	\N	\N	https://i.ytimg.com/vi/6wsHhe01Ahw/mqdefault.jpg
437	24	6	GENGHIS KHAN AND THE RISE OF THE MONGOL EMPIRE - E7: The Western Campaigns – To the Edge of Europe	\N	Xtah7Qf1DGw	Echoes of Empires	587	0	\N	published	\N	\N	https://i.ytimg.com/vi/Xtah7Qf1DGw/mqdefault.jpg
436	24	7	GENGHIS KHAN AND THE RISE OF THE MONGOL EMPIRE - Episode 8: The Great Hunt and Mongol Law	\N	ezlXGdM_MUo	Echoes of Empires	638	0	\N	published	\N	\N	https://i.ytimg.com/vi/ezlXGdM_MUo/mqdefault.jpg
435	24	8	GENGHIS KHAN AND THE RISE OF THE MONGOL EMPIRE-Episode 9 The Final Campaigns and Passing of a Legend	\N	bvzWj9513-Y	Echoes of Empires	613	0	\N	published	\N	\N	https://i.ytimg.com/vi/bvzWj9513-Y/mqdefault.jpg
432	25	0	Birth of a Dynasty (en) (pt)	\N	iR1FB7kBiZc	Memória Bolso	3324	0	\N	published	\N	\N	https://i.ytimg.com/vi/iR1FB7kBiZc/mqdefault.jpg
433	25	1	The Magnificent Medici (en) (pt)	\N	xVEsgnFkSms	Memória Bolso	3323	0	\N	published	\N	\N	https://i.ytimg.com/vi/xVEsgnFkSms/mqdefault.jpg
434	25	2	The Medici Pope (en) (pt)	\N	RHibT9wB1Rc	Memória Bolso	3323	0	\N	published	\N	\N	https://i.ytimg.com/vi/RHibT9wB1Rc/mqdefault.jpg
431	25	3	Power vs Truth subtitles (en) (pt)	\N	_658ck1Udx4	Memória Bolso	3324	0	\N	published	\N	\N	https://i.ytimg.com/vi/_658ck1Udx4/mqdefault.jpg
479	26	0	How Young George Washington Started a World War - Seven Years War	\N	zsks48kTYB4	Kings and Generals	1125	0	\N	published	\N	\N	https://i.ytimg.com/vi/zsks48kTYB4/mqdefault.jpg
472	26	1	American Revolution - Causes, Problems, Beginning - Early Modern History	\N	_5_jkn_ODCM	Kings and Generals	1289	0	\N	published	\N	\N	https://i.ytimg.com/vi/_5_jkn_ODCM/mqdefault.jpg
476	26	3	Battle of Bunker Hill 1775 - Beginning of the American Revolution	\N	2LEgs_H2gYg	Kings and Generals	1507	0	\N	published	\N	\N	https://i.ytimg.com/vi/2LEgs_H2gYg/mqdefault.jpg
348	20	76	The Bitter British Siege of Delhi 1857	\N	PCwqWmHPNoU	The History Chap	1131	0	\N	published	\N	\N	https://i.ytimg.com/vi/PCwqWmHPNoU/mqdefault.jpg
474	26	5	Battle of Trenton 1776 - American Independence War DOCUMENTARY	\N	WTC8vdLGAtE	Kings and Generals	1532	0	\N	published	\N	\N	https://i.ytimg.com/vi/WTC8vdLGAtE/mqdefault.jpg
477	26	6	France and Spain Join the Revolutionary War DOCUMENTARY	\N	J0G_6Pjv6DU	Kings and Generals	1554	0	\N	published	\N	\N	https://i.ytimg.com/vi/J0G_6Pjv6DU/mqdefault.jpg
478	26	7	Cornwallis Enters the Fray - American Revolution DOCUMENTARY	\N	8CO9qvqcSOw	Kings and Generals	1533	0	\N	published	\N	\N	https://i.ytimg.com/vi/8CO9qvqcSOw/mqdefault.jpg
473	26	8	Battle of Yorktown 1781 - American Revolution - History DOCUMENTARY	\N	jNzO9_zVDnI	Kings and Generals	1536	0	\N	published	\N	\N	https://i.ytimg.com/vi/jNzO9_zVDnI/mqdefault.jpg
475	26	9	How Did the Americans Turn the Tide Against the British?	\N	daflS5hHUOI	Kings and Generals	1531	0	\N	published	\N	\N	https://i.ytimg.com/vi/daflS5hHUOI/mqdefault.jpg
471	26	10	How the United States Became Independent - American Revolution DOCUMENTARY	\N	Lxs-FrvWT1A	Kings and Generals	1605	0	\N	published	\N	\N	https://i.ytimg.com/vi/Lxs-FrvWT1A/mqdefault.jpg
470	26	11	American Revolution 1775-1783 - All Battles from the Americas to India	\N	yRfAoxJj5j8	Kings and Generals	15171	0	\N	published	\N	\N	https://i.ytimg.com/vi/yRfAoxJj5j8/mqdefault.jpg
482	27	0	How the American Civil War Happened - Road to the War	\N	o96xUF5mjOs	Kings and Generals	1344	0	\N	published	\N	\N	https://i.ytimg.com/vi/o96xUF5mjOs/mqdefault.jpg
480	27	2	The Civil War’s First Deadly Lessons - American Civil War DOCUMENTARY	\N	2mUdKi0L6XQ	Kings and Generals	15019	0	\N	published	\N	\N	https://i.ytimg.com/vi/2mUdKi0L6XQ/mqdefault.jpg
483	27	4	Battle of Gettysburg 1863 - American Civil War DOCUMENTARY	\N	HXPYeONfF90	Kings and Generals	2446	0	\N	published	\N	\N	https://i.ytimg.com/vi/HXPYeONfF90/mqdefault.jpg
481	27	5	American Civil War - How the Union Finally Won the War DOCUMENTARY	\N	otJnVLgaq7k	Kings and Generals	16994	0	\N	published	\N	\N	https://i.ytimg.com/vi/otJnVLgaq7k/mqdefault.jpg
109	11	3	Battle of Amphipolis 422 BC - Peloponnesian War 4K History DOCUMENTARY	\N	zWIfw5kzpBE	Kings and Generals	1039	0	\N	published	\N	\N	https://i.ytimg.com/vi/zWIfw5kzpBE/mqdefault.jpg
110	11	4	Battle of Mantinea 418 BC - Peloponnesian War 4K Animated DOCUMENTARY	\N	8YxcWZCs9JY	Kings and Generals	1119	0	\N	published	\N	\N	https://i.ytimg.com/vi/8YxcWZCs9JY/mqdefault.jpg
111	11	5	Destruction of the Athenian Fleet - Greatest Military Disaster of Antiquity	\N	Aq0ReVZ92Ac	Kings and Generals	1204	0	\N	published	\N	\N	https://i.ytimg.com/vi/Aq0ReVZ92Ac/mqdefault.jpg
112	11	6	Persians Join the Conflict - Peloponnesian War DOCUMENTARY	\N	zJjIOm_EMbA	Kings and Generals	973	0	\N	published	\N	\N	https://i.ytimg.com/vi/zJjIOm_EMbA/mqdefault.jpg
113	11	7	Athens Strikes Back - Spartans Defeated - Peloponnesian War DOCUMENTARY	\N	s9QVplPqeYo	Kings and Generals	1162	0	\N	published	\N	\N	https://i.ytimg.com/vi/s9QVplPqeYo/mqdefault.jpg
114	11	8	The Full History of the Peloponnesian War - Athens vs Sparta	\N	Jr8EGJwDCk8	Kings and Generals	10514	0	\N	published	\N	\N	https://i.ytimg.com/vi/Jr8EGJwDCk8/mqdefault.jpg
87	12	0	The Greatest General in History? Alexander invades the Persian Empire	\N	aMyxwFib0_M	Epic History	991	0	\N	published	\N	\N	https://i.ytimg.com/vi/aMyxwFib0_M/mqdefault.jpg
88	12	1	The Greatest General in History? Alexander and the Battle of Issus	\N	Rfgguab9Nxg	Epic History	787	0	\N	published	\N	\N	https://i.ytimg.com/vi/Rfgguab9Nxg/mqdefault.jpg
89	12	2	The Greatest General in History? Alexander Smashes the Persians	\N	5lxfiLYS8bI	Epic History	640	0	\N	published	\N	\N	https://i.ytimg.com/vi/5lxfiLYS8bI/mqdefault.jpg
90	12	3	The Greatest General in History? Alexander - To the Ends of the Earth	\N	Q2A3ZfG8cco	Epic History	1004	0	\N	published	\N	\N	https://i.ytimg.com/vi/Q2A3ZfG8cco/mqdefault.jpg
91	12	4	The Greatest Speech in History? Alexander the Great and the Opis Mutiny	\N	RlKJDwViNKs	Epic History	459	0	\N	published	\N	\N	https://i.ytimg.com/vi/RlKJDwViNKs/mqdefault.jpg
92	12	5	Hear Alexander the Great's Legendary Speech in Ancient Greek!	\N	nusqEmGik-Y	Epic History	469	0	\N	published	\N	\N	https://i.ytimg.com/vi/nusqEmGik-Y/mqdefault.jpg
93	13	0	The First Barbarian War E1 - Rome: Rise And Fall Of An Empire	\N	GX4yT9CXI2Q	THE History Channel	2690	0	\N	published	\N	\N	https://i.ytimg.com/vi/GX4yT9CXI2Q/mqdefault.jpg
94	13	1	Spartacus: The Rebel Who Defied Rome E2 -  Rome: Rise And Fall Of An Empire S1, E2	\N	KM1KwO2TlOI	THE History Channel	2690	0	\N	published	\N	\N	https://i.ytimg.com/vi/KM1KwO2TlOI/mqdefault.jpg
95	13	2	Julius Caesar's Bloodthirsty Mission E3 - Rome: Rise and Fall of an Empire	\N	1LiDM9IlooM	THE History Channel	2690	0	\N	published	\N	\N	https://i.ytimg.com/vi/1LiDM9IlooM/mqdefault.jpg
96	13	3	The Forest of Death E4 - Rome: Rise and Fall of an Empire	\N	wvDNieD4ghk	THE History Channel	2690	0	\N	published	\N	\N	https://i.ytimg.com/vi/wvDNieD4ghk/mqdefault.jpg
97	13	4	The Invasion of Britain E5 - Rome: Rise and Fall of an Empire	\N	eoEhxXwuKqI	THE History Channel	2690	0	\N	published	\N	\N	https://i.ytimg.com/vi/eoEhxXwuKqI/mqdefault.jpg
98	13	5	The Dacian Wars E6 - Rome: Rise and Fall of an Empire	\N	4bPJMA8Hta4	THE History Channel	2690	0	\N	published	\N	\N	https://i.ytimg.com/vi/4bPJMA8Hta4/mqdefault.jpg
99	13	6	PAX ROMANA  Peak of the Roman Empire E7 - Rome: Rise and Fall of an Empire	\N	A5PyJ-rTS-c	THE History Channel	2690	0	\N	published	\N	\N	https://i.ytimg.com/vi/A5PyJ-rTS-c/mqdefault.jpg
100	13	7	Wrath of the Gods E8 - Rome: Rise and Fall of an Empire	\N	fuGmmsPViO4	THE History Channel	2690	0	\N	published	\N	\N	https://i.ytimg.com/vi/fuGmmsPViO4/mqdefault.jpg
101	13	8	The Soldiers' Emperor E9 -  Rome: Rise and Fall of an Empire	\N	7U9QJF2ACjE	THE History Channel	2690	0	\N	published	\N	\N	https://i.ytimg.com/vi/7U9QJF2ACjE/mqdefault.jpg
102	13	9	Constantine The Great E10 - Rome: Rise And Fall Of An Empire	\N	h-V2b9a1j_w	THE History Channel	2690	0	\N	published	\N	\N	https://i.ytimg.com/vi/h-V2b9a1j_w/mqdefault.jpg
103	13	10	The Barbarian General E11 - Rome: Rise And Fall Of An Empire	\N	FypFNASsnhs	THE History Channel	2690	0	\N	published	\N	\N	https://i.ytimg.com/vi/FypFNASsnhs/mqdefault.jpg
104	13	11	The Puppet Master E12 - Rome: Rise And Fall Of An Empire	\N	6OISDYapMdU	THE History Channel	2691	0	\N	published	\N	\N	https://i.ytimg.com/vi/6OISDYapMdU/mqdefault.jpg
105	13	12	The Last Emperor E13 - Rome: Rise And Fall Of An Empire	\N	t_YzwThTvJc	THE History Channel	2711	0	\N	published	\N	\N	https://i.ytimg.com/vi/t_YzwThTvJc/mqdefault.jpg
238	14	0	WW1 - Oversimplified (Part 1)	\N	dHSQAEam2yc	OverSimplified	384	0	\N	published	\N	\N	https://i.ytimg.com/vi/dHSQAEam2yc/mqdefault.jpg
490	31	3	Napoleonic Wars: Battle of Austerlitz 1805 DOCUMENTARY	\N	OaoNMLKDCQU	Kings and Generals	680	0	\N	published	\N	\N	https://i.ytimg.com/vi/OaoNMLKDCQU/mqdefault.jpg
115	15	0	Attack on Pearl Harbor - Pacific War #1 DOCUMENTARY	\N	ZzS1ZAulpoY	Kings and Generals	1011	0	\N	published	\N	\N	https://i.ytimg.com/vi/ZzS1ZAulpoY/mqdefault.jpg
116	15	1	Japanese Invasion of Malaya - Pacific War #2 DOCUMENTARY	\N	mpBGUC8OjE4	Kings and Generals	1206	0	\N	published	\N	\N	https://i.ytimg.com/vi/mpBGUC8OjE4/mqdefault.jpg
117	15	2	Japan Attacks Everywhere Simultaneously - Pacific War #3 DOCUMENTARY	\N	MZ4d7Qeyivk	Kings and Generals	1219	0	\N	published	\N	\N	https://i.ytimg.com/vi/MZ4d7Qeyivk/mqdefault.jpg
118	15	3	Japan Continues Attacking: Borneo, Philippines - Pacific War #4 Animated Historical DOCUMENTARY	\N	MhQrv82HHn8	Kings and Generals	961	0	\N	published	\N	\N	https://i.ytimg.com/vi/MhQrv82HHn8/mqdefault.jpg
119	15	4	Fall of Wake Island - Pacific War #5 Animated Historical DOCUMENTARY	\N	tgtagewcqKo	Kings and Generals	1077	0	\N	published	\N	\N	https://i.ytimg.com/vi/tgtagewcqKo/mqdefault.jpg
120	15	5	Battle of Kampar - Pacific War #6 Animated Historical DOCUMENTARY	\N	AGYaghICqkY	Kings and Generals	965	0	\N	published	\N	\N	https://i.ytimg.com/vi/AGYaghICqkY/mqdefault.jpg
121	15	6	Battle of Slim River - Pacific War #7 Animated DOCUMENTARY	\N	meWALqmsXxs	Kings and Generals	1029	0	\N	published	\N	\N	https://i.ytimg.com/vi/meWALqmsXxs/mqdefault.jpg
122	15	7	Battle for the Dutch East Indies - Pacific War #8 Animated DOCUMENTARY	\N	lBwjgesFsFU	Kings and Generals	1273	0	\N	published	\N	\N	https://i.ytimg.com/vi/lBwjgesFsFU/mqdefault.jpg
123	15	8	Invasion of New Britain - Pacific War #9 Animated DOCUMENTARY	\N	rUL538i8Oms	Kings and Generals	1197	0	\N	published	\N	\N	https://i.ytimg.com/vi/rUL538i8Oms/mqdefault.jpg
124	15	9	Fall of Malaya - Pacific War #10 Animated DOCUMENTARY	\N	z7KaNtn2sFo	Kings and Generals	1170	0	\N	published	\N	\N	https://i.ytimg.com/vi/z7KaNtn2sFo/mqdefault.jpg
125	15	10	Battle of Makassar Strait - Pacific War #11 Animated DOCUMENTARY	\N	XJMxr7ED8tI	Kings and Generals	1186	0	\N	published	\N	\N	https://i.ytimg.com/vi/XJMxr7ED8tI/mqdefault.jpg
126	15	11	Fall of Singapore - Pacific War #12 Animated DOCUMENTARY	\N	d_xE4CVG3rY	Kings and Generals	1270	0	\N	published	\N	\N	https://i.ytimg.com/vi/d_xE4CVG3rY/mqdefault.jpg
127	15	12	Japanese Invasion of Sumatra - Pacific War #13 Animated DOCUMENTARY	\N	DA2HKaeu8w4	Kings and Generals	1138	0	\N	published	\N	\N	https://i.ytimg.com/vi/DA2HKaeu8w4/mqdefault.jpg
128	15	13	Japanese Invasion of Timor - Pacific War #14 Animated DOCUMENTARY	\N	PID0vt52-vY	Kings and Generals	1234	0	\N	published	\N	\N	https://i.ytimg.com/vi/PID0vt52-vY/mqdefault.jpg
129	15	14	Fall of Java - Pacific War #15 Animated DOCUMENTARY	\N	QOOJcr2DQSQ	Kings and Generals	1320	0	\N	published	\N	\N	https://i.ytimg.com/vi/QOOJcr2DQSQ/mqdefault.jpg
130	15	15	Fall of Rangoon - Pacific War #16 Animated DOCUMENTARY	\N	oyu7z7wQNqg	Kings and Generals	1038	0	\N	published	\N	\N	https://i.ytimg.com/vi/oyu7z7wQNqg/mqdefault.jpg
131	15	16	How the US Responded to Pearl Harbor - Pacific War #17 DOCUMENTARY	\N	z-0liSYA60M	Kings and Generals	1145	0	\N	published	\N	\N	https://i.ytimg.com/vi/z-0liSYA60M/mqdefault.jpg
132	15	17	Hideki Tojo: Bringing Japan Into the War - Pacific War #18 DOCUMENTARY	\N	7FO4o-N2fKk	Kings and Generals	1135	0	\N	published	\N	\N	https://i.ytimg.com/vi/7FO4o-N2fKk/mqdefault.jpg
133	15	18	Japanese Raids in the Indian Ocean - Pacific War #19 DOCUMENTARY	\N	E75hxwGbFHE	Kings and Generals	1076	0	\N	published	\N	\N	https://i.ytimg.com/vi/E75hxwGbFHE/mqdefault.jpg
134	15	19	Fall of Bataan & The Bataan Death March - Pacific War #20 DOCUMENTARY	\N	gZsxpgNwxYc	Kings and Generals	1138	0	\N	published	\N	\N	https://i.ytimg.com/vi/gZsxpgNwxYc/mqdefault.jpg
135	15	20	Doolittle Raid: America Strikes Back - Pacific War #21 DOCUMENTARY	\N	TTM2HR3Mtyo	Kings and Generals	1127	0	\N	published	\N	\N	https://i.ytimg.com/vi/TTM2HR3Mtyo/mqdefault.jpg
136	15	21	Japanese Advance on Burma Road - Pacific War #22 DOCUMENTARY	\N	bdJ_373NyME	Kings and Generals	1084	0	\N	published	\N	\N	https://i.ytimg.com/vi/bdJ_373NyME/mqdefault.jpg
137	15	22	Australia's Pearl Harbor - Pacific War #23 DOCUMENTARY	\N	xXXv18D2wd8	Kings and Generals	1150	0	\N	published	\N	\N	https://i.ytimg.com/vi/xXXv18D2wd8/mqdefault.jpg
138	15	23	Battle of the Coral Sea - Pacific War #24 DOCUMENTARY	\N	kMX7Y6Njc9A	Kings and Generals	1245	0	\N	published	\N	\N	https://i.ytimg.com/vi/kMX7Y6Njc9A/mqdefault.jpg
139	15	24	Fall of the Philippines - Pacific War #25 Animated Historical DOCUMENTARY	\N	AEwH8oQk6H8	Kings and Generals	1157	0	\N	published	\N	\N	https://i.ytimg.com/vi/AEwH8oQk6H8/mqdefault.jpg
140	15	25	Fall of Burma - Pacific War #26 Animated Historical DOCUMENTARY	\N	LyHqNY_p27Y	Kings and Generals	1051	0	\N	published	\N	\N	https://i.ytimg.com/vi/LyHqNY_p27Y/mqdefault.jpg
141	15	26	How Japan Responded to the Doolittle Raid - Pacific War #27 Animated Historical DOCUMENTARY	\N	6Ta_eum5hdU	Kings and Generals	1055	0	\N	published	\N	\N	https://i.ytimg.com/vi/6Ta_eum5hdU/mqdefault.jpg
142	15	27	Battle of Midway - Pacific War #28 Animated Historical DOCUMENTARY	\N	p1qKon2rdzk	Kings and Generals	1522	0	\N	published	\N	\N	https://i.ytimg.com/vi/p1qKon2rdzk/mqdefault.jpg
143	15	28	Japanese Invasion of Alaska - Pacific War #29 Animated Historical DOCUMENTARY	\N	7ayfLluk-go	Kings and Generals	1120	0	\N	published	\N	\N	https://i.ytimg.com/vi/7ayfLluk-go/mqdefault.jpg
144	15	29	Japanese Attack on Sydney - Pacific War #30 Animated DOCUMENTARY	\N	ZnYm7P4Oyis	Kings and Generals	1255	0	\N	published	\N	\N	https://i.ytimg.com/vi/ZnYm7P4Oyis/mqdefault.jpg
145	15	30	How MacArthur Caused the Philippines Disaster - Pacific War #31	\N	XfWAKZdelrk	Kings and Generals	1260	0	\N	published	\N	\N	https://i.ytimg.com/vi/XfWAKZdelrk/mqdefault.jpg
146	15	31	Japan Attacks New Guinea - Pacific War #32 DOCUMENTARY	\N	D36zkO56bpA	Kings and Generals	1068	0	\N	published	\N	\N	https://i.ytimg.com/vi/D36zkO56bpA/mqdefault.jpg
147	15	32	Japanese War Crimes: Biological Warfare in China - Pacific War #33	\N	M4wc_sz6XHc	Kings and Generals	1011	0	\N	published	\N	\N	https://i.ytimg.com/vi/M4wc_sz6XHc/mqdefault.jpg
148	15	33	Japan Attacks the Continental United States - Pacific War #34 DOCUMENTARY	\N	SxI03tn7V8k	Kings and Generals	1109	0	\N	published	\N	\N	https://i.ytimg.com/vi/SxI03tn7V8k/mqdefault.jpg
149	15	34	Invasion of Buna-Gona - Pacific War #35 DOCUMENTARY	\N	42mm2gUjJzQ	Kings and Generals	1064	0	\N	published	\N	\N	https://i.ytimg.com/vi/42mm2gUjJzQ/mqdefault.jpg
150	15	35	Battle of Kokoda - Pacific War #36 DOCUMENTARY	\N	MWan4wEb2Ro	Kings and Generals	1042	0	\N	published	\N	\N	https://i.ytimg.com/vi/MWan4wEb2Ro/mqdefault.jpg
151	15	36	Invasion of Solomon Islands - Pacific War #37 DOCUMENTARY	\N	ro7rgxYeK_8	Kings and Generals	1264	0	\N	published	\N	\N	https://i.ytimg.com/vi/ro7rgxYeK_8/mqdefault.jpg
152	15	37	Battle of Savo Island - Pacific War #38 DOCUMENTARY	\N	z_gXrpSCrvM	Kings and Generals	1180	0	\N	published	\N	\N	https://i.ytimg.com/vi/z_gXrpSCrvM/mqdefault.jpg
153	15	38	Raid on Makin Island - Pacific War #39 DOCUMENTARY	\N	QJ3YN-QFYbI	Kings and Generals	1180	0	\N	published	\N	\N	https://i.ytimg.com/vi/QJ3YN-QFYbI/mqdefault.jpg
154	15	39	Battle of Eastern Solomons - Pacific War #40 DOCUMENTARY	\N	H28H-mRF0A0	Kings and Generals	1220	0	\N	published	\N	\N	https://i.ytimg.com/vi/H28H-mRF0A0/mqdefault.jpg
155	15	40	Australia's Thermopylae - Battle of Isurava - Pacific War #41 DOCUMENTARY	\N	AwFkaUBHscY	Kings and Generals	1198	0	\N	published	\N	\N	https://i.ytimg.com/vi/AwFkaUBHscY/mqdefault.jpg
156	15	41	Battle of Milne Bay - Pacific War #42 DOCUMENTARY	\N	7XCNjhdWYaQ	Kings and Generals	1258	0	\N	published	\N	\N	https://i.ytimg.com/vi/7XCNjhdWYaQ/mqdefault.jpg
157	15	42	Battle of the Bloody Ridge - Pacific War #43 DOCUMENTARY	\N	YlHi7kSCzYI	Kings and Generals	1003	0	\N	published	\N	\N	https://i.ytimg.com/vi/YlHi7kSCzYI/mqdefault.jpg
158	15	43	Battle of the Ioribaiwa - Pacific War #44 DOCUMENTARY	\N	TB4cm_vqWQI	Kings and Generals	1078	0	\N	published	\N	\N	https://i.ytimg.com/vi/TB4cm_vqWQI/mqdefault.jpg
159	15	44	Battle of Matanikau - Pacific War #45 DOCUMENTARY	\N	Xg4hwxtoPM8	Kings and Generals	1213	0	\N	published	\N	\N	https://i.ytimg.com/vi/Xg4hwxtoPM8/mqdefault.jpg
160	15	45	Battle of Cape Esperance - Pacific War #46 DOCUMENTARY	\N	mqfNY45xYjQ	Kings and Generals	1194	0	\N	published	\N	\N	https://i.ytimg.com/vi/mqfNY45xYjQ/mqdefault.jpg
161	15	46	Kokoda Track Counteroffensive - Pacific War #47 DOCUMENTARY	\N	2yteUdJdE_0	Kings and Generals	1076	0	\N	published	\N	\N	https://i.ytimg.com/vi/2yteUdJdE_0/mqdefault.jpg
162	15	47	Battle for Henderson Field - Pacific War #48 DOCUMENTARY	\N	kPqYKZY6Iac	Kings and Generals	1134	0	\N	published	\N	\N	https://i.ytimg.com/vi/kPqYKZY6Iac/mqdefault.jpg
163	16	0	What Happened After the Great War? Eastern Front Week-by-Week Prelude #1	\N	fyxYFchh634	Kings and Generals	1389	0	\N	published	\N	\N	https://i.ytimg.com/vi/fyxYFchh634/mqdefault.jpg
164	16	1	Rise of the Red Army - Eastern Front Week-by-Week Prelude #2	\N	GqGNRZHW2gg	Kings and Generals	1193	0	\N	published	\N	\N	https://i.ytimg.com/vi/GqGNRZHW2gg/mqdefault.jpg
165	16	2	Weimar Secretly Rebuilds the German Army - Eastern Front Week-by-Week Prelude #3	\N	iFEJsXts2dg	Kings and Generals	949	0	\N	published	\N	\N	https://i.ytimg.com/vi/iFEJsXts2dg/mqdefault.jpg
166	16	3	Rise of Hitler - Eastern Front Week-by-Week Prelude #4	\N	s3vX1AXtf-8	Kings and Generals	996	0	\N	published	\N	\N	https://i.ytimg.com/vi/s3vX1AXtf-8/mqdefault.jpg
167	16	4	Stalin and the New Soviet Military - Eastern Front Week-by-Week Prelude #5	\N	Kcd-sfczHB8	Kings and Generals	1105	0	\N	published	\N	\N	https://i.ytimg.com/vi/Kcd-sfczHB8/mqdefault.jpg
168	16	5	Stalin's Early Wars and Purges - Eastern Front Week-by-Week Prelude #6	\N	pV7kyed7kP4	Kings and Generals	841	0	\N	published	\N	\N	https://i.ytimg.com/vi/pV7kyed7kP4/mqdefault.jpg
169	16	6	Spanish Civil War - Eastern Front Week-by-Week Prelude #7	\N	evt7NpKTlUg	Kings and Generals	932	0	\N	published	\N	\N	https://i.ytimg.com/vi/evt7NpKTlUg/mqdefault.jpg
170	16	7	Why Stalin Turned to Hitler - Eastern Front Week-by-Week Prelude #8	\N	CbMGhD5gHZM	Kings and Generals	809	0	\N	published	\N	\N	https://i.ytimg.com/vi/CbMGhD5gHZM/mqdefault.jpg
171	16	8	The War Begins - Eastern Front Week-by-Week Prelude #9	\N	on_z3Mhw0aA	Kings and Generals	956	0	\N	published	\N	\N	https://i.ytimg.com/vi/on_z3Mhw0aA/mqdefault.jpg
172	16	9	Unready for War: Stalin’s Fatal Mistake Before Operation Barbarossa	\N	xvyZMYMn0g8	Kings and Generals	1096	0	\N	published	\N	\N	https://i.ytimg.com/vi/xvyZMYMn0g8/mqdefault.jpg
173	16	10	How Hitler Planned to Crush the Soviet Union - Eastern Front DOCUMENTARY	\N	-wV1f5GgUj0	Kings and Generals	1083	0	\N	published	\N	\N	https://i.ytimg.com/vi/-wV1f5GgUj0/mqdefault.jpg
174	16	11	Was Blitzkrieg Real?	\N	WYUIaS_B3Z0	Kings and Generals	1150	0	\N	published	\N	\N	https://i.ytimg.com/vi/WYUIaS_B3Z0/mqdefault.jpg
175	16	12	The Largest Invasion in History Begins: Operation Barbarossa	\N	aJbsu394fQ0	Kings and Generals	3963	0	\N	published	\N	\N	https://i.ytimg.com/vi/aJbsu394fQ0/mqdefault.jpg
176	16	13	Red Army on the Run - Operation Barbarossa Continues	\N	jzBwAB9DvdM	Kings and Generals	1040	0	\N	published	\N	\N	https://i.ytimg.com/vi/jzBwAB9DvdM/mqdefault.jpg
177	16	14	Soviet Logistics Early in the War on the Eastern Front	\N	59YLaz876H8	Kings and Generals	1063	0	\N	published	\N	\N	https://i.ytimg.com/vi/59YLaz876H8/mqdefault.jpg
178	16	15	German Tanks Ambushed at Soltsy - Eastern Front DOCUMENTARY	\N	r0nx_W3s4JE	Kings and Generals	1115	0	\N	published	\N	\N	https://i.ytimg.com/vi/r0nx_W3s4JE/mqdefault.jpg
179	16	16	Wehrmacht Wins Battles, But Loses Momentum	\N	ySdR9o1dNQQ	Kings and Generals	1099	0	\N	published	\N	\N	https://i.ytimg.com/vi/ySdR9o1dNQQ/mqdefault.jpg
180	16	17	Hitler's Orders vs Reality - Eastern Front DOCUMENTARY	\N	bAxMNXrVr4o	Kings and Generals	1071	0	\N	published	\N	\N	https://i.ytimg.com/vi/bAxMNXrVr4o/mqdefault.jpg
181	16	18	Fuhrer wants Kyiv - Operation Barbarossa Continues	\N	5_na0sPlpiU	Kings and Generals	1012	0	\N	published	\N	\N	https://i.ytimg.com/vi/5_na0sPlpiU/mqdefault.jpg
182	16	19	Berlin Bombed by the Soviets and Hitler's Kyiv Gamble	\N	_Sjc6kV9WcM	Kings and Generals	1060	0	\N	published	\N	\N	https://i.ytimg.com/vi/_Sjc6kV9WcM/mqdefault.jpg
183	16	20	Zhukov, Guderian and the race to Kyiv	\N	_TBwIQhbb7c	Kings and Generals	1027	0	\N	published	\N	\N	https://i.ytimg.com/vi/_TBwIQhbb7c/mqdefault.jpg
184	16	21	Leningrad Isolated, Moscow in Hitler's Sights - Eastern Front DOCUMENTARY	\N	j2YSQZ-1dbM	Kings and Generals	1198	0	\N	published	\N	\N	https://i.ytimg.com/vi/j2YSQZ-1dbM/mqdefault.jpg
185	16	22	Soviet Disaster in Ukraine - Eastern Front DOCUMENTARY	\N	BFlMffSPc8Y	Kings and Generals	1280	0	\N	published	\N	\N	https://i.ytimg.com/vi/BFlMffSPc8Y/mqdefault.jpg
186	16	23	Hitler Orders City’s Erasure - Zhukov Saves Leningrad - Eastern Front	\N	E6B1ShAfl2Y	Kings and Generals	1109	0	\N	published	\N	\N	https://i.ytimg.com/vi/E6B1ShAfl2Y/mqdefault.jpg
187	16	24	Eastern Front #16 - Operation Typhoon Begins - YouTube Member Exclusive	\N	-2PVgPyVBR0	Kings and Generals	1138	0	\N	published	\N	\N	https://i.ytimg.com/vi/-2PVgPyVBR0/mqdefault.jpg
188	16	25	Eastern Front #17 - Gamble for Moscow - YouTube Member Exclusive	\N	j7XgbnawAEo	Kings and Generals	1198	0	\N	published	\N	\N	https://i.ytimg.com/vi/j7XgbnawAEo/mqdefault.jpg
189	16	26	Eastern Front #18 - Vyazma-Bryansk Encirclements - YouTube Member Exclusive	\N	lFoEOvmAr6c	Kings and Generals	1165	0	\N	published	\N	\N	https://i.ytimg.com/vi/lFoEOvmAr6c/mqdefault.jpg
190	16	27	Eastern Front #19 - Mud, Blood, and Typhoon - YouTube Member Exclusive	\N	zQtO4c46bqo	Kings and Generals	1099	0	\N	published	\N	\N	https://i.ytimg.com/vi/zQtO4c46bqo/mqdefault.jpg
191	16	28	Eastern Front #20 - Tikhvin Offensive - YouTube Member EXCLUSIVE	\N	bCtJxgfI6SU	Kings and Generals	1230	0	\N	published	\N	\N	https://i.ytimg.com/vi/bCtJxgfI6SU/mqdefault.jpg
192	16	29	Eastern Front #21 - Wehrmacht Struggles in Mud - YouTube Member EXCLUSIVE	\N	lY1keV848Vs	Kings and Generals	1324	0	\N	published	\N	\N	https://i.ytimg.com/vi/lY1keV848Vs/mqdefault.jpg
193	16	30	Eastern Front #22 - Collective German Delusions - YouTube Member EXCLUSIVE	\N	XfFFC9RiNBM	Kings and Generals	1396	0	\N	published	\N	\N	https://i.ytimg.com/vi/XfFFC9RiNBM/mqdefault.jpg
194	16	31	Eastern Front #23 - Tikhvin at Last! - YouTube Member EXCLUSIVE	\N	zEeSwbCVLlo	Kings and Generals	1409	0	\N	published	\N	\N	https://i.ytimg.com/vi/zEeSwbCVLlo/mqdefault.jpg
195	16	32	Eastern Front #24 - Winter Arrives - YouTube Member EXCLUSIVE	\N	TzLSSS0OjQA	Kings and Generals	1480	0	\N	published	\N	\N	https://i.ytimg.com/vi/TzLSSS0OjQA/mqdefault.jpg
196	16	33	Eastern Front #25 - Battle for Moscow Begins - YouTube Member EXCLUSIVE	\N	4F3a6XecOXc	Kings and Generals	1706	0	\N	published	\N	\N	https://i.ytimg.com/vi/4F3a6XecOXc/mqdefault.jpg
197	16	34	Eastern Front #26 - Red Army's First Victory - YouTube Member EXCLUSIVE	\N	9e7SRlPJ9yw	Kings and Generals	1333	0	\N	published	\N	\N	https://i.ytimg.com/vi/9e7SRlPJ9yw/mqdefault.jpg
198	16	35	Eastern Front #27 - Moscow out of Reach - YouTube Member EXCLUSIVE	\N	vEvXlBhha6w	Kings and Generals	1423	0	\N	published	\N	\N	https://i.ytimg.com/vi/vEvXlBhha6w/mqdefault.jpg
199	16	36	Eastern Front #28 - Red Army Strikes Back - YouTube Member EXCLUSIVE	\N	FpYGhi-IGhQ	Kings and Generals	1443	0	\N	published	\N	\N	https://i.ytimg.com/vi/FpYGhi-IGhQ/mqdefault.jpg
200	16	37	Eastern Front #29 - Hitler Saves Army Group Center - YouTube Member EXCLUSIVE	\N	KwS7I30jeRw	Kings and Generals	1400	0	\N	published	\N	\N	https://i.ytimg.com/vi/KwS7I30jeRw/mqdefault.jpg
201	16	38	Eastern Front #30 - Guderian Goes Rogue - YouTube Member EXCLUSIVE	\N	a_8n9wgTwrk	Kings and Generals	1332	0	\N	published	\N	\N	https://i.ytimg.com/vi/a_8n9wgTwrk/mqdefault.jpg
202	16	39	Eastern Front #31 - Hitler steals the Army’s trains - YouTube Member EXCLUSIVE	\N	p1cOasUiDbM	Kings and Generals	1401	0	\N	published	\N	\N	https://i.ytimg.com/vi/p1cOasUiDbM/mqdefault.jpg
203	16	40	Eastern Front #32 - Stalin Snatches Defeat from Victory - YouTube Member EXCLUSIVE	\N	0HdfN_3JBro	Kings and Generals	1490	0	\N	published	\N	\N	https://i.ytimg.com/vi/0HdfN_3JBro/mqdefault.jpg
204	16	41	Eastern Front #33 - Back to Königsberg - YouTube Member EXCLUSIVE	\N	vP_GiosxEr0	Kings and Generals	1321	0	\N	published	\N	\N	https://i.ytimg.com/vi/vP_GiosxEr0/mqdefault.jpg
205	16	42	Eastern Front #34 - Model's Model Counterattack - YouTube Member EXCLUSIVE	\N	yXyXxCUSKH8	Kings and Generals	1379	0	\N	published	\N	\N	https://i.ytimg.com/vi/yXyXxCUSKH8/mqdefault.jpg
206	16	43	Eastern Front #35 - Rzhev Meatgrinder Begins - YouTube Member EXCLUSIVE	\N	zZ5Z8-6Gud8	Kings and Generals	1403	0	\N	published	\N	\N	https://i.ytimg.com/vi/zZ5Z8-6Gud8/mqdefault.jpg
207	16	44	Eastern Front #36 - Who is Encircling Whom? - YouTube Member EXCLUSIVE	\N	mqqDPpTA-hI	Kings and Generals	1393	0	\N	published	\N	\N	https://i.ytimg.com/vi/mqqDPpTA-hI/mqdefault.jpg
208	16	45	Eastern Front #37 - Chaos Around Vyazma - YouTube Member EXCLUSIVE	\N	xdqfZYZ1Aq4	Kings and Generals	1268	0	\N	published	\N	\N	https://i.ytimg.com/vi/xdqfZYZ1Aq4/mqdefault.jpg
209	16	46	Eastern Front #38 - Red Army Overextends - YouTube Member EXCLUSIVE	\N	BR0UW9LWVxU	Kings and Generals	1345	0	\N	published	\N	\N	https://i.ytimg.com/vi/BR0UW9LWVxU/mqdefault.jpg
210	16	47	Eastern Front #39 - Can Sevastopol be Rescued? - YouTube Member EXCLUSIVE	\N	2Lug6SNBhU4	Kings and Generals	1423	0	\N	published	\N	\N	https://i.ytimg.com/vi/2Lug6SNBhU4/mqdefault.jpg
211	16	48	Eastern Front #40 - Fall of Yukhnov - YouTube Member EXCLUSIVE	\N	HYTFFEUWZeo	Kings and Generals	1350	0	\N	published	\N	\N	https://i.ytimg.com/vi/HYTFFEUWZeo/mqdefault.jpg
212	16	49	Eastern Front #41 - Offensive Delayed - YouTube Member EXCLUSIVE	\N	DwsbDooKGOg	Kings and Generals	1331	0	\N	published	\N	\N	https://i.ytimg.com/vi/DwsbDooKGOg/mqdefault.jpg
213	16	50	Eastern Front #42 - Operation Raubtier - YouTube Member EXCLUSIVE	\N	PTRY7dZdU_0	Kings and Generals	1301	0	\N	published	\N	\N	https://i.ytimg.com/vi/PTRY7dZdU_0/mqdefault.jpg
214	16	51	Eastern Front #43 - Operation Brückenschlag - YouTube Member EXCLUSIVE UPDATED	\N	Q1mSWaVbbKU	Kings and Generals	1397	0	\N	published	\N	\N	https://i.ytimg.com/vi/Q1mSWaVbbKU/mqdefault.jpg
215	16	52	Eastern Front #44 - Best Laid Plans - YouTube Member EXCLUSIVE UPDATED	\N	pDkRmXp24yU	Kings and Generals	1472	0	\N	published	\N	\N	https://i.ytimg.com/vi/pDkRmXp24yU/mqdefault.jpg
216	16	53	Eastern Front #45 - Timoshenko assumes Direct Control - YouTube Member EXCLUSIVE UPDATED	\N	NbBt7TegK_4	Kings and Generals	1399	0	\N	published	\N	\N	https://i.ytimg.com/vi/NbBt7TegK_4/mqdefault.jpg
217	16	54	Eastern Front #46 - End of the 33rd - YouTube Member EXCLUSIVE UPDATED	\N	JssSUWNdLKY	Kings and Generals	1358	0	\N	published	\N	\N	https://i.ytimg.com/vi/JssSUWNdLKY/mqdefault.jpg
218	16	55	Eastern Front #47 - Soviet Winter Offensive is Over - YouTube Member EXCLUSIVE	\N	M9Ps_zVGes0	Kings and Generals	1376	0	\N	published	\N	\N	https://i.ytimg.com/vi/M9Ps_zVGes0/mqdefault.jpg
219	16	56	Eastern Front #48 - Siege of Kholm - YouTube Member EXCLUSIVE	\N	djKFARxiH8A	Kings and Generals	1418	0	\N	published	\N	\N	https://i.ytimg.com/vi/djKFARxiH8A/mqdefault.jpg
220	16	57	Eastern Front #49 - Operation Trappenjagd - YouTube Member EXCLUSIVE	\N	7sbaaADZ8lc	Kings and Generals	1383	0	\N	published	\N	\N	https://i.ytimg.com/vi/7sbaaADZ8lc/mqdefault.jpg
221	16	58	Eastern Front #50 - The 2nd Battle of Kharkiv - YouTube Member EXCLUSIVE	\N	xkvM64pj96o	Kings and Generals	1382	0	\N	published	\N	\N	https://i.ytimg.com/vi/xkvM64pj96o/mqdefault.jpg
222	16	59	Eastern Front #51 - Disaster on the Donets- YouTube Member EXCLUSIVE	\N	DRm1tE-EqCs	Kings and Generals	1385	0	\N	published	\N	\N	https://i.ytimg.com/vi/DRm1tE-EqCs/mqdefault.jpg
223	16	60	Eastern Front #52 - Disaster After Disaster - YouTube Member EXCLUSIVE	\N	FGj7N-K130k	Kings and Generals	1329	0	\N	published	\N	\N	https://i.ytimg.com/vi/FGj7N-K130k/mqdefault.jpg
224	16	61	Eastern Front #53 - Barrage of Sevastopol - YouTube Member EXCLUSIVE	\N	dJh265VDFzQ	Kings and Generals	1354	0	\N	published	\N	\N	https://i.ytimg.com/vi/dJh265VDFzQ/mqdefault.jpg
225	16	62	Eastern Front #54 - Operation Wilhelm - YouTube Member EXCLUSIVE	\N	_vbhtgi2E0Y	Kings and Generals	1392	0	\N	published	\N	\N	https://i.ytimg.com/vi/_vbhtgi2E0Y/mqdefault.jpg
226	16	63	Eastern Front #55 - Sevastopol is cracking - YouTube Member EXCLUSIVE	\N	Iu4F-p2gAmU	Kings and Generals	1432	0	\N	published	\N	\N	https://i.ytimg.com/vi/Iu4F-p2gAmU/mqdefault.jpg
240	17	0	Anglo-Saxon Apocalypse: The Road to 1066	\N	Zi6DBRJFXjQ	The Rest Is History	3315	0	\N	published	\N	\N	https://i.ytimg.com/vi/Zi6DBRJFXjQ/mqdefault.jpg
227	16	64	Eastern Front #56 - Fridericus II - YouTube Member EXCLUSIVE	\N	sRM6iI6gcgU	Kings and Generals	1380	0	\N	published	\N	\N	https://i.ytimg.com/vi/sRM6iI6gcgU/mqdefault.jpg
228	16	65	Eastern Front #57 - Fall Blau I - YouTube Member EXCLUSIVE	\N	lMFnIkNX6j0	Kings and Generals	1655	0	\N	published	\N	\N	https://i.ytimg.com/vi/lMFnIkNX6j0/mqdefault.jpg
229	16	66	Eastern Front #58 - Operation Clausewitz - YouTube Member EXCLUSIVE	\N	cTf5EfN-ybs	Kings and Generals	1603	0	\N	published	\N	\N	https://i.ytimg.com/vi/cTf5EfN-ybs/mqdefault.jpg
230	16	67	Eastern Front #59 - Vlasov captured/Bock fired - YouTube Member EXCLUSIVE	\N	qNCxQsyfu4k	Kings and Generals	1414	0	\N	published	\N	\N	https://i.ytimg.com/vi/qNCxQsyfu4k/mqdefault.jpg
231	16	68	Eastern Front #60 - Drunk on illusory victory - YouTube Member EXCLUSIVE	\N	_l0vUATnBYU	Kings and Generals	1513	0	\N	published	\N	\N	https://i.ytimg.com/vi/_l0vUATnBYU/mqdefault.jpg
232	16	69	Eastern Front #61 - Order No 227 - YouTube Member EXCLUSIVE	\N	wjJDNENd-kU	Kings and Generals	1778	0	\N	published	\N	\N	https://i.ytimg.com/vi/wjJDNENd-kU/mqdefault.jpg
233	16	70	Eastern Front #62 - The Rzhev Meatgrinder Escalates - YouTube Member EXCLUSIVE	\N	KX91OHFtPPA	Kings and Generals	1592	0	\N	published	\N	\N	https://i.ytimg.com/vi/KX91OHFtPPA/mqdefault.jpg
234	16	71	Eastern Front #63 - Maykop Secured But Charred - YouTube Member EXCLUSIVE	\N	SCHDsGE5HRw	Kings and Generals	1681	0	\N	published	\N	\N	https://i.ytimg.com/vi/SCHDsGE5HRw/mqdefault.jpg
235	16	72	Eastern Front #64 - The Don Bridgeheads - YouTube Member EXCLUSIVE	\N	dxI4XLpQUck	Kings and Generals	2105	0	\N	published	\N	\N	https://i.ytimg.com/vi/dxI4XLpQUck/mqdefault.jpg
236	16	73	Eastern Front #65 - Race to the Volga - YouTube Member EXCLUSIVE	\N	mi3sqm0V9RY	Kings and Generals	1811	0	\N	published	\N	\N	https://i.ytimg.com/vi/mi3sqm0V9RY/mqdefault.jpg
237	16	74	Eastern Front #66 - Stalingrad Reached - YouTube Member EXCLUSIVE	\N	5SiUq2-Sg-w	Kings and Generals	1599	0	\N	published	\N	\N	https://i.ytimg.com/vi/5SiUq2-Sg-w/mqdefault.jpg
241	17	1	Revenge of the Vikings: The Road to 1066 (Episode 2)	\N	71TmCEwmoKE	The Rest Is History	3540	0	\N	published	\N	\N	https://i.ytimg.com/vi/71TmCEwmoKE/mqdefault.jpg
242	17	2	The Rise of the Normans: The Road to 1066 (Episode 3)	\N	4MlKPXe0mgQ	The Rest Is History	3283	0	\N	published	\N	\N	https://i.ytimg.com/vi/4MlKPXe0mgQ/mqdefault.jpg
243	17	3	Edward the Confessor's Tumultuous Reign: The Road to 1066 (Episode 4)	\N	wC5-Lz9pgFk	The Rest Is History	3407	0	\N	published	\N	\N	https://i.ytimg.com/vi/wC5-Lz9pgFk/mqdefault.jpg
244	17	4	Harald Hardrada: The Last Viking	\N	J5xk5kx-PxI	The Rest Is History	3471	0	\N	published	\N	\N	https://i.ytimg.com/vi/J5xk5kx-PxI/mqdefault.jpg
245	17	5	The Viking Warriors of Rome: Harald Hardrada (Episode 2)	\N	uRGu9tSa-wY	The Rest Is History	3698	0	\N	published	\N	\N	https://i.ytimg.com/vi/uRGu9tSa-wY/mqdefault.jpg
246	17	6	1066 Episode 1: The Shadows of War...	\N	xRzSFmelwIc	The Rest Is History	3462	0	\N	published	\N	\N	https://i.ytimg.com/vi/xRzSFmelwIc/mqdefault.jpg
247	17	7	1066: The Battle of Stamford Bridge (Episode 2)	\N	LQ4eIAxEtaA	The Rest Is History	3894	0	\N	published	\N	\N	https://i.ytimg.com/vi/LQ4eIAxEtaA/mqdefault.jpg
248	17	8	The Brutal Battle of Hastings (1066 Episode 3)	\N	yH1v3C7XYX8	The Rest Is History	3248	0	\N	published	\N	\N	https://i.ytimg.com/vi/yH1v3C7XYX8/mqdefault.jpg
249	17	9	How William Conquered England: 1066 (Final Episode)	\N	5P9w0VZQ3a0	The Rest Is History	3659	0	\N	published	\N	\N	https://i.ytimg.com/vi/5P9w0VZQ3a0/mqdefault.jpg
250	18	0	A Point About the Wars of the Roses   Yes, it's Plural!	\N	QaNyHpNlMHk	History With Hilbert	640	0	\N	published	\N	\N	https://i.ytimg.com/vi/QaNyHpNlMHk/mqdefault.jpg
251	18	1	What was the Breton Crisis?	\N	ftaD0OMCXec	History With Hilbert	591	0	\N	published	\N	\N	https://i.ytimg.com/vi/ftaD0OMCXec/mqdefault.jpg
254	18	2	Symbols and Symbolism in the Wars of the Roses Part II	\N	t_8VCAkFm1U	History With Hilbert	922	0	\N	published	\N	\N	https://i.ytimg.com/vi/t_8VCAkFm1U/mqdefault.jpg
255	18	3	Symbols and  Symbolism in the Wars of the Roses	\N	JKhN3r8m_Bk	History With Hilbert	891	0	\N	published	\N	\N	https://i.ytimg.com/vi/JKhN3r8m_Bk/mqdefault.jpg
252	18	4	How Henry VII Became Stinking Rich - Financial Policy and Economics	\N	M_zUalK9-aU	History With Hilbert	970	0	\N	published	\N	\N	https://i.ytimg.com/vi/M_zUalK9-aU/mqdefault.jpg
253	18	5	How Henry VII Killed the Wars of the Roses - The Consolidation of Power (1485-1501)	\N	B1S55Jfb-1U	History With Hilbert	1606	0	\N	published	\N	\N	https://i.ytimg.com/vi/B1S55Jfb-1U/mqdefault.jpg
258	19	0	King Henry VII (1485 - 1509) - 10 Minute History	\N	4TIrgZ6taD4	History With Hilbert	612	0	\N	published	\N	\N	https://i.ytimg.com/vi/4TIrgZ6taD4/mqdefault.jpg
257	19	1	Henry VIII (1509 - 1547) - 10 Minute History	\N	ltrTUGeK5DQ	History With Hilbert	601	0	\N	published	\N	\N	https://i.ytimg.com/vi/ltrTUGeK5DQ/mqdefault.jpg
266	19	2	Why Everyone Was Terrified Of This Dying King | Henry VIII Man Monarch Monster	\N	DAPv30pm6CQ	British History	2690	0	\N	published	\N	\N	https://i.ytimg.com/vi/DAPv30pm6CQ/mqdefault.jpg
267	19	3	The King Who Executed His Own Queen | Henry VIII Man Monarch Monster	\N	4u5A5mbJxbc	British History	2679	0	\N	published	\N	\N	https://i.ytimg.com/vi/4u5A5mbJxbc/mqdefault.jpg
268	19	4	How The Spare Heir Became A Cruel Monster | Henry VIII Man Monarch Monster	\N	ndC2up3OHhg	British History	2690	0	\N	published	\N	\N	https://i.ytimg.com/vi/ndC2up3OHhg/mqdefault.jpg
269	19	5	The Decline of Henry VIII: Truth vs Image | Henry VIII Man, Monarch, Monster	\N	kjOCFUPuMIM	British History	2690	0	\N	published	\N	\N	https://i.ytimg.com/vi/kjOCFUPuMIM/mqdefault.jpg
270	19	6	From Love to Execution: Henry VIII’s Ruthless Reign | Henry VIII Man, Monarch, Monster	\N	BkMEZWIWR7w	British History	2679	0	\N	published	\N	\N	https://i.ytimg.com/vi/BkMEZWIWR7w/mqdefault.jpg
271	19	7	Henry VIII Before the Throne: The Untold Story | Henry VIII Man, Monarch, Monster	\N	jxl8MMdTlNE	British History	2690	0	\N	published	\N	\N	https://i.ytimg.com/vi/jxl8MMdTlNE/mqdefault.jpg
259	19	8	Edward VI (1547 - 1553) - 10 Minute History	\N	BMm03Tg2XPA	History With Hilbert	600	0	\N	published	\N	\N	https://i.ytimg.com/vi/BMm03Tg2XPA/mqdefault.jpg
260	19	9	Mary I (1553 - 1558) - 10 Minute History	\N	sMBVLSaJ92I	History With Hilbert	601	0	\N	published	\N	\N	https://i.ytimg.com/vi/sMBVLSaJ92I/mqdefault.jpg
256	19	10	Elizabeth I (1558 - 1603) - 10 Minute History	\N	UvCd6yi1Bao	History With Hilbert	607	0	\N	published	\N	\N	https://i.ytimg.com/vi/UvCd6yi1Bao/mqdefault.jpg
272	20	0	Seringapatam 1799: Storming The Tiger's Fortress	\N	UaVzoJbgr20	The History Chap	2054	0	\N	published	\N	\N	https://i.ytimg.com/vi/UaVzoJbgr20/mqdefault.jpg
273	20	1	Admiral Horatio Nelson's Final Victory - Battle of Trafalgar	\N	0zJUdLaw_s8	The History Chap	1003	0	\N	published	\N	\N	https://i.ytimg.com/vi/0zJUdLaw_s8/mqdefault.jpg
274	20	2	The Castle Hill Rebellion 1804: British vs Irish Convicts in Australia	\N	tI-g74sfvak	The History Chap	1162	0	\N	published	\N	\N	https://i.ytimg.com/vi/tI-g74sfvak/mqdefault.jpg
275	20	3	The Mutiny on the Bounty: What Really Happened?	\N	9rkx5QdIWrU	The History Chap	1112	0	\N	published	\N	\N	https://i.ytimg.com/vi/9rkx5QdIWrU/mqdefault.jpg
276	20	4	The Rum Rebellion: British Army Coup	\N	oUPQVwngCQE	The History Chap	1262	0	\N	published	\N	\N	https://i.ytimg.com/vi/oUPQVwngCQE/mqdefault.jpg
277	20	5	Britain's Strangest Battle: Redcoats vs the Messiah of Kent	\N	HVC7TLhW_Ss	The History Chap	1043	0	\N	published	\N	\N	https://i.ytimg.com/vi/HVC7TLhW_Ss/mqdefault.jpg
278	20	6	Why Did The Royal Navy Attack Acre in 1840?	\N	7qBrrXRtV3M	The History Chap	1186	0	\N	published	\N	\N	https://i.ytimg.com/vi/7qBrrXRtV3M/mqdefault.jpg
279	20	7	The British & Irish at the Alamo: An Untold Story	\N	O_gVhlKEYdI	The History Chap	1170	0	\N	published	\N	\N	https://i.ytimg.com/vi/O_gVhlKEYdI/mqdefault.jpg
280	20	8	When Hawaii Almost Became British By Mistake!	\N	1Z9rkJOWr3g	The History Chap	1262	0	\N	published	\N	\N	https://i.ytimg.com/vi/1Z9rkJOWr3g/mqdefault.jpg
281	20	9	The Forgotten Crimean War Battle Fought In The Pacific	\N	jauVXOgRjqc	The History Chap	1042	0	\N	published	\N	\N	https://i.ytimg.com/vi/jauVXOgRjqc/mqdefault.jpg
282	20	10	The White Indian Mutiny: When Britain's Own Heroes Rebelled	\N	c1wpDkVMwCE	The History Chap	866	0	\N	published	\N	\N	https://i.ytimg.com/vi/c1wpDkVMwCE/mqdefault.jpg
285	20	13	Last Stand in Africa - The Shangani Patrol 1893	\N	p6mLj9gn-DQ	The History Chap	1701	0	\N	published	\N	\N	https://i.ytimg.com/vi/p6mLj9gn-DQ/mqdefault.jpg
286	20	14	Dawn Attack on the Nile: The Battle of Firket 1896	\N	332M7ZclcRw	The History Chap	1301	0	\N	published	\N	\N	https://i.ytimg.com/vi/332M7ZclcRw/mqdefault.jpg
287	20	15	Battle at 16,000 Feet: Britain vs Tibet war 1903-04	\N	dQsO9xBbewg	The History Chap	1450	0	\N	published	\N	\N	https://i.ytimg.com/vi/dQsO9xBbewg/mqdefault.jpg
288	20	16	Zulu's Greatest Injustice: The True Story of Henry Hook VC	\N	f99EfFG3MiU	The History Chap	1349	0	\N	published	\N	\N	https://i.ytimg.com/vi/f99EfFG3MiU/mqdefault.jpg
289	20	17	Britain's Other Crimean War: Naval Campaign in the Baltic	\N	ANNNspZEHEI	The History Chap	1605	0	\N	published	\N	\N	https://i.ytimg.com/vi/ANNNspZEHEI/mqdefault.jpg
290	20	18	Britain's Forgotten Chinese Territory: Weihaiwei	\N	FuhQYA8iw8g	The History Chap	1338	0	\N	published	\N	\N	https://i.ytimg.com/vi/FuhQYA8iw8g/mqdefault.jpg
291	20	19	General Charles Gordon - the reality vs the film “Khartoum”	\N	ffZdOmN5kPo	The History Chap	1620	0	\N	published	\N	\N	https://i.ytimg.com/vi/ffZdOmN5kPo/mqdefault.jpg
292	20	20	Why Did Britain Fight Russia In The Crimean War?	\N	qVnPAOdG6_E	The History Chap	1522	0	\N	published	\N	\N	https://i.ytimg.com/vi/qVnPAOdG6_E/mqdefault.jpg
293	20	21	The Victorian War That Still Haunts Iran Today	\N	Gfb_psMjxDs	The History Chap	1351	0	\N	published	\N	\N	https://i.ytimg.com/vi/Gfb_psMjxDs/mqdefault.jpg
294	20	22	Tristan da Cunha: Britain's Most Remote Colony & The Forgotten Garrison	\N	FtJ_Mq_Fwq0	The History Chap	1366	0	\N	published	\N	\N	https://i.ytimg.com/vi/FtJ_Mq_Fwq0/mqdefault.jpg
295	20	23	The Battle of Assaye 1803: Was This Wellington's Hardest Battle?	\N	HPJ7bI3KboE	The History Chap	1217	0	\N	published	\N	\N	https://i.ytimg.com/vi/HPJ7bI3KboE/mqdefault.jpg
296	20	24	He survived Zulu War,  Indian Mutiny & Boer War: John Dartnell	\N	jkuAkamoYAU	The History Chap	1408	0	\N	published	\N	\N	https://i.ytimg.com/vi/jkuAkamoYAU/mqdefault.jpg
297	20	25	Did "Zulu" Get It Wrong? The Mystery of Lt. Gert Adendorff	\N	bDO0bRLJ-BU	The History Chap	1312	0	\N	published	\N	\N	https://i.ytimg.com/vi/bDO0bRLJ-BU/mqdefault.jpg
298	20	26	The Abyssinian Expedition: Britain's Most Daring Rescue	\N	IawdMAqiw5s	The History Chap	1163	0	\N	published	\N	\N	https://i.ytimg.com/vi/IawdMAqiw5s/mqdefault.jpg
299	20	27	The Forgotten British Soldiers Who Fought in the Papal Army 1861-1870	\N	WXY60y5fLFA	The History Chap	1081	0	\N	published	\N	\N	https://i.ytimg.com/vi/WXY60y5fLFA/mqdefault.jpg
300	20	28	The Bravest Man To Ever Wear A Redcoat?	\N	wi-Y5q4I_0o	The History Chap	1337	0	\N	published	\N	\N	https://i.ytimg.com/vi/wi-Y5q4I_0o/mqdefault.jpg
301	20	29	The War Of The Golden Stool: Britain's Colonial Blunder in Africa	\N	ygv_sS4wB54	The History Chap	1435	0	\N	published	\N	\N	https://i.ytimg.com/vi/ygv_sS4wB54/mqdefault.jpg
302	20	30	"The Man Who Would Be King" - Film vs History	\N	tHfmRt4yvXk	The History Chap	1326	0	\N	published	\N	\N	https://i.ytimg.com/vi/tHfmRt4yvXk/mqdefault.jpg
303	20	31	The Forgotten Hero of Isandlwana: The Story of Samuel Wassall VC	\N	QB6_GifQf0g	The History Chap	882	0	\N	published	\N	\N	https://i.ytimg.com/vi/QB6_GifQf0g/mqdefault.jpg
304	20	32	Who Was The Oldest Victoria Cross Recipient?	\N	HN8NkaBX4KY	The History Chap	697	0	\N	published	\N	\N	https://i.ytimg.com/vi/HN8NkaBX4KY/mqdefault.jpg
305	20	33	Gujrat, The Battle That Changed India: Sikhs vs British Empire	\N	Q4AAJDgebFQ	The History Chap	1277	0	\N	published	\N	\N	https://i.ytimg.com/vi/Q4AAJDgebFQ/mqdefault.jpg
306	20	34	How A Shakespeare Relative Outsmarted The Russian Empire?	\N	Sr8aGjnQPOE	The History Chap	744	0	\N	published	\N	\N	https://i.ytimg.com/vi/Sr8aGjnQPOE/mqdefault.jpg
307	20	35	Heligoland, The Tiny Forgotten Outpost of the British Empire	\N	K4c36uPd57E	The History Chap	881	0	\N	published	\N	\N	https://i.ytimg.com/vi/K4c36uPd57E/mqdefault.jpg
308	20	36	Was this the Unluckiest Regiment in the British Army?	\N	_qxUmzqQ_cE	The History Chap	1404	0	\N	published	\N	\N	https://i.ytimg.com/vi/_qxUmzqQ_cE/mqdefault.jpg
309	20	37	The Battle of New Orleans 1815	\N	z6wqT2pJ6c8	The History Chap	1192	0	\N	published	\N	\N	https://i.ytimg.com/vi/z6wqT2pJ6c8/mqdefault.jpg
310	20	38	Redcoats Fight in Australia - The Battle of The Eureka Stockade	\N	jw2UZua9GP8	The History Chap	1215	0	\N	published	\N	\N	https://i.ytimg.com/vi/jw2UZua9GP8/mqdefault.jpg
311	20	39	2nd Anglo Sikh War:  Who Won the Battle of Ramnagar 1848?	\N	9Zt2k9Y458Y	The History Chap	944	0	\N	published	\N	\N	https://i.ytimg.com/vi/9Zt2k9Y458Y/mqdefault.jpg
312	20	40	How Queen Victoria's HUSBAND Averted US-British War in 1861!	\N	pRy9E-GK3gc	The History Chap	1091	0	\N	published	\N	\N	https://i.ytimg.com/vi/pRy9E-GK3gc/mqdefault.jpg
313	20	41	Was This Battle India's Waterloo? Sobraon 1846	\N	ghXEArhq0Yg	The History Chap	928	0	\N	published	\N	\N	https://i.ytimg.com/vi/ghXEArhq0Yg/mqdefault.jpg
314	20	42	Punished Heroes: The Men Stripped Of The Victoria Cross	\N	95b5AEfUQl8	The History Chap	1166	0	\N	published	\N	\N	https://i.ytimg.com/vi/95b5AEfUQl8/mqdefault.jpg
315	20	43	What Happened At The Charge Of The 16th Lancers, Aliwal 1846?	\N	tJEbO35rv8Y	The History Chap	884	0	\N	published	\N	\N	https://i.ytimg.com/vi/tJEbO35rv8Y/mqdefault.jpg
316	20	44	Forgotten White Rajah of Sarawak's Battles with the Borneo Pirates	\N	1Vabg4IORC0	The History Chap	895	0	\N	published	\N	\N	https://i.ytimg.com/vi/1Vabg4IORC0/mqdefault.jpg
317	20	45	The Battle of Ferozeshah 1845 - First Anglo Sikh War	\N	uZhLektXFhE	The History Chap	846	0	\N	published	\N	\N	https://i.ytimg.com/vi/uZhLektXFhE/mqdefault.jpg
318	20	46	The Making of Nelson: The Battle of Cape St. Vincent 1797	\N	-H7Cf0wL7Ns	The History Chap	870	0	\N	published	\N	\N	https://i.ytimg.com/vi/-H7Cf0wL7Ns/mqdefault.jpg
319	20	47	The Only British Soldier Captured By The Zulus?	\N	5cfLQYqmcH0	The History Chap	803	0	\N	published	\N	\N	https://i.ytimg.com/vi/5cfLQYqmcH0/mqdefault.jpg
320	20	48	The Battle of Mudki 1845 -  First Anglo Sikh War	\N	VOqd9MecsEo	The History Chap	1096	0	\N	published	\N	\N	https://i.ytimg.com/vi/VOqd9MecsEo/mqdefault.jpg
321	20	49	Victoria Cross HEROES Only One Family Holds This Record!	\N	Mtm7efh4vr0	The History Chap	862	0	\N	published	\N	\N	https://i.ytimg.com/vi/Mtm7efh4vr0/mqdefault.jpg
322	20	50	US Civil War Veterans Invade Canada - The Fenian Invasion 1866	\N	UDWTMEYUXu8	The History Chap	960	0	\N	published	\N	\N	https://i.ytimg.com/vi/UDWTMEYUXu8/mqdefault.jpg
323	20	51	Only Man Awarded Both Victoria Cross & Iron Cross	\N	BzpXT3SEngk	The History Chap	819	0	\N	published	\N	\N	https://i.ytimg.com/vi/BzpXT3SEngk/mqdefault.jpg
324	20	52	The Emin Pasha Expedition: Journey Into Africa's "Heart of Darkness"	\N	e9NAwMSBk2g	The History Chap	1311	0	\N	published	\N	\N	https://i.ytimg.com/vi/e9NAwMSBk2g/mqdefault.jpg
325	20	53	The Little-Known Battle of Inyezane - Anglo Zulu War 1879	\N	I3nF0EIY3v0	The History Chap	911	0	\N	published	\N	\N	https://i.ytimg.com/vi/I3nF0EIY3v0/mqdefault.jpg
326	20	54	The Shocking Truth About the Royal Navy West Africa Squadron NO ONE Tells You	\N	uyns8T23jv8	The History Chap	949	0	\N	published	\N	\N	https://i.ytimg.com/vi/uyns8T23jv8/mqdefault.jpg
327	20	55	The Fashoda Incident - The Nearly Britain v France War	\N	Xd-erO6rVrY	The History Chap	1574	0	\N	published	\N	\N	https://i.ytimg.com/vi/Xd-erO6rVrY/mqdefault.jpg
328	20	56	The Forgotten Hero Who ALMOST Stopped the Boer War	\N	-vr_DvOLNnA	The History Chap	1398	0	\N	published	\N	\N	https://i.ytimg.com/vi/-vr_DvOLNnA/mqdefault.jpg
329	20	57	Thomas Cochrane: The Real Master &  Commander	\N	BQT0IhIqBJk	The History Chap	1014	0	\N	published	\N	\N	https://i.ytimg.com/vi/BQT0IhIqBJk/mqdefault.jpg
330	20	58	When The British Fought The Gurkhas | Anglo Nepalese War 1814-16	\N	jUZ7AXgnjFc	The History Chap	1436	0	\N	published	\N	\N	https://i.ytimg.com/vi/jUZ7AXgnjFc/mqdefault.jpg
331	20	59	"Women & Children First" - HMS Birkenhead Disaster	\N	epOcZCafPvI	The History Chap	594	0	\N	published	\N	\N	https://i.ytimg.com/vi/epOcZCafPvI/mqdefault.jpg
332	20	60	The Battle of Hlobane 1879 - Anglo Zulu War	\N	77YoB8imTMw	The History Chap	2185	0	\N	published	\N	\N	https://i.ytimg.com/vi/77YoB8imTMw/mqdefault.jpg
333	20	61	Death & Glory At  the Taku Forts, China 1860  (P2)	\N	Z5iUCB6Bmnk	The History Chap	1694	0	\N	published	\N	\N	https://i.ytimg.com/vi/Z5iUCB6Bmnk/mqdefault.jpg
334	20	62	2nd Opium War - Storming of the Taku Forts  (Part1of 2)	\N	PLJbzHKWwK8	The History Chap	1453	0	\N	published	\N	\N	https://i.ytimg.com/vi/PLJbzHKWwK8/mqdefault.jpg
335	20	63	First Opium War Explained  (Great Britain v China)	\N	UmKR2SnvSno	The History Chap	1959	0	\N	published	\N	\N	https://i.ytimg.com/vi/UmKR2SnvSno/mqdefault.jpg
336	20	64	The Real Story Of "55 Days At Peking" & The Boxer Rebellion	\N	rCph5i7KbA0	The History Chap	1781	0	\N	published	\N	\N	https://i.ytimg.com/vi/rCph5i7KbA0/mqdefault.jpg
337	20	65	Charge of 21st Lancers at Battle of Omdurman	\N	gtuDmHq9qtg	The History Chap	1119	0	\N	published	\N	\N	https://i.ytimg.com/vi/gtuDmHq9qtg/mqdefault.jpg
338	20	66	Discover What Happened At The Battle Of Atbara, Sudan 1898	\N	znLaMH6Ndyo	The History Chap	1034	0	\N	published	\N	\N	https://i.ytimg.com/vi/znLaMH6Ndyo/mqdefault.jpg
339	20	67	Was Desert Railway The Key To British Victory In Sudan?	\N	pJdmUnOO0iw	The History Chap	1092	0	\N	published	\N	\N	https://i.ytimg.com/vi/pJdmUnOO0iw/mqdefault.jpg
340	20	68	The First American Awarded The Victoria Cross	\N	MCjNzr8_5tc	The History Chap	945	0	\N	published	\N	\N	https://i.ytimg.com/vi/MCjNzr8_5tc/mqdefault.jpg
341	20	69	The Battle of Waterloo: Wellington's Finest Hour	\N	15f4iKsS710	The History Chap	1285	0	\N	published	\N	\N	https://i.ytimg.com/vi/15f4iKsS710/mqdefault.jpg
342	20	70	The Life & Death Of  Britain's Naval Hero - Horatio Nelson	\N	oaUeMXwP-74	The History Chap	1567	0	\N	published	\N	\N	https://i.ytimg.com/vi/oaUeMXwP-74/mqdefault.jpg
343	20	71	Horatio Nelson & The Battle of Copenhagen 1801	\N	4KFG4Ru6d34	The History Chap	1037	0	\N	published	\N	\N	https://i.ytimg.com/vi/4KFG4Ru6d34/mqdefault.jpg
344	20	72	The Bizarre Nearly War Over A Dead Pig	\N	ClKrsyeW07k	The History Chap	914	0	\N	published	\N	\N	https://i.ytimg.com/vi/ClKrsyeW07k/mqdefault.jpg
345	20	73	Indian Warrior Queen Fights British Empire - The Rani of Jhansi	\N	cTDHIw-fp4E	The History Chap	1359	0	\N	published	\N	\N	https://i.ytimg.com/vi/cTDHIw-fp4E/mqdefault.jpg
346	20	74	Revealed! The Bitter Siege of Lucknow in India 1857	\N	fZKDAmJa8tQ	The History Chap	1485	0	\N	published	\N	\N	https://i.ytimg.com/vi/fZKDAmJa8tQ/mqdefault.jpg
347	20	75	How Shocking Was The Cawnpore Massacre, India 1857?	\N	MJyRJlcSxQ8	The History Chap	1408	0	\N	published	\N	\N	https://i.ytimg.com/vi/MJyRJlcSxQ8/mqdefault.jpg
349	20	77	Why did the 1857 Indian Rebellion (Indian Mutiny) start?	\N	oWiHjXCm8dI	The History Chap	1190	0	\N	published	\N	\N	https://i.ytimg.com/vi/oWiHjXCm8dI/mqdefault.jpg
350	20	78	The USA - British War of 1812  - A British Perspective	\N	B6RJ-Fhqf14	The History Chap	1491	0	\N	published	\N	\N	https://i.ytimg.com/vi/B6RJ-Fhqf14/mqdefault.jpg
351	20	79	Washington Ablaze: When The British Set Fire To The Capital Of The USA 1814	\N	qsHYMl2GD1w	The History Chap	1078	0	\N	published	\N	\N	https://i.ytimg.com/vi/qsHYMl2GD1w/mqdefault.jpg
352	20	80	The Last Stand of the 44th Foot Regiment | Battle of Gandamak 1842	\N	ROxOFhqBGjo	The History Chap	1020	0	\N	published	\N	\N	https://i.ytimg.com/vi/ROxOFhqBGjo/mqdefault.jpg
353	20	81	The HMS Birkenhead Disaster - Troopship Sinks In Shark Infested Waters	\N	AMYd6gDTUtk	The History Chap	232	0	\N	published	\N	\N	https://i.ytimg.com/vi/AMYd6gDTUtk/mqdefault.jpg
354	20	82	Battle of Alma - Crimean War 1854	\N	_idBJ0qj4IM	The History Chap	980	0	\N	published	\N	\N	https://i.ytimg.com/vi/_idBJ0qj4IM/mqdefault.jpg
355	20	83	The First Victoria Cross - The Battle of Bomarsund 1854	\N	xgAvrILxVok	The History Chap	1099	0	\N	published	\N	\N	https://i.ytimg.com/vi/xgAvrILxVok/mqdefault.jpg
356	20	84	Thin Red Line - British Fight The Russians At The Battle of Balaclava 1854	\N	C-LXRavNbLU	The History Chap	1183	0	\N	published	\N	\N	https://i.ytimg.com/vi/C-LXRavNbLU/mqdefault.jpg
357	20	85	The Disastrous Charge Of The Light Brigade During The Crimean War	\N	KJmTOEDguHU	The History Chap	1368	0	\N	published	\N	\N	https://i.ytimg.com/vi/KJmTOEDguHU/mqdefault.jpg
358	20	86	The Crimean War - The Battle of Inkerman 1854	\N	9bgWwo5COYg	The History Chap	1135	0	\N	published	\N	\N	https://i.ytimg.com/vi/9bgWwo5COYg/mqdefault.jpg
359	20	87	The Red River Expedition 1870 | Wolseley's First Command	\N	S4d5vW8Y5ac	The History Chap	1321	0	\N	published	\N	\N	https://i.ytimg.com/vi/S4d5vW8Y5ac/mqdefault.jpg
360	20	88	What Made General Sir Garnet Wolseley the "Very Model of a  Modern Major General"?	\N	eEwqsjQ98mo	The History Chap	1341	0	\N	published	\N	\N	https://i.ytimg.com/vi/eEwqsjQ98mo/mqdefault.jpg
361	20	89	What Happened When The British Fought The Ashanti in 1873?	\N	Jfr6N3iNzEQ	The History Chap	1158	0	\N	published	\N	\N	https://i.ytimg.com/vi/Jfr6N3iNzEQ/mqdefault.jpg
362	20	90	Sir Garnet Wolseley's Ashanti Ring Uncovered	\N	8-hovqCV6Ls	The History Chap	1196	0	\N	published	\N	\N	https://i.ytimg.com/vi/8-hovqCV6Ls/mqdefault.jpg
363	20	91	Sir Evelyn Wood - Victoria Cross Recipient Trampled By A Giraffe	\N	0l36Z5v4swc	The History Chap	1187	0	\N	published	\N	\N	https://i.ytimg.com/vi/0l36Z5v4swc/mqdefault.jpg
364	20	92	General Sir Redvers Buller - The Rise & Fall Of A Victorian Hero	\N	jJnETrlWa00	The History Chap	1045	0	\N	published	\N	\N	https://i.ytimg.com/vi/jJnETrlWa00/mqdefault.jpg
365	20	93	Zulu War - Battle of Isandlwana - the Battle of Rorke's Drift	\N	K41pKWzKyeU	The History Chap	2571	0	\N	published	\N	\N	https://i.ytimg.com/vi/K41pKWzKyeU/mqdefault.jpg
366	20	94	Battle of Isandlwana Zulu War 1879	\N	ey0NZnld_P8	The History Chap	1675	0	\N	published	\N	\N	https://i.ytimg.com/vi/ey0NZnld_P8/mqdefault.jpg
367	20	95	Epic Ride to Save The Queen's Colour - The battle of Isandlwana 1879	\N	45tDmBNxRgU	The History Chap	1483	0	\N	published	\N	\N	https://i.ytimg.com/vi/45tDmBNxRgU/mqdefault.jpg
368	20	96	The Epic Battle of Rorke's Drift  | Anglo-Zulu War 1879	\N	YK4_rizmT-Y	The History Chap	1654	0	\N	published	\N	\N	https://i.ytimg.com/vi/YK4_rizmT-Y/mqdefault.jpg
369	20	97	The Battle of Rorke's Drift - The Reality v the film "Zulu"	\N	H652MzEolqs	The History Chap	1076	0	\N	published	\N	\N	https://i.ytimg.com/vi/H652MzEolqs/mqdefault.jpg
370	20	98	What Happened to the Victoria Cross Soldiers After Rorke's Drift	\N	5bVxlSVjjrQ	The History Chap	1006	0	\N	published	\N	\N	https://i.ytimg.com/vi/5bVxlSVjjrQ/mqdefault.jpg
371	20	99	What happened to Colour Sergeant Bourne After Rorkes Drift?	\N	DOQJK5hUo9U	The History Chap	874	0	\N	published	\N	\N	https://i.ytimg.com/vi/DOQJK5hUo9U/mqdefault.jpg
372	20	100	Chaplain George Smith ("Ammunition Smith") Forgotten Hero of Rorke's Drift	\N	6H2nhkooltI	The History Chap	1074	0	\N	published	\N	\N	https://i.ytimg.com/vi/6H2nhkooltI/mqdefault.jpg
373	20	101	The Battle of Intombe 1879 - Zulu War	\N	iswBofjZ5sU	The History Chap	1043	0	\N	published	\N	\N	https://i.ytimg.com/vi/iswBofjZ5sU/mqdefault.jpg
374	20	102	British End Zulu's Winning Streak - The Battle of Khambula 1879	\N	i6d0xgslmM0	The History Chap	1645	0	\N	published	\N	\N	https://i.ytimg.com/vi/i6d0xgslmM0/mqdefault.jpg
375	20	103	The Death of the Prince Imperial Zulu War 1879	\N	YNsToQsfXEo	The History Chap	1284	0	\N	published	\N	\N	https://i.ytimg.com/vi/YNsToQsfXEo/mqdefault.jpg
376	20	104	Clash of Empires: Interview with Author, Ian Knight	\N	w8HSOnO-LxI	The History Chap	846	0	\N	published	\N	\N	https://i.ytimg.com/vi/w8HSOnO-LxI/mqdefault.jpg
377	20	105	The Bloody Climax of The Anglo-Zulu War:  The Battle of Ulundi 1879	\N	Hq117pZsaoc	The History Chap	1154	0	\N	published	\N	\N	https://i.ytimg.com/vi/Hq117pZsaoc/mqdefault.jpg
378	20	106	The Battle of Maiwand 1880 | 2nd Anglo Afghan War	\N	xaWv5hkrOLc	The History Chap	1161	0	\N	published	\N	\N	https://i.ytimg.com/vi/xaWv5hkrOLc/mqdefault.jpg
379	20	107	The Battle of Majuba 1881 -  The Humiliating Defeat Of The British Army By The Boers	\N	1qh7-WmB0QI	The History Chap	1139	0	\N	published	\N	\N	https://i.ytimg.com/vi/1qh7-WmB0QI/mqdefault.jpg
380	20	108	Why Did The British Bombard Alexandria in Egypt in 1882?	\N	IT1TDMFGqVE	The History Chap	1415	0	\N	published	\N	\N	https://i.ytimg.com/vi/IT1TDMFGqVE/mqdefault.jpg
381	20	109	Battle of Tel El Kebir | The Anglo-Egyptian War 1882	\N	q1l9AUm5dy4	The History Chap	1128	0	\N	published	\N	\N	https://i.ytimg.com/vi/q1l9AUm5dy4/mqdefault.jpg
382	20	110	General Charles Gordon (Part 1 -  Chinese Gordon)	\N	z4DggwS1Wr0	The History Chap	1752	0	\N	published	\N	\N	https://i.ytimg.com/vi/z4DggwS1Wr0/mqdefault.jpg
383	20	111	General Charles Gordon (Part 2 - Gordon of Khartoum)	\N	SzIinMGpHBs	The History Chap	1863	0	\N	published	\N	\N	https://i.ytimg.com/vi/SzIinMGpHBs/mqdefault.jpg
384	20	112	Hicks Pasha Annihilated - Battle of Shaykan, Sudan 1883	\N	wv_SlQx4RM8	The History Chap	1298	0	\N	published	\N	\N	https://i.ytimg.com/vi/wv_SlQx4RM8/mqdefault.jpg
385	20	113	The First Time The British Fought The Sudanese Mahdists - The Battle of El Teb 1884	\N	2Co9WWC9pvI	The History Chap	1103	0	\N	published	\N	\N	https://i.ytimg.com/vi/2Co9WWC9pvI/mqdefault.jpg
386	20	114	BATTLE of Tamai 1884 The Forgotten War in Sudan	\N	aOHWRoo5rPo	The History Chap	1077	0	\N	published	\N	\N	https://i.ytimg.com/vi/aOHWRoo5rPo/mqdefault.jpg
387	20	115	What Happened At The Battle of Abu Klea? -  British-Mahdist War, Sudan 1885	\N	lAi4NZsLvOU	The History Chap	1516	0	\N	published	\N	\N	https://i.ytimg.com/vi/lAi4NZsLvOU/mqdefault.jpg
388	20	116	Colonel Burnaby's Colourful Life and Death At Battle of Abu Klea	\N	DvQ8_eAY9Xc	The History Chap	1270	0	\N	published	\N	\N	https://i.ytimg.com/vi/DvQ8_eAY9Xc/mqdefault.jpg
389	20	117	The Nile Expedition & The Failed Attempt To Rescue General Gordon in Khartoum	\N	7cCdZbYZVN0	The History Chap	1601	0	\N	published	\N	\N	https://i.ytimg.com/vi/7cCdZbYZVN0/mqdefault.jpg
390	20	118	General William Earle & the Little-Known Battle of Kirbekan - Sudan 1885	\N	GyQVp9xj44c	The History Chap	1117	0	\N	published	\N	\N	https://i.ytimg.com/vi/GyQVp9xj44c/mqdefault.jpg
391	20	119	What Happened At The Battle of Tofrek, Sudan 1885?	\N	hV3vFjxKaX4	The History Chap	1253	0	\N	published	\N	\N	https://i.ytimg.com/vi/hV3vFjxKaX4/mqdefault.jpg
392	20	120	The Last Battle of the British Redcoats - Battle of Ginnis, Sudan 1885	\N	aW2b-MLvek4	The History Chap	1065	0	\N	published	\N	\N	https://i.ytimg.com/vi/aW2b-MLvek4/mqdefault.jpg
393	20	121	Sudanese Dervish Orphan Who Became the British Army's First Black Soldier in 1899	\N	6uvN2tcpiZc	The History Chap	922	0	\N	published	\N	\N	https://i.ytimg.com/vi/6uvN2tcpiZc/mqdefault.jpg
394	20	122	The Anglo Zanzibar War - The Shortest War in History	\N	zqNCf8umxjM	The History Chap	1148	0	\N	published	\N	\N	https://i.ytimg.com/vi/zqNCf8umxjM/mqdefault.jpg
395	20	123	The Birth Of A Legend - The Battle of Saragarhi 1897	\N	WFD0V2dz9j4	The History Chap	1301	0	\N	published	\N	\N	https://i.ytimg.com/vi/WFD0V2dz9j4/mqdefault.jpg
396	20	124	What Happened At  The Battle of Omdurman, Sudan 1898?	\N	P8vE-f869WE	The History Chap	1735	0	\N	published	\N	\N	https://i.ytimg.com/vi/P8vE-f869WE/mqdefault.jpg
397	20	125	From Crofter To General - The Amazing Career Of General Sir Hector MacDonald	\N	Sx178vz8p7U	The History Chap	1235	0	\N	published	\N	\N	https://i.ytimg.com/vi/Sx178vz8p7U/mqdefault.jpg
398	20	126	The Shocking Story Of The Jameson Raid,  South Africa 1895	\N	IhNyd9iEl2w	The History Chap	1032	0	\N	published	\N	\N	https://i.ytimg.com/vi/IhNyd9iEl2w/mqdefault.jpg
399	20	127	The Boer War, South Africa 1899-1902:  Summary Of A Bloody Conflict	\N	u1JAVnchZQI	The History Chap	1601	0	\N	published	\N	\N	https://i.ytimg.com/vi/u1JAVnchZQI/mqdefault.jpg
400	20	128	The Forgotten Battle of Talana Hill 1899 - Anglo Boer War (South Africa)	\N	40uzOmAJcY4	The History Chap	1251	0	\N	published	\N	\N	https://i.ytimg.com/vi/40uzOmAJcY4/mqdefault.jpg
401	20	129	The Battle of Stormberg South Africa 1899 Boer War	\N	_LuJSwMFs-A	The History Chap	782	0	\N	published	\N	\N	https://i.ytimg.com/vi/_LuJSwMFs-A/mqdefault.jpg
402	20	130	Tragedy Of The Highland Brigade - Battle of Magersfontein	\N	ktyMb86c52k	The History Chap	984	0	\N	published	\N	\N	https://i.ytimg.com/vi/ktyMb86c52k/mqdefault.jpg
403	20	131	What Happened At The Battle of Colenso 1899? - Boer War	\N	OL9EVULR5bg	The History Chap	1192	0	\N	published	\N	\N	https://i.ytimg.com/vi/OL9EVULR5bg/mqdefault.jpg
404	20	132	The Battle of Spion Kop 1900 - Boer War South Africa	\N	CUlHyOHvYgU	The History Chap	1222	0	\N	published	\N	\N	https://i.ytimg.com/vi/CUlHyOHvYgU/mqdefault.jpg
405	20	133	Who Captured Winston Churchill During The Boer War?	\N	gVsLmEigteM	The History Chap	1466	0	\N	published	\N	\N	https://i.ytimg.com/vi/gVsLmEigteM/mqdefault.jpg
406	20	134	What Made Robert Baden Powell the Hero of Mafeking?	\N	zZC8I6RB0n8	The History Chap	1630	0	\N	published	\N	\N	https://i.ytimg.com/vi/zZC8I6RB0n8/mqdefault.jpg
407	20	135	British vs The “Mad Mullah”: Corfield's Last Stand, Somaliland 1913	\N	BVAhOgsjyWw	The History Chap	1567	0	\N	published	\N	\N	https://i.ytimg.com/vi/BVAhOgsjyWw/mqdefault.jpg
408	20	136	When Did Flogging End In The British Army?	\N	fpdqhIG2Eig	The History Chap	1149	0	\N	published	\N	\N	https://i.ytimg.com/vi/fpdqhIG2Eig/mqdefault.jpg
409	20	137	The 38 Minute War	\N	YopuHfyEess	The History Chap	937	0	\N	published	\N	\N	https://i.ytimg.com/vi/YopuHfyEess/mqdefault.jpg
410	20	138	The Army That Vanished: The Retreat From Kabul 1842	\N	DxM69eL5sgU	The History Chap	1556	0	\N	published	\N	\N	https://i.ytimg.com/vi/DxM69eL5sgU/mqdefault.jpg
411	20	139	Captured By The Afghans:  Lady Sale & The British Prisoners	\N	-MO6jNc22RA	The History Chap	1035	0	\N	published	\N	\N	https://i.ytimg.com/vi/-MO6jNc22RA/mqdefault.jpg
412	20	140	The Forgotten Island Britain Once Ruled	\N	-rjcBhA-eoQ	The History Chap	975	0	\N	published	\N	\N	https://i.ytimg.com/vi/-rjcBhA-eoQ/mqdefault.jpg
413	20	141	300 Australians, 13 Days, No Surrender - The ANZAC Story Nobody Knows	\N	YKHftbU8P44	The History Chap	1269	0	\N	published	\N	\N	https://i.ytimg.com/vi/YKHftbU8P44/mqdefault.jpg
414	20	142	Britain's Greatest Hero Never Existed!	\N	WW0gOYIvO1c	The History Chap	1259	0	\N	published	\N	\N	https://i.ytimg.com/vi/WW0gOYIvO1c/mqdefault.jpg
415	20	143	Why Kitchener Blocked Winston Churchill's Victoria Cross	\N	VGqFr6VZA9k	The History Chap	876	0	\N	published	\N	\N	https://i.ytimg.com/vi/VGqFr6VZA9k/mqdefault.jpg
416	20	144	One Named "The Great Game"; Both Paid With Their Lives	\N	jg3QN6UAKIk	The History Chap	1624	0	\N	published	\N	\N	https://i.ytimg.com/vi/jg3QN6UAKIk/mqdefault.jpg
417	20	145	The Forgotten Scandal Behind Britain's Favourite Poem	\N	H1psfGTeZ28	The History Chap	1041	0	\N	published	\N	\N	https://i.ytimg.com/vi/H1psfGTeZ28/mqdefault.jpg
418	20	146	What Happened To Fred Hitch VC After Rorke's Drift?	\N	W9pHYa_Ia7c	The History Chap	842	0	\N	published	\N	\N	https://i.ytimg.com/vi/W9pHYa_Ia7c/mqdefault.jpg
419	20	147	Was Breaker Morant a War Criminal or a Scapegoat? The Truth Behind The Film.	\N	TcrUteb2Xqk	The History Chap	1570	0	\N	published	\N	\N	https://i.ytimg.com/vi/TcrUteb2Xqk/mqdefault.jpg
420	20	148	Chinese Gordon and the Taiping Rebellion: His Forgotten War in China	\N	DNZMU9Jd5mE	The History Chap	1238	0	\N	published	\N	\N	https://i.ytimg.com/vi/DNZMU9Jd5mE/mqdefault.jpg
421	20	149	They Cut Out His Heart & Buried It In Africa	\N	mE26BY1QYxs	The History Chap	1138	0	\N	published	\N	\N	https://i.ytimg.com/vi/mE26BY1QYxs/mqdefault.jpg
422	20	150	Zulu's John Chard VC: He Really Did Come To Build A Bridge	\N	9Gbu0dycQpU	The History Chap	1049	0	\N	published	\N	\N	https://i.ytimg.com/vi/9Gbu0dycQpU/mqdefault.jpg
423	20	151	Britain, Argentina, & The Falkland Islands: 200 Years Of Rival Claims	\N	nIX9cfoS36Q	The History Chap	1194	0	\N	published	\N	\N	https://i.ytimg.com/vi/nIX9cfoS36Q/mqdefault.jpg
424	20	152	What Happened To Lt. Bromhead After Rorke's Drift?	\N	plhIqpL-0Zc	The History Chap	993	0	\N	published	\N	\N	https://i.ytimg.com/vi/plhIqpL-0Zc/mqdefault.jpg
503	31	17	Is Ridley Scott's Napoleon Historically Accurate?	\N	cw4mP6rYrOw	Kings and Generals	1149	0	\N	published	\N	\N	https://i.ytimg.com/vi/cw4mP6rYrOw/mqdefault.jpg
529	32	0	Winter War - Soviet Finnish 1939-1940 War - FULL 3d DOCUMENTARY	\N	1Uk5bY22RSE	Kings and Generals	6340	0	\N	published	\N	\N	https://i.ytimg.com/vi/1Uk5bY22RSE/mqdefault.jpg
527	32	1	First Arab - Israeli War 1948 - COLD WAR DOCUMENTARY	\N	CaIi-3huRLE	Kings and Generals	1354	0	\N	published	\N	\N	https://i.ytimg.com/vi/CaIi-3huRLE/mqdefault.jpg
534	32	2	Korean War 1950-1953 - Battle of Inchon 1950 - COLD WAR DOCUMENTARY	\N	Hh3G_HXnIWA	Kings and Generals	779	0	\N	published	\N	\N	https://i.ytimg.com/vi/Hh3G_HXnIWA/mqdefault.jpg
535	32	3	Korean War 1950-1953 - Chinese Intervention 1950 - COLD WAR DOCUMENTARY	\N	duQRGQeFkJw	Kings and Generals	775	0	\N	published	\N	\N	https://i.ytimg.com/vi/duQRGQeFkJw/mqdefault.jpg
531	32	4	Suez Crisis 1956 - Cold War DOCUMENTARY	\N	Ck8sNXREHvw	Kings and Generals	1072	0	\N	published	\N	\N	https://i.ytimg.com/vi/Ck8sNXREHvw/mqdefault.jpg
533	32	5	Rhodesian Bush War 1964-1979 - Zimbabwean Independence War DOCUMENTARY	\N	aL-Uy_Wmcbc	Kings and Generals	2439	0	\N	published	\N	\N	https://i.ytimg.com/vi/aL-Uy_Wmcbc/mqdefault.jpg
526	32	6	Cyprus Crisis 1974 - COLD WAR DOCUMENTARY	\N	DPxyCuzFGOQ	Kings and Generals	1058	0	\N	published	\N	\N	https://i.ytimg.com/vi/DPxyCuzFGOQ/mqdefault.jpg
532	32	7	South Africa’s Long War in Angola	\N	StRksfQz3nU	Kings and Generals	2481	0	\N	published	\N	\N	https://i.ytimg.com/vi/StRksfQz3nU/mqdefault.jpg
536	32	8	How the USSR Lost the Afghan War - Panjshir Valley Battles DOCUMENTARY	\N	eAMBVPRQHfw	Kings and Generals	1159	0	\N	published	\N	\N	https://i.ytimg.com/vi/eAMBVPRQHfw/mqdefault.jpg
539	33	0	The French Revolution: Crash Course World History #29	\N	lTTvKwCylFY	CrashCourse	714	0	\N	published	\N	\N	https://i.ytimg.com/vi/lTTvKwCylFY/mqdefault.jpg
540	33	1	What caused the French Revolution? - Tom Mullaney	\N	PBn7iWzrKoI	TED-Ed	339	0	\N	published	\N	\N	https://i.ytimg.com/vi/PBn7iWzrKoI/mqdefault.jpg
541	33	2	The French Revolution - OverSimplified (Part 1)	\N	8qRZcXIODNU	OverSimplified	1074	0	\N	published	\N	\N	https://i.ytimg.com/vi/8qRZcXIODNU/mqdefault.jpg
542	33	3	Why Marie Antoinette Became the Most Hated Woman in France | The French Revolution | Part 1	\N	sm5yrVIGJfg	The Rest Is History	3610	0	\N	published	\N	\N	https://i.ytimg.com/vi/sm5yrVIGJfg/mqdefault.jpg
543	33	4	The French Revolution | Part 2 | The Diamond Necklace Scandal	\N	B6d9DIzW9xs	The Rest Is History	3157	0	\N	published	\N	\N	https://i.ytimg.com/vi/B6d9DIzW9xs/mqdefault.jpg
544	33	5	The French Revolution: The Violence Begins (Part 3)	\N	jhZjzA1w5dk	The Rest Is History	3553	0	\N	published	\N	\N	https://i.ytimg.com/vi/jhZjzA1w5dk/mqdefault.jpg
545	33	6	The French Revolution | Part 4 | Showdown in Versailles	\N	gxrk1Tlbgd4	The Rest Is History	4153	0	\N	published	\N	\N	https://i.ytimg.com/vi/gxrk1Tlbgd4/mqdefault.jpg
546	33	7	The Storming of the Bastille | French Revolution | Part 5	\N	70hIVrErUJg	The Rest Is History	3583	0	\N	published	\N	\N	https://i.ytimg.com/vi/70hIVrErUJg/mqdefault.jpg
547	33	8	The French Revolution | Part 6 | The Rights of Man	\N	Ey4xBrSKMAw	The Rest Is History	3432	0	\N	published	\N	\N	https://i.ytimg.com/vi/Ey4xBrSKMAw/mqdefault.jpg
548	33	9	The Women That Evicted Louis XVI From Versailles | The French Revolution | Part 7	\N	xDbI4Pi6dXs	The Rest Is History	3629	0	\N	published	\N	\N	https://i.ytimg.com/vi/xDbI4Pi6dXs/mqdefault.jpg
549	33	10	The French Revolution | FINAL PART | The Royal Family Escapes	\N	Dbvk5N9Pe84	The Rest Is History	4060	0	\N	published	\N	\N	https://i.ytimg.com/vi/Dbvk5N9Pe84/mqdefault.jpg
550	33	11	How the French Revolution Descended Into Bloodshed (The French Revolution S02E01)	\N	DSo_rXu8-Fk	The Rest Is History	3964	0	\N	published	\N	\N	https://i.ytimg.com/vi/DSo_rXu8-Fk/mqdefault.jpg
551	33	12	How The French Revolution Plunged Europe Into War (The French Revolution S02E02)	\N	q2Pv6lWELOo	The Rest Is History	3584	0	\N	published	\N	\N	https://i.ytimg.com/vi/q2Pv6lWELOo/mqdefault.jpg
552	33	13	Guillotine: Symbol Of The Terror (The French Revolution S02E03)	\N	Jkbac9iwCDo	The Rest Is History	3583	0	\N	published	\N	\N	https://i.ytimg.com/vi/Jkbac9iwCDo/mqdefault.jpg
553	33	14	The Fall Of The French Monarchy (French Revolution S02E04)	\N	MmWLt8Rge7A	The Rest Is History	3190	0	\N	published	\N	\N	https://i.ytimg.com/vi/MmWLt8Rge7A/mqdefault.jpg
554	33	15	The Story Of La Marseillaise & How It Became France's National Anthem (The French Revolution S02E05)	\N	K2nV_3qYrCE	The Rest Is History	2516	0	\N	published	\N	\N	https://i.ytimg.com/vi/K2nV_3qYrCE/mqdefault.jpg
555	33	16	The First Terror Of The French Revolution | The September Massacres...	\N	mj05coJBe3A	The Rest Is History	3434	0	\N	published	\N	\N	https://i.ytimg.com/vi/mj05coJBe3A/mqdefault.jpg
556	33	17	The Most Unexpected Revolutionary: The French Revolution (S03E02)	\N	fnTAFXOPPm4	The Rest Is History	3541	0	\N	published	\N	\N	https://i.ytimg.com/vi/fnTAFXOPPm4/mqdefault.jpg
557	33	18	The Fatal Blow: The French Monarchy's Last Breath... (French Revolution S03E03)	\N	K2SOwmi4bA4	The Rest Is History	3412	0	\N	published	\N	\N	https://i.ytimg.com/vi/K2SOwmi4bA4/mqdefault.jpg
558	33	19	The Trial And Execution of Louis XVI (French Revolution S03E04)	\N	2kdES5UIq3w	The Rest Is History	3594	0	\N	published	\N	\N	https://i.ytimg.com/vi/2kdES5UIq3w/mqdefault.jpg
559	33	20	The French Revolution – OverSimplified (Part 2)	\N	fQ8hxARJfiU	HistoryBite	396	0	\N	published	\N	\N	https://i.ytimg.com/vi/fQ8hxARJfiU/mqdefault.jpg
560	34	0	Tudor Houses Explained in 10 Minutes | KS1/2	\N	b-Sup5_Se8E	Tudor World History Channel	619	0	\N	published	\N	\N	https://i.ytimg.com/vi/b-Sup5_Se8E/mqdefault.jpg
562	34	1	Every English House Style Explained In 12 Minutes	\N	Sc6hKEVVAPE	Sahari	758	0	\N	published	\N	\N	https://i.ytimg.com/vi/Sc6hKEVVAPE/mqdefault.jpg
564	34	2	History of Charming English Thatched Roofs	\N	nY0yy1izq14	History of Simple Things	523	0	\N	published	\N	\N	https://i.ytimg.com/vi/nY0yy1izq14/mqdefault.jpg
565	34	3	"The Roof Over Your Head" 1937. An amazing view of the Slate Mines & Quarries of Blaenau Ffestiniog.	\N	2NZbekmmaxw	Coal Mining in the UK - Its History & Heritage	1117	0	\N	published	\N	\N	https://i.ytimg.com/vi/2NZbekmmaxw/mqdefault.jpg
566	34	4	A Journey through London’s Architecture	\N	G9vmeE3v6TQ	AvTom	519	0	\N	published	\N	\N	https://i.ytimg.com/vi/G9vmeE3v6TQ/mqdefault.jpg
567	35	0	Roof Components	\N	UXkWyNcNM7g	Buildsum	401	0	\N	published	\N	\N	https://i.ytimg.com/vi/UXkWyNcNM7g/mqdefault.jpg
568	35	1	Roof Types & How They Are Constructed - Carpentry 101	\N	tzEuI7yuDqc	BRUNI ARCHITECTURE	596	0	\N	published	\N	\N	https://i.ytimg.com/vi/tzEuI7yuDqc/mqdefault.jpg
569	35	2	Warm Roof vs Cold Roof. What’s The Difference?	\N	i41oW85zPm8	Skill Builder	571	0	\N	published	\N	\N	https://i.ytimg.com/vi/i41oW85zPm8/mqdefault.jpg
570	35	3	Stop Condensation in Your Loft ~ Ventilation & Vapour Control	\N	M5tyd3ayt80	Skill Builder	1679	0	\N	published	\N	\N	https://i.ytimg.com/vi/M5tyd3ayt80/mqdefault.jpg
571	35	4	Why Roofers Are Switching to This New Slate System	\N	2rwH3EdV_rE	Skill Builder	600	0	\N	published	\N	\N	https://i.ytimg.com/vi/2rwH3EdV_rE/mqdefault.jpg
572	35	5	DON'T Lose Your Roof Tiles! | See This Simple Trick	\N	CS20jmpxB4M	Skill Builder	300	0	\N	published	\N	\N	https://i.ytimg.com/vi/CS20jmpxB4M/mqdefault.jpg
573	35	6	Your Roof Is Missing This (But Maybe That's OK)	\N	uAfilMLhBh0	Skill Builder	250	0	\N	published	\N	\N	https://i.ytimg.com/vi/uAfilMLhBh0/mqdefault.jpg
574	35	7	New Fascia Fitted, Water Pouring In. Answers Here	\N	P0lPFH6xg1s	Skill Builder	488	0	\N	published	\N	\N	https://i.ytimg.com/vi/P0lPFH6xg1s/mqdefault.jpg
575	35	8	Finding the Leak on a Bay Window	\N	ZwVhWeDzJXU	Skill Builder	505	0	\N	published	\N	\N	https://i.ytimg.com/vi/ZwVhWeDzJXU/mqdefault.jpg
576	35	9	How to Repair a Flat Roof with Liquid Roof	\N	5wJNA3KiztM	Skill Builder	500	0	\N	published	\N	\N	https://i.ytimg.com/vi/5wJNA3KiztM/mqdefault.jpg
577	35	10	How To Repair a Beach Hut Roof 🔨 Simple DIY Job	\N	gOEdlxEInG4	Skill Builder	667	0	\N	published	\N	\N	https://i.ytimg.com/vi/gOEdlxEInG4/mqdefault.jpg
578	36	0	Battle of Dara, 530 (ALL PARTS) ⚔️ How Belisarius used trench warfare to stop a massive Persian army	\N	vZqoMuECAXs	HistoryMarche	1536	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/vZqoMuECAXs/mqdefault.jpg
579	36	1	Battle of Callinicum, 531 AD ⚔️ Belisarius intercepts the Persians in Syria ⚔️ DOCUMENTARY	\N	ld_5f3iAi1Q	HistoryMarche	1001	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/ld_5f3iAi1Q/mqdefault.jpg
580	36	2	Belisarius: The Emperor's Sword (1/6)	\N	QOBH7hMh2Xs	Epic History	1350	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/QOBH7hMh2Xs/mqdefault.jpg
581	36	3	Belisarius: Conquest of the Vandals (2/6)	\N	-YDnzWFgS-4	Epic History	1343	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/-YDnzWFgS-4/mqdefault.jpg
582	36	4	Belisarius: The Battle of Rome (3/6)	\N	-7wwfGJXEZg	Epic History	1441	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/-7wwfGJXEZg/mqdefault.jpg
583	36	5	Belisarius: Conquest of Italy (4/6)	\N	fRz_05kWYao	Epic History	1258	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/fRz_05kWYao/mqdefault.jpg
584	36	6	Belisarius: War with the Sassanids (5/6)	\N	crxIVBxfg9Q	Epic History	1495	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/crxIVBxfg9Q/mqdefault.jpg
585	36	7	Belisarius: The Last Battle (6/6)	\N	4EP1FI8goDo	Epic History	1734	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/4EP1FI8goDo/mqdefault.jpg
586	37	0	Battle for the East - How did Heraclius restore the Byzantine Empire? - Medieval History DOCUMENTARY	\N	uL1I__17K3g	HistoryMarche	1536	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/uL1I__17K3g/mqdefault.jpg
587	37	1	Battle of Yarmuk, 636 AD (ALL PARTS) ⚔️ Did this battle change history?	\N	UjhTYsNmZvk	HistoryMarche	2245	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/UjhTYsNmZvk/mqdefault.jpg
588	37	2	Battle of Pliska, 811 AD ⚔️ Trapped in the Balkan Mountains ⚔️ DOCUMENTARY	\N	knsK5XAJX1c	HistoryMarche	1036	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/knsK5XAJX1c/mqdefault.jpg
589	37	3	Battle of Achelous, 917 AD ⚔️ Byzantine Empire sets out to punish Simeon of Bulgaria ⚔️ DOCUMENTARY	\N	3IbeM9sf4NU	HistoryMarche	910	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/3IbeM9sf4NU/mqdefault.jpg
590	37	4	Basil II - The Emperor who restored the power of Rome (ALL PARTS) 2 hour documentary	\N	_I4LB312i6I	HistoryMarche	7449	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/_I4LB312i6I/mqdefault.jpg
591	37	5	Manzikert, 1071 ⚔️ Battle that broke the Byzantine Empire and sparked the First Crusade	\N	VxXtAJZcNjo	HistoryMarche	1334	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/VxXtAJZcNjo/mqdefault.jpg
592	37	6	Battle for Survival ⚔️ How did Alexios Komnenos save the Byzantine Empire? DOCUMENTARY	\N	b9dyV7XUfCA	HistoryMarche	1003	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/b9dyV7XUfCA/mqdefault.jpg
593	38	0	Rise of Bulgaria - Events leading to the Sack of Constantinople	\N	3Vp_IENiSnA	Kings and Generals	1566	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/3Vp_IENiSnA/mqdefault.jpg
594	38	1	Sack of Constantinople 1204 - Fourth Crusade DOCUMENTARY	\N	IpHbbq0O7Wo	Kings and Generals	1730	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/IpHbbq0O7Wo/mqdefault.jpg
595	38	2	What Was Lost in the Sack of Constantinople of 1204?	\N	u7_ewGVo65k	Kings and Generals	1022	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/u7_ewGVo65k/mqdefault.jpg
596	38	3	Battle of Adrianople 1205 - Fourth Crusade DOCUMENTARY	\N	lNkLry6NyUo	Kings and Generals	1516	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/lNkLry6NyUo/mqdefault.jpg
597	38	4	Battle of Klokotnitsa 1230 - Medieval Game of Thrones DOCUMENTARY	\N	UiKngdrDiaM	Kings and Generals	1432	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/UiKngdrDiaM/mqdefault.jpg
598	38	5	How the Romans Retook Constantinople - Pelagonia 1259 DOCUMENTARY	\N	o3KJdBXY16A	Kings and Generals	1560	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/o3KJdBXY16A/mqdefault.jpg
599	39	0	Beginning of the Ottoman State - Bapheus 1302 - Medieval DOCUMENTARY	\N	Xfb9fIMzuRw	Kings and Generals	1281	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/Xfb9fIMzuRw/mqdefault.jpg
600	39	1	How the Ottomans Took Over Western Anatolia - Medieval History DOCUMENTARY	\N	JPAK3stgMBU	Kings and Generals	1391	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/JPAK3stgMBU/mqdefault.jpg
601	39	2	Maritsa 1371 - End of the Serbian Empire - Ottoman History DOCUMENTARY	\N	qBA-jdWQGJs	Kings and Generals	1256	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/qBA-jdWQGJs/mqdefault.jpg
602	39	3	Ottoman Expansion in Anatolia - Ottoman Empire 4k DOCUMENTARY	\N	bIO66-ZKNhQ	Kings and Generals	1205	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/bIO66-ZKNhQ/mqdefault.jpg
603	39	4	Battle of Kosovo 1389 - Rise of Ottoman Empire - 4K DOCUMENTARY	\N	PwRfCAU7vzA	Kings and Generals	1320	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/PwRfCAU7vzA/mqdefault.jpg
604	39	5	How the Ottomans Became Sultans of Rum - Ottoman Empire DOCUMENTARY	\N	WY4DVdCTgGY	Kings and Generals	1237	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/WY4DVdCTgGY/mqdefault.jpg
605	39	6	First Major Ottoman Defeat - Battle of Rovine 1395 - 4K DOCUMENTARY	\N	CQaa4idtCVE	Kings and Generals	1104	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/CQaa4idtCVE/mqdefault.jpg
606	39	7	How the Ottomans Defeated the Last Crusade - Nicopolis 1396 DOCUMENTARY	\N	t1LEcJti8_s	Kings and Generals	1178	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/t1LEcJti8_s/mqdefault.jpg
607	39	8	Roman Emperor Gets No Help in the West - Ottoman Empire DOCUMENTARY	\N	oJQlRi2KNf0	Kings and Generals	1009	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/oJQlRi2KNf0/mqdefault.jpg
608	39	9	Battle of Ankara 1402 - Definitive Version - 4k History DOCUMENTARY	\N	sHH3lQ_O-xA	Kings and Generals	1361	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/sHH3lQ_O-xA/mqdefault.jpg
609	39	10	Civil War That Almost Destroyed the Ottomans - Animated Medieval History	\N	bBi33Z1T0YE	Kings and Generals	1465	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/bBi33Z1T0YE/mqdefault.jpg
610	39	11	How Constantinople Survived an Ottoman Siege - Medieval DOCUMENTARY	\N	rYF5Ycah93U	Kings and Generals	1436	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/rYF5Ycah93U/mqdefault.jpg
611	39	12	Ottoman Conquest of Thessalonica and Albania - Medieval History	\N	CjeRqbvsT8I	Kings and Generals	1328	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/CjeRqbvsT8I/mqdefault.jpg
612	39	13	Rise of John Hunyadi - Varna Crusade Begins DOCUMENTARY	\N	G1qWNoBAKjE	Kings and Generals	1061	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/G1qWNoBAKjE/mqdefault.jpg
613	39	14	Battle of Varna 1444 - Ottoman Empire DOCUMENTARY	\N	hKoV1K-HUhI	Kings and Generals	1451	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/hKoV1K-HUhI/mqdefault.jpg
614	39	15	Rise of Skanderbeg - Ottoman Empire DOCUMENTARY	\N	wHAT_JDwFOY	Kings and Generals	1144	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/wHAT_JDwFOY/mqdefault.jpg
615	39	16	2nd Battle of Kosovo 1448 - Hunyadi vs Murad	\N	mIYNYZaxUCo	Kings and Generals	1400	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/mIYNYZaxUCo/mqdefault.jpg
616	39	17	Fall of Constantinople 1453 - Ottoman Empire DOCUMENTARY	\N	vAlZ1v1ArVg	Kings and Generals	3096	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/vAlZ1v1ArVg/mqdefault.jpg
617	39	18	What Happened After the Fall of Constantinople in 1453? Ottoman History	\N	vsCdpJiPm6Q	Kings and Generals	1199	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/vsCdpJiPm6Q/mqdefault.jpg
618	39	19	Last Roman Remnants - Ottoman Empire DOCUMENTARY	\N	b3SgzSMPKDs	Kings and Generals	1344	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/b3SgzSMPKDs/mqdefault.jpg
619	39	20	Rise of Vlad Tepes - Targoviste 1462 - Ottoman History DOCUMENTARY	\N	XpeeVmJPinI	Kings and Generals	1245	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/XpeeVmJPinI/mqdefault.jpg
620	39	21	The Grand Turk’s Wrath: Mehmed II vs. Hungary, Venice, and Albania	\N	iaZGDIp6EFU	Kings and Generals	1236	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/iaZGDIp6EFU/mqdefault.jpg
621	39	22	New Enemy Challenges the Ottomans - Rise of the Akkoyunlu	\N	jFWfFXbdRJ0	Kings and Generals	1386	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/jFWfFXbdRJ0/mqdefault.jpg
622	39	23	Stephen the Great vs. Mehmed II: Battle of Vaslui 1475 - Ottoman History	\N	xRacQUyEFNs	Kings and Generals	1393	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/xRacQUyEFNs/mqdefault.jpg
623	39	24	How to Defend Against the Ottomans - Medieval History DOCUMENTARY	\N	jay_-w6R2ao	Kings and Generals	1153	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/jay_-w6R2ao/mqdefault.jpg
624	39	25	When Hungary Stopped the Sultan - Ottoman Empire DOCUMENTARY	\N	T7-4aZlNMow	Kings and Generals	1287	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/T7-4aZlNMow/mqdefault.jpg
625	39	26	Ottoman Empire: Another Succession Crisis	\N	KHelrvwwW_M	Kings and Generals	1290	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/KHelrvwwW_M/mqdefault.jpg
626	39	27	How the Ottoman Army Began	\N	ZYmtH9h9lf8	Kings and Generals	1265	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/ZYmtH9h9lf8/mqdefault.jpg
627	39	28	Ottoman Crisis After Mehmed II - Mamluk Wars Begin	\N	uvjFtUzLtj0	Kings and Generals	1319	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/uvjFtUzLtj0/mqdefault.jpg
628	39	29	The Rise of the Janissaries: Ottoman Military Revolution	\N	nEDARlGzi4o	Kings and Generals	1254	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/nEDARlGzi4o/mqdefault.jpg
629	39	30	Krbava Field 1493 - Croatia’s Darkest Medieval Defeat - Ottoman History	\N	pP3PbyGEaD0	Kings and Generals	1320	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/pP3PbyGEaD0/mqdefault.jpg
630	39	31	How the Ottomans Became a Naval Power and Venice Lost the Hegemony	\N	P5Bzc7x83EA	Kings and Generals	1015	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/P5Bzc7x83EA/mqdefault.jpg
631	39	32	Elite Guard of the Ottoman Sultans - the Janissaries	\N	JsNTrOwilOk	Kings and Generals	1303	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/JsNTrOwilOk/mqdefault.jpg
632	39	33	Chaldiran: The Battle That Changed Islam - Selim I Against Ismail I	\N	M3Uc03pvpss	Kings and Generals	2436	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/M3Uc03pvpss/mqdefault.jpg
633	39	34	The Battle That Changed the Middle East - Ottomans Broke the Mamluks	\N	MSaVL1JAoIc	Kings and Generals	1178	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/MSaVL1JAoIc/mqdefault.jpg
634	40	0	Battle of Cadzand, 1337 ⚔ The day that sparked the Hundred Years' War ⚔ Hundred Years' War series	\N	IjK2cyWPPEY	HistoryMarche	840	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/IjK2cyWPPEY/mqdefault.jpg
635	40	1	King Edward III invades France - Road to Crecy - Battles of Saint Omer & Tournai, 1340 AD	\N	fe62JRtNDT4	HistoryMarche	1701	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/fe62JRtNDT4/mqdefault.jpg
636	40	2	Battle of Crecy 1346 - Hundred Years' War DOCUMENTARY	\N	L6fgI51PDrQ	Kings and Generals	1474	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/L6fgI51PDrQ/mqdefault.jpg
637	40	3	Battle of Crecy, 1346 - Legend of the Black Prince is born - Hundred Years' War DOCUMENTARY	\N	NLgvH3cvpxE	HistoryMarche	1958	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/NLgvH3cvpxE/mqdefault.jpg
638	40	4	English army violates the land like the Four Horsemen ⚔ The Great Raid of 1355 ⚔️ Hundred Years' War	\N	qcK1QOjzHXY	HistoryMarche	1407	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/qcK1QOjzHXY/mqdefault.jpg
639	40	5	Battle of Poitiers 1356 - Hundred Years' War DOCUMENTARY	\N	cL9DxUqeEJQ	Kings and Generals	1363	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/cL9DxUqeEJQ/mqdefault.jpg
640	40	6	French Resurgence - Hundred Years' War DOCUMENTARY	\N	Niypz81Ycks	Kings and Generals	1017	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/Niypz81Ycks/mqdefault.jpg
641	40	7	Hundred Years' War | Henry V's Invasion of France | Part 1	\N	iSBpXcgos9Y	The Rest Is History	3479	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/iSBpXcgos9Y/mqdefault.jpg
642	40	8	Hundred Years' War | The Road To Agincourt | Part 2	\N	TR2_3lz0sdI	The Rest Is History	3184	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/TR2_3lz0sdI/mqdefault.jpg
643	40	9	Siege of Harfleur, 1415 AD ⚔️ Battle of Agincourt (Part 1 / 2) ⚔️ A Baptism of Fire	\N	K_39l4HWVkY	HistoryMarche	953	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/K_39l4HWVkY/mqdefault.jpg
644	40	10	Battle of Agincourt 1415 - Hundred Years' War DOCUMENTARY	\N	mZzaaORehzs	Kings and Generals	1423	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/mZzaaORehzs/mqdefault.jpg
645	40	11	How 6,000 Englishmen Defeated 30,000(ish) French Knights	\N	zuEm-JzLXTU	The Rest Is History	3090	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/zuEm-JzLXTU/mqdefault.jpg
646	40	12	When England Nearly Conquered France	\N	lp8nAf3MVMc	The Rest Is History	3571	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/lp8nAf3MVMc/mqdefault.jpg
647	40	13	Battle of Verneuil, 1424 ⚔️ A Second Agincourt ⚔️ England vs France ⚔️ Hundred Years' War	\N	E1twOs3qa9s	HistoryMarche	1593	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/E1twOs3qa9s/mqdefault.jpg
648	40	14	Joan of Arc: The Teenager Who Led an Army | EP 1	\N	hQMnn2nLpEA	The Rest Is History	3998	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/hQMnn2nLpEA/mqdefault.jpg
649	40	15	How a 16-Year-Old Girl Turned the Tide of the Hundred Years War | EP 2	\N	InTPMIICX-8	The Rest Is History	3195	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/InTPMIICX-8/mqdefault.jpg
650	40	16	Siege of Orleans 1429 - Joan of Arc Saves France DOCUMENTARY	\N	fn_rAGGpbBE	Kings and Generals	1271	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/fn_rAGGpbBE/mqdefault.jpg
651	40	17	Joan of Arc Won the War… Then the English Captured Her | EP 3	\N	NrRT-t4or9E	The Rest Is History	3623	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/NrRT-t4or9E/mqdefault.jpg
652	40	18	The End of Joan of Arc  |  Part 4	\N	yhTUTOCPg8M	The Rest Is History	3587	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/yhTUTOCPg8M/mqdefault.jpg
653	40	19	Battle of Formigny 1450 - Hundred Years' War DOCUMENTARY	\N	qGkb4OOoUH4	Kings and Generals	1418	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/qGkb4OOoUH4/mqdefault.jpg
654	40	20	Battle of Castillon 1453 - End of English France DOCUMENTARY	\N	yqd_oDPzXh8	Kings and Generals	1270	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/yqd_oDPzXh8/mqdefault.jpg
655	41	0	The Shogunate and Samurai of the 1400s | Sengoku Jidai Episode 1	\N	5H_zGl96-pg	The Shogunate	461	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/5H_zGl96-pg/mqdefault.jpg
656	41	1	The Onin War | Sengoku Jidai Episode 2	\N	ckqpir55q90	The Shogunate	753	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/ckqpir55q90/mqdefault.jpg
657	41	2	The Birth of the Ikko Ikki | Sengoku Jidai Episode 3	\N	7cqPochz59g	The Shogunate	588	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/7cqPochz59g/mqdefault.jpg
658	41	3	Restoration of the Hojo | Sengoku Jidai Episode 4	\N	AoJugK7BGJc	The Shogunate	475	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/AoJugK7BGJc/mqdefault.jpg
659	41	4	Fires in the West | Sengoku Jidai Episode 5	\N	zxxioKq-RCU	The Shogunate	596	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/zxxioKq-RCU/mqdefault.jpg
660	41	5	The Sunderings | Sengoku Jidai Episode 6	\N	EJ8SRTtHV1A	The Shogunate	544	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/EJ8SRTtHV1A/mqdefault.jpg
661	41	6	The Burning of Kamakura | Sengoku Jidai Episode 7	\N	tgyGzRfmQ78	The Shogunate	601	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/tgyGzRfmQ78/mqdefault.jpg
662	41	7	Takeda Shingen's First Battle | Sengoku Jidai Episode 8	\N	KH-Jfu9n5Hg	The Shogunate	488	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/KH-Jfu9n5Hg/mqdefault.jpg
663	41	8	The Battle of Konodai (1538) | Sengoku Jidai Episode 9	\N	zvGw5ITAEqU	The Shogunate	551	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/zvGw5ITAEqU/mqdefault.jpg
664	41	9	The Siege of Gassan Toda | Sengoku Jidai Episode 10	\N	4GfBw2mNva4	The Shogunate	503	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/4GfBw2mNva4/mqdefault.jpg
665	41	10	The Arrival of Europeans in Japan | Sengoku Jidai Episode 11	\N	svEF7ZWmslk	The Shogunate	784	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/svEF7ZWmslk/mqdefault.jpg
666	41	11	Upsets in the East | Sengoku Jidai Episode 12	\N	dxbmzyCl2JU	The Shogunate	833	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/dxbmzyCl2JU/mqdefault.jpg
667	41	12	The Battle of Miyajima | Sengoku Jidai Episode 13	\N	mDQLQgcxCyk	The Shogunate	540	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/mDQLQgcxCyk/mqdefault.jpg
668	41	13	Oda Nobunaga and the War in Owari | Sengoku Jidai Episode 14	\N	U4Sh5D55-Vs	The Shogunate	556	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/U4Sh5D55-Vs/mqdefault.jpg
669	41	14	The Road to Kawanakajima | Sengoku Jidai Episode 15	\N	BsBEbQnhqWo	The Shogunate	782	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/BsBEbQnhqWo/mqdefault.jpg
670	41	15	The Battles of Kawanakajima Part: 1 (1553-1557) | Sengoku Jidai Episode 16	\N	0Xf8v5kvPPM	The Shogunate	1024	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/0Xf8v5kvPPM/mqdefault.jpg
671	41	16	The Battle of Okehazama | Sengoku Jidai Episode 17	\N	_akp_7BHR6g	The Shogunate	890	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/_akp_7BHR6g/mqdefault.jpg
672	41	17	The Battles of Kawanakajima Part: 2 (1557-1564) | Sengoku Jidai Episode 18	\N	5OpHBUnTewg	The Shogunate	860	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/5OpHBUnTewg/mqdefault.jpg
673	41	18	Tour of Medieval Kyoto - History of Japan DOCUMENTARY	\N	djrP7jQG-i0	Kings and Generals	850	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/djrP7jQG-i0/mqdefault.jpg
674	41	19	Rise of Tokugawa Ieyasu - Sengoku Jidai - History of Japan DOCUMENTARY	\N	kQaRauHgRbY	Kings and Generals	1030	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/kQaRauHgRbY/mqdefault.jpg
675	41	20	Tokugawa’s Gamble: Betrayals, Battles, and the Tiger of Kai - Sengoku Jidai	\N	UjQhPFI94hA	Kings and Generals	1159	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/UjQhPFI94hA/mqdefault.jpg
676	41	21	Nagashino and the Last stand of Takeda - Sengoku Jidai DOCUMENTARY	\N	vWGEJSuxPm4	Kings and Generals	1277	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/vWGEJSuxPm4/mqdefault.jpg
677	41	22	Rise of Hideyoshi - Japanese Sengoku Jidai DOCUMENTARY	\N	Dybk4hnp0dA	Kings and Generals	1272	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/Dybk4hnp0dA/mqdefault.jpg
678	41	23	Hideyoshi Strikes Back - Sengoku Jidai Documentary	\N	w4Rir_yI3Rg	Kings and Generals	1005	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/w4Rir_yI3Rg/mqdefault.jpg
679	41	24	Hideyoshi vs Ieyasu - Sengoku Jidai Documentary	\N	cKmcnH49sUE	Kings and Generals	1120	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/cKmcnH49sUE/mqdefault.jpg
680	41	25	Ueda Castle 1585 - Sengoku Jidai DOCUMENTARY	\N	_xdy3uFsG-4	Kings and Generals	1126	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/_xdy3uFsG-4/mqdefault.jpg
681	41	26	Kyushu Invasion: Hideyoshi’s Biggest Battle Before Unifying Japan	\N	bT11N6eaBIM	Kings and Generals	1175	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/bT11N6eaBIM/mqdefault.jpg
682	41	27	The Final Battle for Japan: Hideyoshi against the Hojo - Sengoku Jidai	\N	VcKq7pxoxhI	Kings and Generals	1136	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/VcKq7pxoxhI/mqdefault.jpg
683	41	28	Battle of Sekigahara 1600 - Sengoku Jidai DOCUMENTARY	\N	6Ks2xj17IjY	Kings and Generals	754	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/6Ks2xj17IjY/mqdefault.jpg
684	14	2	The Naval Race That Started WWI	\N	vtITLmVIOs0	Kings and Generals	1309	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/vtITLmVIOs0/mqdefault.jpg
685	14	4	How Dreadnought Made Fleets Obsolete	\N	5zugafO6rKs	Kings and Generals	1262	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/5zugafO6rKs/mqdefault.jpg
686	14	7	World War 1 - 1914	\N	PbwH1ZBnYds	Epic History	730	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/PbwH1ZBnYds/mqdefault.jpg
687	14	11	Battle of Coronel 1914 - British Navy Underestimated the Germans	\N	kWAiQrZ61gk	Kings and Generals	1001	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/kWAiQrZ61gk/mqdefault.jpg
688	14	16	British Empire Strikes Back - Falklands 1914	\N	0QzAxaO2LHs	Kings and Generals	1074	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/0QzAxaO2LHs/mqdefault.jpg
689	14	22	Greatest Ottoman Military Catastrophe - Great War DOCUMENTARY	\N	TbqMBfxtOTI	Kings and Generals	1262	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/TbqMBfxtOTI/mqdefault.jpg
690	14	29	World War 1 - 1915	\N	YSzHDW0IsoE	Epic History	800	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/YSzHDW0IsoE/mqdefault.jpg
691	14	37	Gallipoli Disaster Begins With a Naval Gamble - Ottoman World War I	\N	eIi5QznRpw8	Kings and Generals	1204	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/eIi5QznRpw8/mqdefault.jpg
692	14	46	Gallipoli: Britain’s Failed Gamble - World War I	\N	xfQxNhtGJIs	Kings and Generals	1365	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/xfQxNhtGJIs/mqdefault.jpg
693	14	56	Battle of Van: Siege That Changed Anatolia	\N	vc1r0swrBKw	Kings and Generals	1184	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/vc1r0swrBKw/mqdefault.jpg
694	14	67	Ottoman Empire Fights for Survival - World War I	\N	MfJxl9kAEHg	Kings and Generals	1245	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/MfJxl9kAEHg/mqdefault.jpg
695	14	79	World War 1 - 1916	\N	l-b746J2SdI	Epic History	858	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/l-b746J2SdI/mqdefault.jpg
696	14	92	Battle of Verdun 3D	\N	CQaa4SfFFck	Epic History	1256	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/CQaa4SfFFck/mqdefault.jpg
697	14	106	Battle of Verdun 3D: France Fights Back	\N	roNC2MfV7fU	Epic History	1609	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/roNC2MfV7fU/mqdefault.jpg
698	14	121	World War I’s Greatest Naval Battle Explained	\N	BQRT4Hi7nA8	Kings and Generals	3158	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/BQRT4Hi7nA8/mqdefault.jpg
699	14	137	Britain’s Worst Defeat of WWI - Russia's Great Winter Victory	\N	bryT_EISWXA	Kings and Generals	1241	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/bryT_EISWXA/mqdefault.jpg
700	14	154	Battle of the Somme 1916	\N	XqvALkpsfRo	Epic History	874	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/XqvALkpsfRo/mqdefault.jpg
701	14	172	World War 1 - 1917	\N	zz0Wz-o4dTI	Epic History	847	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/zz0Wz-o4dTI/mqdefault.jpg
702	14	191	The Arab Revolt - How the Ottomans Lost the Middle East	\N	UfouxLeSNyw	Kings and Generals	1297	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/UfouxLeSNyw/mqdefault.jpg
703	14	211	Gaza Disaster - Ottoman Empire History DOCUMENTARY	\N	OTWmv2qHP-s	Kings and Generals	1072	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/OTWmv2qHP-s/mqdefault.jpg
704	14	232	Fall of Jerusalem - How Britain Broke the Ottoman Front	\N	Rk7QV9Gto-c	Kings and Generals	1309	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/Rk7QV9Gto-c/mqdefault.jpg
705	14	254	World War 1 - 1918	\N	zapbLqZUwrA	Epic History	824	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/zapbLqZUwrA/mqdefault.jpg
706	14	277	World War I: Fate of Armenians, Georgians, Azerbaijanis, Kurds and Assyrians	\N	kN2yEEMeIFA	Kings and Generals	1349	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/kN2yEEMeIFA/mqdefault.jpg
707	14	301	How Japan Won World War I	\N	-LRHW2E0rO0	Kings and Generals	1215	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/-LRHW2E0rO0/mqdefault.jpg
708	2	2	Road to WW2: 1931 - 34	\N	nA2aQwOaZug	Epic History	1862	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/nA2aQwOaZug/mqdefault.jpg
709	2	4	Road to WW2: 1935 - 36	\N	3qJamroP1uY	Epic History	1715	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/3qJamroP1uY/mqdefault.jpg
710	2	7	Road to WW2: 1937	\N	E-bamak4I1I	Epic History	1089	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/E-bamak4I1I/mqdefault.jpg
711	2	11	Road to WW2: 1938	\N	2gfPSs0WpKs	Epic History	1343	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/2gfPSs0WpKs/mqdefault.jpg
712	2	16	World War 2: 1939	\N	va8q9-YwnHY	Epic History	2170	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/va8q9-YwnHY/mqdefault.jpg
713	2	22	Why France Fell in 46 Days during WWII	\N	UVnuWUxz0-A	MrSpherical	527	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/UVnuWUxz0-A/mqdefault.jpg
714	2	29	How was the Battle of Britain Won? | Animated History	\N	6JB3bgzLCA0	The Armchair Historian	628	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/6JB3bgzLCA0/mqdefault.jpg
715	2	37	Why the RAF won the Battle of Britain	\N	kRfD4xc5fsc	Imperial War Museums	432	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/kRfD4xc5fsc/mqdefault.jpg
716	2	46	The Battle of Britain from a German Perspective	\N	70T8yULcuGU	Imperial War Museums	784	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/70T8yULcuGU/mqdefault.jpg
717	2	56	How Rommel became the Desert Fox | Operation Sonnenblume	\N	C5I7pEcMRpk	Imperial War Museums	923	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/C5I7pEcMRpk/mqdefault.jpg
718	2	67	The Second Battle of El Alamein | Monty's Masterpiece	\N	ERlVM3z3ge0	Imperial War Museums	862	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/ERlVM3z3ge0/mqdefault.jpg
719	2	79	How Codebreakers Helped Beat the U-boats	\N	YAOD0Q_lBXY	Epic History	1596	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/YAOD0Q_lBXY/mqdefault.jpg
720	2	92	Breaking Hitler's Unbreakable Code	\N	MNu4jXqHwIM	Epic History	1530	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/MNu4jXqHwIM/mqdefault.jpg
721	2	106	D-Day 1: The Great Crusade | WW2 | Extra History	\N	-KY1pDLulF4	Extra History	626	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/-KY1pDLulF4/mqdefault.jpg
722	2	121	How the Allies trapped the Germans	\N	INalXuvgTtk	Imperial War Museums	1134	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/INalXuvgTtk/mqdefault.jpg
723	2	137	Battle of the Bulge | Animated History	\N	75APY0XhtCQ	The Armchair Historian	1098	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/75APY0XhtCQ/mqdefault.jpg
724	2	154	The Battle of the Bulge | Hitler’s failed Ardennes Offensive	\N	IgU5PRc9glw	Imperial War Museums	1025	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/IgU5PRc9glw/mqdefault.jpg
725	2	172	How the Soviets smashed the Reich | Eastern Front, 1945	\N	qfarAT7MG6A	Imperial War Museums	1107	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/qfarAT7MG6A/mqdefault.jpg
726	42	0	MAD World - The History of the Cold War | Episode 1: Superpowers | Free Documentary History	\N	cadWivTlj1A	Free Documentary - History	3116	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/cadWivTlj1A/mqdefault.jpg
727	42	1	MAD World - The History of the Cold War | Episode 2: Paranoia | Free Documentary History	\N	QVBwuO6fFmo	Free Documentary - History	3102	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/QVBwuO6fFmo/mqdefault.jpg
728	42	2	MAD World - The History of the Cold War | Episode 3: Revolution | Free Documentary History	\N	2SmmSJMSOZk	Free Documentary - History	3103	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/2SmmSJMSOZk/mqdefault.jpg
729	42	3	MAD World - The History of the Cold War | Episode 4: Nuclear Poker | Free Documentary History	\N	0ygK4lKpEUE	Free Documentary - History	3099	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/0ygK4lKpEUE/mqdefault.jpg
730	42	4	MAD World - The History of the Cold War | Episode 5: Peace & War | Free Documentary History	\N	525wr_0wzG4	Free Documentary - History	3099	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/525wr_0wzG4/mqdefault.jpg
731	42	5	MAD World - The History of the Cold War | Episode 6: Cold War II | Free Documentary History	\N	wwAhHEtQwlA	Free Documentary - History	3099	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/wwAhHEtQwlA/mqdefault.jpg
732	42	6	MAD World - The History of the Cold War | Episode 7: Warmonger | Free Documentary History	\N	NAvBq3EveCE	Free Documentary - History	3144	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/NAvBq3EveCE/mqdefault.jpg
733	42	7	MAD World - The History of the Cold War | Episode 8: Falling Dominoes | Free Documentary History	\N	puFWNPlisD0	Free Documentary - History	3096	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/puFWNPlisD0/mqdefault.jpg
734	43	0	USA Starts the Atomic Arms Race | The Cuban Missile Crisis I Prelude 1	\N	zEXjoBe5ZdI	TimeGhost History	817	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/zEXjoBe5ZdI/mqdefault.jpg
735	43	1	Kennedy, the Lying Politician | The Cuban Missile Crisis I Prelude 2	\N	-zYdxzvV0uw	TimeGhost History	969	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/-zYdxzvV0uw/mqdefault.jpg
736	43	2	If Paris Was Nuked | The Cuban Missile Crisis | Day 00	\N	tkDfeAVmRac	TimeGhost History	836	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/tkDfeAVmRac/mqdefault.jpg
737	43	3	Shall we wipe Cuba off the Map? | The Cuban Missile Crisis I Day 01	\N	8TZ3ylcPaxM	TimeGhost History	747	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/8TZ3ylcPaxM/mqdefault.jpg
738	43	4	Top Secret U-2 Spy Planes | The Cuban Missile Crisis I Day 02	\N	fW2lIAYkQcU	TimeGhost History	864	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/fW2lIAYkQcU/mqdefault.jpg
739	43	5	A Secret Soviet Nuclear Transport Operation | The Cuban Missile Crisis | Day 03	\N	-5Jiwzf3iwo	TimeGhost History	838	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/-5Jiwzf3iwo/mqdefault.jpg
740	43	6	WTF?! Destroy Cuba or Don't! | The Cuban Missile Crisis I Day 04	\N	2u2sEy87-jw	TimeGhost History	753	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/2u2sEy87-jw/mqdefault.jpg
741	43	7	President Kennedy Decides for War? | The Cuban Missile Crisis I Day 05	\N	DM4bXLoukWI	TimeGhost History	760	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/DM4bXLoukWI/mqdefault.jpg
742	43	8	What if a Fool Has the Launch Codes? | The Cuban Missile Crisis I Day 06	\N	yoCcW3LT-B4	TimeGhost History	750	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/yoCcW3LT-B4/mqdefault.jpg
743	43	9	The End of the World Will be Televised | The Cuban Missile Crisis I Day 07	\N	vcVOfJjBCHE	TimeGhost History	722	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/vcVOfJjBCHE/mqdefault.jpg
744	43	10	The Start of World War III? | The Cuban Missile Crisis | Day 08	\N	QxOBloDGf3E	TimeGhost History	874	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/QxOBloDGf3E/mqdefault.jpg
745	43	11	Killer Submarines Sneaking Through the Blockade | The Cuban Missile Crisis | Day 09	\N	Qo0ej_m8N0U	TimeGhost History	838	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/Qo0ej_m8N0U/mqdefault.jpg
746	43	12	Showdown in the United Nations | The Cuban Missile Crisis | Day 10	\N	BBDHgnj_oVM	TimeGhost History	757	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/BBDHgnj_oVM/mqdefault.jpg
747	43	13	The Invasion of Cuba | The Cuban Missile Crisis I Day 11	\N	IxBB8p8MXwA	TimeGhost History	789	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/IxBB8p8MXwA/mqdefault.jpg
748	43	14	Black Saturday, Nuclear War on Autopilot | The Cuban Missile Crisis | Day 12	\N	1obPyJl2ksA	TimeGhost History	819	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/1obPyJl2ksA/mqdefault.jpg
749	43	15	To Save the World Takes Only One Good Man | The Cuban Missile Crisis | Day 13	\N	BAaT2Oc52mM	TimeGhost History	996	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/BAaT2Oc52mM/mqdefault.jpg
750	44	0	Ancient Sumer and the Sumerians (Ancient Mesopotamia in Minutes)	\N	hPSUlUrIDng	History with Cy	561	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/hPSUlUrIDng/mqdefault.jpg
751	44	1	Cuneiform: Delving into History's Oldest System of Writing - with a Demonstration by @DumuEnki	\N	zsA3kk_5oVQ	History with Cy	786	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/zsA3kk_5oVQ/mqdefault.jpg
752	44	2	The City of Eridu and its Significance in Sumerian Myth and History (Ancient Mesopotamia in Minutes)	\N	VNny7kj_udY	History with Cy	459	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/VNny7kj_udY/mqdefault.jpg
753	44	3	Important Cities of the Early Dynastic Period of Sumer	\N	hRXLf0kbG0s	History with Cy	762	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/hRXLf0kbG0s/mqdefault.jpg
754	44	4	The Dark Secrets of the Royal Cemetery of Ur	\N	zF0Yf_puDuo	History with Cy	482	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/zF0Yf_puDuo/mqdefault.jpg
755	44	5	The First Dynasty of Lagash and Its Forever War with Umma (Ancient Sumer, 2600–2334 BC)	\N	ZO9EK71FqiM	History with Cy	2202	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/ZO9EK71FqiM/mqdefault.jpg
756	44	6	The Sumerian King List and the History of Ancient Mesopotamia	\N	7u1-tAMrIgM	History with Cy	980	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/7u1-tAMrIgM/mqdefault.jpg
757	44	7	Sargon the Great and the Akkadian Empire	\N	rMMciq5UfFI	History with Cy	788	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/rMMciq5UfFI/mqdefault.jpg
758	44	8	Enheduanna: Poet, Priestess and Politician of Ancient Mesopotamia	\N	Y3sgRvGpHKA	History with Cy	634	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/Y3sgRvGpHKA/mqdefault.jpg
759	44	9	Naram-Sin: The Last Great Akkadian King	\N	k-LVJIA9bWI	History with Cy	612	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/k-LVJIA9bWI/mqdefault.jpg
760	44	10	Shulgi of Ur and the Neo Sumerian Empire	\N	8utVUIGDWGk	History with Cy	922	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/8utVUIGDWGk/mqdefault.jpg
761	44	11	Gudea of Lagash, Ancient Sumer's Enlightened King	\N	KBjCDQIsBGw	History with Cy	1124	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/KBjCDQIsBGw/mqdefault.jpg
762	44	12	Hammurabi of Babylon, the Master of Mesopotamia	\N	oOLcEqQ6T5g	History with Cy	1809	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/oOLcEqQ6T5g/mqdefault.jpg
763	44	13	The Life and Times of Ea-nasir, Bronze Age Babylonia's Most Notorious Businessman (c. 1750 BC)	\N	eR9Q69r8wVE	History with Cy	625	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/eR9Q69r8wVE/mqdefault.jpg
764	44	14	The Kassite Dynasty of Babylon	\N	8f7pgyJiUjE	History with Cy	1657	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/8f7pgyJiUjE/mqdefault.jpg
765	44	15	Concise History of Ancient Assyria and the Assyrian Empire (Historical Highlights and Great Kings)	\N	s_K60ulextI	History with Cy	3277	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/s_K60ulextI/mqdefault.jpg
766	44	16	Ancient Assyria at War - The Assyrian Armed Forces	\N	tthqfJ3BPxY	History with Cy	1003	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/tthqfJ3BPxY/mqdefault.jpg
767	44	17	The Fascinating Story behind the Library of Ashurbanipal at Nineveh (History of Ancient Assyria)	\N	xfNCc5kPX5o	History with Cy	1219	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/xfNCc5kPX5o/mqdefault.jpg
768	44	18	The Neo-Babylonian Empire (Nabopolassar, Nebuchadnezzar II, Nabonidus)	\N	FbFSuO7KHLY	History with Cy	1641	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/FbFSuO7KHLY/mqdefault.jpg
769	44	19	Nabonidus: The King Who Dug Up Babylon's Secret Past (556–539 BC)	\N	xR_LKdVSS6U	History with Cy	817	0	\N	published	2026-10-11 21:08:28.291699	\N	https://i.ytimg.com/vi/xR_LKdVSS6U/mqdefault.jpg
\.


--
-- Data for Name: topics; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.topics (id, era_id, slug, title, sort_order, blurb) FROM stdin;
1	1	roman-republic	The Roman Republic	0	509 BC to 27 BC: how a city-state that expelled its kings ended up ruling the Mediterranean.
2	2	world-war-2-overview	World War II	0	A sweep through the war's major turning points.
3	3	the-crusades	The Crusades	0	1015 to 1146: the Mediterranean world before and during the early Crusades.
4	4	egypt-wonders-and-myth	Wonders, Gods & Rediscovery	0	Sites, mythology, and the modern rediscovery of ancient Egypt.
5	4	egypt-female-pharaohs	Female Pharaohs & Queens	1	The women who ruled Egypt, from Sobekneferu to Hatshepsut.
6	4	egypt-amarna-family	Akhenaten, Nefertiti & the Amarna Family	2	The revolutionary 18th Dynasty royal family.
7	4	egypt-tutankhamun	Tutankhamun & His Family	3	The boy king, his relatives, and his tomb.
8	4	egypt-new-kingdom-ramses	Ramses II, Nefertari & the New Kingdom	4	The empire at its height under Egypt's greatest builder-pharaoh.
9	4	egypt-nubia	Nubia, Kush & Egypt's Southern Frontier	5	Egypt's deep ties to the kingdoms of the upper Nile.
10	4	egypt-ptolemaic	Alexander, the Ptolemies & Cleopatra	6	Greek rule in Egypt, ending with its last pharaoh.
11	5	peloponnesian-war	The Peloponnesian War	0	431 to 404 BC: Athens and Sparta tear the Greek world apart.
12	5	alexander-the-great	Alexander the Great	1	From Macedon to the edge of India in thirteen years.
13	1	roman-empire	The Roman Empire	1	From Augustus to the last emperor of the West.
14	6	world-war-1-overview	World War I	0	The war that was supposed to end all wars.
15	2	pacific-war	The Pacific War	1	Week by week: the island-hopping war against Japan, 1941 to 1945.
16	2	eastern-front	The Eastern Front	2	Week by week: the largest land war in history, Germany against the Soviet Union.
17	7	anglo-saxon-norman-conquest	Anglo-Saxon England & the Norman Conquest	0	Vikings, kings, and the invasion of 1066 that remade England.
18	7	wars-of-the-roses	The Wars of the Roses	1	York against Lancaster, and how the Tudors ended it.
19	7	the-tudors	The Tudors	2	Henry VII to Elizabeth I: the dynasty that defined an age.
20	7	the-british-empire	The British Empire	3	The wars, mutinies and misadventures of a 19th century empire.
21	8	wonders-mysteries-ancient-china	Wonders & Mysteries of Ancient China	0	Tombs, mummies and archaeological discoveries.
22	8	han-dynasty-three-kingdoms	The Han Dynasty & Three Kingdoms	1	From Emperor Wu's conquests to the wars that split China in three.
23	9	the-viking-age	The Viking Age	0	Raids, settlement and conquest from Britain to Russia.
24	10	genghis-khan-mongol-conquest	Genghis Khan & the Mongol Conquest	0	The boy Temujin's rise to become ruler of the largest land empire ever assembled.
25	11	medici-renaissance	The Medici & the Renaissance	0	How one banking family bankrolled the rebirth of Florence.
26	12	american-revolution	The American Revolution	0	1754 to 1783: from the Seven Years War to independence.
27	12	american-civil-war	The American Civil War	1	1861 to 1865: the war that decided the fate of the Union.
28	13	sumer-babylon-assyria	Sumer, Babylon & Assyria	0	From the first cities to the fall of Nineveh.
29	14	achaemenid-empire	The Achaemenid Empire	0	Nine emperors, from Cyrus the Great to Alexander's conquest.
30	15	fall-of-aztecs-incas	Fall of the Aztec & Inca Empires	0	Cortes, Pizarro, and the collapse of two American empires.
31	16	the-napoleonic-wars	The Napoleonic Wars	0	Marengo to the Peninsular War.
32	17	the-cold-war	The Cold War	0	Proxy wars and standoffs from Finland to Afghanistan.
33	18	the-french-revolution	The French Revolution	0	Ten years that ended a monarchy and reshaped Europe.
34	7	history-of-uk-roofing	The History of UK Roofing	4	From Neolithic thatch to Welsh slate: how British roofs evolved.
35	19	understanding-uk-roofs	Understanding UK Roofs	0	Roof anatomy, types, materials, and common repairs.
36	20	justinian-and-belisarius	Justinian & Belisarius	0	Justinian's bid to win back the West, and the general who fought it.
37	20	byzantium-crisis-and-revival	Crisis & Revival	1	Heraclius, the Arab conquests, Bulgaria, Basil II, Manzikert and the Komnenian recovery.
38	20	fourth-crusade	The Fourth Crusade & Restoration	2	Crusaders sack Constantinople in 1204, and the Romans take it back.
39	21	rise-of-the-ottomans	Rise of the Ottomans	0	Osman's beylik to Mehmed the Conqueror and Selim the Grim, 1302–1517.
40	22	hundred-years-war	The Hundred Years' War	0	Edward III, the Black Prince, Henry V and Joan of Arc.
41	23	sengoku-jidai	Sengoku Jidai	0	The Warring States period, episode by episode, from the Ōnin War to Sekigahara.
42	17	mad-world-superpowers	MAD World: The Superpower Standoff	1	An eight-part history of the nuclear stand-off between East and West.
43	17	cuban-missile-crisis	The Cuban Missile Crisis, Day by Day	2	Thirteen days in October 1962, told one day per episode.
44	13	mesopotamia-kings-and-cities	Kings, Cities & Everyday Life	1	A closer look: Sumerian city-states, Sargon, Hammurabi, the Kassites, Assyria and the last kings of Babylon.
\.


--
-- Name: __drizzle_migrations_id_seq; Type: SEQUENCE SET; Schema: drizzle; Owner: -
--

SELECT pg_catalog.setval('drizzle.__drizzle_migrations_id_seq', 5, true);


--
-- Name: eras_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.eras_id_seq', 23, true);


--
-- Name: lessons_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.lessons_id_seq', 769, true);


--
-- Name: topics_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.topics_id_seq', 44, true);


--
-- Name: __drizzle_migrations __drizzle_migrations_pkey; Type: CONSTRAINT; Schema: drizzle; Owner: -
--

ALTER TABLE ONLY drizzle.__drizzle_migrations
    ADD CONSTRAINT __drizzle_migrations_pkey PRIMARY KEY (id);


--
-- Name: eras eras_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.eras
    ADD CONSTRAINT eras_pkey PRIMARY KEY (id);


--
-- Name: eras eras_slug_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.eras
    ADD CONSTRAINT eras_slug_unique UNIQUE (slug);


--
-- Name: lessons lessons_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.lessons
    ADD CONSTRAINT lessons_pkey PRIMARY KEY (id);


--
-- Name: playback_state playback_state_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.playback_state
    ADD CONSTRAINT playback_state_pkey PRIMARY KEY (lesson_id);


--
-- Name: topics topics_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.topics
    ADD CONSTRAINT topics_pkey PRIMARY KEY (id);


--
-- Name: topics topics_slug_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.topics
    ADD CONSTRAINT topics_slug_unique UNIQUE (slug);


--
-- Name: lessons lessons_topic_id_topics_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.lessons
    ADD CONSTRAINT lessons_topic_id_topics_id_fk FOREIGN KEY (topic_id) REFERENCES public.topics(id) ON DELETE CASCADE;


--
-- Name: playback_state playback_state_lesson_id_lessons_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.playback_state
    ADD CONSTRAINT playback_state_lesson_id_lessons_id_fk FOREIGN KEY (lesson_id) REFERENCES public.lessons(id) ON DELETE CASCADE;


--
-- Name: topics topics_era_id_eras_id_fk; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.topics
    ADD CONSTRAINT topics_era_id_eras_id_fk FOREIGN KEY (era_id) REFERENCES public.eras(id) ON DELETE CASCADE;


--
-- PostgreSQL database dump complete
--

\unrestrict xxOsnYR3ANBuFcaMnvPWSKLie6qngavjauQqJ8oRrDs8iVeh4Srk7eb6DhANIww

