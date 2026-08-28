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

ALTER TABLE ONLY public.star DROP CONSTRAINT star_galaxy_id_fkey;
ALTER TABLE ONLY public.planet DROP CONSTRAINT planet_star_id_fkey;
ALTER TABLE ONLY public.moon DROP CONSTRAINT moon_planet_id_fkey;
ALTER TABLE ONLY public.universe DROP CONSTRAINT universe_pkey;
ALTER TABLE ONLY public.universe DROP CONSTRAINT universe_description_key;
ALTER TABLE ONLY public.star DROP CONSTRAINT star_pkey;
ALTER TABLE ONLY public.star DROP CONSTRAINT star_name_key;
ALTER TABLE ONLY public.planet DROP CONSTRAINT planet_pkey;
ALTER TABLE ONLY public.planet DROP CONSTRAINT planet_name_key;
ALTER TABLE ONLY public.moon DROP CONSTRAINT moon_pkey;
ALTER TABLE ONLY public.moon DROP CONSTRAINT moon_name_key;
ALTER TABLE ONLY public.galaxy DROP CONSTRAINT galaxy_pkey;
ALTER TABLE ONLY public.galaxy DROP CONSTRAINT galaxy_name_key;
ALTER TABLE public.universe ALTER COLUMN universe_id DROP DEFAULT;
ALTER TABLE public.star ALTER COLUMN star_id DROP DEFAULT;
ALTER TABLE public.planet ALTER COLUMN planet_id DROP DEFAULT;
ALTER TABLE public.moon ALTER COLUMN moon_id DROP DEFAULT;
ALTER TABLE public.galaxy ALTER COLUMN galaxy_id DROP DEFAULT;
DROP SEQUENCE public.universe_universe_id_seq;
DROP TABLE public.universe;
DROP SEQUENCE public.star_star_id_seq;
DROP TABLE public.star;
DROP SEQUENCE public.planet_planet_id_seq;
DROP TABLE public.planet;
DROP SEQUENCE public.moon_moon_id_seq;
DROP TABLE public.moon;
DROP SEQUENCE public.galaxy_galaxy_id_seq;
DROP TABLE public.galaxy;
SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(30) NOT NULL,
    description text,
    galaxy_type character varying(30),
    distance_from_earth_in_ly numeric(22,2),
    age_in_millions_of_years integer NOT NULL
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
    name character varying(30) NOT NULL,
    description text,
    distance_from_earth_in_ly numeric(22,2),
    is_spherical boolean,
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
    name character varying(30) NOT NULL,
    description text,
    has_life boolean NOT NULL,
    is_spherical boolean NOT NULL,
    planet_type character varying(30),
    distance_from_earth_in_ly numeric(22,2),
    age_in_millions_of_years integer,
    orbital_period_in_days_around_star integer,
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
    name character varying(30) NOT NULL,
    description text,
    distance_from_earth_in_ly numeric(22,2),
    age_in_millions_of_years integer,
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
-- Name: universe; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.universe (
    universe_id integer NOT NULL,
    name character varying(30) NOT NULL,
    description text
);


ALTER TABLE public.universe OWNER TO freecodecamp;

--
-- Name: universe_universe_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.universe_universe_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.universe_universe_id_seq OWNER TO freecodecamp;

