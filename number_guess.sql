--
-- PostgreSQL database dump
--

-- Dumped from database version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)
-- Dumped by pg_dump version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)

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

DROP DATABASE number_guess;
--
-- Name: number_guess; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE number_guess WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE number_guess OWNER TO freecodecamp;

\connect number_guess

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
-- Name: games; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.games (
    games_id integer NOT NULL,
    user_id integer,
    guesses integer
);


ALTER TABLE public.games OWNER TO freecodecamp;

--
-- Name: games_games_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.games_games_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.games_games_id_seq OWNER TO freecodecamp;

--
-- Name: games_games_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.games_games_id_seq OWNED BY public.games.games_id;


--
-- Name: users; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.users (
    user_id integer NOT NULL,
    username character varying(22)
);


ALTER TABLE public.users OWNER TO freecodecamp;

--
-- Name: users_user_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.users_user_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.users_user_id_seq OWNER TO freecodecamp;

--
-- Name: users_user_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.users_user_id_seq OWNED BY public.users.user_id;


--
-- Name: games games_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games ALTER COLUMN games_id SET DEFAULT nextval('public.games_games_id_seq'::regclass);


--
-- Name: users user_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users ALTER COLUMN user_id SET DEFAULT nextval('public.users_user_id_seq'::regclass);


