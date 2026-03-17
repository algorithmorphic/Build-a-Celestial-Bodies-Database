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
-- Name: constellation; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.constellation (
    constellation_id integer NOT NULL,
    name character varying(100) NOT NULL,
    abbreviation character varying(10) NOT NULL,
    number_of_main_stars integer NOT NULL,
    visible_season text
);


ALTER TABLE public.constellation OWNER TO freecodecamp;

--
-- Name: constellation_constellation_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.constellation_constellation_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.constellation_constellation_id_seq OWNER TO freecodecamp;

--
-- Name: constellation_constellation_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.constellation_constellation_id_seq OWNED BY public.constellation.constellation_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(100) NOT NULL,
    description text NOT NULL,
    has_life boolean NOT NULL,
    is_spherical boolean,
    age_in_millions_of_years integer NOT NULL,
    distance_from_earth numeric(30,2)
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
    planet_id integer,
    name character varying(100) NOT NULL,
    description text NOT NULL,
    has_life boolean NOT NULL,
    is_spherical boolean,
    age_in_millions_of_years integer NOT NULL,
    distance_from_earth numeric(30,2)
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
    description text NOT NULL,
    has_life boolean NOT NULL,
    is_spherical boolean,
    age_in_millions_of_years integer NOT NULL,
    distance_from_earth numeric(30,2)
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
    description text NOT NULL,
    has_life boolean NOT NULL,
    is_spherical boolean,
    age_in_millions_of_years integer NOT NULL,
    distance_from_earth numeric(30,2)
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
-- Name: constellation constellation_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.constellation ALTER COLUMN constellation_id SET DEFAULT nextval('public.constellation_constellation_id_seq'::regclass);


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
-- Data for Name: constellation; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.constellation VALUES (1, 'Orion', 'Ori', 7, 'Winter');
INSERT INTO public.constellation VALUES (2, 'Ursa Major', 'UMa', 7, 'Year-round');
INSERT INTO public.constellation VALUES (3, 'Crux', 'Cru', 4, 'Spring');


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'Our home galaxy, a barred spiral type.', true, false, 13600, 0.00);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'The nearest major galaxy to the Milky Way.', false, false, 10000, 2.54);
INSERT INTO public.galaxy VALUES (3, 'Sombrero', 'Known for its bright nucleus and large central bulge.', false, false, 9000, 29.35);
INSERT INTO public.galaxy VALUES (4, 'Triangulum', 'A spiral galaxy and member of the Local Group.', false, false, 12000, 3.00);
INSERT INTO public.galaxy VALUES (5, 'Centaurus A', 'A giant elliptical galaxy with a supermassive black hole.', false, true, 13000, 11.00);
INSERT INTO public.galaxy VALUES (6, 'Whirlpool', 'A classic spiral galaxy interacting with a neighbor.', false, false, 400, 23.00);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 1, 'Moon', 'Earth natural satellite.', false, true, 4500, 0.00);
INSERT INTO public.moon VALUES (2, 2, 'Phobos', 'The larger inner moon of Mars.', false, false, 4000, 0.00);
INSERT INTO public.moon VALUES (3, 2, 'Deimos', 'The smaller outer moon of Mars.', false, false, 4000, 0.00);
INSERT INTO public.moon VALUES (4, 3, 'Io', 'The most volcanically active body.', false, true, 4500, 0.00);
INSERT INTO public.moon VALUES (5, 3, 'Europa', 'Has a subsurface liquid water ocean.', false, true, 4500, 0.00);
INSERT INTO public.moon VALUES (6, 3, 'Ganymede', 'The largest moon in the solar system.', false, true, 4500, 0.00);
INSERT INTO public.moon VALUES (7, 3, 'Callisto', 'The most heavily cratered object.', false, true, 4500, 0.00);
INSERT INTO public.moon VALUES (8, 4, 'Titan', 'Only moon with a dense atmosphere.', false, true, 4500, 0.00);
INSERT INTO public.moon VALUES (9, 4, 'Enceladus', 'Shoots water plumes into space.', false, true, 4500, 0.00);
INSERT INTO public.moon VALUES (10, 4, 'Mimas', 'Distinguished by a giant crater.', false, true, 4500, 0.00);
INSERT INTO public.moon VALUES (11, 4, 'Rhea', 'Second largest moon of Saturn.', false, true, 4500, 0.00);
INSERT INTO public.moon VALUES (12, 4, 'Dione', 'A moon made mostly of water ice.', false, true, 4500, 0.00);
INSERT INTO public.moon VALUES (13, 7, 'Triton', 'Largest moon of Neptune.', false, true, 4500, 0.00);
INSERT INTO public.moon VALUES (14, 8, 'Titania', 'Largest moon of Uranus.', false, true, 4500, 0.00);
INSERT INTO public.moon VALUES (15, 8, 'Oberon', 'The outermost major moon of Uranus.', false, true, 4500, 0.00);
INSERT INTO public.moon VALUES (16, 8, 'Umbriel', 'The darkest of the large moons.', false, true, 4500, 0.00);
INSERT INTO public.moon VALUES (17, 8, 'Ariel', 'Has the brightest surface of Uranus moons.', false, true, 4500, 0.00);
INSERT INTO public.moon VALUES (18, 8, 'Miranda', 'Extreme and varied topography.', false, true, 4500, 0.00);
INSERT INTO public.moon VALUES (19, 12, 'Ceres Alpha', 'Imaginary moon for data requirement.', false, false, 1000, 0.00);
INSERT INTO public.moon VALUES (20, 12, 'Ceres Beta', 'Second imaginary moon.', false, false, 1000, 0.00);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 1, 'Earth', 'Our home planet with liquid water.', true, true, 4543, 0.00);
INSERT INTO public.planet VALUES (2, 1, 'Mars', 'The red planet with ancient riverbeds.', false, true, 4600, 0.00);
INSERT INTO public.planet VALUES (3, 1, 'Jupiter', 'The largest gas giant in the solar system.', false, true, 4500, 0.00);
INSERT INTO public.planet VALUES (4, 1, 'Saturn', 'Famous for its prominent ring system.', false, true, 4500, 0.00);
INSERT INTO public.planet VALUES (5, 1, 'Venus', 'A hot planet with a thick toxic atmosphere.', false, true, 4500, 0.00);
INSERT INTO public.planet VALUES (6, 1, 'Mercury', 'Smallest planet and closest to the Sun.', false, true, 4500, 0.00);
INSERT INTO public.planet VALUES (7, 1, 'Neptune', 'A cold and windy blue gas giant.', false, true, 4500, 0.00);
INSERT INTO public.planet VALUES (8, 1, 'Uranus', 'An ice giant that rotates on its side.', false, true, 4500, 0.00);
INSERT INTO public.planet VALUES (9, 5, 'Proxima b', 'An exoplanet in the habitable zone.', false, true, 4800, 4.24);
INSERT INTO public.planet VALUES (10, 2, 'Sirius b', 'A small white dwarf companion star/planet.', false, true, 200, 8.60);
INSERT INTO public.planet VALUES (11, 6, 'Vega b', 'A hypothetical giant planet orbiting Vega.', false, true, 400, 25.00);
INSERT INTO public.planet VALUES (12, 1, 'Ceres', 'A dwarf planet in the asteroid belt.', false, true, 4500, 0.00);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 1, 'Sun', 'The star at the center of our solar system.', true, true, 4600, 0.00);
INSERT INTO public.star VALUES (2, 1, 'Sirius', 'The brightest star in the night sky.', false, true, 240, 8.60);
INSERT INTO public.star VALUES (3, 1, 'Betelgeuse', 'A massive red supergiant in Orion.', false, true, 10, 642.50);
INSERT INTO public.star VALUES (4, 2, 'Andromeda Star A', 'A bright blue star located in Andromeda.', false, true, 5000, 2537000.00);
INSERT INTO public.star VALUES (5, 1, 'Alpha Centauri', 'The closest star system to the Sun.', false, true, 5000, 4.37);
INSERT INTO public.star VALUES (6, 1, 'Vega', 'A bright blue-white star in Lyra.', false, true, 455, 25.04);


--
-- Name: constellation_constellation_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.constellation_constellation_id_seq', 3, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 20, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


--
-- Name: constellation constellation_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.constellation
    ADD CONSTRAINT constellation_name_key UNIQUE (name);


--
-- Name: constellation constellation_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.constellation
    ADD CONSTRAINT constellation_pkey PRIMARY KEY (constellation_id);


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

