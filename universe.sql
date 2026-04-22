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
-- Name: blackhole; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.blackhole (
    blackhole_id integer NOT NULL,
    name character varying(30) NOT NULL,
    type character varying(30) NOT NULL,
    mass numeric(15,3) NOT NULL,
    galaxy_id integer NOT NULL
);


ALTER TABLE public.blackhole OWNER TO freecodecamp;

--
-- Name: blackhole_blackhole_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.blackhole_blackhole_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.blackhole_blackhole_id_seq OWNER TO freecodecamp;

--
-- Name: blackhole_blackhole_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.blackhole_blackhole_id_seq OWNED BY public.blackhole.blackhole_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(30) NOT NULL,
    galaxy_type character varying(30) NOT NULL,
    distance_from_earth_light_years integer,
    galaxy_description text,
    number_of_stars bigint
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
    distance_from_planet_km integer,
    moon_description text,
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
    distance_from_star_au numeric(6,3),
    has_life boolean NOT NULL,
    is_spherical boolean NOT NULL,
    planet_description text,
    gravity numeric(5,3),
    star_id integer NOT NULL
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
    distance_from_earth_light_years integer NOT NULL,
    star_description text,
    galaxy_id integer NOT NULL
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
-- Name: blackhole blackhole_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.blackhole ALTER COLUMN blackhole_id SET DEFAULT nextval('public.blackhole_blackhole_id_seq'::regclass);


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
-- Data for Name: blackhole; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.blackhole VALUES (1, 'Sagitario A*', 'supermassive', 4300000.000, 1);
INSERT INTO public.blackhole VALUES (2, 'M31*', 'supermassive', 140000000.000, 2);
INSERT INTO public.blackhole VALUES (3, 'Sombrero A*', 'supermassive', 1000000000.000, 6);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Via Láctea', 'Espiral Barrada', 0, 'Galaxia donde se encuentra el sistema solar', 250000000000);
INSERT INTO public.galaxy VALUES (2, 'Andrómeda', 'Espiral', 2537000, 'La galaxia espiral más grande del grupo local', 1000000000000);
INSERT INTO public.galaxy VALUES (3, 'Triángulo', 'Espiral', 3000000, 'Galaxia del Grupo Local, cercana a Andrómeda', 40000000000);
INSERT INTO public.galaxy VALUES (4, 'Nube de Magallanes Grande', 'Irregular', 163000, 'Galaxia satélite de la Vía Láctea', 30000000000);
INSERT INTO public.galaxy VALUES (5, 'Nube de Magallanes Pequeña', 'Irregular', 200000, 'Galaxia enana satélite de la Vía Láctea', 3000000000);
INSERT INTO public.galaxy VALUES (6, 'Sombrero', 'Espiral', 29000000, 'Galaxia con núcleo brillante y forma de sombrero', 80000000000);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Luna', 384400, 'Único satélite natural de la Tierra', 3);
INSERT INTO public.moon VALUES (2, 'Fobos', 6000, 'Luna mayor de Marte', 4);
INSERT INTO public.moon VALUES (3, 'Deimos', 23460, 'Luna menor de Marte', 4);
INSERT INTO public.moon VALUES (4, 'Io', 421700, 'Luna volcánicamente activa de Júpiter', 5);
INSERT INTO public.moon VALUES (5, 'Europa', 670900, 'Luna con océano subterráneo', 5);
INSERT INTO public.moon VALUES (6, 'Ganimedes', 1070400, 'La luna más grande del sistema solar', 5);
INSERT INTO public.moon VALUES (7, 'Calisto', 1882700, 'Luna muy craterizada de Júpiter', 5);
INSERT INTO public.moon VALUES (8, 'Titan', 1221870, 'Mayor luna de Saturno con atmósfera densa', 6);
INSERT INTO public.moon VALUES (9, 'Encélado', 238020, 'Luna con géiseres de agua', 6);
INSERT INTO public.moon VALUES (10, 'Mimas', 185540, 'Luna con gran cráter Herschel', 6);
INSERT INTO public.moon VALUES (11, 'Rea', 527040, 'Segunda luna más grande de Saturno', 6);
INSERT INTO public.moon VALUES (12, 'Japeto', 3561300, 'Luna con hemisferios contrastantes', 6);
INSERT INTO public.moon VALUES (13, 'Dione', 377400, 'Luna helada con cañones', 6);
INSERT INTO public.moon VALUES (14, 'Tetis', 294660, 'Luna con gran valle Ithaca Chasma', 6);
INSERT INTO public.moon VALUES (15, 'Miranda', 129900, 'Luna con superficie extremadamente irregular', 7);
INSERT INTO public.moon VALUES (16, 'Ariel', 191020, 'Luna brillante de Urano', 7);
INSERT INTO public.moon VALUES (17, 'Umbriel', 266000, 'Luna oscura de Urano', 7);
INSERT INTO public.moon VALUES (18, 'Titania', 435910, 'Mayor luna de Urano', 7);
INSERT INTO public.moon VALUES (19, 'Oberon', 583520, 'Segunda mayor luna de Urano', 7);
INSERT INTO public.moon VALUES (20, 'Triton', 354800, 'Mayor luna de Neptuno con órbita retrógrada', 8);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercurio', 0.387, false, true, 'Planeta más cercano al Sol', 3.700, 1);
INSERT INTO public.planet VALUES (2, 'Venus', 0.723, false, true, 'Planeta con efecto invernadero extremo', 8.870, 1);
INSERT INTO public.planet VALUES (3, 'Tierra', 1.000, true, true, 'Único planeta conocido con vida', 9.807, 1);
INSERT INTO public.planet VALUES (4, 'Marte', 1.524, false, true, 'Planeta rojo con evidencia de agua pasada', 3.721, 1);
INSERT INTO public.planet VALUES (5, 'Júpiter', 5.203, false, true, 'El planeta más grande del sistema solar', 24.790, 1);
INSERT INTO public.planet VALUES (6, 'Saturno', 9.537, false, true, 'Famoso por su sistema de anillos', 10.440, 1);
INSERT INTO public.planet VALUES (7, 'Urano', 19.191, false, true, 'Gigante helado con rotación inclinada', 8.690, 1);
INSERT INTO public.planet VALUES (8, 'Neptuno', 30.070, false, true, 'Gigante helado con vientos extremos', 11.150, 1);
INSERT INTO public.planet VALUES (9, 'Proxima Centauri b', 0.049, false, true, 'Exoplaneta rocoso en zona habitable', 11.150, 2);
INSERT INTO public.planet VALUES (10, 'Proxima Centauri c', 1.489, false, true, 'Exoplaneta tipo supertierra o mini-neptuno', 5.000, 2);
INSERT INTO public.planet VALUES (11, 'Proxima Centauri d', 0.029, false, true, 'Exoplaneta rocoso muy cercano a su estrella', 4.000, 2);
INSERT INTO public.planet VALUES (12, 'Alfa Centauri Ab', 0.040, false, true, 'Exoplaneta candidato cercano a Alfa Centauri A', 10.000, 3);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sol', 0, 'Estrella central del sistema solar', 1);
INSERT INTO public.star VALUES (2, 'Próxima Centauri', 4, 'Estrella más cercana al sol', 1);
INSERT INTO public.star VALUES (3, 'Alfa Centauri A', 4, 'Estrella del sistema Alfa Centauri', 1);
INSERT INTO public.star VALUES (4, 'Betelgeuse', 643, 'Supergigante roja en la constelación de Orión', 1);
INSERT INTO public.star VALUES (5, 'M31-V1', 2537000, 'Estrella variable Cefeida en la galaxia de Andrómeda', 2);
INSERT INTO public.star VALUES (6, 'M33-V19', 3000000, 'Estrella variable observada en la galaxia del Triángulo', 3);


--
-- Name: blackhole_blackhole_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.blackhole_blackhole_id_seq', 3, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 1, false);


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

SELECT pg_catalog.setval('public.star_star_id_seq', 1, false);


--
-- Name: blackhole blackhole_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.blackhole
    ADD CONSTRAINT blackhole_name_key UNIQUE (name);


--
-- Name: blackhole blackhole_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.blackhole
    ADD CONSTRAINT blackhole_pkey PRIMARY KEY (blackhole_id);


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
-- Name: blackhole blackhole_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.blackhole
    ADD CONSTRAINT blackhole_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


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

