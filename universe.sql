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
    galaxy_id integer NOT NULL,
    name character varying(50),
    age_in_millions_of_years integer NOT NULL,
    distance_from_earth real,
    has_black_hole boolean NOT NULL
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
    name character varying(50) NOT NULL,
    age_in_millions_of_years integer,
    distance_from_earth numeric NOT NULL,
    planet_id integer NOT NULL
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moon_moon_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_moon_id_seq OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moon_moon_id_seq OWNED BY public.moon.moon_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(50),
    age_in_millions_of_years integer NOT NULL,
    description text NOT NULL,
    is_spherical boolean,
    star_id integer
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
-- Name: solar_system; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.solar_system (
    solar_system_id integer NOT NULL,
    name character varying(50),
    star_id integer NOT NULL,
    number_of_planet integer NOT NULL
);


ALTER TABLE public.solar_system OWNER TO freecodecamp;

--
-- Name: solar_system_solar_system_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.solar_system_solar_system_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.solar_system_solar_system_id_seq OWNER TO freecodecamp;

--
-- Name: solar_system_solar_system_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.solar_system_solar_system_id_seq OWNED BY public.solar_system.solar_system_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(50),
    age_in_millions_of_years integer,
    galaxy_id integer,
    luminosity real NOT NULL,
    temperature real NOT NULL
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

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: solar_system solar_system_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.solar_system ALTER COLUMN solar_system_id SET DEFAULT nextval('public.solar_system_solar_system_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky way', 13610, 0, true);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 10000, 2.537e+07, true);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 12000, 2.73e+06, true);
INSERT INTO public.galaxy VALUES (4, 'Large Margellanic Cloud', 13000, 163000, true);
INSERT INTO public.galaxy VALUES (5, 'Small Magellanic Cloud', 13000, 200000, true);
INSERT INTO public.galaxy VALUES (6, 'Centaurus A', 12000, 1.3e+07, true);
INSERT INTO public.galaxy VALUES (7, 'Sombero', 13000, 2.9e+07, true);
INSERT INTO public.galaxy VALUES (8, 'Whiripool', 13000, 2.3e+07, true);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'The Moon', 4510, 384.400, 3);
INSERT INTO public.moon VALUES (2, 'Probos', 4500, 77790000, 4);
INSERT INTO public.moon VALUES (3, 'Deimos', 4500, 77850000, 4);
INSERT INTO public.moon VALUES (4, 'Lo', 4503, 62830000, 5);
INSERT INTO public.moon VALUES (5, 'Europe', 4503, 62830000, 5);
INSERT INTO public.moon VALUES (6, 'Ganymede', 4503, 628300000, 5);
INSERT INTO public.moon VALUES (7, 'Callisto', 4503, 628300000, 5);
INSERT INTO public.moon VALUES (8, 'Titan', 4503, 1272000000, 6);
INSERT INTO public.moon VALUES (9, 'Enceladus', 4503, 1272000000, 6);
INSERT INTO public.moon VALUES (12, 'Titania', 4503, 272000000, 4);
INSERT INTO public.moon VALUES (13, 'Oberon', 4503, 272000000, 4);
INSERT INTO public.moon VALUES (14, 'Triton', 4503, 4337000000, 9);
INSERT INTO public.moon VALUES (15, 'Charon', 4500, 5900000000, 9);
INSERT INTO public.moon VALUES (16, 'Dysnomia', 4500, 14000000000, 12);
INSERT INTO public.moon VALUES (17, 'Hiiaka', 4000, 1000000000, 14);
INSERT INTO public.moon VALUES (18, 'Rhea', 4503, 1272000000, 13);
INSERT INTO public.moon VALUES (19, 'Mimas', 4503, 2272000000, 14);
INSERT INTO public.moon VALUES (20, 'Ariel', 4503, 2720000000, 6);
INSERT INTO public.moon VALUES (21, 'Umbriel', 4503, 2720000000, 5);
INSERT INTO public.moon VALUES (22, 'Proteus', 4503, 4337000000, 5);
INSERT INTO public.moon VALUES (23, 'Namaka', 4000, 10000000000, 10);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 4503, 'The smallest planet in the solar system and the closest to the Sun.', true, 1);
INSERT INTO public.planet VALUES (2, 'Venus', 4503, 'Has a thick, toxic atmosphere that traps heat with a runaway greenhouse effect.', true, 1);
INSERT INTO public.planet VALUES (3, 'Earth', 4543, 'The only known planet to support life, featuring vast liquid water oceans.', true, 2);
INSERT INTO public.planet VALUES (4, 'Mars', 4543, 'Known as the Red Planet due to iron oxide (rust) on its surface.', true, 2);
INSERT INTO public.planet VALUES (5, 'Jupiter', 4603, 'The largest planet in our solar system, a massive gas giant with a Great Red Spot.', true, 3);
INSERT INTO public.planet VALUES (6, 'Saturn', 4503, 'Famous for its complex and dazzling ring system made of ice and rock.', true, 4);
INSERT INTO public.planet VALUES (9, 'Uranus', 4503, 'An ice giant that is unique for rotating on its side at a nearly 90-degree angle.', true, 5);
INSERT INTO public.planet VALUES (10, 'Neptune', 4503, 'The most distant planet in our solar system, known for its dark, supersonic winds.', true, 4);
INSERT INTO public.planet VALUES (11, 'Pluto', 4460, 'Once the ninth planet, it is now classified as a dwarf planet in the Kuiper Belt.', true, 6);
INSERT INTO public.planet VALUES (12, 'Ceres', 45000, 'The largest object in the asteroid belt between Mars and Jupiter.', true, 6);
INSERT INTO public.planet VALUES (13, 'Haumea', 4000, 'A dwarf planet shaped like a football (ellipsoid) due to its rapid rotation.', true, 5);
INSERT INTO public.planet VALUES (14, 'Proxima Centauri b', 4850, 'A rocky exoplanet orbiting in the habitable zone of the closest star to the Sun.', true, 7);
INSERT INTO public.planet VALUES (15, 'Kepler-22b', 4000, 'The first exoplanet found orbiting within the habitable zone of a Sun-like star.', true, 7);
INSERT INTO public.planet VALUES (16, 'Eris', 4500, 'A high-mass dwarf planet located in the scattered disc beyond Neptune.', true, 7);
INSERT INTO public.planet VALUES (17, 'Gliesse 581g', 7000, 'A controversial "Super-Earth" exoplanet theorized to exist in a habitable zone.', true, 8);