--
-- Name: universe_universe_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.universe_universe_id_seq OWNED BY public.universe.universe_id;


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
-- Name: universe universe_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.universe ALTER COLUMN universe_id SET DEFAULT nextval('public.universe_universe_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'The Milky Way Galaxy', 'The vast barred spiral system containing our solar system, structured with distinct arms sweeping out from a central stellar bar.', 'Barred Spiral', 0.00, 13600);
INSERT INTO public.galaxy VALUES (2, 'Andromeda Galaxy', 'The nearest major galactic neighbor to the Milky Way, currently on a long-term collision course to merge with our galaxy in the distant future.', 'Spiral', 2500000.00, 10000);
INSERT INTO public.galaxy VALUES (3, 'Sombrero Galaxy', 'A brilliant, unbarred system with an exceptionally large, bulbous central core surrounded by a remarkably thick, striking dust lane.', 'Spiral', 28000000.00, 13250);
INSERT INTO public.galaxy VALUES (4, 'Whirlpool Galaxy', 'A textbook face-on system highly famous for its classic, tightly wound spiral arms and strong gravitational interaction with a smaller passing companion.', 'Spiral', 23000000.00, 400);
INSERT INTO public.galaxy VALUES (5, 'Large Magellanic Cloud', 'A nearby, chaotic satellite system structurally disrupted by the immense gravitational pull of the Milky Way.', 'Irregular', 163000.00, 13000);
INSERT INTO public.galaxy VALUES (6, 'Cigar Galaxy', 'An edge-on starburst system experiencing explosive rates of star birth and violent superwinds due to recent encounters with neighboring systems.', 'Peculiar', 12000000.00, 13000);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'The Moon', 'Earth’s only natural satellite, heavily cratered and essential for driving ocean tides.', 0.00, true, 1);
INSERT INTO public.moon VALUES (2, 'Io', 'The most volcanically active body in the solar system, covered in hundreds of sulfur vents.', 0.00, true, 2);
INSERT INTO public.moon VALUES (3, 'Europa', 'An icy ocean world containing a massive subsurface liquid ocean beneath its frozen crust.', 0.00, true, 2);
INSERT INTO public.moon VALUES (4, 'Ganymede', 'The largest moon in our solar system, bigger than the planet Mercury and possessing its own magnetic field.', 0.00, true, 2);
INSERT INTO public.moon VALUES (5, 'Callisto', 'An ancient, heavily cratered world with the oldest and least active surface in the solar system.', 0.00, true, 2);
INSERT INTO public.moon VALUES (6, 'Amalthea', 'An irregularly shaped, faint red moon orbiting deeply within Jupiter’s radiation belt.', 0.00, false, 2);
INSERT INTO public.moon VALUES (7, 'Himalia', 'The largest of Jupiter’s irregular moons, captured from a distant outer orbit.', 0.00, false, 2);
INSERT INTO public.moon VALUES (8, 'Elara', 'A dark, heavily cratered irregular satellite likely originating from an asteroid group.', 0.00, false, 2);
INSERT INTO public.moon VALUES (9, 'Pasiphae', 'A retrograde outer moon that moves in a highly chaotic and eccentric orbit.', 0.00, false, 2);
INSERT INTO public.moon VALUES (10, 'Sinope', 'A small outer satellite thought to be a fragment of a captured carbonaceous asteroid.', 0.00, false, 2);
INSERT INTO public.moon VALUES (11, 'Lysithea', 'A tiny, low-reflectivity moon clustered closely within the Himalia structural group.', 0.00, false, 2);
INSERT INTO public.moon VALUES (12, 'Carme', 'A primitive, reddish outer moon that anchors a cluster of minor retrograde satellites.', 0.00, false, 2);
INSERT INTO public.moon VALUES (13, 'Ananke', 'A small, dark irregular moon that shares a retrograde orbit with a family of minor objects.', 0.00, false, 2);
INSERT INTO public.moon VALUES (14, 'Leda', 'The smallest recognized prograde satellite belonging to Jupiter’s inner irregular cluster.', 0.00, false, 2);
INSERT INTO public.moon VALUES (15, 'Thebe', 'The outermost of Jupiter’s inner satellites, contributing dust to the planet’s gossamer rings.', 0.00, false, 2);
INSERT INTO public.moon VALUES (16, 'Adrastea', 'A tiny inner moon residing right at the outer edge of Jupiter’s primary ring system.', 0.00, false, 2);
INSERT INTO public.moon VALUES (17, 'Metis', 'The closest moon to Jupiter, gradually being torn apart by the planet’s extreme tidal forces.', 0.00, false, 2);
INSERT INTO public.moon VALUES (18, 'Valetudo', 'A tiny outer moon of Jupiter that uniquely orbits prograde while crossing paths with retrograde moons.', 0.00, false, 2);
INSERT INTO public.moon VALUES (19, 'Pandia', 'A small, bright outer satellite of Jupiter discovered during recent wide-field sky surveys.', 0.00, false, 2);
INSERT INTO public.moon VALUES (20, 'Phobos', 'The larger, heavily cratered Martian moon that orbits incredibly close to its host planet.', 0.00, false, 3);
INSERT INTO public.moon VALUES (21, 'Deimos', 'A tiny, smooth-looking Martian satellite with a highly stable, distant outer orbit.', 0.00, false, 3);
INSERT INTO public.moon VALUES (22, 'M51-ULS-1b-I', 'A theoretical, massive exomoon candidate orbiting within the extreme conditions of a foreign galaxy.', 23000000.00, true, 12);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Earth', 'Our home planet and the only known astronomical object verified to harbor an active, diverse biosphere.', true, true, 'Terrestrial', 0.00, 4540, 365, 1);
INSERT INTO public.planet VALUES (2, 'Jupiter', 'The largest planet in our solar system, a massive gas giant known for its iconic Great Red Spot storm.', false, true, 'Gas Giant', 0.00, 4600, 4333, 1);
INSERT INTO public.planet VALUES (3, 'Mars', 'A cold, dusty desert world with a very thin atmosphere, highly characterized by its iron-oxide rich red soil.', false, true, 'Terrestrial', 0.00, 4600, 687, 1);
INSERT INTO public.planet VALUES (4, 'Mercury', 'The smallest and innermost planet in our solar system, featuring a heavily cratered surface and extreme temperature swings.', false, true, 'Terrestrial', 0.00, 4503, 88, 1);
INSERT INTO public.planet VALUES (5, 'Venus', 'A terrestrial world shrouded in thick, toxic clouds that trap heat via a runaway greenhouse effect, making it the hottest planet.', false, true, 'Terrestrial', 0.00, 4503, 225, 1);
INSERT INTO public.planet VALUES (6, 'Kepler-186b', 'The innermost, tightly locked planet of its system, suffering extreme stellar radiation due to its close proximity.', false, true, 'Terrestrial', 582.00, 4000, 4, 2);
INSERT INTO public.planet VALUES (7, 'Kepler-186c', 'A small, blazing exoplanet orbiting close to its red dwarf host star, likely completely devoid of an atmosphere.', false, true, 'Terrestrial', 582.00, 4000, 7, 2);
INSERT INTO public.planet VALUES (8, 'Kepler-186d', 'A planet slightly larger than Earth that experiences scorched surface temperatures due to its rapid inner orbit.', false, true, 'Terrestrial', 582.00, 4000, 13, 2);
INSERT INTO public.planet VALUES (9, 'Kepler-186e', 'A rocky world orbiting on the warmer inner edge of its star system, heavily exposed to intense stellar winds.', false, true, 'Terrestrial', 582.00, 4000, 22, 2);
INSERT INTO public.planet VALUES (10, 'Kepler-186f', 'The first validated Earth-sized exoplanet found orbiting inside the conservative habitable zone of another star.', false, true, 'Terrestrial', 582.00, 4000, 130, 2);
INSERT INTO public.planet VALUES (11, 'PA-99-N2 b', 'An extreme, massive exoplanet candidate discovered in the Andromeda Galaxy via gravitational microlensing.', false, true, 'Gas Giant', 2500000.00, 50, 14600, 3);
INSERT INTO public.planet VALUES (12, 'M51-ULS-1b', 'A historic planet candidate detected in the Whirlpool Galaxy using X-ray transit measurements.', false, true, 'Gas Giant', 23000000.00, 20, 25550, 6);
INSERT INTO public.planet VALUES (13, 'OGLE-TR-56b', 'An extremely close-orbiting Hot Jupiter planet that dynamically completes a full orbit around its star in just over one Earth day.', false, true, 'Hot Jupiter', 16000.00, 3500, 1, 7);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'The Sun', 'A yellow dwarf star at the center of our solar system that provides the energy necessary to sustain life on Earth.', 0.00, 4600, 1);
INSERT INTO public.star VALUES (2, 'Kepler-186', 'An M-type red dwarf star famous for hosting the first discovered Earth-sized planet orbiting inside a stellar habitable zone.', 582.00, 4000, 1);
INSERT INTO public.star VALUES (3, 'PA-99-N2', 'A massive, highly luminous star that served as a gravitational microlensing source, revealing the first suspected exoplanet candidate in another major galaxy.', 2500000.00, 50, 2);
INSERT INTO public.star VALUES (4, 'M31-V1', 'A historic Cepheid variable star used by Edwin Hubble in 1923 to conclusively prove that Andromeda was an independent galaxy outside our own.', 2500000.00, 100, 2);
INSERT INTO public.star VALUES (5, 'M104-GCS-1', 'An extremely bright and ancient giant star residing within one of the thousands of massive globular clusters that swarm around the galaxy''s bulbous core.', 28000000.00, 12500, 3);
INSERT INTO public.star VALUES (6, 'M51-ULS-1', 'An energetic binary star system consisting of a massive, luminous companion star paired with a compact neutron star or stellar-mass black hole.', 23000000.00, 20, 4);
INSERT INTO public.star VALUES (7, 'OGLE-TR-56', 'A distant, sun-like yellow-white star located in the central bulge of the Milky Way, hosting a severely short-period gas giant planet.', 16000.00, 3500, 1);
INSERT INTO public.star VALUES (8, 'R136a1', 'An extreme Wolf-Rayet star recognized as one of the most massive and intensely luminous individual stars currently known anywhere in the local cosmos.', 163000.00, 2, 5);
INSERT INTO public.star VALUES (9, 'M82-Super-A1', 'A hyper-luminous super star cluster born amidst the galaxy''s ongoing explosive, gravity-driven starburst collision phase.', 12000000.00, 15, 6);


--
-- Data for Name: universe; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.universe VALUES (1, 'The Observable Universe', 'The real, physically expanding spacetime continuum containing all known matter, energy, galaxies, and life governed by the laws of physics.');
INSERT INTO public.universe VALUES (2, 'The Marvel Cinematic Universe', 'A complex, multi-galaxy superhero universe where cosmic entities, magic, and advanced technology coexist under a shared timeline.');
INSERT INTO public.universe VALUES (3, 'The Nine Realms', 'A mythological cosmos bound together by the roots and branches of a colossal, sacred world tree.');


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 22, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 13, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 9, true);


--
-- Name: universe_universe_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.universe_universe_id_seq', 3, true);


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
-- Name: universe universe_description_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.universe
    ADD CONSTRAINT universe_description_key UNIQUE (description);


--
-- Name: universe universe_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.universe
    ADD CONSTRAINT universe_pkey PRIMARY KEY (universe_id);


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

