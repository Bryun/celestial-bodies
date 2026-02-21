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
    name character varying(50) NOT NULL,
    star_count_in_billions integer NOT NULL,
    galaxy_width_in_km integer NOT NULL,
    has_active_nucleus boolean DEFAULT false,
    galaxy_type_id integer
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
-- Name: galaxy_type; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy_type (
    galaxy_type_id integer NOT NULL,
    name character varying(30) NOT NULL,
    description text
);


ALTER TABLE public.galaxy_type OWNER TO freecodecamp;

--
-- Name: galaxy_type_galaxy_type_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_type_galaxy_type_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_type_galaxy_type_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_type_galaxy_type_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_type_galaxy_type_id_seq OWNED BY public.galaxy_type.galaxy_type_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(30) NOT NULL,
    description text NOT NULL,
    diameter_in_km numeric(10,2),
    colour character varying(20) NOT NULL,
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
    name character varying(30) NOT NULL,
    age_in_millions_of_years integer NOT NULL,
    distance_from_earth_in_light_year integer,
    is_spherical boolean,
    has_life boolean,
    star_id integer NOT NULL,
    planet_type_id integer NOT NULL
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
-- Name: planet_type; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet_type (
    planet_type_id integer NOT NULL,
    name character varying(30) NOT NULL,
    description text NOT NULL
);


ALTER TABLE public.planet_type OWNER TO freecodecamp;

--
-- Name: planet_type_planet_type_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_type_planet_type_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_type_planet_type_id_seq OWNER TO freecodecamp;

--
-- Name: planet_type_planet_type_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_type_planet_type_id_seq OWNED BY public.planet_type.planet_type_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(30) NOT NULL,
    description text NOT NULL,
    stellar_type character varying(50),
    mass_in_solar_mass numeric(6,2),
    is_supernova boolean,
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
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


--
-- Name: galaxy_type galaxy_type_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy_type ALTER COLUMN galaxy_type_id SET DEFAULT nextval('public.galaxy_type_galaxy_type_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: planet_type planet_type_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet_type ALTER COLUMN planet_type_id SET DEFAULT nextval('public.planet_type_planet_type_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 200, 100, false, 2);
INSERT INTO public.galaxy VALUES (2, 'Andromeda Galaxy (M31)', 1000, 220, false, 1);
INSERT INTO public.galaxy VALUES (3, 'Triangulum Galaxy (M33)', 40, 60, false, 1);
INSERT INTO public.galaxy VALUES (4, 'Large Magellanic Cloud (LMC)', 30, 14, false, 4);
INSERT INTO public.galaxy VALUES (5, 'Small Magellanic Cloud (SMC)', 3, 7, false, 4);
INSERT INTO public.galaxy VALUES (6, 'Centaurus A (NGC 5128)', 400, 60, true, 3);
INSERT INTO public.galaxy VALUES (7, 'Messier 81 (Bode''s Galaxy)', 250, 90, false, 1);
INSERT INTO public.galaxy VALUES (8, 'Messier 101 (Pinwheel Galaxy)', 1000, 170, false, 1);
INSERT INTO public.galaxy VALUES (9, 'Sculptor Galaxy (NGC 253)', 300, 70, false, 5);
INSERT INTO public.galaxy VALUES (10, 'Messier 83 (Southern Pinwheel)', 100, 55, false, 2);


