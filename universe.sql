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

DROP DATABASE universe;
--
-- Name: universe; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE universe WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE universe OWNER TO freecodecamp;

\connect universe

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
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_name character varying(60) NOT NULL,
    has_life boolean,
    is_spherical boolean,
    description text,
    age_in_millions_of_years integer,
    distance_in_light_years numeric,
    approx_diameter integer,
    planet_name character varying(60),
    galaxy_id integer NOT NULL,
    name character varying(60)
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_galaxy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_galaxy_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_galaxy_id_seq OWNED BY public.galaxy.galaxy_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(60) NOT NULL,
    has_life boolean,
    is_spherical boolean,
    description text,
    age_in_millions_of_years integer,
    distance_in_light_years numeric,
    approx_diameter integer,
    planet_name character varying(60)
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moon_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_id_seq OWNER TO freecodecamp;

--
-- Name: moon_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moon_id_seq OWNED BY public.moon.moon_id;


--
-- Name: neighbors; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.neighbors (
    name character varying(60) NOT NULL,
    neighbors_id integer NOT NULL,
    nearest_star text,
    notes text
);


ALTER TABLE public.neighbors OWNER TO freecodecamp;

--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_name character varying(60) NOT NULL,
    has_life boolean,
    is_spherical boolean,
    description text,
    age_in_millions_of_years integer,
    distance_in_light_years numeric,
    approx_diameter integer,
    star_name character varying(60),
    planet_id integer NOT NULL,
    name character varying(60)
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_planet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_planet_id_seq OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_planet_id_seq OWNED BY public.planet.planet_id;


--
-- Name: solar_system_planets_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.solar_system_planets_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.solar_system_planets_id_seq OWNER TO freecodecamp;

--
-- Name: solar_system_planets_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.solar_system_planets_id_seq OWNED BY public.neighbors.neighbors_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_name character varying(60) NOT NULL,
    has_life boolean,
    is_spherical boolean,
    description text,
    age_in_millions_of_years integer,
    distance_in_light_years numeric,
    approx_diameter integer,
    galaxy_name character varying(60),
    star_id integer NOT NULL,
    name character varying(60)
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_star_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_star_id_seq OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_star_id_seq OWNED BY public.star.star_id;


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_id_seq'::regclass);