--
-- Data for Name: games; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.games VALUES (1, 1, 12);
INSERT INTO public.games VALUES (2, 10, 640);
INSERT INTO public.games VALUES (3, 10, 706);
INSERT INTO public.games VALUES (4, 11, 69);
INSERT INTO public.games VALUES (5, 11, 739);
INSERT INTO public.games VALUES (6, 10, 85);
INSERT INTO public.games VALUES (7, 10, 738);
INSERT INTO public.games VALUES (8, 10, 414);
INSERT INTO public.games VALUES (9, 12, 733);
INSERT INTO public.games VALUES (10, 12, 279);
INSERT INTO public.games VALUES (11, 13, 61);
INSERT INTO public.games VALUES (12, 13, 521);
INSERT INTO public.games VALUES (13, 12, 208);
INSERT INTO public.games VALUES (14, 12, 221);
INSERT INTO public.games VALUES (15, 12, 418);
INSERT INTO public.games VALUES (16, 14, 814);
INSERT INTO public.games VALUES (17, 14, 552);
INSERT INTO public.games VALUES (18, 15, 426);
INSERT INTO public.games VALUES (19, 15, 199);
INSERT INTO public.games VALUES (20, 14, 742);
INSERT INTO public.games VALUES (21, 14, 618);
INSERT INTO public.games VALUES (22, 14, 334);
INSERT INTO public.games VALUES (23, 1, 10);
INSERT INTO public.games VALUES (24, 16, 804);
INSERT INTO public.games VALUES (25, 16, 558);
INSERT INTO public.games VALUES (26, 17, 445);
INSERT INTO public.games VALUES (27, 17, 739);
INSERT INTO public.games VALUES (28, 16, 942);
INSERT INTO public.games VALUES (29, 16, 857);
INSERT INTO public.games VALUES (30, 16, 614);
INSERT INTO public.games VALUES (31, 18, 13);
INSERT INTO public.games VALUES (32, 19, 756);
INSERT INTO public.games VALUES (33, 19, 279);
INSERT INTO public.games VALUES (34, 20, 271);
INSERT INTO public.games VALUES (35, 20, 192);
INSERT INTO public.games VALUES (36, 19, 355);
INSERT INTO public.games VALUES (37, 19, 386);
INSERT INTO public.games VALUES (38, 19, 620);
INSERT INTO public.games VALUES (39, 18, 12);
INSERT INTO public.games VALUES (40, 21, 48);
INSERT INTO public.games VALUES (41, 21, 248);
INSERT INTO public.games VALUES (42, 22, 817);
INSERT INTO public.games VALUES (43, 22, 592);
INSERT INTO public.games VALUES (44, 21, 481);
INSERT INTO public.games VALUES (45, 21, 749);
INSERT INTO public.games VALUES (46, 21, 340);
INSERT INTO public.games VALUES (47, 23, 11);
INSERT INTO public.games VALUES (48, 24, 191);
INSERT INTO public.games VALUES (49, 24, 567);
INSERT INTO public.games VALUES (50, 25, 316);
INSERT INTO public.games VALUES (51, 25, 641);
INSERT INTO public.games VALUES (52, 24, 66);
INSERT INTO public.games VALUES (53, 24, 584);
INSERT INTO public.games VALUES (54, 24, 497);
INSERT INTO public.games VALUES (55, 1, 8);
INSERT INTO public.games VALUES (56, 26, 568);
INSERT INTO public.games VALUES (57, 26, 645);
INSERT INTO public.games VALUES (58, 27, 39);
INSERT INTO public.games VALUES (59, 27, 781);
INSERT INTO public.games VALUES (60, 26, 65);
INSERT INTO public.games VALUES (61, 26, 579);
INSERT INTO public.games VALUES (62, 26, 622);
INSERT INTO public.games VALUES (63, 28, 190);
INSERT INTO public.games VALUES (64, 28, 350);
INSERT INTO public.games VALUES (65, 29, 725);
INSERT INTO public.games VALUES (66, 29, 645);
INSERT INTO public.games VALUES (67, 28, 236);
INSERT INTO public.games VALUES (68, 28, 270);
INSERT INTO public.games VALUES (69, 28, 555);


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.users VALUES (1, 'Kadi');
INSERT INTO public.users VALUES (2, 'user_1777900440322');
INSERT INTO public.users VALUES (3, 'user_1777900440321');
INSERT INTO public.users VALUES (4, 'user_1777900983845');
INSERT INTO public.users VALUES (5, 'user_1777900983844');
INSERT INTO public.users VALUES (6, 'user_1777902781288');
INSERT INTO public.users VALUES (7, 'user_1777902781287');
INSERT INTO public.users VALUES (8, 'user_1777902930945');
INSERT INTO public.users VALUES (9, 'user_1777902930944');
INSERT INTO public.users VALUES (10, 'user_1777903597358');
INSERT INTO public.users VALUES (11, 'user_1777903597357');
INSERT INTO public.users VALUES (12, 'user_1777903667641');
INSERT INTO public.users VALUES (13, 'user_1777903667640');
INSERT INTO public.users VALUES (14, 'user_1777903959814');
INSERT INTO public.users VALUES (15, 'user_1777903959813');
INSERT INTO public.users VALUES (16, 'user_1777904016234');
INSERT INTO public.users VALUES (17, 'user_1777904016233');
INSERT INTO public.users VALUES (18, 'Gilbert');
INSERT INTO public.users VALUES (19, 'user_1777904129076');
INSERT INTO public.users VALUES (20, 'user_1777904129075');
INSERT INTO public.users VALUES (21, 'user_1777904298977');
INSERT INTO public.users VALUES (22, 'user_1777904298976');
INSERT INTO public.users VALUES (23, 'Maldrine');
INSERT INTO public.users VALUES (24, 'user_1777904379637');
INSERT INTO public.users VALUES (25, 'user_1777904379636');
INSERT INTO public.users VALUES (26, 'user_1777904481227');
INSERT INTO public.users VALUES (27, 'user_1777904481226');
INSERT INTO public.users VALUES (28, 'user_1777904519589');
INSERT INTO public.users VALUES (29, 'user_1777904519588');


--
-- Name: games_games_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.games_games_id_seq', 69, true);


--
-- Name: users_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.users_user_id_seq', 29, true);


--
-- Name: games games_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_pkey PRIMARY KEY (games_id);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (user_id);


--
-- Name: games games_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(user_id);


--
-- PostgreSQL database dump complete
--

