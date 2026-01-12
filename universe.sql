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
-- Name: asteroid; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.asteroid (
    asteroid_id integer NOT NULL,
    name character varying(40) NOT NULL,
    description text,
    is_spherical boolean,
    has_life boolean NOT NULL,
    has_ring boolean,
    age_in_billions_of_years numeric(4,1),
    star_id integer
);


ALTER TABLE public.asteroid OWNER TO freecodecamp;

--
-- Name: asteroid_asteroid_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.asteroid_asteroid_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.asteroid_asteroid_id_seq OWNER TO freecodecamp;

--
-- Name: asteroid_asteroid_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.asteroid_asteroid_id_seq OWNED BY public.asteroid.asteroid_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(40) NOT NULL,
    description text,
    has_life boolean NOT NULL,
    age_in_billions_of_years numeric(4,1)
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
    name character varying(40) NOT NULL,
    description text,
    has_life boolean NOT NULL,
    age_in_billions_of_years numeric(4,1),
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
    name character varying(40) NOT NULL,
    description text,
    has_life boolean NOT NULL,
    age_in_billions_of_years numeric(4,1),
    star_id integer,
    no_of_moons integer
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
    name character varying(40) NOT NULL,
    description text,
    has_life boolean NOT NULL,
    age_in_billions_of_years numeric(4,1),
    galaxy_id integer,
    no_of_planets integer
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
-- Name: asteroid asteroid_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid ALTER COLUMN asteroid_id SET DEFAULT nextval('public.asteroid_asteroid_id_seq'::regclass);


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
-- Data for Name: asteroid; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.asteroid VALUES (1, 'Ceres', 'Dwarf planet / largest object in the asteroid belt', true, false, false, 4.5, 1);
INSERT INTO public.asteroid VALUES (2, 'Vesta', 'Second-largest body in the asteroid belt, differentiated interior', false, false, false, 4.5, 1);
INSERT INTO public.asteroid VALUES (3, 'Eros', 'Near-Earth asteroid with elongated, irregular shape', false, false, false, 4.5, 1);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'Barred spiral galaxy, home to the Solar System', false, 13.6);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'Spiral galaxy, largest in Local Group', false, 10.0);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 'Spiral galaxy in Local Group', false, 10.0);
INSERT INTO public.galaxy VALUES (4, 'Sombrero Galaxy', 'Unbarred spiral galaxy with bright nucleus and large central bulge', false, 13.0);
INSERT INTO public.galaxy VALUES (5, 'Whirlpool Galaxy', 'Face-on spiral galaxy interacting with a smaller companion', false, 0.5);
INSERT INTO public.galaxy VALUES (6, 'Large Magellanic Cloud', 'Satellite galaxy of the Milky Way, irregular in shape', false, 13.0);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 'Earths natural satellite, influences tides', false, 4.5, 1);
INSERT INTO public.moon VALUES (2, 'Phobos', 'Innermost moon of Mars, irregular shape', false, 4.5, 2);
INSERT INTO public.moon VALUES (3, 'Ganymede', 'Largest moon in Solar System, has subsurface ocean', false, 4.5, 3);
INSERT INTO public.moon VALUES (4, 'Deimos', 'Smaller outer moon of Mars, irregular shape', false, 4.5, 2);
INSERT INTO public.moon VALUES (5, 'Io', 'Volcanically active Galilean moon of Jupiter', false, 4.5, 3);
INSERT INTO public.moon VALUES (6, 'Europa', 'Icy moon of Jupiter with likely subsurface ocean', false, 4.5, 3);
INSERT INTO public.moon VALUES (7, 'Callisto', 'Heavily cratered outer Galilean moon of Jupiter', false, 4.5, 3);
INSERT INTO public.moon VALUES (8, 'Titan', 'Largest moon of Saturn, thick nitrogen atmosphere', false, 4.5, 6);
INSERT INTO public.moon VALUES (9, 'Enceladus', 'Icy moon with geysers and subsurface ocean', false, 4.5, 6);
INSERT INTO public.moon VALUES (10, 'Rhea', 'Icy moon of Saturn with thin ring-like structure', false, 4.5, 6);
INSERT INTO public.moon VALUES (11, 'Iapetus', 'Saturnian moon with two-tone coloration', false, 4.5, 6);
INSERT INTO public.moon VALUES (12, 'Titania', 'Largest moon of Uranus, icy and rocky', false, 4.5, 7);
INSERT INTO public.moon VALUES (13, 'Oberon', 'Second-largest Uranian moon, heavily cratered', false, 4.5, 7);
INSERT INTO public.moon VALUES (14, 'Miranda', 'Uranian moon with extreme cliffs and patchwork terrain', false, 4.5, 7);
INSERT INTO public.moon VALUES (15, 'Triton', 'Largest moon of Neptune, retrograde orbit and geysers', false, 4.5, 8);
INSERT INTO public.moon VALUES (16, 'Nereid', 'Neptunian moon with highly eccentric orbit', false, 4.5, 8);
INSERT INTO public.moon VALUES (17, 'Luna Mare 1', 'Named region on Earths Moon used as separate entry for data variety', false, 4.5, 1);
INSERT INTO public.moon VALUES (18, 'Luna Mare 2', 'Another named region on Earths Moon for testing joins', false, 4.5, 1);
INSERT INTO public.moon VALUES (19, 'Proxima b-I', 'Hypothetical moon of Proxima Centauri b', false, 4.8, 9);
INSERT INTO public.moon VALUES (20, 'Sirius A-Ia', 'Hypothetical moon of the hot gas giant around Sirius A', false, 0.2, 12);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Earth', 'Terrestrial planet with liquid water and atmosphere', true, 4.5, 1, NULL);
INSERT INTO public.planet VALUES (2, 'Mars', 'Rocky planet with thin atmosphere and polar ice caps', false, 4.6, 1, NULL);
INSERT INTO public.planet VALUES (3, 'Jupiter', 'Gas giant with prominent Great Red Spot storm', false, 4.6, 1, NULL);
INSERT INTO public.planet VALUES (4, 'Mercury', 'Innermost terrestrial planet with no substantial atmosphere', false, 4.6, 1, NULL);
INSERT INTO public.planet VALUES (5, 'Venus', 'Terrestrial planet with dense CO2 atmosphere and extreme greenhouse effect', false, 4.6, 1, NULL);
INSERT INTO public.planet VALUES (6, 'Saturn', 'Gas giant with prominent ring system', false, 4.6, 1, NULL);
INSERT INTO public.planet VALUES (7, 'Uranus', 'Ice giant with extreme axial tilt', false, 4.6, 1, NULL);
INSERT INTO public.planet VALUES (8, 'Neptune', 'Distant ice giant with strong winds', false, 4.6, 1, NULL);
INSERT INTO public.planet VALUES (9, 'Proxima Centauri b', 'Terrestrial exoplanet in the habitable zone of Proxima Centauri', false, 4.8, 2, NULL);
INSERT INTO public.planet VALUES (10, 'Proxima Centauri c', 'Cold super-Earth / mini-Neptune candidate', false, 4.8, 2, NULL);
INSERT INTO public.planet VALUES (11, 'Sirius b-I', 'Hypothetical rocky planet orbiting Sirius B', false, 0.2, 3, NULL);
INSERT INTO public.planet VALUES (12, 'Sirius A-I', 'Hypothetical hot gas giant close to Sirius A', false, 0.2, 3, NULL);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sol', 'G-type main-sequence yellow dwarf, center of Solar System', false, 4.6, 1, NULL);
INSERT INTO public.star VALUES (2, 'Proxima Centauri', 'Red dwarf, closest star to Sol', false, 4.9, 1, NULL);
INSERT INTO public.star VALUES (3, 'Sirius', 'Brightest star in night sky, A-type main-sequence', false, 0.2, 1, NULL);
INSERT INTO public.star VALUES (4, 'Betelgeuse', 'Red supergiant star in Orion, nearing end of life', false, 8.0, 1, NULL);
INSERT INTO public.star VALUES (5, 'Rigel', 'Blue supergiant star, one of the brightest in Milky Way sky', false, 0.1, 1, NULL);
INSERT INTO public.star VALUES (6, 'NGC 5194-1', 'Massive star in the Whirlpool Galaxy, representative bright spiral-arm star', false, 0.1, 5, NULL);


--
-- Name: asteroid_asteroid_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.asteroid_asteroid_id_seq', 3, true);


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
-- Name: asteroid asteroid_asteroid_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid
    ADD CONSTRAINT asteroid_asteroid_id_key UNIQUE (asteroid_id);


--
-- Name: asteroid asteroid_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid
    ADD CONSTRAINT asteroid_pkey PRIMARY KEY (asteroid_id);


--
-- Name: galaxy galaxy_galaxy_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_galaxy_id_key UNIQUE (galaxy_id);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_moon_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_moon_id_key UNIQUE (moon_id);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: planet planet_planet_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_planet_id_key UNIQUE (planet_id);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: star star_star_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_star_id_key UNIQUE (star_id);


--
-- Name: asteroid asteroid_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid
    ADD CONSTRAINT asteroid_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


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