--
-- Data for Name: galaxy_type; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy_type VALUES (1, 'Spiral', 'A disk-shaped galaxy with spiral arms and a central bulge.');
INSERT INTO public.galaxy_type VALUES (2, 'Barred Spiral', 'A spiral galaxy with a central bar-shaped structure composed of stars.');
INSERT INTO public.galaxy_type VALUES (3, 'Lenticular', 'A lens-shaped galaxy that lacks the prominent spiral arms of spirals.');
INSERT INTO public.galaxy_type VALUES (4, 'Satellite Irregular', 'A small, irregularly shaped galaxy that orbits a larger host galaxy.');
INSERT INTO public.galaxy_type VALUES (5, 'Intermediate Spiral', 'A galaxy that is in between a barred spiral and an unbarred spiral.');


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 'Silicate rock.', 3475.00, 'Grey', 3);
INSERT INTO public.moon VALUES (2, 'Phobos', 'Mars moon.', 22.20, 'Dark Grey', 4);
INSERT INTO public.moon VALUES (3, 'Deimos', 'Mars moon.', 12.40, 'Reddish-Grey', 4);
INSERT INTO public.moon VALUES (4, 'Io', 'Volcanic.', 3643.00, 'Yellow', 5);
INSERT INTO public.moon VALUES (5, 'Europa', 'Ice crust.', 3122.00, 'White', 5);
INSERT INTO public.moon VALUES (6, 'Ganymede', 'Largest moon.', 5268.00, 'Grey', 5);
INSERT INTO public.moon VALUES (7, 'Callisto', 'Cratered ice.', 4821.00, 'Dark Grey', 5);
INSERT INTO public.moon VALUES (8, 'Titan', 'Nitrogen atmosphere.', 5150.00, 'Orange', 6);
INSERT INTO public.moon VALUES (9, 'Rhea', 'Cratered ice.', 1527.00, 'Grey', 6);
INSERT INTO public.moon VALUES (10, 'Iapetus', 'Two-toned.', 1469.00, 'Black/White', 6);
INSERT INTO public.moon VALUES (11, 'Dione', 'Ice cliffs.', 1123.00, 'Grey', 6);
INSERT INTO public.moon VALUES (12, 'Tethys', 'Giant rift.', 1062.00, 'White', 6);
INSERT INTO public.moon VALUES (13, 'Enceladus', 'Ice plumes.', 504.00, 'White', 6);
INSERT INTO public.moon VALUES (14, 'Mimas', 'Large crater.', 396.00, 'Grey', 6);
INSERT INTO public.moon VALUES (15, 'Hyperion', 'Porous.', 270.00, 'Golden', 6);
INSERT INTO public.moon VALUES (16, 'Phoebe', 'Captured object.', 213.00, 'Black', 6);
INSERT INTO public.moon VALUES (17, 'Titania', 'Largest Uranian moon.', 1578.00, 'Grey', 7);
INSERT INTO public.moon VALUES (18, 'Oberon', 'Old surface.', 1523.00, 'Reddish', 7);
INSERT INTO public.moon VALUES (19, 'Umbriel', 'Dark ice.', 1169.00, 'Dark Grey', 7);
INSERT INTO public.moon VALUES (20, 'Ariel', 'Young ice.', 1158.00, 'Light Grey', 7);
INSERT INTO public.moon VALUES (21, 'Miranda', 'Extreme cliffs.', 471.00, 'Grey', 7);
INSERT INTO public.moon VALUES (22, 'Triton', 'Retrograde orbit.', 2706.00, 'Pink', 8);
INSERT INTO public.moon VALUES (23, 'Proteus', 'Non-spherical.', 420.00, 'Dark', 8);
INSERT INTO public.moon VALUES (24, 'Nereid', 'Wide orbit.', 340.00, 'Grey', 8);
INSERT INTO public.moon VALUES (25, 'Charon', 'Pluto neighbor.', 1214.00, 'Grey', 19);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 4503, NULL, true, false, 1, 1);
INSERT INTO public.planet VALUES (2, 'Venus', 4503, NULL, true, false, 1, 1);
INSERT INTO public.planet VALUES (3, 'Earth', 4543, NULL, true, true, 1, 1);
INSERT INTO public.planet VALUES (4, 'Mars', 4603, NULL, true, false, 1, 1);
INSERT INTO public.planet VALUES (5, 'Jupiter', 4603, NULL, true, false, 1, 2);
INSERT INTO public.planet VALUES (6, 'Saturn', 4503, NULL, true, false, 1, 2);
INSERT INTO public.planet VALUES (7, 'Uranus', 4503, NULL, true, false, 1, 3);
INSERT INTO public.planet VALUES (8, 'Neptune', 4503, NULL, true, false, 1, 3);
INSERT INTO public.planet VALUES (9, 'PA-99-N2 b', 10000, 2540000, true, false, 7, 4);
INSERT INTO public.planet VALUES (10, 'M31-RV c', 6000, 2540000, true, false, 8, 2);
INSERT INTO public.planet VALUES (11, 'M33-Var-P', 4000, 2880000, true, false, 9, 3);
INSERT INTO public.planet VALUES (12, 'LMC-P1', 10, 163000, true, false, 10, 5);
INSERT INTO public.planet VALUES (13, 'SMC-Wing c', 100, 206000, true, false, 11, 2);
INSERT INTO public.planet VALUES (14, 'CenA-X1 b', 8000, 11000000, true, false, 12, 2);
INSERT INTO public.planet VALUES (15, 'M81-V1 p', 9000, 11700000, true, false, 13, 6);
INSERT INTO public.planet VALUES (16, 'M101-V1 b', 4000, 21000000, true, false, 14, 2);
INSERT INTO public.planet VALUES (17, 'NGC 253-P1', 2000, 11400000, true, false, 15, 7);
INSERT INTO public.planet VALUES (18, 'M83-X1 b', 6000, 15000000, true, false, 16, 2);
INSERT INTO public.planet VALUES (19, 'Pluto', 4500, NULL, true, false, 1, 1);