--
-- Name: neighbors neighbors_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.neighbors ALTER COLUMN neighbors_id SET DEFAULT nextval('public.solar_system_planets_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES ('Milky Way', true, false, 'our home galaxy', 13600, 0, 100000, 'Earth', 1, NULL);
INSERT INTO public.galaxy VALUES ('Andromeda Galaxy', false, true, 'Nearest large spiral galaxy; future merger with Milky Way', 10000, 2540000, 220000, NULL, 2, NULL);
INSERT INTO public.galaxy VALUES ('Triangulum Galaxy', false, true, 'Active star-forming spiral in the Local Group', 10000, 2730000, 60000, NULL, 3, NULL);
INSERT INTO public.galaxy VALUES ('Large Magellanic Cloud', false, false, 'Bright irregular satellite galaxy visible from southern hemisphere', 13000, 163000, 14000, NULL, 4, NULL);
INSERT INTO public.galaxy VALUES ('Small Magellanic Cloud', false, false, 'Distorted companion to the Large Magellanic Cloud', 13000, 200000, 7000, NULL, 5, NULL);
INSERT INTO public.galaxy VALUES ('Sagittarius Dwarf Spheroidal Galaxy', false, false, 'Dwarf galaxy being torn apart by the Milky Way', 13000, 70000, 10000, NULL, 6, NULL);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', false, true, 'Earth''s only natural moon', 4510, 0, 3474, 'Earth');
INSERT INTO public.moon VALUES (22, 'Phobos', false, false, 'Larger moon of Mars', 4500, 0, 22, 'Mars');
INSERT INTO public.moon VALUES (23, 'Deimos', false, false, 'Outer moon of Mars', 4500, 0, 12, 'Mars');
INSERT INTO public.moon VALUES (24, 'Io', false, true, 'Volcanically active moon', 4500, 0, 3643, 'Jupiter');
INSERT INTO public.moon VALUES (25, 'Europa', false, true, 'Icy moon with subsurface ocean', 4500, 0, 3122, 'Jupiter');
INSERT INTO public.moon VALUES (26, 'Ganymede', false, true, 'Largest moon in the Solar System', 4500, 0, 5268, 'Jupiter');
INSERT INTO public.moon VALUES (27, 'Callisto', false, true, 'Heavily cratered moon', 4500, 0, 4821, 'Jupiter');
INSERT INTO public.moon VALUES (28, 'Amalthea', false, false, 'Inner irregular moon', 4500, 0, 167, 'Jupiter');
INSERT INTO public.moon VALUES (29, 'Himalia', false, false, 'Largest irregular outer moon', 4500, 0, 170, 'Jupiter');
INSERT INTO public.moon VALUES (30, 'Elara', false, false, 'Outer irregular moon', 4500, 0, 86, 'Jupiter');
INSERT INTO public.moon VALUES (31, 'Pasiphae', false, false, 'Retrograde irregular moon', 4500, 0, 60, 'Jupiter');
INSERT INTO public.moon VALUES (32, 'Titan', false, true, 'Thick atmosphere and methane lakes', 4500, 0, 5150, 'Saturn');
INSERT INTO public.moon VALUES (33, 'Enceladus', false, true, 'Icy moon with geysers', 4500, 0, 504, 'Saturn');
INSERT INTO public.moon VALUES (34, 'Rhea', false, true, 'Second largest moon of Saturn', 4500, 0, 1528, 'Saturn');
INSERT INTO public.moon VALUES (35, 'Iapetus', false, true, 'Two-tone colored moon', 4500, 0, 1469, 'Saturn');
INSERT INTO public.moon VALUES (36, 'Dione', false, true, 'Icy moon with bright cliffs', 4500, 0, 1123, 'Saturn');
INSERT INTO public.moon VALUES (37, 'Tethys', false, true, 'Large cratered icy moon', 4500, 0, 1062, 'Saturn');
INSERT INTO public.moon VALUES (38, 'Mimas', false, true, 'Cratered moon resembling Death Star', 4500, 0, 396, 'Saturn');
INSERT INTO public.moon VALUES (39, 'Hyperion', false, false, 'Sponge-like irregular moon', 4500, 0, 270, 'Saturn');
INSERT INTO public.moon VALUES (40, 'Phoebe', false, false, 'Retrograde irregular outer moon', 4500, 0, 213, 'Saturn');
INSERT INTO public.moon VALUES (41, 'Janus', false, false, 'Co-orbital moon with Epimetheus', 4500, 0, 179, 'Saturn');


--
-- Data for Name: neighbors; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.neighbors VALUES ('Earth', 1, 'Sun', 'Our home planet');
INSERT INTO public.neighbors VALUES ('Mercury', 2, 'Sun', 'Smallest planet in the Solar System');
INSERT INTO public.neighbors VALUES ('Venus', 3, 'Sun', 'Hottest planet with thick toxic atmosphere');
INSERT INTO public.neighbors VALUES ('Mars', 4, 'Sun', 'The red planet with signs of ancient water');
INSERT INTO public.neighbors VALUES ('Jupiter', 5, 'Sun', 'Largest gas giant with many moons');
INSERT INTO public.neighbors VALUES ('Saturn', 6, 'Sun', 'Gas giant known for its rings');


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES ('Earth', true, true, 'Our home planet', 4540, 0, 12742, 'Sun', 1, NULL);
INSERT INTO public.planet VALUES ('Mercury', false, true, 'Smallest planet in the Solar System', 4500, 0, 4879, 'Sun', 2, NULL);
INSERT INTO public.planet VALUES ('Venus', false, true, 'Hottest planet with thick toxic atmosphere', 4500, 0, 12104, 'Sun', 3, NULL);
INSERT INTO public.planet VALUES ('Mars', false, true, 'The red planet with signs of ancient water', 4500, 0, 6779, 'Sun', 4, NULL);
INSERT INTO public.planet VALUES ('Jupiter', false, true, 'Largest gas giant with many moons', 4500, 0, 139820, 'Sun', 5, NULL);
INSERT INTO public.planet VALUES ('Saturn', false, true, 'Gas giant known for its rings', 4500, 0, 116460, 'Sun', 6, NULL);
INSERT INTO public.planet VALUES ('Proxima b', false, true, 'Exoplanet in the habitable zone', 4850, 4.24, 14000, 'Proxima Centauri', 7, NULL);
INSERT INTO public.planet VALUES ('Sirius b I', false, true, 'Hypothetical planet around Sirius', 242, 8.6, 10000, 'Sirius', 8, NULL);
INSERT INTO public.planet VALUES ('Sirius b II', false, true, 'Hypothetical outer planet around Sirius', 242, 8.6, 15000, 'Sirius', 9, NULL);
INSERT INTO public.planet VALUES ('Vega I', false, true, 'Hypothetical planet in Vega system', 455, 25, 16000, 'Vega', 10, NULL);
INSERT INTO public.planet VALUES ('Vega II', false, true, 'Outer planet candidate in Vega system', 455, 25, 20000, 'Vega', 11, NULL);
INSERT INTO public.planet VALUES ('Rigel I', false, true, 'Massive hypothetical planet', 8, 860, 50000, 'Rigel', 12, NULL);
INSERT INTO public.planet VALUES ('Betelgeuse I', false, true, 'Hypothetical planet orbiting a red supergiant', 10, 642, 60000, 'Betelgeuse', 13, NULL);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES ('North Star', false, true, 'Triple star system in the Milky way', 70, 433, 6000000, 'Milky Way', 1, NULL);
INSERT INTO public.star VALUES ('Sun', true, true, 'Our home star at the center of the Solar System', 4600, 0, 1391000, 'Milky Way', 2, NULL);
INSERT INTO public.star VALUES ('Sirius', false, true, 'Brightest star in the night sky; binary system', 242, 8.6, 2400000, 'Milky Way', 3, NULL);
INSERT INTO public.star VALUES ('Betelgeuse', false, true, 'Red supergiant nearing supernova stage', 10, 642, 1200000000, 'Milky Way', 4, NULL);
INSERT INTO public.star VALUES ('Proxima Centauri', false, true, 'Closest known star to the Sun', 4850, 4.24, 200000, 'Milky Way', 5, NULL);
INSERT INTO public.star VALUES ('Vega', false, true, 'Bright star in the Lyra constellation', 455, 25, 3300000, 'Milky Way', 6, NULL);
INSERT INTO public.star VALUES ('Rigel', false, true, 'Blue supergiant in Orion constellation', 8, 860, 78000000, 'Milky Way', 7, NULL);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_id_seq', 41, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 13, true);


--
-- Name: solar_system_planets_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.solar_system_planets_id_seq', 6, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 8, true);


--
-- Name: galaxy galaxy_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_name_key UNIQUE (galaxy_name);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_name_key UNIQUE (name);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_name_key UNIQUE (planet_name);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: neighbors solar_system_planets_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.neighbors
    ADD CONSTRAINT solar_system_planets_name_key UNIQUE (name);


--
-- Name: neighbors solar_system_planets_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.neighbors
    ADD CONSTRAINT solar_system_planets_pkey PRIMARY KEY (neighbors_id);


--
-- Name: star star_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_name_key UNIQUE (star_name);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: moon moon_nearest_planet_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_nearest_planet_fkey FOREIGN KEY (planet_name) REFERENCES public.planet(planet_name);


--
-- Name: planet planet_nearest_star_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_nearest_star_fkey FOREIGN KEY (star_name) REFERENCES public.star(star_name);


--
-- Name: star star_parent_galaxy_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_parent_galaxy_fkey FOREIGN KEY (galaxy_name) REFERENCES public.galaxy(galaxy_name);


--
-- PostgreSQL database dump complete
--