--
-- Data for Name: solar_system; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.solar_system VALUES (1, 'Solar System', 1, 8);
INSERT INTO public.solar_system VALUES (2, 'Alpha Centauri System', 2, 3);
INSERT INTO public.solar_system VALUES (3, 'Kepler-90 System', 3, 8);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 4600, 1, 1, 5772);
INSERT INTO public.star VALUES (2, 'Sirus A', 242, 1, 24.7, 9845);
INSERT INTO public.star VALUES (3, 'Vega', 700, 1, 47.2, 9600);
INSERT INTO public.star VALUES (4, 'Rigel', 8, 1, 120000, 12100);
INSERT INTO public.star VALUES (5, 'Betelgeuse', 10, 1, 76000, 3700);
INSERT INTO public.star VALUES (6, 'Arcturus', 7100, 1, 170, 4286);
INSERT INTO public.star VALUES (7, 'Procyon A', 1870, 1, 7, 6582);
INSERT INTO public.star VALUES (8, 'Alpha', 5260, 1, 1.5, 5804);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 8, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 23, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 17, true);


--
-- Name: solar_system_solar_system_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.solar_system_solar_system_id_seq', 3, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 8, true);


--
-- Name: galaxy galaxy_name; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_name UNIQUE (name);


--
-- Name: galaxy galaxy_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_name_key UNIQUE (name);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_name; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_name UNIQUE (name);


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
-- Name: planet planet_name; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_name UNIQUE (name);


--
-- Name: planet planet_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_name_key UNIQUE (name);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: solar_system solar_system_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.solar_system
    ADD CONSTRAINT solar_system_pkey PRIMARY KEY (solar_system_id);


--
-- Name: solar_system ss_name; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.solar_system
    ADD CONSTRAINT ss_name UNIQUE (name);


--
-- Name: star star_name; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_name UNIQUE (name);


--
-- Name: star star_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_name_key UNIQUE (name);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: moon moon_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet planet_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: solar_system solar_system_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.solar_system
    ADD CONSTRAINT solar_system_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: star star_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

