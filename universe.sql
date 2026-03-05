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
-- Name: discovery_mission; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.discovery_mission (
    discovery_mission_id integer NOT NULL,
    name character varying(100) NOT NULL,
    launch_year integer,
    agency character varying(50)
);


ALTER TABLE public.discovery_mission OWNER TO freecodecamp;

--
-- Name: discovery_mission_discovery_mission_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.discovery_mission_discovery_mission_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.discovery_mission_discovery_mission_id_seq OWNER TO freecodecamp;

--
-- Name: discovery_mission_discovery_mission_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.discovery_mission_discovery_mission_id_seq OWNED BY public.discovery_mission.discovery_mission_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(100) NOT NULL,
    description text,
    age_in_millions_of_years integer NOT NULL,
    galaxy_type character varying(100),
    has_life boolean,
    is_spherical boolean,
    number_of_planets integer,
    distance_from_earth numeric(10,2)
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
    description text,
    age_in_million_of_years integer NOT NULL,
    has_life boolean,
    is_spherical boolean,
    number_of_planets_around integer,
    distance_from_earth numeric(10,2),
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
    name character varying(100) NOT NULL,
    description text,
    age_in_million_of_years integer NOT NULL,
    has_life boolean,
    is_spherical boolean,
    number_of_satellites_around integer,
    density numeric(10,2),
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
    name character varying(100) NOT NULL,
    description text,
    age_in_million_of_years integer NOT NULL,
    star_type character varying(100),
    is_alive boolean,
    is_part_of_constellation boolean,
    number_of_planets_around integer,
    distance_from_earth numeric(10,2),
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
-- Name: discovery_mission discovery_mission_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.discovery_mission ALTER COLUMN discovery_mission_id SET DEFAULT nextval('public.discovery_mission_discovery_mission_id_seq'::regclass);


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
-- Data for Name: discovery_mission; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.discovery_mission VALUES (1, 'Voyager 1', 1977, 'NASA');
INSERT INTO public.discovery_mission VALUES (2, 'James Webb Space Telescope', 2021, 'NASA/ESA/CSA');
INSERT INTO public.discovery_mission VALUES (3, 'Galileo', 1989, 'NASA');


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Andromeda', 'The Andromeda Galaxy (M31)', 7000, 'Large spiral', false, true, 100000000, 20000000.50);
INSERT INTO public.galaxy VALUES (2, 'Milky Way', 'Our Galaxy', 7000, 'Large spiral', true, true, 100000000, 2000.50);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 'A spiral galaxy in the constellation Triangulum, third largest in the Local Group.', 12000, 'Spiral', false, false, 400, 2.73);
INSERT INTO public.galaxy VALUES (4, 'Sombrero', 'Known for its brilliant white core and a thick dust lane in its disk.', 13250, 'Lenticular', false, false, 2000, 29.35);
INSERT INTO public.galaxy VALUES (5, 'Whirlpool', 'A classic spiral galaxy interacting with a smaller companion galaxy.', 400, 'Grand Design Spiral', false, false, 150, 23.00);
INSERT INTO public.galaxy VALUES (6, 'Centaurus A', 'One of the closest radio galaxies to Earth, featuring a giant black hole.', 13000, 'Elliptical', false, true, 500, 11.00);
INSERT INTO public.galaxy VALUES (7, 'Pinwheel', 'A massive spiral galaxy nearly twice the size of the Milky Way.', 12800, 'Spiral', false, false, 3000, 21.00);
INSERT INTO public.galaxy VALUES (8, 'Black Eye', 'Features a spectacular dark band of absorbing dust in front of the bright nucleus.', 13100, 'Spiral', false, false, 100, 17.00);
INSERT INTO public.galaxy VALUES (9, 'Cigar Galaxy', 'A starburst galaxy undergoing intense star formation activity.', 13000, 'Irregular', false, false, 50, 12.00);
INSERT INTO public.galaxy VALUES (10, 'Messier 87', 'A supergiant elliptical galaxy in the constellation Virgo.', 13200, 'Elliptical', false, true, 12000, 53.00);
INSERT INTO public.galaxy VALUES (11, 'Bodes Galaxy', 'A grand design spiral galaxy with a very bright nucleus.', 13000, 'Spiral', false, false, 800, 11.80);
INSERT INTO public.galaxy VALUES (12, 'Hoags Object', 'A non-typical galaxy of the type known as a ring galaxy.', 10000, 'Ring', false, true, 0, 600.00);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 'Our neighbor', 312442, false, true, 1, 423425.00, 1);
INSERT INTO public.moon VALUES (2, 'Rigel-a', 'A small, jagged moon captured by the gravity of Rigel Prime.', 8, false, false, 1, 864.30, 2);
INSERT INTO public.moon VALUES (3, 'Bellatrix Luna', 'A cratered moon with a surface of dark volcanic rock.', 10, false, true, 1, 642.50, 3);
INSERT INTO public.moon VALUES (4, 'Sirius-Alpha-1', 'A moon composed mostly of water ice and frozen methane.', 242, false, true, 1, 8.60, 4);
INSERT INTO public.moon VALUES (5, 'Proxima Centauri-m1', 'A rocky moon that may harbor liquid water in subsurface caves.', 4850, true, true, 1, 4.24, 5);
INSERT INTO public.moon VALUES (6, 'Vega-Fragment', 'An irregular moon formed from the collision of two asteroids.', 455, false, false, 1, 25.04, 6);
INSERT INTO public.moon VALUES (7, 'Antares-G1', 'A massive moon with a thick, sulfurous atmosphere.', 11, false, true, 1, 550.00, 7);
INSERT INTO public.moon VALUES (8, 'Kepler-Echo', 'A small moon that reflects the light of its red dwarf star.', 4000, false, true, 1, 582.00, 8);
INSERT INTO public.moon VALUES (9, 'Polaris-Beta', 'A cold, airless moon with deep canyons and tall mountains.', 70, false, true, 1, 433.00, 9);
INSERT INTO public.moon VALUES (10, 'Canopus-Minor', 'A moon with high magnetic activity due to its metallic core.', 25, false, true, 1, 310.00, 10);
INSERT INTO public.moon VALUES (11, 'Aldebaran-m2', 'A dusty moon with a surface covered in fine orange regolith.', 6600, false, true, 1, 65.23, 11);
INSERT INTO public.moon VALUES (12, 'Rigel-b', 'A moon with high concentrations of crystalline structures.', 8, false, true, 1, 864.30, 2);
INSERT INTO public.moon VALUES (13, 'Bellatrix Minor', 'A tiny moonlet that orbits very close to its parent planet.', 10, false, false, 1, 642.50, 3);
INSERT INTO public.moon VALUES (14, 'Sirius-Alpha-2', 'A dark moon covered in ancient impact basins.', 242, false, true, 1, 8.60, 4);
INSERT INTO public.moon VALUES (15, 'Proxima Centauri-m2', 'An icy moon with potential cryovolcanoes spitting nitrogen.', 4850, false, true, 1, 4.24, 5);
INSERT INTO public.moon VALUES (16, 'Antares-G2', 'A massive moon with a dense carbon dioxide atmosphere.', 11, false, true, 1, 550.00, 7);
INSERT INTO public.moon VALUES (17, 'Antares-G3', 'A moon with a surface made of solidified metallic lava.', 11, false, true, 1, 550.00, 7);
INSERT INTO public.moon VALUES (18, 'Kepler-Delta', 'A small, fast-moving moon that causes frequent solar eclipses.', 4000, false, false, 1, 582.00, 8);
INSERT INTO public.moon VALUES (19, 'Polaris-Gamma', 'A moon with deep sub-surface oceans of liquid ammonia.', 70, false, true, 1, 433.00, 9);
INSERT INTO public.moon VALUES (20, 'Canopus-Major', 'The largest moon in its system, almost the size of Mars.', 25, false, true, 1, 310.00, 10);
INSERT INTO public.moon VALUES (21, 'Aldebaran-m3', 'An irregular moon that looks like a giant space potato.', 6600, false, false, 1, 65.23, 11);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Earth', 'Our Home', 120312, true, true, 1, 5.51, 1);
INSERT INTO public.planet VALUES (2, 'Rigel Prime', 'A scorching hot gas giant orbiting a blue supergiant.', 8, false, true, 12, 1.33, 2);
INSERT INTO public.planet VALUES (3, 'Bellatrix B', 'A rocky planet with a metallic core and high gravity.', 10, false, true, 2, 5.51, 3);
INSERT INTO public.planet VALUES (4, 'Sirius B1', 'A frozen wasteland covered in nitrogen ice.', 242, false, true, 0, 0.92, 4);
INSERT INTO public.planet VALUES (5, 'Proxima b', 'A potentially habitable Earth-sized planet in the Alpha Centauri system.', 4850, true, true, 0, 5.60, 5);
INSERT INTO public.planet VALUES (6, 'Vega Minor', 'A young planetesimal surrounded by a thick debris disk.', 455, false, false, 0, 3.20, 6);
INSERT INTO public.planet VALUES (7, 'Antares Alpha', 'A super-Jupiter with a massive atmosphere of red gases.', 11, false, true, 64, 0.70, 7);
INSERT INTO public.planet VALUES (8, 'Kepler-186f', 'An Earth-like planet orbiting in the habitable zone of its star.', 4000, true, true, 1, 5.40, 8);
INSERT INTO public.planet VALUES (9, 'Polaris Prime', 'A lonely gas giant orbiting the North Star.', 70, false, true, 15, 1.10, 9);
INSERT INTO public.planet VALUES (10, 'Canopus Delta', 'A volcanic planet with constant tectonic activity.', 25, false, true, 3, 4.80, 10);
INSERT INTO public.planet VALUES (11, 'Aldebaran IX', 'A cold desert world with orange sands and thin air.', 6600, false, true, 2, 3.95, 11);
INSERT INTO public.planet VALUES (12, 'Aldebaran X', 'A massive gas giant with high-velocity winds and a faint ring system.', 6600, false, true, 24, 0.68, 11);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 'Our Sun', 104353345, 'Big red', true, false, 8, 21442244.24, 2);
INSERT INTO public.star VALUES (2, 'Rigel', 'A blue supergiant star in the constellation Orion.', 8, 'Blue Supergiant', true, true, 0, 864.30, 3);
INSERT INTO public.star VALUES (3, 'Betelgeuse', 'A red supergiant nearing the end of its life cycle.', 10, 'Red Supergiant', true, true, 0, 642.50, 4);
INSERT INTO public.star VALUES (4, 'Sirius A', 'The brightest star in Earths night sky.', 242, 'Main Sequence', true, true, 0, 8.60, 5);
INSERT INTO public.star VALUES (5, 'Proxima Centauri', 'The closest known star to the Sun.', 4850, 'Red Dwarf', true, true, 2, 4.24, 6);
INSERT INTO public.star VALUES (6, 'Vega', 'A bright blue-white star in the Lyra constellation.', 455, 'Main Sequence', true, true, 1, 25.04, 7);
INSERT INTO public.star VALUES (7, 'Antares', 'A large red supergiant at the heart of Scorpius.', 11, 'Red Supergiant', true, true, 0, 550.00, 8);
INSERT INTO public.star VALUES (8, 'Kepler-186', 'The first star identified to host an Earth-sized planet in the habitable zone.', 4000, 'Red Dwarf', true, false, 5, 582.00, 9);
INSERT INTO public.star VALUES (9, 'Polaris', 'The North Star, located almost directly above the North Pole.', 70, 'Yellow Supergiant', true, true, 0, 433.00, 10);
INSERT INTO public.star VALUES (10, 'Canopus', 'The second-brightest star in the night sky.', 25, 'Bright Giant', true, true, 0, 310.00, 11);
INSERT INTO public.star VALUES (11, 'Aldebaran', 'An orange giant star located in the constellation of Taurus.', 6600, 'Orange Giant', true, true, 1, 65.23, 12);


--
-- Name: discovery_mission_discovery_mission_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.discovery_mission_discovery_mission_id_seq', 1, false);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 1, false);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 1, false);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 1, false);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 1, false);


--
-- Name: discovery_mission discovery_mission_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.discovery_mission
    ADD CONSTRAINT discovery_mission_name_key UNIQUE (name);


--
-- Name: discovery_mission discovery_mission_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.discovery_mission
    ADD CONSTRAINT discovery_mission_pkey PRIMARY KEY (discovery_mission_id);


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

