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
-- Name: asteroids; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.asteroids (
    asteroids_id integer NOT NULL,
    name character varying(50) NOT NULL,
    age integer NOT NULL,
    distance_from_earth_in_km numeric(20,2) NOT NULL,
    in_course_to_impact boolean NOT NULL,
    is_spherical boolean
);


ALTER TABLE public.asteroids OWNER TO freecodecamp;

--
-- Name: asteroids_asteroid_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.asteroids_asteroid_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.asteroids_asteroid_id_seq OWNER TO freecodecamp;

--
-- Name: asteroids_asteroid_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.asteroids_asteroid_id_seq OWNED BY public.asteroids.asteroids_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(100) NOT NULL,
    age_in_millions_of_years integer NOT NULL,
    is_the_earth_on_it boolean NOT NULL,
    is_it_bigger_than_the_milkyway boolean NOT NULL,
    description text NOT NULL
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
    name character varying(100) NOT NULL,
    age integer NOT NULL,
    distance_from_earth_in_km numeric(15,2) NOT NULL,
    has_life boolean NOT NULL,
    is_spherical boolean NOT NULL,
    planet_id integer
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
    star_id integer,
    name character varying(100) NOT NULL,
    age integer NOT NULL,
    distance_from_earth_in_km numeric(20,2) NOT NULL,
    has_life boolean NOT NULL,
    is_spherical boolean NOT NULL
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
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    galaxy_id integer,
    name character varying(100) NOT NULL,
    age integer NOT NULL,
    distance_from_earth_in_light_years numeric(15,2),
    has_life boolean,
    is_spherical boolean NOT NULL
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
-- Name: asteroids asteroids_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroids ALTER COLUMN asteroids_id SET DEFAULT nextval('public.asteroids_asteroid_id_seq'::regclass);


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
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: asteroids; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.asteroids VALUES (1, 'Ceres', 4, 413000000.00, false, true);
INSERT INTO public.asteroids VALUES (2, 'Vesta', 4, 425000000.00, false, false);
INSERT INTO public.asteroids VALUES (3, 'Apophis', 4, 31000.00, false, false);
INSERT INTO public.asteroids VALUES (4, 'Bennu', 4, 200000000.00, false, false);
INSERT INTO public.asteroids VALUES (5, 'Eros', 4, 25000000.00, false, false);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 13, true, false, 'Our home barred spiral galaxy');
INSERT INTO public.galaxy VALUES (2, 'Andromeda (M31)', 10, false, true, 'The largest spiral galaxy in our Local Group');
INSERT INTO public.galaxy VALUES (3, 'Triangulum (M33)', 12, false, false, 'A small but  active star-forming spiral');
INSERT INTO public.galaxy VALUES (4, 'Large Magellanic Cloud', 13, false, false, 'A satellite galaxy of the Milke Way');
INSERT INTO public.galaxy VALUES (5, 'Sombrero (M104)', 13, false, false, 'Famous for its brilliant core');
INSERT INTO public.galaxy VALUES (6, 'Whirpool (M51)', 10, false, false, 'A classic spiral with well-defined arms');
INSERT INTO public.galaxy VALUES (7, 'Cigar Galaxy (M82)', 13, false, false, 'A "starbust" galaxy where stars are born 10 times faster');
INSERT INTO public.galaxy VALUES (8, 'Centaurus A', 13, false, true, 'A giant lenticular galaxy');
INSERT INTO public.galaxy VALUES (9, 'IC 1101', 12, false, true, 'One of the largest known galaxies');
INSERT INTO public.galaxy VALUES (10, 'Fireworks Galaxy', 13, false, false, 'Name for the unusually high number of supernovae');


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (3, 'The Moon', 4, 384400.00, false, true, 3);
INSERT INTO public.moon VALUES (4, 'Phobos', 4, 225000000.00, false, false, 4);
INSERT INTO public.moon VALUES (5, 'Deimos', 4, 225000000.00, false, false, 4);
INSERT INTO public.moon VALUES (6, 'Io', 4, 628000000.00, false, true, 5);
INSERT INTO public.moon VALUES (7, 'Europa', 4, 628000000.00, false, true, 5);
INSERT INTO public.moon VALUES (8, 'Ganymede', 4, 628000000.00, false, true, 5);
INSERT INTO public.moon VALUES (9, 'Callisto', 4, 628000000.00, false, true, 5);
INSERT INTO public.moon VALUES (10, 'Mimas', 4, 1200000000.00, false, true, 6);
INSERT INTO public.moon VALUES (11, 'Enceladus', 4, 1200000000.00, false, true, 6);
INSERT INTO public.moon VALUES (12, 'Tethys', 4, 1200000000.00, false, true, 6);
INSERT INTO public.moon VALUES (13, 'Dione', 4, 1200000000.00, false, true, 6);
INSERT INTO public.moon VALUES (14, 'Rhea', 4, 1200000000.00, false, true, 6);
INSERT INTO public.moon VALUES (15, 'Titan', 4, 1200000000.00, false, true, 6);
INSERT INTO public.moon VALUES (16, 'Iapetus', 4, 1200000000.00, false, true, 6);
INSERT INTO public.moon VALUES (17, 'Miranda', 4, 2700000000.00, false, true, 7);
INSERT INTO public.moon VALUES (18, 'Ariel', 4, 2700000000.00, false, true, 7);
INSERT INTO public.moon VALUES (19, 'Umbriel', 4, 2700000000.00, false, true, 7);
INSERT INTO public.moon VALUES (20, 'Titania', 4, 2700000000.00, false, true, 7);
INSERT INTO public.moon VALUES (21, 'Oberon', 4, 2700000000.00, false, true, 7);
INSERT INTO public.moon VALUES (22, 'Triton', 4, 4300000000.00, false, true, 8);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (3, 1, 'Earth', 4, 0.00, true, true);
INSERT INTO public.planet VALUES (4, 1, 'Mars', 4, 78300000.00, false, true);
INSERT INTO public.planet VALUES (5, 1, 'Jupiter', 4, 628700000.00, false, true);
INSERT INTO public.planet VALUES (6, 1, 'Saturn', 4, 1275000000.00, false, true);
INSERT INTO public.planet VALUES (1, 1, 'Mercury', 4, 91700000.00, false, true);
INSERT INTO public.planet VALUES (2, 1, 'Venus', 4, 41400000.00, false, true);
INSERT INTO public.planet VALUES (7, 1, 'Uranus', 4, 2723000000.00, false, true);
INSERT INTO public.planet VALUES (8, 1, 'Neptune', 4, 4351000000.00, false, true);
INSERT INTO public.planet VALUES (9, 1, 'Pluto', 4, 5906380000.00, false, true);
INSERT INTO public.planet VALUES (10, 1, 'Eris', 4, 10125000000.00, false, true);
INSERT INTO public.planet VALUES (11, 1, 'Ceres', 4, 413000000.00, false, true);
INSERT INTO public.planet VALUES (12, 2, 'Proxima Centauri b', 5, 40110000000000.00, false, true);
INSERT INTO public.planet VALUES (13, 3, 'Trappist-1e', 7, 385000000000000.00, false, true);
INSERT INTO public.planet VALUES (15, 3, 'Gliese 581g', 4, 192050000000000.00, false, true);
INSERT INTO public.planet VALUES (14, 4, 'Kepler-186f', 4, 5500000000000000.00, false, true);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 1, 'Sun', 5, 0.00, true, true);
INSERT INTO public.star VALUES (2, 1, 'Sirius A', 0, 8.60, false, true);
INSERT INTO public.star VALUES (3, 1, 'Betelgeuse', 0, 642.50, false, true);
INSERT INTO public.star VALUES (4, 2, 'V382-And', 3, 2540000.00, false, true);
INSERT INTO public.star VALUES (5, 2, 'PA-99-N2', 5, 2540000.00, false, true);
INSERT INTO public.star VALUES (6, 3, 'M33-013406', 2, 2730000.00, false, true);
INSERT INTO public.star VALUES (7, 4, 'S Doradus', 0, 160000.00, false, true);
INSERT INTO public.star VALUES (8, 4, 'WOH G64', 0, 163000.00, false, true);
INSERT INTO public.star VALUES (9, 4, 'R136a1', 0, 163000.00, false, true);
INSERT INTO public.star VALUES (10, 5, 'Sombrero-S1', 8, 29300000.00, false, true);


--
-- Name: asteroids_asteroid_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.asteroids_asteroid_id_seq', 5, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 10, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 22, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 15, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 10, true);


--
-- Name: asteroids asteroids_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroids
    ADD CONSTRAINT asteroids_name_key UNIQUE (name);


--
-- Name: asteroids asteroids_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroids
    ADD CONSTRAINT asteroids_pkey PRIMARY KEY (asteroids_id);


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
    ADD CONSTRAINT planet_name_key UNIQUE (name);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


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
-- Name: star star_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

