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
    name character varying(50) NOT NULL,
    asteroid_type character varying(50),
    diameter_km integer,
    orbit_region character varying(50),
    discovered_by character varying(100),
    discovery_year integer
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
    name character varying(50) NOT NULL,
    galaxy_type character varying(100) NOT NULL,
    main_element character varying(50),
    diameter_in_light_years integer NOT NULL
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
    planet_id integer,
    diameter_km integer,
    surface_type character varying(50)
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
    name character varying(50) NOT NULL,
    planet_type character varying(100),
    has_life boolean,
    description text,
    temp_in_farenheit integer,
    radius_km integer NOT NULL,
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
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(50) NOT NULL,
    star_type character varying(100),
    visible boolean,
    age_in_billion_years numeric,
    constellation character varying(100),
    temp_kelvin integer,
    galaxy_id integer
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

INSERT INTO public.asteroid VALUES (1, 'Ceres', 'Dwarf Planet', 939, 'Asteroid Belt', 'Giuseppe Piazzi', 1801);
INSERT INTO public.asteroid VALUES (2, 'Vesta', 'Rocky', 525, 'Asteroid Belt', 'Heinrich Olbers', 1807);
INSERT INTO public.asteroid VALUES (3, 'Pallas', 'Carbonaceous', 512, 'Asteroid Belt', 'Heinrich Olbers', 1802);
INSERT INTO public.asteroid VALUES (4, 'Hygiea', 'Carbonaceous', 434, 'Asteroid Belt', 'Annibale de Gasparis', 1849);
INSERT INTO public.asteroid VALUES (5, 'Eros', 'Stony', 17, 'Near Earth', 'Carl Witt', 1898);
INSERT INTO public.asteroid VALUES (6, 'Bennu', 'Carbonaceous', 1, 'Near Earth', 'LINEAR Project', 1999);
INSERT INTO public.asteroid VALUES (7, 'Apophis', 'Stony', 1, 'Near Earth', 'Roy Tucker', 2004);
INSERT INTO public.asteroid VALUES (8, 'Psyche', 'Metallic', 226, 'Asteroid Belt', 'Annibale de Gasparis', 1852);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'Spiral', 'Hydrogen', 105700);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'Spiral', 'Hydrogen', 220000);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 'Spiral', 'Hydrogen', 60000);
INSERT INTO public.galaxy VALUES (4, 'Sombrero', 'Elliptical Spiral', 'Helium', 50000);
INSERT INTO public.galaxy VALUES (5, 'Whirlpool', 'Spiral', 'Hydrogen', 76000);
INSERT INTO public.galaxy VALUES (6, 'Black Eye Galaxy', 'Spiral', 'Helium', 54000);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 1, 3474, 'Rocky');
INSERT INTO public.moon VALUES (2, 'Phobos', 2, 22, 'Rocky');
INSERT INTO public.moon VALUES (3, 'Deimos', 2, 12, 'Rocky');
INSERT INTO public.moon VALUES (4, 'Europa', 5, 3121, 'Ice');
INSERT INTO public.moon VALUES (5, 'Ganymede', 5, 5268, 'Ice-Rock');
INSERT INTO public.moon VALUES (6, 'Callisto', 5, 4820, 'Cratered Ice');
INSERT INTO public.moon VALUES (7, 'Io', 5, 3643, 'Volcanic');
INSERT INTO public.moon VALUES (8, 'Titan', 6, 5150, 'Ice and Methane');
INSERT INTO public.moon VALUES (9, 'Enceladus', 6, 504, 'Ice');
INSERT INTO public.moon VALUES (10, 'Rhea', 6, 1528, 'Rocky-Ice');
INSERT INTO public.moon VALUES (11, 'Iapetus', 6, 1469, 'Dark Ice');
INSERT INTO public.moon VALUES (12, 'Mimas', 6, 396, 'Cratered Ice');
INSERT INTO public.moon VALUES (13, 'Triton', 8, 2706, 'Frozen Nitrogen');
INSERT INTO public.moon VALUES (14, 'Proteus', 8, 420, 'Rocky-Ice');
INSERT INTO public.moon VALUES (15, 'Nereid', 8, 340, 'Icy');
INSERT INTO public.moon VALUES (16, 'Miranda', 7, 471, 'Rocky-Ice');
INSERT INTO public.moon VALUES (17, 'Ariel', 7, 1158, 'Ice');
INSERT INTO public.moon VALUES (18, 'Umbriel', 7, 1169, 'Dark Rocky Ice');
INSERT INTO public.moon VALUES (19, 'Titania', 7, 1578, 'Rocky-Ice');
INSERT INTO public.moon VALUES (20, 'Oberon', 7, 1523, 'Cratered Ice');


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Earth', 'Terrestrial', true, 'Only known planet for supporting life', 59, 6371, 1);
INSERT INTO public.planet VALUES (2, 'Mars', 'Terrestrial', false, 'Known as the Red Planet and has ice caps', -85, 3389, 1);
INSERT INTO public.planet VALUES (3, 'Mercury', 'Terrestrial', false, 'Smallest planet and closest to the Sun', 333, 2439, 1);
INSERT INTO public.planet VALUES (4, 'Venus', 'Terrestrial', false, 'Hottest planet and has dense carbon dioxide atmosphere', 867, 6051, 1);
INSERT INTO public.planet VALUES (5, 'Jupiter', 'Gas Giant', false, 'Largest planet is known for its massive Giant Red Spot storm', -166, 69911, 1);
INSERT INTO public.planet VALUES (6, 'Saturn', 'Gas Giant', false, 'Famous for its bright ring system', -220, 58232, 1);
INSERT INTO public.planet VALUES (7, 'Uranus', 'Ice Giant', false, 'Rotates on its side and has a blue-green color', -320, 25362, 1);
INSERT INTO public.planet VALUES (8, 'Neptune', 'Ice Giant', false, 'Extremely windy and farthest major Solar System planet', -330, 24622, 1);
INSERT INTO public.planet VALUES (9, 'Proxima b', 'Exoplanet', NULL, 'Rocky exoplanet orbiting Proxima Centauri', -40, 7160, 1);
INSERT INTO public.planet VALUES (10, 'Kepler-22b', 'Super Earth', NULL, 'Possible ocean world located in the habitable zone', 72, 12000, 1);
INSERT INTO public.planet VALUES (11, 'HD 209458 b', 'Hot Jupiter', false, 'Gas giant with an evaporating atmosphere', 1800, 94300, 5);
INSERT INTO public.planet VALUES (12, 'Gliese 581g', 'Super Earth', NULL, 'Candidate habitable exoplanet discovered in Libra', 10, 8900, 6);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 'G-Type', true, 4.6, NULL, 5778, 1);
INSERT INTO public.star VALUES (2, 'Sirius', 'A-Type', true, 0.24, 'Canis Major', 9940, 1);
INSERT INTO public.star VALUES (3, 'Proxima Centauri', 'Red Dwarf(M-Type)', false, 4.8, 'Centaurus', 3042, 1);
INSERT INTO public.star VALUES (4, 'Betelgeuse', 'Red Supergiant', true, 8.0, 'Orion', 3500, 1);
INSERT INTO public.star VALUES (5, 'Polaris', 'Yellow Supergiant', true, 7.0, 'Ursa Minor', 6015, 1);
INSERT INTO public.star VALUES (6, 'Aldebaran', 'Red Giant', true, 6.4, 'Taurus', 3910, 1);
INSERT INTO public.star VALUES (7, 'Rigel', 'Blue Supergiant', true, 8.0, 'Orion', 12100, 1);


--
-- Name: asteroid_asteroid_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.asteroid_asteroid_id_seq', 8, true);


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

SELECT pg_catalog.setval('public.star_star_id_seq', 8, true);


--
-- Name: asteroid asteroid_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid
    ADD CONSTRAINT asteroid_name_key UNIQUE (name);


--
-- Name: asteroid asteroid_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid
    ADD CONSTRAINT asteroid_pkey PRIMARY KEY (asteroid_id);


--
-- Name: galaxy galaxy_galaxy_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_galaxy_name_key UNIQUE (name);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_moon_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_moon_name_key UNIQUE (name);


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
-- Name: planet planet_planet_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_planet_name_key UNIQUE (name);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: star star_star_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_star_name_key UNIQUE (name);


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