--
-- Data for Name: planet_type; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet_type VALUES (1, 'Terrestrial', 'Rocky surface.');
INSERT INTO public.planet_type VALUES (2, 'Gas Giant', 'Hydrogen and helium based.');
INSERT INTO public.planet_type VALUES (3, 'Ice Giant', 'Heavier elements.');
INSERT INTO public.planet_type VALUES (4, 'Super-Jupiter', 'Massive exoplanet.');
INSERT INTO public.planet_type VALUES (5, 'Hot Jupiter', 'Close-orbit gas giant.');
INSERT INTO public.planet_type VALUES (6, 'Super-Earth', 'Larger than Earth.');
INSERT INTO public.planet_type VALUES (7, 'Mega-Earth', 'Ten times Earth mass.');


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 'Our local G-type star.', 'G-type Main Sequence', 1.00, false, 1);
INSERT INTO public.star VALUES (2, 'Sirius', 'The brightest star in the night sky.', 'A-type Main Sequence', 2.10, false, 1);
INSERT INTO public.star VALUES (3, 'Betelgeuse', 'A massive red supergiant.', 'Red Supergiant', 16.50, false, 1);
INSERT INTO public.star VALUES (4, 'Rigel', 'A bright blue supergiant in Orion.', 'Blue Supergiant', 21.00, false, 1);
INSERT INTO public.star VALUES (5, 'Vega', 'A prominent star in the Lyra constellation.', 'A-type Main Sequence', 2.10, false, 1);
INSERT INTO public.star VALUES (6, 'Proxima Centauri', 'The closest star to the Sun.', 'Red Dwarf', 0.12, false, 1);
INSERT INTO public.star VALUES (7, 'PA-99-N2', 'Star in Andromeda.', 'Star', 1.00, false, 2);
INSERT INTO public.star VALUES (8, 'M31-RV', 'A red variable star that underwent an outburst.', 'Red Variable', 20.00, false, 2);
INSERT INTO public.star VALUES (9, 'M33-Var-1', 'Star candidate in M33.', 'Variable', 1.00, false, 3);
INSERT INTO public.star VALUES (10, 'R136a1', 'The most massive star known.', 'Wolf-Rayet', 215.00, false, 4);
INSERT INTO public.star VALUES (11, 'SMC-W1', 'Star in the SMC wing.', 'Star', 1.00, false, 5);
INSERT INTO public.star VALUES (12, 'CenA-X1', 'X-ray binary candidate.', 'Star', 1.00, false, 6);
INSERT INTO public.star VALUES (13, 'M81-V1', 'A bright Cepheid variable.', 'Cepheid Variable', 25.00, false, 7);
INSERT INTO public.star VALUES (14, 'M101-V1', 'Variable star in Pinwheel.', 'Variable', 1.00, false, 8);
INSERT INTO public.star VALUES (15, 'NGC 253-S1', 'Star in Sculptor.', 'Star', 1.00, false, 9);
INSERT INTO public.star VALUES (16, 'M83-X1', 'X-ray source star.', 'Star', 1.00, false, 10);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 10, true);


--
-- Name: galaxy_type_galaxy_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_type_galaxy_type_id_seq', 5, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 25, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 19, true);


--
-- Name: planet_type_planet_type_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_type_planet_type_id_seq', 7, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 16, true);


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
-- Name: galaxy_type galaxy_type_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy_type
    ADD CONSTRAINT galaxy_type_name_key UNIQUE (name);


--
-- Name: galaxy_type galaxy_type_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy_type
    ADD CONSTRAINT galaxy_type_pkey PRIMARY KEY (galaxy_type_id);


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
-- Name: planet_type planet_type_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet_type
    ADD CONSTRAINT planet_type_name_key UNIQUE (name);


--
-- Name: planet_type planet_type_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet_type
    ADD CONSTRAINT planet_type_pkey PRIMARY KEY (planet_type_id);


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
-- Name: galaxy galaxy_galaxy_type_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_galaxy_type_id_fkey FOREIGN KEY (galaxy_type_id) REFERENCES public.galaxy_type(galaxy_type_id);


--
-- Name: moon moon_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet planet_planet_type_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_planet_type_id_fkey FOREIGN KEY (planet_type_id) REFERENCES public.planet_type(planet_type_id);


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

