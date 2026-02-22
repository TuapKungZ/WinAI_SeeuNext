--
-- PostgreSQL database dump
--

\restrict EhtmVOFQMWf5Pb1sAaOzgriL5h9tfdyH9Oh5EYtSqr0CCiIdgbdf4SSxowiyhsg

-- Dumped from database version 18.1
-- Dumped by pg_dump version 18.1

-- Started on 2026-02-21 16:30:00

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- TOC entry 2 (class 3079 OID 28427)
-- Name: pgcrypto; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS pgcrypto WITH SCHEMA public;


--
-- TOC entry 5349 (class 0 OID 0)
-- Dependencies: 2
-- Name: EXTENSION pgcrypto; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION pgcrypto IS 'cryptographic functions';


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 220 (class 1259 OID 28465)
-- Name: advisor_evaluation_results; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.advisor_evaluation_results (
    id integer NOT NULL,
    student_id integer NOT NULL,
    teacher_id integer NOT NULL,
    topic character varying(255) NOT NULL,
    score integer,
    year integer NOT NULL,
    semester integer NOT NULL,
    created_at timestamp without time zone DEFAULT now()
);


ALTER TABLE public.advisor_evaluation_results OWNER TO postgres;

--
-- TOC entry 221 (class 1259 OID 28475)
-- Name: advisor_evaluation_results_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.advisor_evaluation_results_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.advisor_evaluation_results_id_seq OWNER TO postgres;

--
-- TOC entry 5350 (class 0 OID 0)
-- Dependencies: 221
-- Name: advisor_evaluation_results_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.advisor_evaluation_results_id_seq OWNED BY public.advisor_evaluation_results.id;


--
-- TOC entry 222 (class 1259 OID 28476)
-- Name: attendance; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.attendance (
    id integer NOT NULL,
    student_id integer,
    section_id integer,
    date date,
    status character varying(10)
);


ALTER TABLE public.attendance OWNER TO postgres;

--
-- TOC entry 223 (class 1259 OID 28480)
-- Name: attendance_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.attendance_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.attendance_id_seq OWNER TO postgres;

--
-- TOC entry 5351 (class 0 OID 0)
-- Dependencies: 223
-- Name: attendance_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.attendance_id_seq OWNED BY public.attendance.id;


--
-- TOC entry 285 (class 1259 OID 30581)
-- Name: classroom_master; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.classroom_master (
    id integer NOT NULL,
    class_level character varying(20) NOT NULL,
    room character varying(10) NOT NULL,
    created_at timestamp without time zone DEFAULT now()
);


ALTER TABLE public.classroom_master OWNER TO postgres;

--
-- TOC entry 284 (class 1259 OID 30580)
-- Name: classroom_master_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.classroom_master_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.classroom_master_id_seq OWNER TO postgres;

--
-- TOC entry 5352 (class 0 OID 0)
-- Dependencies: 284
-- Name: classroom_master_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.classroom_master_id_seq OWNED BY public.classroom_master.id;


--
-- TOC entry 224 (class 1259 OID 28481)
-- Name: competency_feedback; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.competency_feedback (
    id integer NOT NULL,
    student_id integer NOT NULL,
    section_id integer,
    year integer NOT NULL,
    semester integer NOT NULL,
    feedback text,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.competency_feedback OWNER TO postgres;

--
-- TOC entry 225 (class 1259 OID 28491)
-- Name: competency_feedback_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.competency_feedback_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.competency_feedback_id_seq OWNER TO postgres;

--
-- TOC entry 5353 (class 0 OID 0)
-- Dependencies: 225
-- Name: competency_feedback_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.competency_feedback_id_seq OWNED BY public.competency_feedback.id;


--
-- TOC entry 226 (class 1259 OID 28492)
-- Name: competency_results; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.competency_results (
    id integer NOT NULL,
    student_id integer,
    name text NOT NULL,
    score integer,
    year integer,
    semester integer,
    section_id integer
);


ALTER TABLE public.competency_results OWNER TO postgres;

--
-- TOC entry 227 (class 1259 OID 28499)
-- Name: competency_results_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.competency_results_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.competency_results_id_seq OWNER TO postgres;

--
-- TOC entry 5354 (class 0 OID 0)
-- Dependencies: 227
-- Name: competency_results_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.competency_results_id_seq OWNED BY public.competency_results.id;


--
-- TOC entry 228 (class 1259 OID 28500)
-- Name: competency_topics; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.competency_topics (
    id integer NOT NULL,
    name text NOT NULL,
    year integer NOT NULL,
    semester integer NOT NULL,
    order_index integer DEFAULT 0,
    avg_score numeric(5,2),
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.competency_topics OWNER TO postgres;

--
-- TOC entry 229 (class 1259 OID 28511)
-- Name: competency_topics_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.competency_topics_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.competency_topics_id_seq OWNER TO postgres;

--
-- TOC entry 5355 (class 0 OID 0)
-- Dependencies: 229
-- Name: competency_topics_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.competency_topics_id_seq OWNED BY public.competency_topics.id;


--
-- TOC entry 230 (class 1259 OID 28512)
-- Name: conduct_logs; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.conduct_logs (
    id integer NOT NULL,
    student_id integer,
    log_date date NOT NULL,
    event text NOT NULL,
    point integer NOT NULL
);


ALTER TABLE public.conduct_logs OWNER TO postgres;

--
-- TOC entry 231 (class 1259 OID 28521)
-- Name: conduct_logs_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.conduct_logs_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.conduct_logs_id_seq OWNER TO postgres;

--
-- TOC entry 5356 (class 0 OID 0)
-- Dependencies: 231
-- Name: conduct_logs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.conduct_logs_id_seq OWNED BY public.conduct_logs.id;


--
-- TOC entry 232 (class 1259 OID 28522)
-- Name: directors; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.directors (
    id integer NOT NULL,
    director_code character varying(20) NOT NULL,
    first_name character varying(100),
    last_name character varying(100),
    password_hash text NOT NULL,
    photo_url text,
    created_at timestamp without time zone DEFAULT now()
);


ALTER TABLE public.directors OWNER TO postgres;

--
-- TOC entry 233 (class 1259 OID 28531)
-- Name: directors_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.directors_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.directors_id_seq OWNER TO postgres;

--
-- TOC entry 5357 (class 0 OID 0)
-- Dependencies: 233
-- Name: directors_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.directors_id_seq OWNED BY public.directors.id;


--
-- TOC entry 234 (class 1259 OID 28532)
-- Name: duty_teachers; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.duty_teachers (
    id integer NOT NULL,
    week_start date NOT NULL,
    teacher_id integer NOT NULL,
    created_at timestamp without time zone DEFAULT now()
);


ALTER TABLE public.duty_teachers OWNER TO postgres;

--
-- TOC entry 235 (class 1259 OID 28539)
-- Name: duty_teachers_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.duty_teachers_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.duty_teachers_id_seq OWNER TO postgres;

--
-- TOC entry 5358 (class 0 OID 0)
-- Dependencies: 235
-- Name: duty_teachers_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.duty_teachers_id_seq OWNED BY public.duty_teachers.id;


--
-- TOC entry 236 (class 1259 OID 28540)
-- Name: exam_schedule; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.exam_schedule (
    id integer NOT NULL,
    section_id integer,
    exam_type character varying(20),
    exam_date date,
    time_range character varying(50),
    room character varying(50)
);


ALTER TABLE public.exam_schedule OWNER TO postgres;

--
-- TOC entry 237 (class 1259 OID 28544)
-- Name: exam_schedule_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.exam_schedule_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.exam_schedule_id_seq OWNER TO postgres;

--
-- TOC entry 5359 (class 0 OID 0)
-- Dependencies: 237
-- Name: exam_schedule_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.exam_schedule_id_seq OWNED BY public.exam_schedule.id;


--
-- TOC entry 238 (class 1259 OID 28545)
-- Name: finance_records; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.finance_records (
    id integer NOT NULL,
    title character varying(200) NOT NULL,
    category character varying(100),
    amount numeric(12,2) NOT NULL,
    type character varying(10) NOT NULL,
    record_date date NOT NULL,
    note text,
    created_at timestamp without time zone DEFAULT now()
);


ALTER TABLE public.finance_records OWNER TO postgres;

--
-- TOC entry 239 (class 1259 OID 28557)
-- Name: finance_records_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.finance_records_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.finance_records_id_seq OWNER TO postgres;

--
-- TOC entry 5360 (class 0 OID 0)
-- Dependencies: 239
-- Name: finance_records_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.finance_records_id_seq OWNED BY public.finance_records.id;


--
-- TOC entry 240 (class 1259 OID 28558)
-- Name: grade_thresholds; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.grade_thresholds (
    id integer NOT NULL,
    section_id integer,
    a integer DEFAULT 80 NOT NULL,
    b_plus integer DEFAULT 75 NOT NULL,
    b integer DEFAULT 70 NOT NULL,
    c_plus integer DEFAULT 65 NOT NULL,
    c integer DEFAULT 60 NOT NULL,
    d_plus integer DEFAULT 55 NOT NULL,
    d integer DEFAULT 50 NOT NULL,
    f integer DEFAULT 30 NOT NULL
);


ALTER TABLE public.grade_thresholds OWNER TO postgres;

--
-- TOC entry 241 (class 1259 OID 28578)
-- Name: grade_thresholds_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.grade_thresholds_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.grade_thresholds_id_seq OWNER TO postgres;

--
-- TOC entry 5361 (class 0 OID 0)
-- Dependencies: 241
-- Name: grade_thresholds_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.grade_thresholds_id_seq OWNED BY public.grade_thresholds.id;


--
-- TOC entry 242 (class 1259 OID 28579)
-- Name: grades; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.grades (
    id integer NOT NULL,
    student_id integer,
    section_id integer,
    total_score numeric,
    grade character varying(2)
);


ALTER TABLE public.grades OWNER TO postgres;

--
-- TOC entry 243 (class 1259 OID 28585)
-- Name: grades_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.grades_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.grades_id_seq OWNER TO postgres;

--
-- TOC entry 5362 (class 0 OID 0)
-- Dependencies: 243
-- Name: grades_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.grades_id_seq OWNED BY public.grades.id;


--
-- TOC entry 244 (class 1259 OID 28586)
-- Name: health_records; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.health_records (
    id integer NOT NULL,
    student_id integer,
    weight numeric,
    height numeric,
    blood_pressure character varying(20),
    blood_type character varying(10),
    allergies text,
    chronic_illness text,
    updated_at timestamp without time zone DEFAULT now(),
    vaccinations jsonb DEFAULT '[]'::jsonb,
    vision_left text,
    vision_right text
);


ALTER TABLE public.health_records OWNER TO postgres;

--
-- TOC entry 245 (class 1259 OID 28594)
-- Name: health_records_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.health_records_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.health_records_id_seq OWNER TO postgres;

--
-- TOC entry 5363 (class 0 OID 0)
-- Dependencies: 245
-- Name: health_records_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.health_records_id_seq OWNED BY public.health_records.id;


--
-- TOC entry 246 (class 1259 OID 28595)
-- Name: projects; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.projects (
    id integer NOT NULL,
    name character varying(255) NOT NULL,
    year integer,
    semester integer,
    objective text,
    department character varying(150),
    budget_total numeric(12,2) DEFAULT 0,
    budget_used numeric(12,2) DEFAULT 0,
    quantity_target integer DEFAULT 0,
    quantity_actual integer DEFAULT 0,
    quality_score integer DEFAULT 0,
    kpi_score integer DEFAULT 0,
    created_at timestamp without time zone DEFAULT now()
);


ALTER TABLE public.projects OWNER TO postgres;

--
-- TOC entry 247 (class 1259 OID 28609)
-- Name: projects_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.projects_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.projects_id_seq OWNER TO postgres;

--
-- TOC entry 5364 (class 0 OID 0)
-- Dependencies: 247
-- Name: projects_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.projects_id_seq OWNED BY public.projects.id;


--
-- TOC entry 248 (class 1259 OID 28610)
-- Name: registrations; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.registrations (
    id integer NOT NULL,
    student_id integer,
    section_id integer,
    year integer,
    semester integer,
    created_at timestamp without time zone DEFAULT now(),
    status character varying(20) DEFAULT 'cart'::character varying
);


ALTER TABLE public.registrations OWNER TO postgres;

--
-- TOC entry 249 (class 1259 OID 28616)
-- Name: registrations_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.registrations_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.registrations_id_seq OWNER TO postgres;

--
-- TOC entry 5365 (class 0 OID 0)
-- Dependencies: 249
-- Name: registrations_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.registrations_id_seq OWNED BY public.registrations.id;


--
-- TOC entry 250 (class 1259 OID 28617)
-- Name: school_activities; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.school_activities (
    id integer NOT NULL,
    name text NOT NULL,
    date character varying(50),
    location text,
    note text,
    category character varying(50)
);


ALTER TABLE public.school_activities OWNER TO postgres;

--
-- TOC entry 251 (class 1259 OID 28624)
-- Name: school_activities_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.school_activities_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.school_activities_id_seq OWNER TO postgres;

--
-- TOC entry 5366 (class 0 OID 0)
-- Dependencies: 251
-- Name: school_activities_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.school_activities_id_seq OWNED BY public.school_activities.id;


--
-- TOC entry 252 (class 1259 OID 28625)
-- Name: score_headers; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.score_headers (
    id integer NOT NULL,
    teacher_id integer NOT NULL,
    subject_id integer NOT NULL,
    class_level character varying(20),
    room character varying(10),
    header_name character varying(255),
    max_score integer NOT NULL,
    year integer NOT NULL,
    semester integer NOT NULL,
    created_at timestamp without time zone DEFAULT now()
);


ALTER TABLE public.score_headers OWNER TO postgres;

--
-- TOC entry 253 (class 1259 OID 28635)
-- Name: score_headers_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.score_headers_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.score_headers_id_seq OWNER TO postgres;

--
-- TOC entry 5367 (class 0 OID 0)
-- Dependencies: 253
-- Name: score_headers_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.score_headers_id_seq OWNED BY public.score_headers.id;


--
-- TOC entry 254 (class 1259 OID 28636)
-- Name: score_items; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.score_items (
    id integer NOT NULL,
    section_id integer,
    title character varying(255),
    max_score numeric,
    created_at timestamp without time zone DEFAULT now()
);


ALTER TABLE public.score_items OWNER TO postgres;

--
-- TOC entry 255 (class 1259 OID 28643)
-- Name: score_items_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.score_items_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.score_items_id_seq OWNER TO postgres;

--
-- TOC entry 5368 (class 0 OID 0)
-- Dependencies: 255
-- Name: score_items_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.score_items_id_seq OWNED BY public.score_items.id;


--
-- TOC entry 256 (class 1259 OID 28644)
-- Name: scores; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.scores (
    id integer NOT NULL,
    student_id integer,
    item_id integer,
    score numeric
);


ALTER TABLE public.scores OWNER TO postgres;

--
-- TOC entry 257 (class 1259 OID 28650)
-- Name: scores_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.scores_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.scores_id_seq OWNER TO postgres;

--
-- TOC entry 5369 (class 0 OID 0)
-- Dependencies: 257
-- Name: scores_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.scores_id_seq OWNED BY public.scores.id;


--
-- TOC entry 258 (class 1259 OID 28651)
-- Name: student_conduct; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.student_conduct (
    id integer NOT NULL,
    student_id integer,
    log_date date,
    event text,
    point integer
);


ALTER TABLE public.student_conduct OWNER TO postgres;

--
-- TOC entry 259 (class 1259 OID 28657)
-- Name: student_conduct_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.student_conduct_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.student_conduct_id_seq OWNER TO postgres;

--
-- TOC entry 5370 (class 0 OID 0)
-- Dependencies: 259
-- Name: student_conduct_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.student_conduct_id_seq OWNED BY public.student_conduct.id;


--
-- TOC entry 260 (class 1259 OID 28658)
-- Name: student_fitness_tests; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.student_fitness_tests (
    id integer NOT NULL,
    student_id integer NOT NULL,
    teacher_id integer NOT NULL,
    test_name character varying(255) NOT NULL,
    result_value character varying(255),
    standard_value character varying(255),
    status character varying(100),
    year integer NOT NULL,
    semester integer NOT NULL,
    created_at timestamp without time zone DEFAULT now()
);


ALTER TABLE public.student_fitness_tests OWNER TO postgres;

--
-- TOC entry 261 (class 1259 OID 28670)
-- Name: student_fitness_tests_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.student_fitness_tests_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.student_fitness_tests_id_seq OWNER TO postgres;

--
-- TOC entry 5371 (class 0 OID 0)
-- Dependencies: 261
-- Name: student_fitness_tests_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.student_fitness_tests_id_seq OWNED BY public.student_fitness_tests.id;


--
-- TOC entry 262 (class 1259 OID 28671)
-- Name: student_health; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.student_health (
    id integer NOT NULL,
    student_id integer,
    weight numeric,
    height numeric,
    blood_pressure character varying(20),
    blood_type character varying(10),
    allergies text,
    chronic_illness text,
    updated_at timestamp without time zone DEFAULT now()
);


ALTER TABLE public.student_health OWNER TO postgres;

--
-- TOC entry 263 (class 1259 OID 28678)
-- Name: student_health_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.student_health_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.student_health_id_seq OWNER TO postgres;

--
-- TOC entry 5372 (class 0 OID 0)
-- Dependencies: 263
-- Name: student_health_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.student_health_id_seq OWNED BY public.student_health.id;


--
-- TOC entry 264 (class 1259 OID 28679)
-- Name: student_vaccinations; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.student_vaccinations (
    id integer NOT NULL,
    student_id integer NOT NULL,
    vaccine_name text NOT NULL,
    vaccine_date date,
    status text,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.student_vaccinations OWNER TO postgres;

--
-- TOC entry 265 (class 1259 OID 28688)
-- Name: student_vaccinations_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.student_vaccinations_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.student_vaccinations_id_seq OWNER TO postgres;

--
-- TOC entry 5373 (class 0 OID 0)
-- Dependencies: 265
-- Name: student_vaccinations_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.student_vaccinations_id_seq OWNED BY public.student_vaccinations.id;


--
-- TOC entry 266 (class 1259 OID 28689)
-- Name: students; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.students (
    id integer NOT NULL,
    student_code character varying(20) NOT NULL,
    first_name character varying(100),
    last_name character varying(100),
    password_hash text NOT NULL,
    class_level character varying(10),
    classroom character varying(10),
    created_at timestamp without time zone DEFAULT now(),
    birthday date,
    phone character varying(30),
    address text,
    room character varying(10),
    photo_url text,
    prefix character varying(20),
    gender character varying(20),
    status character varying(50),
    parent_name character varying(150),
    parent_phone character varying(30)
);


ALTER TABLE public.students OWNER TO postgres;

--
-- TOC entry 267 (class 1259 OID 28698)
-- Name: students_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.students_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.students_id_seq OWNER TO postgres;

--
-- TOC entry 5374 (class 0 OID 0)
-- Dependencies: 267
-- Name: students_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.students_id_seq OWNED BY public.students.id;


--
-- TOC entry 268 (class 1259 OID 28699)
-- Name: subject_evaluation_results; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.subject_evaluation_results (
    id integer NOT NULL,
    student_id integer NOT NULL,
    teacher_id integer NOT NULL,
    section_id integer NOT NULL,
    topic character varying(255) NOT NULL,
    score integer,
    year integer NOT NULL,
    semester integer NOT NULL,
    created_at timestamp without time zone DEFAULT now()
);


ALTER TABLE public.subject_evaluation_results OWNER TO postgres;

--
-- TOC entry 269 (class 1259 OID 28710)
-- Name: subject_evaluation_results_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.subject_evaluation_results_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.subject_evaluation_results_id_seq OWNER TO postgres;

--
-- TOC entry 5375 (class 0 OID 0)
-- Dependencies: 269
-- Name: subject_evaluation_results_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.subject_evaluation_results_id_seq OWNED BY public.subject_evaluation_results.id;


--
-- TOC entry 270 (class 1259 OID 28711)
-- Name: subject_sections; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.subject_sections (
    id integer NOT NULL,
    subject_id integer,
    teacher_id integer,
    year integer,
    semester integer,
    class_level character varying(10),
    classroom character varying(10),
    day_of_week character varying(20),
    time_range character varying(50),
    room character varying(10)
);


ALTER TABLE public.subject_sections OWNER TO postgres;

--
-- TOC entry 271 (class 1259 OID 28715)
-- Name: subject_sections_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.subject_sections_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.subject_sections_id_seq OWNER TO postgres;

--
-- TOC entry 5376 (class 0 OID 0)
-- Dependencies: 271
-- Name: subject_sections_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.subject_sections_id_seq OWNED BY public.subject_sections.id;


--
-- TOC entry 272 (class 1259 OID 28716)
-- Name: subjects; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.subjects (
    id integer NOT NULL,
    subject_code character varying(20),
    name character varying(255) NOT NULL,
    credit numeric,
    name_th character varying(255),
    name_en character varying(255),
    subject_type character varying(50),
    subject_group character varying(100),
    level character varying(50),
    total_hours integer,
    description text,
    year integer,
    semester integer
);


ALTER TABLE public.subjects OWNER TO postgres;

--
-- TOC entry 273 (class 1259 OID 28725)
-- Name: subjects_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.subjects_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.subjects_id_seq OWNER TO postgres;

--
-- TOC entry 5377 (class 0 OID 0)
-- Dependencies: 273
-- Name: subjects_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.subjects_id_seq OWNED BY public.subjects.id;


--
-- TOC entry 274 (class 1259 OID 28726)
-- Name: teacher_advisors; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.teacher_advisors (
    id integer NOT NULL,
    teacher_id integer NOT NULL,
    class_level character varying(10) NOT NULL,
    year integer NOT NULL,
    semester integer NOT NULL,
    created_at timestamp without time zone DEFAULT now(),
    room character varying(10)
);


ALTER TABLE public.teacher_advisors OWNER TO postgres;

--
-- TOC entry 275 (class 1259 OID 28735)
-- Name: teacher_advisors_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.teacher_advisors_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.teacher_advisors_id_seq OWNER TO postgres;

--
-- TOC entry 5378 (class 0 OID 0)
-- Dependencies: 275
-- Name: teacher_advisors_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.teacher_advisors_id_seq OWNED BY public.teacher_advisors.id;


--
-- TOC entry 276 (class 1259 OID 28736)
-- Name: teacher_attendance; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.teacher_attendance (
    id integer NOT NULL,
    teacher_id integer NOT NULL,
    student_id integer NOT NULL,
    subject_id integer NOT NULL,
    class_level character varying(20) NOT NULL,
    room character varying(10) NOT NULL,
    status character varying(10) NOT NULL,
    date date NOT NULL,
    created_at timestamp without time zone DEFAULT now()
);


ALTER TABLE public.teacher_attendance OWNER TO postgres;

--
-- TOC entry 277 (class 1259 OID 28748)
-- Name: teacher_attendance_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.teacher_attendance_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.teacher_attendance_id_seq OWNER TO postgres;

--
-- TOC entry 5379 (class 0 OID 0)
-- Dependencies: 277
-- Name: teacher_attendance_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.teacher_attendance_id_seq OWNED BY public.teacher_attendance.id;


--
-- TOC entry 278 (class 1259 OID 28749)
-- Name: teacher_calendar; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.teacher_calendar (
    id integer NOT NULL,
    title character varying(255),
    description text,
    event_date date,
    created_at timestamp without time zone DEFAULT now()
);


ALTER TABLE public.teacher_calendar OWNER TO postgres;

--
-- TOC entry 279 (class 1259 OID 28756)
-- Name: teacher_calendar_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.teacher_calendar_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.teacher_calendar_id_seq OWNER TO postgres;

--
-- TOC entry 5380 (class 0 OID 0)
-- Dependencies: 279
-- Name: teacher_calendar_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.teacher_calendar_id_seq OWNED BY public.teacher_calendar.id;


--
-- TOC entry 280 (class 1259 OID 28757)
-- Name: teacher_homeroom; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.teacher_homeroom (
    id integer NOT NULL,
    teacher_id integer NOT NULL,
    level character varying(10),
    room character varying(10)
);


ALTER TABLE public.teacher_homeroom OWNER TO postgres;

--
-- TOC entry 281 (class 1259 OID 28762)
-- Name: teacher_homeroom_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.teacher_homeroom_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.teacher_homeroom_id_seq OWNER TO postgres;

--
-- TOC entry 5381 (class 0 OID 0)
-- Dependencies: 281
-- Name: teacher_homeroom_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.teacher_homeroom_id_seq OWNED BY public.teacher_homeroom.id;


--
-- TOC entry 282 (class 1259 OID 28763)
-- Name: teachers; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.teachers (
    id integer NOT NULL,
    teacher_code character varying(20) NOT NULL,
    first_name character varying(100),
    last_name character varying(100),
    password_hash text NOT NULL,
    created_at timestamp without time zone DEFAULT now(),
    photo_url text,
    prefix character varying(20),
    national_id character varying(30),
    birthday date,
    gender character varying(20),
    blood_group character varying(5),
    employment_type character varying(50),
    "position" character varying(100),
    academic_rank character varying(100),
    department character varying(100),
    start_date date,
    end_date date,
    license_no character varying(50),
    salary numeric(12,2),
    status character varying(50),
    phone character varying(30),
    email character varying(120),
    line_id character varying(60)
);


ALTER TABLE public.teachers OWNER TO postgres;

--
-- TOC entry 283 (class 1259 OID 28772)
-- Name: teachers_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.teachers_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.teachers_id_seq OWNER TO postgres;

--
-- TOC entry 5382 (class 0 OID 0)
-- Dependencies: 283
-- Name: teachers_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.teachers_id_seq OWNED BY public.teachers.id;


--
-- TOC entry 4953 (class 2604 OID 28773)
-- Name: advisor_evaluation_results id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.advisor_evaluation_results ALTER COLUMN id SET DEFAULT nextval('public.advisor_evaluation_results_id_seq'::regclass);


--
-- TOC entry 4955 (class 2604 OID 28774)
-- Name: attendance id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.attendance ALTER COLUMN id SET DEFAULT nextval('public.attendance_id_seq'::regclass);


--
-- TOC entry 5022 (class 2604 OID 30584)
-- Name: classroom_master id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.classroom_master ALTER COLUMN id SET DEFAULT nextval('public.classroom_master_id_seq'::regclass);


--
-- TOC entry 4956 (class 2604 OID 28775)
-- Name: competency_feedback id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.competency_feedback ALTER COLUMN id SET DEFAULT nextval('public.competency_feedback_id_seq'::regclass);


--
-- TOC entry 4958 (class 2604 OID 28776)
-- Name: competency_results id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.competency_results ALTER COLUMN id SET DEFAULT nextval('public.competency_results_id_seq'::regclass);


--
-- TOC entry 4959 (class 2604 OID 28777)
-- Name: competency_topics id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.competency_topics ALTER COLUMN id SET DEFAULT nextval('public.competency_topics_id_seq'::regclass);


--
-- TOC entry 4962 (class 2604 OID 28778)
-- Name: conduct_logs id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.conduct_logs ALTER COLUMN id SET DEFAULT nextval('public.conduct_logs_id_seq'::regclass);


--
-- TOC entry 4963 (class 2604 OID 28779)
-- Name: directors id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directors ALTER COLUMN id SET DEFAULT nextval('public.directors_id_seq'::regclass);


--
-- TOC entry 4965 (class 2604 OID 28780)
-- Name: duty_teachers id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.duty_teachers ALTER COLUMN id SET DEFAULT nextval('public.duty_teachers_id_seq'::regclass);


--
-- TOC entry 4967 (class 2604 OID 28781)
-- Name: exam_schedule id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.exam_schedule ALTER COLUMN id SET DEFAULT nextval('public.exam_schedule_id_seq'::regclass);


--
-- TOC entry 4968 (class 2604 OID 28782)
-- Name: finance_records id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.finance_records ALTER COLUMN id SET DEFAULT nextval('public.finance_records_id_seq'::regclass);


--
-- TOC entry 4970 (class 2604 OID 28783)
-- Name: grade_thresholds id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.grade_thresholds ALTER COLUMN id SET DEFAULT nextval('public.grade_thresholds_id_seq'::regclass);


--
-- TOC entry 4979 (class 2604 OID 28784)
-- Name: grades id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.grades ALTER COLUMN id SET DEFAULT nextval('public.grades_id_seq'::regclass);


--
-- TOC entry 4980 (class 2604 OID 28785)
-- Name: health_records id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.health_records ALTER COLUMN id SET DEFAULT nextval('public.health_records_id_seq'::regclass);


--
-- TOC entry 4983 (class 2604 OID 28786)
-- Name: projects id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.projects ALTER COLUMN id SET DEFAULT nextval('public.projects_id_seq'::regclass);


--
-- TOC entry 4991 (class 2604 OID 28787)
-- Name: registrations id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.registrations ALTER COLUMN id SET DEFAULT nextval('public.registrations_id_seq'::regclass);


--
-- TOC entry 4994 (class 2604 OID 28788)
-- Name: school_activities id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.school_activities ALTER COLUMN id SET DEFAULT nextval('public.school_activities_id_seq'::regclass);


--
-- TOC entry 4995 (class 2604 OID 28789)
-- Name: score_headers id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.score_headers ALTER COLUMN id SET DEFAULT nextval('public.score_headers_id_seq'::regclass);


--
-- TOC entry 4997 (class 2604 OID 28790)
-- Name: score_items id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.score_items ALTER COLUMN id SET DEFAULT nextval('public.score_items_id_seq'::regclass);


--
-- TOC entry 4999 (class 2604 OID 28791)
-- Name: scores id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.scores ALTER COLUMN id SET DEFAULT nextval('public.scores_id_seq'::regclass);


--
-- TOC entry 5000 (class 2604 OID 28792)
-- Name: student_conduct id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.student_conduct ALTER COLUMN id SET DEFAULT nextval('public.student_conduct_id_seq'::regclass);


--
-- TOC entry 5001 (class 2604 OID 28793)
-- Name: student_fitness_tests id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.student_fitness_tests ALTER COLUMN id SET DEFAULT nextval('public.student_fitness_tests_id_seq'::regclass);


--
-- TOC entry 5003 (class 2604 OID 28794)
-- Name: student_health id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.student_health ALTER COLUMN id SET DEFAULT nextval('public.student_health_id_seq'::regclass);


--
-- TOC entry 5005 (class 2604 OID 28795)
-- Name: student_vaccinations id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.student_vaccinations ALTER COLUMN id SET DEFAULT nextval('public.student_vaccinations_id_seq'::regclass);


--
-- TOC entry 5007 (class 2604 OID 28796)
-- Name: students id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.students ALTER COLUMN id SET DEFAULT nextval('public.students_id_seq'::regclass);


--
-- TOC entry 5009 (class 2604 OID 28797)
-- Name: subject_evaluation_results id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.subject_evaluation_results ALTER COLUMN id SET DEFAULT nextval('public.subject_evaluation_results_id_seq'::regclass);


--
-- TOC entry 5011 (class 2604 OID 28798)
-- Name: subject_sections id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.subject_sections ALTER COLUMN id SET DEFAULT nextval('public.subject_sections_id_seq'::regclass);


--
-- TOC entry 5012 (class 2604 OID 28799)
-- Name: subjects id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.subjects ALTER COLUMN id SET DEFAULT nextval('public.subjects_id_seq'::regclass);


--
-- TOC entry 5013 (class 2604 OID 28800)
-- Name: teacher_advisors id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.teacher_advisors ALTER COLUMN id SET DEFAULT nextval('public.teacher_advisors_id_seq'::regclass);


--
-- TOC entry 5015 (class 2604 OID 28801)
-- Name: teacher_attendance id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.teacher_attendance ALTER COLUMN id SET DEFAULT nextval('public.teacher_attendance_id_seq'::regclass);


--
-- TOC entry 5017 (class 2604 OID 28802)
-- Name: teacher_calendar id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.teacher_calendar ALTER COLUMN id SET DEFAULT nextval('public.teacher_calendar_id_seq'::regclass);


--
-- TOC entry 5019 (class 2604 OID 28803)
-- Name: teacher_homeroom id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.teacher_homeroom ALTER COLUMN id SET DEFAULT nextval('public.teacher_homeroom_id_seq'::regclass);


--
-- TOC entry 5020 (class 2604 OID 28804)
-- Name: teachers id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.teachers ALTER COLUMN id SET DEFAULT nextval('public.teachers_id_seq'::regclass);


--
-- TOC entry 5278 (class 0 OID 28465)
-- Dependencies: 220
-- Data for Name: advisor_evaluation_results; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.advisor_evaluation_results (id, student_id, teacher_id, topic, score, year, semester, created_at) FROM stdin;
16	56	1	ความตั้งใจในการเรียน	5	2568	1	2026-02-05 21:34:44.777557
17	56	1	ความร่วมมือและการทำงานเป็นทีม	5	2568	1	2026-02-05 21:34:44.789124
18	56	1	ความรับผิดชอบ	5	2568	1	2026-02-05 21:34:44.789465
19	56	1	มารยาทและการเคารพกติกา	5	2568	1	2026-02-05 21:34:44.789801
20	56	1	วินัยและการตรงต่อเวลา	5	2568	1	2026-02-05 21:34:44.790122
26	2	1	ความตั้งใจในการเรียน	5	2568	1	2026-02-10 21:49:36.469243
27	2	1	ความร่วมมือและการทำงานเป็นทีม	5	2568	1	2026-02-10 21:49:36.474069
28	2	1	ความรับผิดชอบ	5	2568	1	2026-02-10 21:49:36.475936
29	2	1	มารยาทและการเคารพกติกา	5	2568	1	2026-02-10 21:49:36.477152
30	2	1	วินัยและการตรงต่อเวลา	5	2568	1	2026-02-10 21:49:36.478363
\.


--
-- TOC entry 5280 (class 0 OID 28476)
-- Dependencies: 222
-- Data for Name: attendance; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.attendance (id, student_id, section_id, date, status) FROM stdin;
\.


--
-- TOC entry 5343 (class 0 OID 30581)
-- Dependencies: 285
-- Data for Name: classroom_master; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.classroom_master (id, class_level, room, created_at) FROM stdin;
1	ม.1	2	2026-02-13 22:53:17.156138
2	ม.3	2	2026-02-13 23:21:43.144743
3	ม.3	4	2026-02-13 23:21:43.144743
4	ม.2	3	2026-02-13 23:21:43.144743
5	ม.1	1	2026-02-13 23:21:43.144743
6	ม.4	2	2026-02-13 23:21:43.144743
7	ม.5	2	2026-02-13 23:21:43.144743
8	ม.6	3	2026-02-13 23:21:43.144743
9	ม.3	5	2026-02-13 23:21:43.144743
10	ม.3	3	2026-02-13 23:21:43.144743
11	ม.2	2	2026-02-13 23:21:43.144743
12	ม.2	4	2026-02-13 23:21:43.144743
13	ม.1	5	2026-02-13 23:21:43.144743
14	ม.4	3	2026-02-13 23:21:43.144743
15	ม.1	4	2026-02-13 23:21:43.144743
16	ม.6	1	2026-02-13 23:21:43.144743
17	ม.2	5	2026-02-13 23:21:43.144743
18	ม.5	3	2026-02-13 23:21:43.144743
19	ม.4	1	2026-02-13 23:21:43.144743
20	ม.6	2	2026-02-13 23:21:43.144743
21	ม.5	1	2026-02-13 23:21:43.144743
22	ม.2	1	2026-02-13 23:21:43.144743
23	ม.3	1	2026-02-13 23:21:43.144743
25	ม.1	3	2026-02-13 23:21:43.144743
\.


--
-- TOC entry 5282 (class 0 OID 28481)
-- Dependencies: 224
-- Data for Name: competency_feedback; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.competency_feedback (id, student_id, section_id, year, semester, feedback, created_at) FROM stdin;
2	2	1	2568	1	test	2026-02-13 18:23:33.856902
3	63	130	2568	1	สอนเก่งมาก	2026-02-18 01:11:33.671762
\.


--
-- TOC entry 5284 (class 0 OID 28492)
-- Dependencies: 226
-- Data for Name: competency_results; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.competency_results (id, student_id, name, score, year, semester, section_id) FROM stdin;
1	1	การสื่อสาร	4	2568	1	\N
2	1	การคิดวิเคราะห์	3	2568	1	\N
3	5	ครูมีการเตรียมการสอน และเข้าสอนตรงเวลา	5	2568	1	\N
4	5	อธิบายเนื้อหาได้ชัดเจน ยกตัวอย่างเข้าใจง่าย	5	2568	1	\N
5	5	ใช้สื่อการสอนได้เหมาะสม	5	2568	1	\N
7	5	ให้คำแนะนำ/ช่วยเหลือเมื่อมีปัญหา	5	2568	1	\N
8	5	ตรวจงานและให้ผลย้อนกลับอย่างเหมาะสม	5	2568	1	\N
6	5	โอโย	5	2568	1	\N
34	2	ครูมีการเตรียมการสอน และเข้าสอนตรงเวลา	5	2568	1	\N
35	2	อธิบายเนื้อหาได้ชัดเจน ยกตัวอย่างเข้าใจง่าย	5	2568	1	\N
36	2	ใช้สื่อการสอนได้เหมาะสม	5	2568	1	\N
37	2	เปิดโอกาสให้นักเรียนถาม/แสดงความคิดเห็น	5	2568	1	\N
38	2	ให้คำแนะนำ/ช่วยเหลือเมื่อมีปัญหา	5	2568	1	\N
39	2	ตรวจงานและให้ผลย้อนกลับอย่างเหมาะสม	5	2568	1	\N
58	2	การคิดวิเคราะห์	3	2568	1	6
59	2	การสื่อสาร	4	2568	1	6
60	2	ครูมีการเตรียมการสอน และเข้าสอนตรงเวลา	3	2568	1	6
61	2	ใช้สื่อการสอนได้เหมาะสม	3	2568	1	6
62	2	ตรวจงานและให้ผลย้อนกลับอย่างเหมาะสม	3	2568	1	6
63	2	เปิดโอกาสให้นักเรียนถาม/แสดงความคิดเห็น	2	2568	1	6
64	2	ให้คำแนะนำ/ช่วยเหลือเมื่อมีปัญหา	4	2568	1	6
65	2	อธิบายเนื้อหาได้ชัดเจน ยกตัวอย่างเข้าใจง่าย	3	2568	1	6
66	2	โอโย	5	2568	1	6
76	2	การคิดวิเคราะห์	5	2568	1	1
77	2	การสื่อสาร	4	2568	1	1
78	2	ครูมีการเตรียมการสอน และเข้าสอนตรงเวลา	4	2568	1	1
79	2	ใช้สื่อการสอนได้เหมาะสม	5	2568	1	1
80	2	ตรวจงานและให้ผลย้อนกลับอย่างเหมาะสม	5	2568	1	1
81	2	เปิดโอกาสให้นักเรียนถาม/แสดงความคิดเห็น	5	2568	1	1
82	2	ให้คำแนะนำ/ช่วยเหลือเมื่อมีปัญหา	5	2568	1	1
83	2	อธิบายเนื้อหาได้ชัดเจน ยกตัวอย่างเข้าใจง่าย	5	2568	1	1
84	2	โอโย	4	2568	1	1
85	63	การคิดวิเคราะห์	5	2568	1	130
86	63	การสื่อสาร	5	2568	1	130
87	63	ครูมีการเตรียมการสอน และเข้าสอนตรงเวลา	5	2568	1	130
88	63	ใช้สื่อการสอนได้เหมาะสม	5	2568	1	130
89	63	ตรวจงานและให้ผลย้อนกลับอย่างเหมาะสม	5	2568	1	130
90	63	เปิดโอกาสให้นักเรียนถาม/แสดงความคิดเห็น	5	2568	1	130
91	63	ให้คำแนะนำ/ช่วยเหลือเมื่อมีปัญหา	5	2568	1	130
92	63	อธิบายเนื้อหาได้ชัดเจน ยกตัวอย่างเข้าใจง่าย	5	2568	1	130
93	63	โอโย	5	2568	1	130
\.


--
-- TOC entry 5286 (class 0 OID 28500)
-- Dependencies: 228
-- Data for Name: competency_topics; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.competency_topics (id, name, year, semester, order_index, avg_score, created_at) FROM stdin;
1	การคิดวิเคราะห์	2568	1	1	\N	2026-02-09 23:51:16.349905
2	การสื่อสาร	2568	1	2	\N	2026-02-09 23:51:16.349905
3	ครูมีการเตรียมการสอน และเข้าสอนตรงเวลา	2568	1	3	\N	2026-02-09 23:51:16.349905
4	ใช้สื่อการสอนได้เหมาะสม	2568	1	4	\N	2026-02-09 23:51:16.349905
5	ตรวจงานและให้ผลย้อนกลับอย่างเหมาะสม	2568	1	5	\N	2026-02-09 23:51:16.349905
6	เปิดโอกาสให้นักเรียนถาม/แสดงความคิดเห็น	2568	1	6	\N	2026-02-09 23:51:16.349905
7	ให้คำแนะนำ/ช่วยเหลือเมื่อมีปัญหา	2568	1	7	\N	2026-02-09 23:51:16.349905
8	อธิบายเนื้อหาได้ชัดเจน ยกตัวอย่างเข้าใจง่าย	2568	1	8	\N	2026-02-09 23:51:16.349905
9	โอโย	2568	1	9	\N	2026-02-09 23:51:16.349905
\.


--
-- TOC entry 5288 (class 0 OID 28512)
-- Dependencies: 230
-- Data for Name: conduct_logs; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.conduct_logs (id, student_id, log_date, event, point) FROM stdin;
1	1	2026-02-01	ช่วยงานโรงเรียน	5
2	1	2026-02-02	มาสาย	-2
3	2	2026-02-01	ร่วมกิจกรรม	3
\.


--
-- TOC entry 5290 (class 0 OID 28522)
-- Dependencies: 232
-- Data for Name: directors; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.directors (id, director_code, first_name, last_name, password_hash, photo_url, created_at) FROM stdin;
1	D001	ผอ	โรงเรียน	$2a$06$zJbki7Y5mqXnFlub4JPcAeRLM/9XtDkT4IF5oOKOr0mSS1w.Ka/bu	\N	2026-02-03 05:27:37.298159
\.


--
-- TOC entry 5292 (class 0 OID 28532)
-- Dependencies: 234
-- Data for Name: duty_teachers; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.duty_teachers (id, week_start, teacher_id, created_at) FROM stdin;
3	2026-02-02	2	2026-02-08 20:30:54.065612
4	2026-02-02	7	2026-02-08 21:13:57.846114
5	2026-02-09	9	2026-02-15 17:09:44.633209
6	2026-02-09	1	2026-02-15 17:09:49.712072
8	2026-02-09	2	2026-02-15 17:09:56.839412
\.


--
-- TOC entry 5294 (class 0 OID 28540)
-- Dependencies: 236
-- Data for Name: exam_schedule; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.exam_schedule (id, section_id, exam_type, exam_date, time_range, room) FROM stdin;
13	193	midterm	2026-02-18	09:00-11:00	1112
\.


--
-- TOC entry 5296 (class 0 OID 28545)
-- Dependencies: 238
-- Data for Name: finance_records; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.finance_records (id, title, category, amount, type, record_date, note, created_at) FROM stdin;
2	ค่าเทอม ภาคเรียนที่ 1	รายรับค่าเล่าเรียน	15000.00	รายรับ	2026-05-10	นักเรียนระดับมัธยมศึกษาปีที่ 1	2026-02-10 23:10:46.839137
3	ค่าเทอม ภาคเรียนที่ 1	รายรับค่าเล่าเรียน	18000.00	รายรับ	2026-05-11	นักเรียนระดับมัธยมศึกษาปีที่ 3	2026-02-10 23:10:46.839137
4	เงินสนับสนุนจากภาครัฐ	เงินอุดหนุน	250000.00	รายรับ	2026-04-01	เงินอุดหนุนประจำปีการศึกษา	2026-02-10 23:10:46.839137
9	รายได้จากกิจกรรมกีฬาสี	รายได้กิจกรรม	12500.00	รายรับ	2026-02-05	จำหน่ายของที่ระลึก	2026-02-10 23:10:46.839137
11	รายได้จากการบริจาค	เงินบริจาค	50000.00	รายรับ	2026-03-01	ผู้ปกครองและศิษย์เก่า	2026-02-10 23:10:46.839137
5	ค่าซื้ออุปกรณ์การเรียน	ค่าใช้จ่ายอุปกรณ์	32000.00	รายจ่าย	2026-03-15	หนังสือเรียนและอุปกรณ์การสอน	2026-02-10 23:10:46.839137
6	ค่าซ่อมแซมอาคารเรียน	ค่าบำรุงรักษา	45000.00	รายจ่าย	2026-02-20	ซ่อมหลังคาอาคารเรียน	2026-02-10 23:10:46.839137
7	ค่าไฟฟ้า เดือนมกราคม	ค่าสาธารณูปโภค	18750.00	รายจ่าย	2026-01-31	ค่าไฟฟ้าอาคารเรียนทั้งหมด	2026-02-10 23:10:46.839137
8	ค่าน้ำประปา เดือนมกราคม	ค่าสาธารณูปโภค	6240.00	รายจ่าย	2026-01-31	ค่าน้ำประปา	2026-02-10 23:10:46.839137
10	ค่าจ้างครูอัตราจ้าง	เงินเดือนและค่าจ้าง	28000.00	รายจ่าย	2026-02-28	ค่าจ้างครูอัตราจ้างประจำเดือน	2026-02-10 23:10:46.839137
1	ค่าเทอม ภาคเรียนที่ 1	รายรับค่าเล่าเรียน	16000.00	รายรับ	2026-05-10	นักเรียนระดับมัธยมศึกษาปีที่ 2	2026-02-10 23:10:46.839137
\.


--
-- TOC entry 5298 (class 0 OID 28558)
-- Dependencies: 240
-- Data for Name: grade_thresholds; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.grade_thresholds (id, section_id, a, b_plus, b, c_plus, c, d_plus, d, f) FROM stdin;
37	6	80	75	70	65	60	55	50	30
407	575	80	75	70	65	60	55	50	30
316	100	80	75	70	65	60	55	50	30
410	87	80	75	70	65	60	55	50	30
310	77	80	75	70	65	60	55	50	30
251	5	80	75	70	65	60	55	50	40
323	52	80	75	70	65	60	55	50	30
321	99	80	75	70	65	60	55	50	30
325	323	80	75	70	65	60	55	50	30
329	412	80	75	70	65	60	55	50	30
332	7	80	75	70	65	60	55	50	30
334	371	80	75	70	65	60	55	50	30
335	393	80	75	70	65	60	55	50	30
336	199	80	75	70	65	60	55	50	30
341	397	80	75	70	65	60	55	50	30
338	71	80	75	70	65	60	55	50	30
344	86	80	75	70	65	60	55	50	30
409	105	80	75	70	65	60	55	50	30
340	255	80	75	70	65	60	55	50	30
12	102	80	75	70	65	60	55	50	30
265	349	80	70	70	65	60	55	50	30
352	427	80	75	70	65	60	55	50	30
180	348	80	75	70	65	60	55	50	30
354	81	80	75	70	65	60	55	50	30
301	406	80	75	70	65	60	55	50	30
282	274	80	75	70	65	60	55	50	30
297	343	80	75	70	65	60	55	50	30
300	415	80	75	70	65	60	55	50	30
306	67	80	75	70	65	60	55	50	30
1	4	80	75	70	65	60	55	50	30
307	78	80	75	70	65	60	55	50	30
285	337	80	75	70	65	60	55	50	30
357	260	80	75	70	65	60	55	50	30
358	367	80	75	70	65	60	55	50	30
359	338	80	75	70	65	60	55	50	30
361	68	80	75	70	65	60	55	50	30
356	76	80	75	70	65	60	55	50	30
365	271	80	75	70	65	60	55	50	30
421	234	80	75	70	65	60	55	50	30
367	80	80	75	70	65	60	55	50	30
422	339	80	75	70	65	60	55	50	30
364	404	80	75	70	65	60	55	50	30
372	326	80	75	70	65	60	55	50	30
373	315	80	75	70	65	60	55	50	30
375	351	80	75	70	65	60	55	50	30
374	433	80	75	70	65	60	55	50	30
377	438	80	75	70	65	60	55	50	30
378	620	80	75	70	65	60	55	50	30
380	458	80	75	70	65	60	55	50	30
381	466	80	75	70	65	60	55	50	30
382	45	80	75	70	65	60	55	50	30
383	606	80	75	70	65	60	55	50	30
384	485	80	75	70	65	60	55	50	30
385	690	80	75	70	65	60	55	50	30
386	22	80	75	70	65	60	55	50	30
388	269	80	75	70	65	60	55	50	30
423	122	80	75	70	65	60	55	50	30
390	359	80	75	70	65	60	55	50	30
424	446	80	75	70	65	60	55	50	30
425	500	80	75	70	65	60	55	50	30
426	669	80	75	70	65	60	55	50	30
393	121	80	75	70	65	60	55	50	30
398	287	80	75	70	65	60	55	50	30
400	357	80	75	70	65	60	55	50	30
405	676	80	75	70	65	60	55	50	30
428	535	80	75	70	65	60	55	50	30
434	237	80	75	70	65	60	55	50	30
435	447	80	75	70	65	60	55	50	30
402	501	80	75	70	65	60	55	50	30
437	441	80	75	70	65	60	55	50	30
438	507	80	75	70	65	60	55	50	30
417	153	80	75	70	65	60	55	50	49
418	290	80	75	70	65	60	55	50	30
411	15	80	75	70	65	60	55	50	30
445	139	80	75	70	65	60	55	50	30
446	241	80	75	70	65	60	55	50	30
447	469	80	75	70	65	60	55	50	30
449	239	80	75	70	65	60	55	50	30
448	481	80	75	70	65	60	55	50	30
451	442	80	75	70	65	60	55	50	30
452	2	80	75	70	65	60	55	50	30
455	202	80	75	70	65	60	55	50	30
\.


--
-- TOC entry 5300 (class 0 OID 28579)
-- Dependencies: 242
-- Data for Name: grades; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.grades (id, student_id, section_id, total_score, grade) FROM stdin;
2	2	1	3800	A
3	3	1	4700	A
1	1	1	4200	A
18	134	102	6010	B
19	140	102	740	A
20	150	102	840	A
21	155	102	730	A
22	162	102	670	A
23	165	102	830	A
24	169	102	620	A
25	178	102	800	A
26	191	102	880	A
27	196	102	760	A
28	199	102	900	A
29	208	102	970	A
30	5	102	870	A
49	14	348	74	B
50	17	348	68	C+
51	20	348	83	A
79	30	406	82	A
80	201	406	84	A
69	2	274	79	B+
70	3	274	73	B
71	4	274	81	A
74	14	343	77	B+
75	17	343	89	A
76	20	343	73	B
77	30	415	80	A
78	201	415	79	B+
81	2	67	78	B+
82	3	67	69	C+
83	1	67	61	C
84	13	67	64	C
5	134	4	75	B+
6	140	4	64	C
8	155	4	8	F
7	150	4	85	A
10	165	4	9	F
9	162	4	81	A
12	178	4	6	F
11	169	4	68	C+
13	191	4	79	B+
14	196	4	80	A
15	199	4	63	C
16	208	4	59	D+
48	4	4	74	B
17	5	4	75	B+
45	2	4	75	B+
47	3	4	68	C+
85	134	67	79	B+
86	140	67	69	C+
87	150	67	71	B
88	162	67	80	A
89	169	67	64	C
90	191	67	65	C+
52	5	5	74	B
53	2	5	73	B
54	3	5	62	C
55	1	5	71	B
56	134	5	71	B
57	140	5	76	B+
58	150	5	67	C+
59	162	5	60	C
60	169	5	65	C+
61	191	5	73	B
62	196	5	69	C+
95	14	78	81	A
96	17	78	77	B+
97	20	78	73	B
98	119	78	81	A
36	155	6	97	A
99	130	78	61	C
38	165	6	79	B+
100	141	78	70	B
40	178	6	81	A
101	142	78	72	B
102	144	78	73	B
103	205	78	67	C+
72	30	337	84	A
63	199	5	47	F
64	208	5	80	A
65	4	5	75	B+
91	196	67	57	D+
92	199	67	70	B
73	201	337	78	B+
93	208	67	68	C+
94	4	67	92	A
110	124	77	83	A
111	135	77	82	A
112	147	77	82	A
31	2	6	78	B+
104	3	6	80	A
105	11	6	85	A
32	132	6	78	B+
33	134	6	69	C+
34	140	6	68	C+
113	157	77	72	B
114	161	77	82	A
66	14	349	76	A
67	17	349	74	F
68	20	349	81	F
115	185	77	71	B
116	198	77	84	A
118	14	100	83	A
119	17	100	77	B+
120	20	100	75	B+
117	201	77	74	B
35	150	6	76	B+
37	162	6	76	B+
39	169	6	76	B+
41	191	6	77	B+
42	196	6	81	A
43	199	6	73	B
44	208	6	66	C+
106	4	6	67	C+
122	3	99	69	C+
123	4	99	73	B
136	14	323	78	B+
107	30	77	79	B+
108	120	77	75	B+
109	123	77	78	B+
137	17	323	85	A
138	20	323	87	A
121	2	99	83	A
139	30	412	79	B+
140	201	412	89	A
126	134	52	77	B+
127	140	52	89	A
128	150	52	85	A
129	162	52	77	B+
130	169	52	82	A
131	191	52	79	B+
132	196	52	80	A
133	199	52	78	B+
134	208	52	86	A
135	4	52	87	A
46	11	4	86	A
125	3	52	82	A
141	134	7	70	B
142	140	7	85	A
143	150	7	64	C
144	162	7	86	A
145	169	7	71	B
146	191	7	80	A
147	196	7	68	C+
148	199	7	78	B+
149	208	7	77	B+
150	14	371	94	A
151	17	371	82	A
152	20	371	80	A
153	30	393	90	A
154	201	393	84	A
155	2	199	83	A
156	3	199	85	A
157	1	199	75	B+
158	13	199	68	C+
159	4	199	70	B
259	84	45	72	B
260	85	45	77	B+
261	117	45	73	B
262	122	45	76	B+
171	30	397	82	A
172	201	397	79	B+
160	14	71	76	B+
161	17	71	64	C
162	20	71	82	A
163	112	71	74	B
164	133	71	73	B
165	182	71	79	B+
166	197	71	80	A
167	206	71	91	A
173	43	86	0	F
174	44	86	0	F
175	45	86	0	F
176	112	86	67	C+
177	133	86	69	C+
178	182	86	67	C+
179	197	86	68	C+
180	206	86	79	B+
184	14	255	86	A
185	17	255	79	B+
186	20	255	82	A
168	2	255	84	A
169	3	255	86	A
170	4	255	77	B+
187	2	102	84	A
188	3	102	86	A
189	4	102	77	B+
181	14	102	86	A
182	17	102	79	B+
183	20	102	82	A
190	30	427	91	A
191	201	427	80	A
192	2	81	83	A
193	3	81	79	B+
194	13	81	72	B
195	127	81	76	B+
196	137	81	67	C+
197	148	81	73	B
198	168	81	73	B
199	176	81	83	A
200	181	81	89	A
201	188	81	86	A
202	193	81	80	A
203	4	81	83	A
209	2	260	65	C+
210	3	260	83	A
211	4	260	70	B
212	14	367	74	B
213	17	367	77	B+
214	20	367	83	A
215	14	338	85	A
216	17	338	73	B
217	20	338	76	B+
218	30	68	81	A
219	151	68	78	B+
220	166	68	78	B+
221	183	68	88	A
222	201	68	87	A
204	30	76	81	A
205	110	76	82	A
206	118	76	77	B+
207	143	76	68	C+
208	201	76	70	B
225	2	271	85	A
226	3	271	82	A
227	4	271	78	B+
263	138	45	84	A
264	174	45	68	C+
265	177	45	74	B
266	184	45	77	B+
267	203	45	81	A
268	178	606	78	B+
228	14	80	71	B
229	17	80	81	A
230	20	80	83	A
231	109	80	83	A
232	131	80	81	A
233	163	80	78	B+
234	171	80	79	B+
235	175	80	78	B+
236	189	80	84	A
237	207	80	76	B+
269	179	606	82	A
270	180	606	79	B+
223	30	404	80	A
224	201	404	78	B+
238	93	326	86	A
239	95	326	89	A
240	97	326	81	A
241	93	315	79	B+
242	95	315	83	A
243	97	315	86	A
247	103	351	69	C+
248	104	351	54	D
249	107	351	91	A
244	103	433	81	A
245	104	433	79	B+
246	107	433	84	A
250	155	438	85	A
251	156	438	81	A
252	178	620	88	A
253	179	620	84	A
254	180	620	84	A
255	155	458	73	B
256	156	458	75	B+
257	129	466	86	A
258	83	45	83	A
271	155	485	79	B+
272	156	485	84	A
273	137	690	82	A
274	2	22	82	A
275	3	22	76	B+
276	134	22	80	A
277	140	22	83	A
278	150	22	82	A
279	162	22	58	D+
280	169	22	61	C
281	191	22	49	F
282	196	22	62	C
283	199	22	74	B
284	208	22	72	B
285	4	22	80	A
286	73	269	75	B+
287	74	269	79	B+
288	75	269	88	A
290	84	359	79	B+
291	85	359	85	A
289	83	359	84	A
292	63	121	83	A
293	64	121	82	A
294	65	121	79	B+
295	93	287	86	A
296	95	287	88	A
297	97	287	85	A
299	104	357	76	B+
298	103	357	87	A
303	137	676	74	B
304	129	575	86	A
308	73	87	0	F
309	74	87	0	F
310	75	87	0	F
311	152	87	91	A
312	173	87	88	A
313	186	87	81	A
314	187	87	96	A
325	63	153	87	A
326	64	153	86	A
327	65	153	81	A
328	70	153	47	F
329	200	153	69	C+
330	73	290	83	A
331	74	290	78	B+
332	75	290	85	A
315	83	15	81	A
316	84	15	86	A
317	85	15	88	A
318	117	15	87	A
319	122	15	83	A
320	138	15	87	A
321	174	15	79	B+
305	64	105	73	B
306	70	105	81	A
307	200	105	78	B+
322	177	15	72	B
323	184	15	71	B
324	203	15	66	C+
378	9	2	81	A
333	93	234	75	B+
334	95	234	75	B+
335	97	234	78	B+
336	103	339	86	A
337	104	339	83	A
338	107	339	80	A
339	33	122	65	C+
340	34	122	74	B
341	37	122	81	A
342	113	446	90	A
343	114	446	84	A
344	115	446	77	B+
345	116	446	83	A
346	129	500	82	A
347	137	669	85	A
348	148	535	82	A
349	149	535	81	A
358	63	139	59	D+
359	64	139	54	D
360	65	139	78	B+
361	70	139	59	D+
362	200	139	51	D
363	93	241	92	A
364	95	241	87	A
365	97	241	90	A
366	129	469	76	B+
370	93	239	89	A
371	95	239	89	A
372	97	239	83	A
367	113	481	96	A
368	114	481	77	B+
369	115	481	69	C+
373	103	442	84	A
374	104	442	83	A
379	10	2	99	A
382	16	2	84	A
383	19	2	72	B
384	22	2	100	A
385	23	2	90	A
350	93	237	81	A
351	95	237	80	A
352	97	237	82	A
353	155	447	88	A
354	156	447	78	B+
300	113	501	85	A
301	114	501	92	A
302	115	501	84	A
355	155	441	78	B+
356	156	441	77	B+
357	129	507	84	A
375	107	442	46	F
386	26	2	91	A
387	27	2	71	B
388	28	2	88	A
389	32	2	91	A
390	38	2	72	B
391	39	2	72	B
392	40	2	100	A
393	42	2	93	A
394	43	2	88	A
395	46	2	62	C
396	47	2	76	B+
397	49	2	94	A
398	52	2	72	B
399	53	2	75	B+
400	57	2	76	B+
401	59	2	90	A
402	60	2	81	A
403	71	2	84	A
404	76	2	76	B+
405	77	2	62	C
406	78	2	65	C+
407	80	2	61	C
408	81	2	90	A
409	88	2	77	B+
410	89	2	72	B
411	90	2	100	A
412	91	2	98	A
413	92	2	87	A
414	94	2	87	A
415	96	2	60	C
416	99	2	74	B
417	100	2	87	A
418	102	2	87	A
419	108	2	72	B
420	134	2	96	A
421	140	2	98	A
422	150	2	77	B+
423	162	2	87	A
424	169	2	72	B
425	191	2	77	B+
426	196	2	71	B
427	199	2	84	A
428	208	2	60	C
429	4	2	0	F
430	2	202	0	F
124	2	52	87	A
376	2	2	68	C+
377	3	2	72	B
380	12	2	87	A
381	15	2	81	A
\.


--
-- TOC entry 5302 (class 0 OID 28586)
-- Dependencies: 244
-- Data for Name: health_records; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.health_records (id, student_id, weight, height, blood_pressure, blood_type, allergies, chronic_illness, updated_at, vaccinations, vision_left, vision_right) FROM stdin;
3	3	53	150	92/80	O	\N	\N	2025-10-26 03:39:14.418853	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "Tdap", "ไข้หวัดใหญ่", "โควิด-19"]	20/20	20/25
4	4	99	185	110/55	A	\N	\N	2025-11-02 00:38:53.641167	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "Tdap"]	20/30	20/25
5	5	64	179	119/73	O	\N	\N	2025-11-21 22:49:54.948748	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่", "โควิด-19"]	20/20	20/25
6	6	67	182	116/70	B	\N	\N	2025-12-23 21:33:22.081249	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่", "โควิด-19"]	20/25	20/20
7	7	73	171	115/78	O	\N	\N	2025-11-07 09:09:46.20858	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่"]	20/25	20/25
9	9	81	172	95/61	A	\N	\N	2025-12-06 05:45:48.131927	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่", "โควิด-19"]	20/20	20/25
10	10	62	179	100/60	A	\N	\N	2025-12-11 02:50:21.763456	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "Tdap", "ไข้หวัดใหญ่"]	20/20	20/20
11	11	53	142	100/79	B	แพ้ไรฝุ่น	\N	2025-11-28 03:16:03.665934	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "Tdap", "ไข้หวัดใหญ่", "โควิด-19"]	20/25	20/30
12	12	67	157	100/58	B	\N	\N	2026-01-14 02:08:19.290239	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่", "โควิด-19"]	20/20	20/20
13	13	61	167	122/64	B	แพ้อากาศ (ภูมิแพ้จมูก)	\N	2025-12-06 17:10:58.976733	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "Tdap", "ไข้หวัดใหญ่", "โควิด-19"]	20/20	20/20
14	14	49	164	115/70	O	แพ้อากาศ (ภูมิแพ้จมูก)	\N	2025-12-29 02:41:29.791647	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่"]	20/25	20/20
15	15	66	143	106/76	O	แพ้อากาศ (ภูมิแพ้จมูก)	\N	2025-12-26 01:15:28.510986	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่"]	20/20	20/20
16	16	49	159	105/73	B	\N	หอบหืด (ชนิดไม่รุนแรง)	2026-01-08 09:17:46.956123	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "โควิด-19"]	20/25	20/20
17	17	68	175	106/64	B	แพ้ไรฝุ่น	\N	2025-12-27 13:28:27.929617	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่", "โควิด-19"]	20/20	20/20
18	18	60	160	119/77	O	\N	\N	2025-11-12 18:10:55.660077	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "Tdap", "ไข้หวัดใหญ่"]	20/20	20/20
19	19	62	160	105/63	O	\N	\N	2025-11-18 08:15:59.601981	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่", "โควิด-19"]	20/25	20/25
20	20	56	147	117/62	B	แพ้อากาศ (ภูมิแพ้จมูก)	\N	2025-12-10 16:59:32.963962	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "โควิด-19"]	20/20	20/20
21	21	63	169	120/78	O	\N	\N	2026-02-02 13:01:44.023478	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่", "โควิด-19"]	20/20	20/25
22	22	62	161	108/63	B	แพ้ไรฝุ่น	\N	2026-01-14 04:55:02.632666	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่"]	20/20	20/20
23	23	66	177	125/68	O	แพ้อากาศ (ภูมิแพ้จมูก)	\N	2025-12-12 01:41:13.481439	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่"]	20/25	20/25
24	24	56	159	108/78	O	แพ้อากาศ (ภูมิแพ้จมูก)	\N	2026-02-01 17:31:20.728067	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่", "โควิด-19"]	20/20	20/20
25	25	68	178	96/59	O	\N	\N	2026-02-07 16:34:45.229837	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "โควิด-19"]	20/20	20/25
26	26	69	184	109/79	A	\N	\N	2025-12-19 16:20:27.852313	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "ไข้หวัดใหญ่", "โควิด-19"]	20/25	20/25
8	8	1	1	90/69	O	แพ้อากาศ (ภูมิแพ้จมูก)		2026-02-18 16:42:11.387209	[]	20/40	20/20
1	1	65	176	106/71	B			2026-02-18 17:23:31.761457	[{"date": "12/11/2569", "name": "ไข้เลือดออก", "status": "ได้รับเรียบร้อย"}]	20/25	20/20
27	27	68	148	114/71	B	\N	\N	2025-11-08 01:54:02.841947	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่", "โควิด-19"]	20/25	20/25
28	28	55	137	103/60	O	\N	\N	2026-01-04 02:22:42.249591	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "ไข้หวัดใหญ่", "โควิด-19"]	20/30	20/20
29	29	77	165	106/55	O	\N	\N	2025-11-29 08:24:26.676114	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่"]	20/20	20/20
30	30	71	185	104/66	B	\N	\N	2025-11-10 17:47:13.087535	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่"]	20/20	20/20
31	31	70	181	122/66	B	\N	หอบหืด (ชนิดไม่รุนแรง)	2025-10-17 15:01:47.305578	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "Tdap", "ไข้หวัดใหญ่", "โควิด-19"]	20/25	20/25
32	32	53	181	98/67	A	\N	\N	2025-12-19 19:58:51.535657	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "ไข้หวัดใหญ่"]	20/20	20/25
33	33	56	184	104/57	O	แพ้อากาศ (ภูมิแพ้จมูก)	\N	2026-02-10 14:02:44.895963	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "โควิด-19"]	20/20	20/25
34	34	68	176	104/80	B	\N	\N	2025-11-15 07:41:16.134199	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "ไข้หวัดใหญ่", "โควิด-19"]	20/25	20/25
35	35	75	158	100/59	B	\N	\N	2026-02-03 15:50:34.436332	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "โควิด-19"]	20/30	20/30
36	36	82	178	103/69	AB	\N	\N	2026-01-15 13:28:08.504476	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "ไข้หวัดใหญ่", "โควิด-19"]	20/20	20/20
37	37	59	154	106/60	AB	\N	\N	2026-01-19 01:05:23.365771	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่", "โควิด-19"]	20/20	20/25
38	38	63	138	124/60	B	แพ้อากาศ (ภูมิแพ้จมูก)	\N	2026-01-02 18:52:08.518794	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "Tdap", "ไข้หวัดใหญ่"]	20/20	20/20
39	39	42	139	121/76	B	\N	หอบหืด (ชนิดไม่รุนแรง)	2025-10-17 07:05:17.177841	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่", "โควิด-19"]	20/25	20/25
40	40	45	155	125/80	O	\N	\N	2025-10-20 21:32:01.039833	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "โควิด-19"]	20/25	20/30
41	41	76	172	103/73	B	\N	\N	2025-12-26 18:38:09.27742	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่", "โควิด-19"]	20/20	20/25
42	42	56	147	123/59	O	\N	\N	2025-11-30 00:30:07.344303	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "Tdap"]	20/25	20/25
43	43	59	146	118/61	O	\N	\N	2025-12-29 03:07:57.29109	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "โควิด-19"]	20/20	20/20
44	44	64	165	90/70	A	\N	\N	2026-01-24 17:31:13.37746	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "Tdap"]	20/25	20/25
45	45	65	184	119/74	B	แพ้อากาศ (ภูมิแพ้จมูก)	\N	2025-11-03 21:52:30.914587	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่", "โควิด-19"]	20/20	20/20
46	46	51	141	117/73	B	\N	\N	2025-10-19 21:29:16.484439	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "Tdap"]	20/20	20/25
47	47	48	156	121/70	B	\N	\N	2025-11-09 04:29:13.375343	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่", "โควิด-19"]	20/25	20/20
48	48	54	152	124/66	A	\N	\N	2026-01-06 22:58:54.77651	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "Tdap", "ไข้หวัดใหญ่", "โควิด-19"]	20/20	20/30
49	49	71	189	105/68	A	\N	\N	2026-01-31 04:15:59.195135	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "ไข้หวัดใหญ่", "โควิด-19"]	20/20	20/25
50	50	61	163	95/78	O	\N	หอบหืด (ชนิดไม่รุนแรง)	2026-01-26 10:48:08.30529	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "ไข้หวัดใหญ่", "โควิด-19"]	20/20	20/25
51	51	66	167	123/65	O	\N	\N	2026-02-02 23:36:32.833314	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "ไข้หวัดใหญ่", "โควิด-19"]	20/25	20/20
52	52	72	159	109/55	O	แพ้ไรฝุ่น	\N	2025-10-26 11:27:59.745554	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่", "โควิด-19"]	20/25	20/20
106	106	64	184	106/61	O	\N	\N	2025-12-28 11:36:24.833567	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่", "โควิด-19"]	20/20	20/20
53	53	71	186	119/78	B	แพ้อากาศ (ภูมิแพ้จมูก)	\N	2025-10-31 20:01:13.950916	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "Tdap", "ไข้หวัดใหญ่", "โควิด-19"]	20/20	20/20
54	54	66	144	102/73	B	\N	\N	2026-01-15 06:21:58.769533	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "โควิด-19"]	20/20	20/20
55	55	51	137	95/76	O	แพ้อากาศ (ภูมิแพ้จมูก)	\N	2026-01-15 14:26:31.215062	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่", "โควิด-19"]	20/25	20/20
56	56	58	161	111/56	O	\N	\N	2025-11-09 00:55:30.421679	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "Tdap", "โควิด-19"]	20/20	20/25
57	57	53	143	105/69	A	\N	\N	2026-01-22 21:25:04.728803	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "โควิด-19"]	20/20	20/20
58	58	84	181	92/67	O	\N	\N	2025-11-16 03:13:15.22539	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่"]	20/20	20/25
59	59	65	183	95/78	O	\N	\N	2026-01-30 02:25:36.749617	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่"]	20/20	20/30
60	60	72	164	121/69	O	แพ้ไรฝุ่น	\N	2025-11-16 14:15:49.908772	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่", "โควิด-19"]	20/20	20/20
61	61	54	144	115/65	A	\N	\N	2025-11-17 08:51:52.411246	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่", "โควิด-19"]	20/25	20/20
62	62	64	171	109/78	B	\N	\N	2025-11-03 02:41:55.18557	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่", "โควิด-19"]	20/25	20/20
63	63	61	167	103/77	A	แพ้อากาศ (ภูมิแพ้จมูก)	\N	2026-02-01 17:23:59.752859	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่", "โควิด-19"]	20/20	20/20
64	64	55	185	100/55	O	\N	\N	2026-02-02 12:39:12.40204	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "โควิด-19"]	20/25	20/25
65	65	60	169	108/76	B	แพ้อากาศ (ภูมิแพ้จมูก)	\N	2026-01-28 04:06:18.696738	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "ไข้หวัดใหญ่"]	20/25	20/25
66	66	67	138	90/77	B	\N	หอบหืด (ชนิดไม่รุนแรง)	2025-12-20 20:48:21.543906	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่", "โควิด-19"]	20/25	20/25
67	67	43	146	108/80	B	\N	\N	2026-01-25 14:43:08.087436	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "ไข้หวัดใหญ่"]	20/20	20/20
68	68	71	159	117/59	O	\N	หอบหืด (ชนิดไม่รุนแรง)	2025-12-04 17:38:32.709354	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "Tdap", "โควิด-19"]	20/25	20/25
69	69	61	174	120/66	A	\N	\N	2025-12-14 21:23:05.249653	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่", "โควิด-19"]	20/25	20/20
70	70	55	146	90/63	O	\N	\N	2025-11-22 13:24:31.394257	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่", "โควิด-19"]	20/30	20/25
71	71	64	180	90/72	B	แพ้อากาศ (ภูมิแพ้จมูก)	\N	2026-01-31 22:47:37.571049	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "Tdap", "โควิด-19"]	20/20	20/20
72	72	78	178	120/78	B	\N	\N	2025-11-24 09:43:40.216535	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่", "โควิด-19"]	20/20	20/25
73	73	62	137	105/77	B	\N	\N	2026-01-12 03:38:35.464542	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่"]	20/20	20/40
74	74	64	162	114/59	O	\N	\N	2026-02-06 18:33:49.453448	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่"]	20/20	20/25
75	75	66	175	119/76	A	\N	\N	2026-01-01 06:07:39.478891	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่", "โควิด-19"]	20/20	20/20
76	76	57	150	102/78	B	\N	หอบหืด (ชนิดไม่รุนแรง)	2025-11-25 16:03:53.636558	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่", "โควิด-19"]	20/25	20/20
77	77	69	178	101/70	B	แพ้ไรฝุ่น	\N	2025-10-25 07:03:49.179129	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่", "โควิด-19"]	20/25	20/25
78	78	60	171	103/77	B	\N	\N	2025-10-24 03:24:16.277429	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "โควิด-19"]	20/20	20/20
79	79	55	143	95/61	O	แพ้อากาศ (ภูมิแพ้จมูก)	\N	2025-12-28 07:08:32.9789	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่", "โควิด-19"]	20/30	20/20
80	80	56	159	102/67	B	\N	\N	2025-12-23 00:14:41.143382	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่", "โควิด-19"]	20/25	20/20
81	81	54	143	104/71	B	\N	\N	2025-12-25 12:34:27.852059	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "โควิด-19"]	20/20	20/25
82	82	68	181	111/70	O	\N	\N	2026-01-24 00:28:35.451011	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่"]	20/25	20/25
83	83	48	155	124/78	O	แพ้อากาศ (ภูมิแพ้จมูก)	\N	2025-10-27 11:24:15.727726	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่"]	20/20	20/20
84	84	73	176	117/59	B	\N	\N	2025-12-27 22:45:26.66171	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "Tdap", "ไข้หวัดใหญ่", "โควิด-19"]	20/25	20/20
85	85	63	157	119/63	B	\N	\N	2026-01-05 17:52:25.327718	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่", "โควิด-19"]	20/20	20/20
86	86	45	152	107/69	B	\N	\N	2026-01-04 21:43:31.939435	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่"]	20/25	20/25
87	87	67	180	120/61	B	\N	หอบหืด (ชนิดไม่รุนแรง)	2025-12-27 22:41:41.258537	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่", "โควิด-19"]	20/20	20/25
88	88	78	166	103/58	O	\N	\N	2025-11-26 10:27:29.418293	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่"]	20/25	20/25
89	89	57	158	110/72	O	\N	\N	2026-01-01 07:45:06.440914	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่"]	20/25	20/25
90	90	46	150	98/70	B	\N	\N	2025-11-08 17:42:21.283961	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่", "โควิด-19"]	20/20	20/25
91	91	60	154	98/72	O	แพ้อากาศ (ภูมิแพ้จมูก)	\N	2025-12-25 07:19:03.532649	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่", "โควิด-19"]	20/20	20/20
92	92	70	188	102/78	A	\N	\N	2025-11-07 16:58:03.387535	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "ไข้หวัดใหญ่"]	20/25	20/30
93	93	60	171	122/59	B	\N	\N	2026-01-10 03:44:34.738023	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "โควิด-19"]	20/20	20/20
94	94	70	161	104/71	A	\N	\N	2025-10-20 11:39:12.950282	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "โควิด-19"]	20/20	20/20
95	95	67	179	113/59	O	\N	\N	2026-02-07 09:30:55.933393	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "Tdap", "ไข้หวัดใหญ่", "โควิด-19"]	20/25	20/20
96	96	63	164	110/56	B	\N	\N	2025-12-13 06:05:20.461033	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่", "โควิด-19"]	20/20	20/20
97	97	59	171	124/60	B	\N	\N	2025-11-18 22:20:26.719155	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่", "โควิด-19"]	20/20	20/20
98	98	70	182	122/66	O	\N	\N	2025-12-26 05:30:18.175	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "Tdap", "โควิด-19"]	20/20	20/20
99	99	65	150	112/78	B	\N	\N	2026-01-03 21:13:49.85271	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่", "โควิด-19"]	20/30	20/20
100	100	68	135	102/55	O	\N	\N	2025-10-31 10:59:32.915995	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่", "โควิด-19"]	20/25	20/20
101	101	51	136	100/73	B	\N	\N	2025-10-16 13:22:04.474902	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap"]	20/25	20/20
102	102	49	135	99/68	O	\N	\N	2026-01-24 16:51:46.51121	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่", "โควิด-19"]	20/25	20/25
103	103	61	165	100/62	O	\N	\N	2026-01-20 10:27:29.996386	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่", "โควิด-19"]	20/20	20/25
104	104	59	155	98/70	B	\N	\N	2025-12-24 04:14:01.458683	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่", "โควิด-19"]	20/20	20/20
105	105	98	181	96/73	O	\N	\N	2025-10-30 06:01:00.117253	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่", "โควิด-19"]	20/25	20/20
107	107	64	181	103/68	O	แพ้อากาศ (ภูมิแพ้จมูก)	\N	2025-10-27 20:04:25.048113	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "ไข้หวัดใหญ่", "โควิด-19"]	20/25	20/20
108	108	62	163	97/66	A	\N	\N	2025-11-05 11:17:55.682617	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "ไข้หวัดใหญ่"]	20/30	20/25
109	109	51	141	120/74	B	\N	\N	2025-10-18 17:23:11.892769	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่", "โควิด-19"]	20/30	20/25
110	110	71	183	97/57	B	\N	\N	2025-11-28 03:35:01.688463	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่", "โควิด-19"]	20/20	20/25
111	111	52	172	106/55	O	แพ้อากาศ (ภูมิแพ้จมูก)	หอบหืด (ชนิดไม่รุนแรง)	2025-12-04 01:17:27.476738	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่"]	20/20	20/20
112	112	52	137	122/57	B	\N	\N	2025-12-29 13:18:12.309309	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่", "โควิด-19"]	20/20	20/20
113	113	68	177	121/63	O	\N	\N	2025-12-16 09:31:21.533602	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่", "โควิด-19"]	20/20	20/30
114	114	58	150	121/67	B	\N	\N	2025-11-26 07:46:47.647921	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "Tdap", "โควิด-19"]	20/25	20/20
115	115	43	147	125/66	B	แพ้อากาศ (ภูมิแพ้จมูก)	หอบหืด (ชนิดไม่รุนแรง)	2025-10-16 17:43:57.562781	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่", "โควิด-19"]	20/20	20/25
116	116	60	160	90/69	O	\N	\N	2025-12-24 15:47:29.185558	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap"]	20/20	20/20
117	117	55	140	93/58	A	แพ้อากาศ (ภูมิแพ้จมูก)	\N	2025-12-08 08:34:20.279576	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "Tdap", "ไข้หวัดใหญ่"]	20/25	20/20
118	118	75	158	110/80	O	\N	\N	2026-01-30 17:53:04.992109	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่", "โควิด-19"]	20/25	20/25
119	119	66	170	114/72	O	\N	\N	2025-11-01 18:54:31.098493	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่", "โควิด-19"]	20/20	20/20
120	120	78	169	102/58	B	\N	\N	2026-01-02 08:06:00.850582	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่", "โควิด-19"]	20/20	20/25
121	121	55	143	123/71	B	\N	\N	2026-01-30 01:17:52.335934	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "Tdap", "ไข้หวัดใหญ่", "โควิด-19"]	20/20	20/25
122	122	60	150	125/56	A	\N	\N	2026-02-08 11:25:47.099943	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่", "โควิด-19"]	20/20	20/25
123	123	95	179	118/77	B	\N	\N	2026-01-08 09:50:08.039868	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่"]	20/20	20/20
124	124	61	151	115/71	B	\N	\N	2025-12-13 00:07:07.026752	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "ไข้หวัดใหญ่", "โควิด-19"]	20/20	20/25
125	125	65	164	97/76	O	\N	\N	2025-11-30 10:08:02.554315	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap"]	20/25	20/20
126	126	77	162	91/68	A	\N	\N	2026-01-10 23:44:28.235978	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่", "โควิด-19"]	20/20	20/20
127	127	45	142	104/69	B	\N	\N	2025-12-26 10:34:56.952618	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่", "โควิด-19"]	20/25	20/20
128	128	54	137	99/66	O	แพ้อากาศ (ภูมิแพ้จมูก)	\N	2026-02-01 09:35:05.344047	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "ไข้หวัดใหญ่", "โควิด-19"]	20/30	20/25
129	129	88	190	125/65	O	\N	\N	2026-01-19 00:04:21.626781	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่", "โควิด-19"]	20/25	20/20
130	130	61	161	119/62	O	แพ้อากาศ (ภูมิแพ้จมูก)	\N	2025-12-04 09:14:46.141358	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่"]	20/25	20/20
131	131	57	139	115/57	B	\N	\N	2026-02-03 13:52:21.81389	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่", "โควิด-19"]	20/20	20/25
132	132	64	180	123/70	B	\N	\N	2026-01-01 02:23:23.261071	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่"]	20/25	20/20
133	133	68	181	123/70	O	\N	หอบหืด (ชนิดไม่รุนแรง)	2026-02-08 04:45:51.004743	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "โควิด-19"]	20/20	20/20
134	134	43	141	92/76	O	แพ้อากาศ (ภูมิแพ้จมูก)	หอบหืด (ชนิดไม่รุนแรง)	2026-02-07 23:56:45.478501	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่"]	20/20	20/20
135	135	58	166	104/58	O	\N	\N	2025-12-05 00:28:57.185358	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap"]	20/20	20/20
136	136	67	179	109/80	B	\N	\N	2025-11-03 17:24:06.080021	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "Tdap", "ไข้หวัดใหญ่", "โควิด-19"]	20/20	20/20
137	137	69	145	122/78	O	\N	\N	2025-10-20 00:08:28.666964	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "ไข้หวัดใหญ่", "โควิด-19"]	20/25	20/20
138	138	80	142	112/73	O	\N	\N	2025-12-14 21:11:12.380652	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่", "โควิด-19"]	20/30	20/20
139	139	66	176	90/77	B	\N	\N	2026-01-24 21:22:59.104401	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่", "โควิด-19"]	20/20	20/30
140	140	65	167	124/67	B	\N	\N	2025-12-02 01:36:02.415529	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่", "โควิด-19"]	20/20	20/20
141	141	70	158	111/80	B	\N	\N	2025-12-22 19:56:16.379345	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่", "โควิด-19"]	20/30	20/25
142	142	58	141	107/79	B	\N	\N	2025-11-26 21:00:18.275637	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่"]	20/20	20/20
143	143	66	169	119/75	O	\N	หอบหืด (ชนิดไม่รุนแรง)	2025-10-18 05:07:37.186781	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่"]	20/20	20/30
144	144	64	163	96/75	O	\N	\N	2026-01-20 06:20:47.119967	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "Tdap", "ไข้หวัดใหญ่", "โควิด-19"]	20/25	20/25
145	145	62	173	93/70	O	\N	\N	2026-01-17 04:20:55.125874	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่"]	20/20	20/25
146	146	53	135	97/63	O	\N	\N	2025-10-19 08:26:07.891195	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่", "โควิด-19"]	20/25	20/20
147	147	64	181	122/57	O	แพ้อากาศ (ภูมิแพ้จมูก)	\N	2025-12-04 00:43:11.924098	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap"]	20/25	20/20
148	148	65	185	91/80	O	\N	\N	2025-11-29 15:53:44.765621	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "Tdap", "ไข้หวัดใหญ่"]	20/25	20/20
149	149	56	158	99/60	B	\N	\N	2025-11-18 19:30:10.179157	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่", "โควิด-19"]	20/20	20/25
150	150	64	139	108/60	O	แพ้อากาศ (ภูมิแพ้จมูก)	\N	2025-11-08 11:41:52.067239	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "โควิด-19"]	20/20	20/20
151	151	55	155	97/79	B	แพ้อากาศ (ภูมิแพ้จมูก)	\N	2025-10-31 14:36:51.364846	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่"]	20/20	20/25
152	152	60	163	101/76	O	แพ้อากาศ (ภูมิแพ้จมูก)	\N	2026-01-04 18:45:01.116897	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่"]	20/25	20/20
153	153	57	140	93/72	O	แพ้อากาศ (ภูมิแพ้จมูก)	\N	2026-01-20 05:04:16.457932	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "Tdap", "โควิด-19"]	20/20	20/20
154	154	68	181	105/79	B	\N	\N	2026-01-08 14:29:37.796175	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่", "โควิด-19"]	20/30	20/20
155	155	68	176	94/65	B	\N	\N	2025-10-19 00:11:02.41061	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "โควิด-19"]	20/20	20/20
156	156	81	151	125/62	O	\N	\N	2025-11-05 22:53:09.355773	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "ไข้หวัดใหญ่", "โควิด-19"]	20/25	20/20
157	157	64	161	117/55	A	\N	\N	2025-12-08 00:47:31.042496	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่"]	20/30	20/20
158	158	54	182	112/78	O	\N	\N	2025-11-22 17:05:46.259117	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่"]	20/20	20/20
159	159	68	180	95/59	A	\N	\N	2026-01-04 09:42:30.794394	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่"]	20/25	20/25
160	160	57	141	104/74	O	แพ้อากาศ (ภูมิแพ้จมูก)	\N	2025-11-20 18:28:53.275554	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap"]	20/20	20/30
161	161	58	161	125/76	A	\N	\N	2025-10-25 18:35:18.657848	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่", "โควิด-19"]	20/20	20/30
162	162	62	175	92/75	O	\N	\N	2026-01-29 19:21:43.158492	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "โควิด-19"]	20/25	20/20
163	163	52	142	115/57	O	\N	\N	2025-11-09 07:02:05.430801	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่", "โควิด-19"]	20/25	20/20
164	164	52	144	125/63	A	\N	\N	2025-11-08 23:44:16.517163	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่", "โควิด-19"]	20/25	20/20
165	165	63	181	103/59	B	แพ้อากาศ (ภูมิแพ้จมูก)	\N	2026-01-27 18:39:34.408405	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่"]	20/20	20/30
166	166	69	158	108/66	O	\N	\N	2026-01-09 23:52:25.889424	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "Tdap", "โควิด-19"]	20/30	20/20
167	167	48	157	109/78	B	\N	\N	2025-10-24 16:47:09.520403	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่", "โควิด-19"]	20/20	20/20
168	168	65	169	105/62	O	แพ้อากาศ (ภูมิแพ้จมูก)	\N	2026-01-03 08:49:49.07854	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่"]	20/25	20/40
169	169	60	171	120/69	A	\N	\N	2025-12-16 08:59:46.911056	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "โควิด-19"]	20/20	20/25
170	170	51	143	95/72	AB	\N	\N	2025-12-11 03:00:18.726557	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "Tdap", "ไข้หวัดใหญ่", "โควิด-19"]	20/20	20/20
171	171	77	184	91/74	A	\N	\N	2025-11-03 13:25:17.630207	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "ไข้หวัดใหญ่"]	20/20	20/20
172	172	81	174	100/77	A	แพ้อากาศ (ภูมิแพ้จมูก)	\N	2026-02-09 09:41:21.314202	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "Tdap", "ไข้หวัดใหญ่", "โควิด-19"]	20/30	20/20
173	173	60	166	102/80	O	แพ้อากาศ (ภูมิแพ้จมูก)	\N	2026-01-12 03:45:01.150961	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "Tdap", "ไข้หวัดใหญ่", "โควิด-19"]	20/20	20/20
174	174	53	141	114/72	B	\N	\N	2026-01-10 04:14:37.633563	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่"]	20/30	20/25
175	175	61	162	104/76	B	\N	\N	2025-11-12 18:17:38.018271	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่", "โควิด-19"]	20/30	20/20
176	176	49	137	124/78	B	\N	\N	2025-10-15 21:21:01.077774	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "โควิด-19"]	20/20	20/30
177	177	65	173	122/59	B	แพ้ไรฝุ่น	\N	2025-11-15 08:58:55.675345	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่", "โควิด-19"]	20/25	20/25
178	178	72	186	112/61	B	\N	หอบหืด (ชนิดไม่รุนแรง)	2025-10-20 21:58:57.904938	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "Tdap", "ไข้หวัดใหญ่"]	20/20	20/20
179	179	66	176	92/69	B	\N	หอบหืด (ชนิดไม่รุนแรง)	2026-01-09 00:16:11.18931	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่", "โควิด-19"]	20/20	20/25
180	180	56	158	112/65	B	\N	\N	2025-12-07 02:53:42.121662	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่"]	20/20	20/20
181	181	67	183	115/75	O	\N	\N	2025-10-30 20:33:34.091201	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "Tdap", "โควิด-19"]	20/20	20/20
182	182	56	138	99/59	A	\N	\N	2026-01-04 00:18:43.150473	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่", "โควิด-19"]	20/20	20/25
183	183	61	162	105/70	B	\N	\N	2026-02-11 11:17:47.7845	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap"]	20/20	20/20
184	184	49	136	123/66	B	\N	\N	2026-02-02 09:53:55.290904	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่", "โควิด-19"]	20/20	20/30
185	185	50	141	114/71	O	\N	\N	2025-11-30 05:59:33.911056	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "ไข้หวัดใหญ่"]	20/20	20/25
186	186	70	184	121/78	O	แพ้อากาศ (ภูมิแพ้จมูก)	\N	2025-11-25 06:32:55.205632	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "Tdap", "ไข้หวัดใหญ่", "โควิด-19"]	20/25	20/20
187	187	61	151	109/78	A	\N	\N	2025-11-25 00:58:25.50806	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap"]	20/20	20/20
188	188	56	151	124/63	B	แพ้อากาศ (ภูมิแพ้จมูก)	\N	2026-02-01 13:43:24.563329	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่", "โควิด-19"]	20/20	20/20
189	189	66	180	97/65	O	แพ้อากาศ (ภูมิแพ้จมูก)	\N	2026-01-25 11:04:00.965147	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่", "โควิด-19"]	20/20	20/25
190	190	70	189	103/61	B	\N	หอบหืด (ชนิดไม่รุนแรง)	2025-11-07 15:49:10.314159	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ"]	20/25	20/20
191	191	71	154	97/61	O	แพ้อากาศ (ภูมิแพ้จมูก)	\N	2025-12-06 17:28:05.389511	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่", "โควิด-19"]	20/20	20/40
192	192	71	191	108/60	O	\N	\N	2025-11-12 20:14:27.517169	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap"]	20/30	20/20
193	193	67	171	119/63	B	\N	\N	2025-11-27 00:01:51.025429	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "โควิด-19"]	20/25	20/25
194	194	62	170	125/63	O	\N	\N	2025-12-23 18:28:13.530496	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่", "โควิด-19"]	20/25	20/20
195	195	65	150	95/56	B	\N	\N	2025-10-28 09:51:08.795769	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "โควิด-19"]	20/30	20/20
196	196	80	176	103/59	O	\N	\N	2026-01-06 00:07:26.161687	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "Tdap", "โควิด-19"]	20/25	20/25
197	197	63	179	121/72	B	\N	\N	2026-01-03 21:53:24.158495	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่", "โควิด-19"]	20/25	20/25
198	198	61	157	113/78	O	\N	\N	2026-02-06 16:25:23.057103	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "ไข้หวัดใหญ่"]	20/20	20/25
199	199	44	143	116/76	A	\N	\N	2025-11-26 12:17:39.187477	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "โควิด-19"]	20/20	20/20
200	200	44	140	113/60	A	\N	\N	2026-01-23 23:47:17.095331	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่", "โควิด-19"]	20/30	20/30
201	201	50	137	112/63	O	\N	\N	2025-12-03 14:33:47.756954	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่"]	20/20	20/30
202	202	70	185	107/77	B	\N	\N	2025-10-29 04:43:51.846947	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "โควิด-19"]	20/20	20/20
203	203	42	136	102/80	O	\N	\N	2026-01-08 20:41:25.972517	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "Tdap"]	20/25	20/20
204	204	57	146	91/74	B	แพ้อากาศ (ภูมิแพ้จมูก)	\N	2025-12-09 00:09:10.72331	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่", "โควิด-19"]	20/20	20/20
205	205	64	175	116/62	A	\N	\N	2025-11-14 12:03:30.675347	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่", "โควิด-19"]	20/25	20/30
206	206	56	155	123/67	AB	\N	\N	2025-12-30 11:08:54.820998	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap"]	20/20	20/30
207	207	54	136	105/72	A	แพ้อากาศ (ภูมิแพ้จมูก)	\N	2025-10-28 08:08:15.56051	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "HPV", "Tdap", "ไข้หวัดใหญ่"]	20/20	20/20
208	208	54	146	90/73	B	แพ้ไรฝุ่น	\N	2026-01-30 17:33:45.346692	["BCG", "ตับอักเสบบี", "MMR", "คอตีบ-บาดทะยัก-ไอกรน", "โปลิโอ", "Tdap", "โควิด-19"]	20/20	20/20
2	2	80	173	117/63	A		ภูมิแพ้กรุงเทพ\nแพ้ใจเธอ	2026-02-18 19:25:21.773484	[{"date": "12 กรกฏาคม 2568", "name": "HPV", "status": "ฉีดแล้ว"}, {"date": "2 ธันวาคม 2568", "name": "ไข้หวัดใหญ่", "status": "ฉีดแล้ว"}, {"date": "12/02/2568", "name": "covic", "status": "ได้รับเรียบร้อย"}]	20/25	20/20
\.


--
-- TOC entry 5304 (class 0 OID 28595)
-- Dependencies: 246
-- Data for Name: projects; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.projects (id, name, year, semester, objective, department, budget_total, budget_used, quantity_target, quantity_actual, quality_score, kpi_score, created_at) FROM stdin;
1	asd	2568	1	asd	asd	123123.00	123.00	123	123	123	123	2026-02-08 21:36:32.18141
2	โครงการพัฒนาห้องคอมพิวเตอร์	2568	1	ปรับปรุงอุปกรณ์และระบบเครือข่ายในห้องคอมฯ	เทคโนโลยีสารสนเทศ	250000.00	50000.00	30	5	70	65	2026-02-11 01:04:41.359228
3	โครงการปรับปรุงห้องสมุด	2568	1	เพิ่มหนังสือและปรับปรุงพื้นที่การเรียนรู้	ห้องสมุด	180000.00	40000.00	500	120	75	70	2026-02-11 01:04:41.359228
4	โครงการพัฒนาสื่อการสอน	2568	1	จัดทำสื่อการสอนและสื่อดิจิทัลสำหรับครู	วิชาการ	120000.00	20000.00	60	10	72	68	2026-02-11 01:07:10.453855
5	โครงการอบรมครูด้านเทคโนโลยี	2568	1	อบรมการใช้เครื่องมือดิจิทัลเพื่อการสอน	บุคลากร	90000.00	15000.00	40	8	78	74	2026-02-11 01:07:10.453855
6	โครงการส่งเสริมสุขภาพนักเรียน	2568	1	รณรงค์สุขภาพและตรวจสุขภาพประจำปี	อนามัยโรงเรียน	80000.00	12000.00	300	60	80	76	2026-02-11 01:07:10.453855
7	โครงการติวเข้มปลายภาค	2568	2	ยกระดับผลสัมฤทธิ์ปลายภาคด้วยการติวและทำแบบฝึก	วิชาการ	60000.00	12000.00	12	3	78	74	2026-02-11 01:13:13.764848
8	โครงการปรับปรุงห้องพยาบาล	2568	2	ปรับปรุงอุปกรณ์และเวชภัณฑ์ให้พร้อมบริการ	อนามัยโรงเรียน	70000.00	18000.00	25	7	80	76	2026-02-11 01:13:13.764848
9	โครงการพัฒนาระบบทะเบียนออนไลน์	2568	2	พัฒนาระบบทะเบียน/เอกสารออนไลน์เพื่อลดงานเอกสาร	เทคโนโลยีสารสนเทศ	150000.00	35000.00	5	1	75	71	2026-02-11 01:13:13.764848
10	โครงการปรับปรุงห้องเรียนอัจฉริยะ	2567	1	ติดตั้งอุปกรณ์การสอนและจอแสดงผลในห้องเรียน	วิชาการ	200000.00	45000.00	10	2	74	70	2026-02-11 01:13:13.764848
11	โครงการส่งเสริมการอ่าน	2567	1	จัดกิจกรรมรักการอ่านและเพิ่มสื่อการอ่าน	ห้องสมุด	50000.00	9000.00	20	5	77	73	2026-02-11 01:13:13.764848
12	โครงการพัฒนาครูที่ปรึกษา	2567	2	อบรมครูที่ปรึกษาเพื่อดูแลช่วยเหลือนักเรียน	บุคลากร	65000.00	14000.00	30	8	79	75	2026-02-11 01:13:13.764848
13	โครงการค่ายวิทยาศาสตร์	2567	2	จัดค่ายวิทยาศาสตร์เสริมทักษะการทดลองและการคิดวิเคราะห์	กลุ่มสาระวิทยาศาสตร์	120000.00	25000.00	3	1	76	72	2026-02-11 01:13:13.764848
14	โครงการปรับปรุงสนามเด็กเล่น	2566	1	ซ่อมแซมและปรับปรุงพื้นที่กิจกรรมให้ปลอดภัย	กิจการนักเรียน	90000.00	20000.00	8	2	73	69	2026-02-11 01:13:13.764848
15	โครงการพัฒนาระบบเสียงตามสาย	2566	1	ปรับปรุงระบบเสียงเพื่อการสื่อสารภายในโรงเรียน	อาคารสถานที่	110000.00	30000.00	12	4	74	70	2026-02-11 01:13:13.764848
16	โครงการอบรมป้องกันภัยออนไลน์	2566	2	ให้ความรู้เรื่องความปลอดภัยไซเบอร์และการใช้สื่ออย่างเหมาะสม	เทคโนโลยีสารสนเทศ	55000.00	10000.00	6	2	78	74	2026-02-11 01:13:13.764848
17	โครงการยกระดับห้องปฏิบัติการภาษา	2566	2	ปรับปรุงอุปกรณ์ห้องภาษาเพื่อฝึกทักษะการฟังพูด	ภาษาต่างประเทศ	160000.00	42000.00	20	6	75	71	2026-02-11 01:13:13.764848
\.


--
-- TOC entry 5306 (class 0 OID 28610)
-- Dependencies: 248
-- Data for Name: registrations; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.registrations (id, student_id, section_id, year, semester, created_at, status) FROM stdin;
1168	37	179	2568	1	2026-02-16 23:50:58.349778	registered
1198	64	698	2568	1	2026-02-16 23:59:09.462837	registered
1199	64	697	2568	1	2026-02-16 23:59:09.462837	registered
15	5	4	2568	1	2026-02-04 11:43:41.995579	cart
17	5	5	2568	1	2026-02-04 11:43:41.995579	cart
18	9	2	2568	1	2026-02-04 11:43:41.995579	cart
19	10	2	2568	1	2026-02-04 11:43:41.995579	cart
21	12	2	2568	1	2026-02-04 11:43:41.995579	cart
24	15	2	2568	1	2026-02-04 11:43:41.995579	cart
25	16	2	2568	1	2026-02-04 11:43:41.995579	cart
27	18	1	2568	1	2026-02-04 11:43:41.995579	cart
28	19	2	2568	1	2026-02-04 11:43:41.995579	cart
30	21	1	2568	1	2026-02-04 11:43:41.995579	cart
31	22	2	2568	1	2026-02-04 11:43:41.995579	cart
32	23	2	2568	1	2026-02-04 11:43:41.995579	cart
33	24	1	2568	1	2026-02-04 11:43:41.995579	cart
34	25	1	2568	1	2026-02-04 11:43:41.995579	cart
35	26	2	2568	1	2026-02-04 11:43:41.995579	cart
36	27	2	2568	1	2026-02-04 11:43:41.995579	cart
37	28	2	2568	1	2026-02-04 11:43:41.995579	cart
38	29	1	2568	1	2026-02-04 11:43:41.995579	cart
40	31	1	2568	1	2026-02-04 11:43:41.995579	cart
41	32	2	2568	1	2026-02-04 11:43:41.995579	cart
44	35	1	2568	1	2026-02-04 11:43:41.995579	cart
45	36	1	2568	1	2026-02-04 11:43:41.995579	cart
47	38	2	2568	1	2026-02-04 11:43:41.995579	cart
48	39	2	2568	1	2026-02-04 11:43:41.995579	cart
49	40	2	2568	1	2026-02-04 11:43:41.995579	cart
50	41	1	2568	1	2026-02-04 11:43:41.995579	cart
51	42	2	2568	1	2026-02-04 11:43:41.995579	cart
55	46	2	2568	1	2026-02-04 11:43:41.995579	cart
56	47	2	2568	1	2026-02-04 11:43:41.995579	cart
57	48	1	2568	1	2026-02-04 11:43:41.995579	cart
58	49	2	2568	1	2026-02-04 11:43:41.995579	cart
59	50	1	2568	1	2026-02-04 11:43:41.995579	cart
60	51	1	2568	1	2026-02-04 11:43:41.995579	cart
61	52	2	2568	1	2026-02-04 11:43:41.995579	cart
62	53	2	2568	1	2026-02-04 11:43:41.995579	cart
63	54	1	2568	1	2026-02-04 11:43:41.995579	cart
66	57	2	2568	1	2026-02-04 11:43:41.995579	cart
67	58	1	2568	1	2026-02-04 11:43:41.995579	cart
68	59	2	2568	1	2026-02-04 11:43:41.995579	cart
69	60	2	2568	1	2026-02-04 11:43:41.995579	cart
70	61	1	2568	1	2026-02-04 11:43:41.995579	cart
71	62	1	2568	1	2026-02-04 11:43:41.995579	cart
75	66	1	2568	1	2026-02-04 11:43:41.995579	cart
76	67	1	2568	1	2026-02-04 11:43:41.995579	cart
77	68	1	2568	1	2026-02-04 11:43:41.995579	cart
78	69	1	2568	1	2026-02-04 11:43:41.995579	cart
80	71	2	2568	1	2026-02-04 11:43:41.995579	cart
81	72	1	2568	1	2026-02-04 11:43:41.995579	cart
85	76	2	2568	1	2026-02-04 11:43:41.995579	cart
86	77	2	2568	1	2026-02-04 11:43:41.995579	cart
87	78	2	2568	1	2026-02-04 11:43:41.995579	cart
88	79	1	2568	1	2026-02-04 11:43:41.995579	cart
89	80	2	2568	1	2026-02-04 11:43:41.995579	cart
90	81	2	2568	1	2026-02-04 11:43:41.995579	cart
91	82	1	2568	1	2026-02-04 11:43:41.995579	cart
1722	45	525	2568	1	2026-02-17 01:12:44.318923	registered
95	86	1	2568	1	2026-02-04 11:43:41.995579	cart
96	87	1	2568	1	2026-02-04 11:43:41.995579	cart
97	88	2	2568	1	2026-02-04 11:43:41.995579	cart
98	89	2	2568	1	2026-02-04 11:43:41.995579	cart
99	90	2	2568	1	2026-02-04 11:43:41.995579	cart
100	91	2	2568	1	2026-02-04 11:43:41.995579	cart
101	92	2	2568	1	2026-02-04 11:43:41.995579	cart
1723	45	558	2568	1	2026-02-17 01:12:44.318923	registered
103	94	2	2568	1	2026-02-04 11:43:41.995579	cart
1724	45	552	2568	1	2026-02-17 01:12:53.770932	registered
105	96	2	2568	1	2026-02-04 11:43:41.995579	cart
1725	45	627	2568	1	2026-02-17 01:12:53.770932	registered
107	98	1	2568	1	2026-02-04 11:43:41.995579	cart
108	99	2	2568	1	2026-02-04 11:43:41.995579	cart
109	100	2	2568	1	2026-02-04 11:43:41.995579	cart
110	101	1	2568	1	2026-02-04 11:43:41.995579	cart
111	102	2	2568	1	2026-02-04 11:43:41.995579	cart
114	105	1	2568	1	2026-02-04 11:43:41.995579	cart
115	106	1	2568	1	2026-02-04 11:43:41.995579	cart
2378	149	526	2568	1	2026-02-18 01:31:39.455545	registered
117	108	2	2568	1	2026-02-04 11:43:41.995579	cart
2379	149	600	2568	1	2026-02-18 01:31:39.455545	registered
119	109	80	2568	1	2026-02-04 11:43:41.995579	cart
2380	149	535	2568	1	2026-02-18 01:31:46.112004	registered
2381	149	564	2568	1	2026-02-18 01:31:46.112004	registered
2382	149	543	2568	1	2026-02-18 01:31:50.379309	registered
125	110	76	2568	1	2026-02-04 11:43:41.995579	cart
2383	149	586	2568	1	2026-02-18 01:31:50.379309	registered
2384	149	551	2568	1	2026-02-18 01:31:56.996514	registered
1726	45	628	2568	1	2026-02-17 01:12:53.770932	registered
2385	149	530	2568	1	2026-02-18 01:32:01.770848	registered
2386	149	582	2568	1	2026-02-18 01:32:01.770848	registered
2387	149	593	2568	1	2026-02-18 01:32:06.79087	registered
52	43	2	2568	1	2026-02-04 11:43:41.995579	registered
2388	149	557	2568	1	2026-02-18 01:32:14.746635	registered
2389	149	587	2568	1	2026-02-18 01:32:28.171906	registered
2467	200	105	2568	1	2026-02-18 02:51:20.198652	registered
131	111	79	2568	1	2026-02-04 11:43:41.995579	cart
2399	149	555	2568	1	2026-02-18 01:34:59.13843	registered
136	112	86	2568	1	2026-02-04 11:43:41.995579	cart
137	112	71	2568	1	2026-02-04 11:43:41.995579	cart
1169	37	151	2568	1	2026-02-16 23:51:19.810192	registered
1170	37	156	2568	1	2026-02-16 23:51:19.810192	registered
1200	37	699	2568	1	2026-02-17 00:02:19.068301	registered
166	117	90	2568	1	2026-02-04 11:43:41.995579	cart
167	117	75	2568	1	2026-02-04 11:43:41.995579	cart
169	117	45	2568	1	2026-02-04 11:43:41.995579	cart
170	117	30	2568	1	2026-02-04 11:43:41.995579	cart
171	117	15	2568	1	2026-02-04 11:43:41.995579	cart
173	118	76	2568	1	2026-02-04 11:43:41.995579	cart
179	119	78	2568	1	2026-02-04 11:43:41.995579	cart
185	120	77	2568	1	2026-02-04 11:43:41.995579	cart
191	121	74	2568	1	2026-02-04 11:43:41.995579	cart
2468	200	153	2568	1	2026-02-18 02:53:16.933024	registered
196	122	90	2568	1	2026-02-04 11:43:41.995579	cart
197	122	75	2568	1	2026-02-04 11:43:41.995579	cart
2469	200	154	2568	1	2026-02-18 02:53:16.933024	registered
199	122	45	2568	1	2026-02-04 11:43:41.995579	cart
200	122	30	2568	1	2026-02-04 11:43:41.995579	cart
201	122	15	2568	1	2026-02-04 11:43:41.995579	cart
2470	200	175	2568	1	2026-02-18 02:53:18.739384	registered
203	123	77	2568	1	2026-02-04 11:43:41.995579	cart
2471	200	173	2568	1	2026-02-18 02:53:20.901483	registered
2472	200	171	2568	1	2026-02-18 02:53:22.334195	registered
2473	200	114	2568	1	2026-02-18 02:53:28.453624	registered
209	124	77	2568	1	2026-02-04 11:43:41.995579	cart
215	125	74	2568	1	2026-02-04 11:43:41.995579	cart
2477	200	150	2568	1	2026-02-18 02:53:30.250288	registered
2478	200	159	2568	1	2026-02-18 02:53:30.250288	registered
2479	200	119	2568	1	2026-02-18 02:53:31.232027	registered
221	126	73	2568	1	2026-02-04 11:43:41.995579	cart
2480	200	121	2568	1	2026-02-18 02:53:31.232027	registered
2481	200	142	2568	1	2026-02-18 02:53:36.730254	registered
227	127	81	2568	1	2026-02-04 11:43:41.995579	cart
2482	200	130	2568	1	2026-02-18 02:53:37.741192	registered
2483	200	146	2568	1	2026-02-18 02:53:37.741192	registered
2484	200	194	2568	1	2026-02-18 02:53:37.741192	registered
1226	65	124	2568	1	2026-02-17 00:14:04.106675	registered
1227	65	126	2568	1	2026-02-17 00:14:04.106675	registered
1228	65	193	2568	1	2026-02-17 00:14:04.106675	registered
1229	65	130	2568	1	2026-02-17 00:14:15.053412	registered
2485	200	138	2568	1	2026-02-18 02:53:38.95327	registered
2486	200	152	2568	1	2026-02-18 02:53:38.95327	registered
1230	65	146	2568	1	2026-02-17 00:14:15.053412	registered
1231	65	194	2568	1	2026-02-17 00:14:15.053412	registered
1737	83	45	2568	1	2026-02-17 01:14:58.737692	registered
1738	83	372	2568	1	2026-02-17 01:14:58.737692	registered
1739	83	399	2568	1	2026-02-17 01:14:58.737692	registered
245	130	78	2568	1	2026-02-04 11:43:41.995579	cart
2400	149	724	2568	1	2026-02-18 01:43:31.942348	registered
251	131	80	2568	1	2026-02-04 11:43:41.995579	cart
2401	149	725	2568	1	2026-02-18 01:43:31.942348	registered
262	133	86	2568	1	2026-02-04 11:43:41.995579	cart
263	133	71	2568	1	2026-02-04 11:43:41.995579	cart
2490	200	127	2568	1	2026-02-18 02:53:46.906807	registered
268	134	82	2568	1	2026-02-04 11:43:41.995579	cart
269	134	67	2568	1	2026-02-04 11:43:41.995579	cart
270	134	52	2568	1	2026-02-04 11:43:41.995579	cart
271	134	37	2568	1	2026-02-04 11:43:41.995579	cart
272	134	22	2568	1	2026-02-04 11:43:41.995579	cart
273	134	7	2568	1	2026-02-04 11:43:41.995579	cart
274	134	3	2568	1	2026-02-04 11:43:41.995579	cart
275	134	2	2568	1	2026-02-04 11:43:41.995579	cart
276	134	1	2568	1	2026-02-04 11:43:41.995579	cart
277	134	6	2568	1	2026-02-04 11:43:41.995579	cart
278	134	5	2568	1	2026-02-04 11:43:41.995579	cart
279	134	4	2568	1	2026-02-04 11:43:41.995579	cart
2491	200	129	2568	1	2026-02-18 02:53:46.906807	registered
281	135	77	2568	1	2026-02-04 11:43:41.995579	cart
2492	200	117	2568	1	2026-02-18 02:53:49.258259	registered
2493	200	123	2568	1	2026-02-18 02:53:49.258259	registered
2494	200	144	2568	1	2026-02-18 02:53:49.258259	registered
287	136	73	2568	1	2026-02-04 11:43:41.995579	cart
2495	200	139	2568	1	2026-02-18 02:53:50.256801	registered
2496	200	115	2568	1	2026-02-18 02:53:53.775372	registered
2497	200	149	2568	1	2026-02-18 02:53:53.775372	registered
2498	200	698	2568	1	2026-02-18 02:53:57.095304	registered
298	138	90	2568	1	2026-02-04 11:43:41.995579	cart
299	138	75	2568	1	2026-02-04 11:43:41.995579	cart
2499	200	697	2568	1	2026-02-18 02:53:57.095304	registered
301	138	45	2568	1	2026-02-04 11:43:41.995579	cart
302	138	30	2568	1	2026-02-04 11:43:41.995579	cart
303	138	15	2568	1	2026-02-04 11:43:41.995579	cart
305	139	79	2568	1	2026-02-04 11:43:41.995579	cart
310	140	82	2568	1	2026-02-04 11:43:41.995579	cart
311	140	67	2568	1	2026-02-04 11:43:41.995579	cart
312	140	52	2568	1	2026-02-04 11:43:41.995579	cart
313	140	37	2568	1	2026-02-04 11:43:41.995579	cart
314	140	22	2568	1	2026-02-04 11:43:41.995579	cart
315	140	7	2568	1	2026-02-04 11:43:41.995579	cart
316	140	3	2568	1	2026-02-04 11:43:41.995579	cart
317	140	2	2568	1	2026-02-04 11:43:41.995579	cart
318	140	1	2568	1	2026-02-04 11:43:41.995579	cart
319	140	6	2568	1	2026-02-04 11:43:41.995579	cart
320	140	5	2568	1	2026-02-04 11:43:41.995579	cart
321	140	4	2568	1	2026-02-04 11:43:41.995579	cart
323	141	78	2568	1	2026-02-04 11:43:41.995579	cart
329	142	78	2568	1	2026-02-04 11:43:41.995579	cart
335	143	76	2568	1	2026-02-04 11:43:41.995579	cart
341	144	78	2568	1	2026-02-04 11:43:41.995579	cart
347	145	74	2568	1	2026-02-04 11:43:41.995579	cart
353	146	69	2568	1	2026-02-04 11:43:41.995579	cart
359	147	77	2568	1	2026-02-04 11:43:41.995579	cart
376	150	82	2568	1	2026-02-04 11:43:41.995579	cart
377	150	67	2568	1	2026-02-04 11:43:41.995579	cart
378	150	52	2568	1	2026-02-04 11:43:41.995579	cart
379	150	37	2568	1	2026-02-04 11:43:41.995579	cart
380	150	22	2568	1	2026-02-04 11:43:41.995579	cart
381	150	7	2568	1	2026-02-04 11:43:41.995579	cart
382	150	3	2568	1	2026-02-04 11:43:41.995579	cart
383	150	2	2568	1	2026-02-04 11:43:41.995579	cart
384	150	1	2568	1	2026-02-04 11:43:41.995579	cart
385	150	6	2568	1	2026-02-04 11:43:41.995579	cart
386	150	5	2568	1	2026-02-04 11:43:41.995579	cart
387	150	4	2568	1	2026-02-04 11:43:41.995579	cart
2402	149	726	2568	1	2026-02-18 01:50:04.069485	registered
389	151	68	2568	1	2026-02-04 11:43:41.995579	cart
2500	8	131	2568	1	2026-02-18 16:25:32.679786	cart
394	152	87	2568	1	2026-02-04 11:43:41.995579	cart
395	152	72	2568	1	2026-02-04 11:43:41.995579	cart
396	152	57	2568	1	2026-02-04 11:43:41.995579	cart
2501	8	133	2568	1	2026-02-18 16:25:32.679786	cart
401	153	70	2568	1	2026-02-04 11:43:41.995579	cart
2502	8	164	2568	1	2026-02-18 16:25:32.679786	cart
2503	8	165	2568	1	2026-02-18 16:25:32.679786	cart
407	154	74	2568	1	2026-02-04 11:43:41.995579	cart
2504	8	696	2568	1	2026-02-18 16:25:32.679786	cart
1741	83	360	2568	1	2026-02-17 01:15:08.06137	registered
1742	83	387	2568	1	2026-02-17 01:15:08.06137	registered
1745	83	15	2568	1	2026-02-17 01:15:19.164026	registered
1746	83	325	2568	1	2026-02-17 01:15:19.164026	registered
1799	83	366	2568	1	2026-02-17 01:21:32.054372	registered
1938	103	385	2568	1	2026-02-17 01:29:50.434438	registered
1939	103	386	2568	1	2026-02-17 01:29:50.434438	registered
431	157	77	2568	1	2026-02-04 11:43:41.995579	cart
437	158	69	2568	1	2026-02-04 11:43:41.995579	cart
443	159	79	2568	1	2026-02-04 11:43:41.995579	cart
449	160	79	2568	1	2026-02-04 11:43:41.995579	cart
455	161	77	2568	1	2026-02-04 11:43:41.995579	cart
460	162	82	2568	1	2026-02-04 11:43:41.995579	cart
461	162	67	2568	1	2026-02-04 11:43:41.995579	cart
462	162	52	2568	1	2026-02-04 11:43:41.995579	cart
463	162	37	2568	1	2026-02-04 11:43:41.995579	cart
464	162	22	2568	1	2026-02-04 11:43:41.995579	cart
465	162	7	2568	1	2026-02-04 11:43:41.995579	cart
466	162	3	2568	1	2026-02-04 11:43:41.995579	cart
467	162	2	2568	1	2026-02-04 11:43:41.995579	cart
468	162	1	2568	1	2026-02-04 11:43:41.995579	cart
469	162	6	2568	1	2026-02-04 11:43:41.995579	cart
470	162	5	2568	1	2026-02-04 11:43:41.995579	cart
471	162	4	2568	1	2026-02-04 11:43:41.995579	cart
473	163	80	2568	1	2026-02-04 11:43:41.995579	cart
1727	45	522	2568	1	2026-02-17 01:13:00.770376	registered
1728	45	548	2568	1	2026-02-17 01:13:00.770376	registered
1729	45	629	2568	1	2026-02-17 01:13:00.770376	registered
1730	45	524	2568	1	2026-02-17 01:13:07.943202	registered
1731	45	566	2568	1	2026-02-17 01:13:07.943202	registered
497	166	68	2568	1	2026-02-04 11:43:41.995579	cart
1732	45	630	2568	1	2026-02-17 01:13:07.943202	registered
1733	45	538	2568	1	2026-02-17 01:13:30.640234	registered
1734	45	574	2568	1	2026-02-17 01:13:30.640234	registered
1735	45	580	2568	1	2026-02-17 01:13:30.640234	registered
1736	45	635	2568	1	2026-02-17 01:13:44.975835	registered
2403	149	728	2568	1	2026-02-18 01:53:40.398755	registered
509	168	81	2568	1	2026-02-04 11:43:41.995579	cart
2404	149	729	2568	1	2026-02-18 01:53:40.398755	registered
2405	149	723	2568	1	2026-02-18 01:54:00.31648	registered
514	169	82	2568	1	2026-02-04 11:43:41.995579	cart
515	169	67	2568	1	2026-02-04 11:43:41.995579	cart
516	169	52	2568	1	2026-02-04 11:43:41.995579	cart
517	169	37	2568	1	2026-02-04 11:43:41.995579	cart
518	169	22	2568	1	2026-02-04 11:43:41.995579	cart
519	169	7	2568	1	2026-02-04 11:43:41.995579	cart
520	169	3	2568	1	2026-02-04 11:43:41.995579	cart
521	169	2	2568	1	2026-02-04 11:43:41.995579	cart
522	169	1	2568	1	2026-02-04 11:43:41.995579	cart
523	169	6	2568	1	2026-02-04 11:43:41.995579	cart
524	169	5	2568	1	2026-02-04 11:43:41.995579	cart
525	169	4	2568	1	2026-02-04 11:43:41.995579	cart
2505	8	147	2568	1	2026-02-18 16:25:57.90357	cart
527	170	73	2568	1	2026-02-04 11:43:41.995579	cart
2506	8	148	2568	1	2026-02-18 16:25:57.90357	cart
2507	8	170	2568	1	2026-02-18 16:26:00.23251	cart
533	171	80	2568	1	2026-02-04 11:43:41.995579	cart
2508	8	137	2568	1	2026-02-18 16:26:01.599519	cart
2509	8	143	2568	1	2026-02-18 16:26:01.599519	cart
2510	8	158	2568	1	2026-02-18 16:26:01.599519	cart
539	172	74	2568	1	2026-02-04 11:43:41.995579	cart
2511	8	176	2568	1	2026-02-18 16:26:01.599519	cart
2512	8	108	2568	1	2026-02-18 16:26:01.599519	cart
544	173	87	2568	1	2026-02-04 11:43:41.995579	cart
545	173	72	2568	1	2026-02-04 11:43:41.995579	cart
546	173	57	2568	1	2026-02-04 11:43:41.995579	cart
550	174	90	2568	1	2026-02-04 11:43:41.995579	cart
551	174	75	2568	1	2026-02-04 11:43:41.995579	cart
2513	8	167	2568	1	2026-02-18 16:26:04.355984	cart
553	174	45	2568	1	2026-02-04 11:43:41.995579	cart
554	174	30	2568	1	2026-02-04 11:43:41.995579	cart
555	174	15	2568	1	2026-02-04 11:43:41.995579	cart
2514	8	179	2568	1	2026-02-18 16:26:13.190587	cart
557	175	80	2568	1	2026-02-04 11:43:41.995579	cart
563	176	81	2568	1	2026-02-04 11:43:41.995579	cart
568	177	90	2568	1	2026-02-04 11:43:41.995579	cart
569	177	75	2568	1	2026-02-04 11:43:41.995579	cart
571	177	45	2568	1	2026-02-04 11:43:41.995579	cart
572	177	30	2568	1	2026-02-04 11:43:41.995579	cart
573	177	15	2568	1	2026-02-04 11:43:41.995579	cart
1743	45	86	2568	1	2026-02-17 01:15:15.169941	registered
1744	45	519	2568	1	2026-02-17 01:15:15.169941	registered
1800	83	376	2568	1	2026-02-17 01:21:57.705515	registered
1801	83	398	2568	1	2026-02-17 01:22:03.073491	registered
1953	103	431	2568	1	2026-02-17 01:30:03.017043	registered
1954	103	717	2568	1	2026-02-17 01:30:11.458083	registered
1955	103	718	2568	1	2026-02-17 01:30:11.458083	registered
599	181	81	2568	1	2026-02-04 11:43:41.995579	cart
604	182	86	2568	1	2026-02-04 11:43:41.995579	cart
605	182	71	2568	1	2026-02-04 11:43:41.995579	cart
1983	85	325	2568	1	2026-02-17 01:32:45.150924	registered
1984	85	366	2568	1	2026-02-17 01:32:46.265201	registered
1985	85	398	2568	1	2026-02-17 01:32:46.835286	registered
1986	85	376	2568	1	2026-02-17 01:32:47.353035	registered
1989	85	332	2568	1	2026-02-17 01:32:51.419926	registered
1990	85	360	2568	1	2026-02-17 01:32:51.419926	registered
1991	85	387	2568	1	2026-02-17 01:32:51.419926	registered
1992	85	30	2568	1	2026-02-17 01:32:52.126895	registered
611	183	68	2568	1	2026-02-04 11:43:41.995579	cart
616	184	90	2568	1	2026-02-04 11:43:41.995579	cart
617	184	75	2568	1	2026-02-04 11:43:41.995579	cart
2406	149	730	2568	1	2026-02-18 01:55:18.579794	registered
619	184	45	2568	1	2026-02-04 11:43:41.995579	cart
620	184	30	2568	1	2026-02-04 11:43:41.995579	cart
621	184	15	2568	1	2026-02-04 11:43:41.995579	cart
623	185	77	2568	1	2026-02-04 11:43:41.995579	cart
2516	8	172	2568	1	2026-02-18 16:31:14.491777	cart
2517	8	699	2568	1	2026-02-18 16:31:16.96006	cart
628	186	87	2568	1	2026-02-04 11:43:41.995579	cart
629	186	72	2568	1	2026-02-04 11:43:41.995579	cart
630	186	57	2568	1	2026-02-04 11:43:41.995579	cart
634	187	87	2568	1	2026-02-04 11:43:41.995579	cart
635	187	72	2568	1	2026-02-04 11:43:41.995579	cart
636	187	57	2568	1	2026-02-04 11:43:41.995579	cart
2518	8	104	2568	1	2026-02-18 16:31:17.900509	cart
641	188	81	2568	1	2026-02-04 11:43:41.995579	cart
2519	8	128	2568	1	2026-02-18 16:31:17.900509	cart
2520	8	140	2568	1	2026-02-18 16:31:17.900509	cart
2521	8	118	2568	1	2026-02-18 16:31:17.900509	cart
647	189	80	2568	1	2026-02-04 11:43:41.995579	cart
2522	8	300	2568	1	2026-02-18 16:31:17.900509	cart
2523	8	125	2568	1	2026-02-18 16:31:21.66834	cart
2524	8	141	2568	1	2026-02-18 16:31:21.66834	cart
653	190	70	2568	1	2026-02-04 11:43:41.995579	cart
2525	8	180	2568	1	2026-02-18 16:31:21.66834	cart
658	191	82	2568	1	2026-02-04 11:43:41.995579	cart
659	191	67	2568	1	2026-02-04 11:43:41.995579	cart
660	191	52	2568	1	2026-02-04 11:43:41.995579	cart
661	191	37	2568	1	2026-02-04 11:43:41.995579	cart
662	191	22	2568	1	2026-02-04 11:43:41.995579	cart
663	191	7	2568	1	2026-02-04 11:43:41.995579	cart
664	191	3	2568	1	2026-02-04 11:43:41.995579	cart
665	191	2	2568	1	2026-02-04 11:43:41.995579	cart
666	191	1	2568	1	2026-02-04 11:43:41.995579	cart
667	191	6	2568	1	2026-02-04 11:43:41.995579	cart
668	191	5	2568	1	2026-02-04 11:43:41.995579	cart
669	191	4	2568	1	2026-02-04 11:43:41.995579	cart
2526	8	134	2568	1	2026-02-18 16:31:23.322922	cart
671	192	79	2568	1	2026-02-04 11:43:41.995579	cart
2527	8	145	2568	1	2026-02-18 16:31:23.322922	cart
2529	8	122	2568	1	2026-02-18 16:31:28.711362	cart
677	193	81	2568	1	2026-02-04 11:43:41.995579	cart
2530	8	162	2568	1	2026-02-18 16:31:28.711362	cart
2531	8	116	2568	1	2026-02-18 16:31:28.711362	cart
683	194	74	2568	1	2026-02-04 11:43:41.995579	cart
689	195	79	2568	1	2026-02-04 11:43:41.995579	cart
694	196	82	2568	1	2026-02-04 11:43:41.995579	cart
695	196	67	2568	1	2026-02-04 11:43:41.995579	cart
696	196	52	2568	1	2026-02-04 11:43:41.995579	cart
697	196	37	2568	1	2026-02-04 11:43:41.995579	cart
698	196	22	2568	1	2026-02-04 11:43:41.995579	cart
699	196	7	2568	1	2026-02-04 11:43:41.995579	cart
700	196	3	2568	1	2026-02-04 11:43:41.995579	cart
701	196	2	2568	1	2026-02-04 11:43:41.995579	cart
702	196	1	2568	1	2026-02-04 11:43:41.995579	cart
703	196	6	2568	1	2026-02-04 11:43:41.995579	cart
704	196	5	2568	1	2026-02-04 11:43:41.995579	cart
705	196	4	2568	1	2026-02-04 11:43:41.995579	cart
706	197	86	2568	1	2026-02-04 11:43:41.995579	cart
707	197	71	2568	1	2026-02-04 11:43:41.995579	cart
713	198	77	2568	1	2026-02-04 11:43:41.995579	cart
718	199	82	2568	1	2026-02-04 11:43:41.995579	cart
719	199	67	2568	1	2026-02-04 11:43:41.995579	cart
720	199	52	2568	1	2026-02-04 11:43:41.995579	cart
721	199	37	2568	1	2026-02-04 11:43:41.995579	cart
722	199	22	2568	1	2026-02-04 11:43:41.995579	cart
723	199	7	2568	1	2026-02-04 11:43:41.995579	cart
724	199	3	2568	1	2026-02-04 11:43:41.995579	cart
725	199	2	2568	1	2026-02-04 11:43:41.995579	cart
726	199	1	2568	1	2026-02-04 11:43:41.995579	cart
727	199	6	2568	1	2026-02-04 11:43:41.995579	cart
728	199	5	2568	1	2026-02-04 11:43:41.995579	cart
729	199	4	2568	1	2026-02-04 11:43:41.995579	cart
2390	149	521	2568	1	2026-02-18 01:32:38.013838	registered
2391	149	579	2568	1	2026-02-18 01:32:38.013838	registered
2392	149	539	2568	1	2026-02-18 01:32:45.398999	registered
2393	149	541	2568	1	2026-02-18 01:32:45.398999	registered
2394	149	576	2568	1	2026-02-18 01:33:02.12303	registered
2395	149	590	2568	1	2026-02-18 01:33:02.12303	registered
2396	149	569	2568	1	2026-02-18 01:33:04.510284	registered
743	202	79	2568	1	2026-02-04 11:43:41.995579	cart
2397	149	572	2568	1	2026-02-18 01:33:04.510284	registered
2398	149	596	2568	1	2026-02-18 01:33:04.510284	registered
748	203	90	2568	1	2026-02-04 11:43:41.995579	cart
749	203	75	2568	1	2026-02-04 11:43:41.995579	cart
2407	149	732	2568	1	2026-02-18 01:56:49.550564	registered
751	203	45	2568	1	2026-02-04 11:43:41.995579	cart
752	203	30	2568	1	2026-02-04 11:43:41.995579	cart
753	203	15	2568	1	2026-02-04 11:43:41.995579	cart
755	204	70	2568	1	2026-02-04 11:43:41.995579	cart
2532	8	151	2568	1	2026-02-18 16:36:23.618869	cart
2533	8	156	2568	1	2026-02-18 16:36:23.618869	cart
761	205	78	2568	1	2026-02-04 11:43:41.995579	cart
766	206	86	2568	1	2026-02-04 11:43:41.995579	cart
767	206	71	2568	1	2026-02-04 11:43:41.995579	cart
773	207	80	2568	1	2026-02-04 11:43:41.995579	cart
778	208	82	2568	1	2026-02-04 11:43:41.995579	cart
779	208	67	2568	1	2026-02-04 11:43:41.995579	cart
780	208	52	2568	1	2026-02-04 11:43:41.995579	cart
781	208	37	2568	1	2026-02-04 11:43:41.995579	cart
782	208	22	2568	1	2026-02-04 11:43:41.995579	cart
783	208	7	2568	1	2026-02-04 11:43:41.995579	cart
784	208	3	2568	1	2026-02-04 11:43:41.995579	cart
785	208	2	2568	1	2026-02-04 11:43:41.995579	cart
786	208	1	2568	1	2026-02-04 11:43:41.995579	cart
787	208	6	2568	1	2026-02-04 11:43:41.995579	cart
788	208	5	2568	1	2026-02-04 11:43:41.995579	cart
789	208	4	2568	1	2026-02-04 11:43:41.995579	cart
257	132	70	2568	1	2026-02-04 11:43:41.995579	registered
793	132	6	2568	1	2026-02-04 17:18:54.879312	registered
798	70	130	2568	1	2026-02-11 22:59:36.382991	registered
799	70	135	2568	1	2026-02-11 22:59:45.502657	registered
800	70	115	2568	1	2026-02-11 22:59:56.218887	registered
801	70	117	2568	1	2026-02-11 23:00:07.762722	registered
802	70	119	2568	1	2026-02-11 23:00:14.735875	registered
803	70	127	2568	1	2026-02-11 23:00:25.06948	registered
804	70	138	2568	1	2026-02-11 23:00:37.089257	registered
805	70	139	2568	1	2026-02-11 23:00:52.728106	registered
806	70	142	2568	1	2026-02-11 23:01:09.75923	registered
807	70	153	2568	1	2026-02-11 23:01:31.805204	registered
810	1	67	2568	1	2026-02-11 23:10:41.322504	registered
811	1	67	2568	1	2026-02-11 23:10:59.448303	registered
812	1	5	2568	1	2026-02-11 23:11:24.814204	registered
813	70	130	2568	1	2026-02-11 23:22:28.815237	registered
816	70	130	2568	1	2026-02-11 23:24:53.276629	registered
1232	65	135	2568	1	2026-02-17 00:14:25.872886	registered
1233	65	157	2568	1	2026-02-17 00:14:25.872886	registered
823	70	146	2568	1	2026-02-11 23:45:14.816793	registered
824	70	194	2568	1	2026-02-11 23:45:14.816793	registered
1234	65	198	2568	1	2026-02-17 00:14:25.872886	registered
1250	65	153	2568	1	2026-02-17 00:16:25.120271	registered
1251	65	154	2568	1	2026-02-17 00:16:25.120271	registered
1252	65	175	2568	1	2026-02-17 00:16:35.414656	registered
1253	65	171	2568	1	2026-02-17 00:16:41.155774	registered
1254	65	173	2568	1	2026-02-17 00:16:46.984934	registered
1235	65	150	2568	1	2026-02-17 00:14:41.251544	registered
1236	65	159	2568	1	2026-02-17 00:14:41.251544	registered
1237	65	115	2568	1	2026-02-17 00:14:48.517907	registered
1238	65	149	2568	1	2026-02-17 00:14:48.517907	registered
1239	65	117	2568	1	2026-02-17 00:15:04.890076	registered
1240	65	123	2568	1	2026-02-17 00:15:04.890076	registered
1241	65	144	2568	1	2026-02-17 00:15:04.890076	registered
1242	65	119	2568	1	2026-02-17 00:15:12.804905	registered
1243	65	121	2568	1	2026-02-17 00:15:12.804905	registered
1194	164	528	2568	1	2026-02-16 23:51:45.636567	registered
1201	164	700	2568	1	2026-02-17 00:06:21.274875	registered
1202	164	701	2568	1	2026-02-17 00:06:21.274875	registered
1203	164	702	2568	1	2026-02-17 00:06:21.274875	registered
827	63	126	2568	1	2026-02-11 23:52:31.818117	registered
828	63	124	2568	1	2026-02-11 23:52:31.818117	registered
829	63	193	2568	1	2026-02-11 23:52:31.818117	registered
830	63	130	2568	1	2026-02-11 23:53:38.455631	registered
831	63	146	2568	1	2026-02-11 23:53:38.455631	registered
832	63	194	2568	1	2026-02-11 23:53:38.455631	registered
833	63	135	2568	1	2026-02-11 23:53:50.721984	registered
834	63	150	2568	1	2026-02-11 23:53:50.721984	registered
835	63	157	2568	1	2026-02-11 23:53:50.721984	registered
836	63	159	2568	1	2026-02-11 23:53:50.721984	registered
837	63	115	2568	1	2026-02-11 23:54:03.171452	registered
840	63	149	2568	1	2026-02-11 23:54:03.171452	registered
842	63	117	2568	1	2026-02-11 23:54:11.752607	registered
843	63	123	2568	1	2026-02-11 23:54:11.752607	registered
844	63	144	2568	1	2026-02-11 23:54:11.752607	registered
845	63	119	2568	1	2026-02-11 23:54:20.497512	registered
846	63	121	2568	1	2026-02-11 23:54:20.497512	registered
847	63	127	2568	1	2026-02-11 23:54:32.477518	registered
848	63	129	2568	1	2026-02-11 23:54:32.477518	registered
849	63	138	2568	1	2026-02-11 23:54:47.518699	registered
850	63	152	2568	1	2026-02-11 23:54:47.518699	registered
851	63	139	2568	1	2026-02-11 23:55:40.958479	registered
852	63	142	2568	1	2026-02-11 23:56:02.175227	registered
853	63	153	2568	1	2026-02-11 23:56:29.76128	registered
854	63	154	2568	1	2026-02-11 23:56:29.76128	registered
855	63	198	2568	1	2026-02-11 23:59:25.675377	registered
1195	37	167	2568	1	2026-02-16 23:51:54.626594	registered
1802	83	378	2568	1	2026-02-17 01:22:22.542507	registered
1803	83	381	2568	1	2026-02-17 01:22:22.542507	registered
1755	107	436	2568	1	2026-02-17 01:18:19.890399	registered
1756	107	442	2568	1	2026-02-17 01:18:24.710776	registered
868	2	81	2568	1	2026-02-12 00:43:11.172524	registered
1950	84	335	2568	1	2026-02-17 01:29:59.858259	registered
1951	84	715	2568	1	2026-02-17 01:30:01.863098	registered
1952	84	716	2568	1	2026-02-17 01:30:01.863098	registered
1956	84	30	2568	1	2026-02-17 01:30:20.234253	registered
1957	84	352	2568	1	2026-02-17 01:30:20.234253	registered
881	13	67	2568	1	2026-02-12 00:59:08.017083	cart
882	13	81	2568	1	2026-02-12 00:59:08.017083	cart
883	13	199	2568	1	2026-02-12 00:59:08.017083	cart
1854	103	368	2568	1	2026-02-17 01:28:01.470968	registered
1855	103	437	2568	1	2026-02-17 01:28:01.470968	registered
1856	103	339	2568	1	2026-02-17 01:28:06.576123	registered
1857	103	362	2568	1	2026-02-17 01:28:06.576123	registered
1858	103	344	2568	1	2026-02-17 01:28:10.607742	registered
2409	148	730	2568	1	2026-02-18 02:00:00.149779	registered
908	2	205	2568	2	2026-02-12 20:06:29.466623	registered
909	2	220	2568	2	2026-02-12 20:06:29.466623	registered
910	2	206	2568	2	2026-02-12 20:07:00.932696	registered
911	2	212	2568	2	2026-02-12 20:07:00.932696	registered
912	2	215	2568	2	2026-02-12 20:07:00.932696	registered
913	2	210	2568	2	2026-02-12 20:07:33.623667	registered
914	2	211	2568	2	2026-02-12 20:07:45.105249	registered
915	2	217	2568	2	2026-02-12 20:07:45.105249	registered
916	2	213	2568	2	2026-02-12 20:08:00.47679	registered
917	2	214	2568	2	2026-02-12 20:08:00.47679	registered
896	2	200	2568	2	2026-02-12 20:05:24.847178	registered
897	2	219	2568	2	2026-02-12 20:05:24.847178	registered
898	2	209	2568	2	2026-02-12 20:05:24.847178	registered
899	2	201	2568	2	2026-02-12 20:05:41.062676	registered
900	2	207	2568	2	2026-02-12 20:05:41.062676	registered
901	2	208	2568	2	2026-02-12 20:05:41.062676	registered
902	2	221	2568	2	2026-02-12 20:05:41.062676	registered
903	2	202	2568	2	2026-02-12 20:05:53.085441	registered
904	2	218	2568	2	2026-02-12 20:05:53.085441	registered
905	2	226	2568	2	2026-02-12 20:05:53.085441	registered
906	2	203	2568	2	2026-02-12 20:06:07.901508	registered
907	2	204	2568	2	2026-02-12 20:06:07.901508	registered
918	2	222	2568	2	2026-02-12 20:08:00.47679	registered
919	2	225	2568	2	2026-02-12 20:08:48.832217	registered
920	2	224	2568	2	2026-02-12 20:09:22.738673	registered
921	2	227	2568	2	2026-02-12 20:10:09.550224	registered
922	2	228	2568	2	2026-02-12 20:10:09.550224	registered
923	63	175	2568	1	2026-02-13 00:26:49.524917	registered
924	63	171	2568	1	2026-02-13 00:27:06.769725	registered
925	63	173	2568	1	2026-02-13 00:28:26.997759	registered
933	116	446	2568	1	2026-02-13 02:35:08.598542	cart
946	2	99	2568	1	2026-02-13 15:04:11.99597	registered
947	2	262	2568	1	2026-02-13 15:04:11.99597	registered
949	2	259	2568	1	2026-02-13 15:05:29.20644	registered
951	2	1	2568	1	2026-02-13 15:05:48.732323	registered
936	2	4	2568	1	2026-02-13 14:47:14.802973	registered
937	2	74	2568	1	2026-02-13 14:47:14.802973	registered
938	2	264	2568	1	2026-02-13 14:47:14.802973	registered
1125	64	149	2568	1	2026-02-16 23:46:01.85483	registered
1127	64	175	2568	1	2026-02-16 23:46:09.918454	registered
1128	64	173	2568	1	2026-02-16 23:46:17.092123	registered
1130	64	171	2568	1	2026-02-16 23:46:25.07467	registered
1122	64	115	2568	1	2026-02-16 23:46:01.85483	registered
941	2	5	2568	1	2026-02-13 14:59:37.752677	registered
942	2	261	2568	1	2026-02-13 14:59:37.752677	registered
943	2	67	2568	1	2026-02-13 15:03:32.664721	registered
944	2	257	2568	1	2026-02-13 15:03:32.664721	registered
945	2	273	2568	1	2026-02-13 15:03:32.664721	registered
952	2	22	2568	1	2026-02-13 15:07:52.856456	registered
953	2	274	2568	1	2026-02-13 15:07:52.856456	registered
954	2	255	2568	1	2026-02-13 15:08:15.022874	registered
955	2	260	2568	1	2026-02-13 15:09:07.84937	registered
956	2	272	2568	1	2026-02-13 15:09:07.84937	registered
957	2	271	2568	1	2026-02-13 15:12:41.927853	registered
1196	37	170	2568	1	2026-02-16 23:52:21.034669	registered
1083	37	125	2568	1	2026-02-16 23:42:45.491193	registered
959	2	2	2568	1	2026-02-13 15:14:52.774388	registered
960	2	37	2568	1	2026-02-13 15:15:30.998391	registered
961	2	73	2568	1	2026-02-13 15:15:56.594834	registered
1084	37	141	2568	1	2026-02-16 23:42:45.491193	registered
1085	37	180	2568	1	2026-02-16 23:42:45.491193	registered
964	2	6	2568	1	2026-02-13 16:42:38.445484	registered
965	2	258	2568	1	2026-02-13 16:42:38.445484	registered
968	2	3	2568	1	2026-02-13 16:49:05.423089	registered
1087	37	131	2568	1	2026-02-16 23:43:04.566265	registered
1088	37	133	2568	1	2026-02-16 23:43:04.566265	registered
1089	37	164	2568	1	2026-02-16 23:43:04.566265	registered
1090	37	165	2568	1	2026-02-16 23:43:04.566265	registered
1091	37	104	2568	1	2026-02-16 23:43:13.206779	registered
1092	37	128	2568	1	2026-02-16 23:43:13.206779	registered
1093	37	140	2568	1	2026-02-16 23:43:13.206779	registered
1094	37	118	2568	1	2026-02-16 23:43:13.206779	registered
1095	37	300	2568	1	2026-02-16 23:43:13.206779	registered
1098	37	122	2568	1	2026-02-16 23:43:21.892713	registered
1099	37	162	2568	1	2026-02-16 23:43:21.892713	registered
1100	37	116	2568	1	2026-02-16 23:43:21.892713	registered
1017	2	265	2568	1	2026-02-16 21:11:30.009335	registered
1018	2	52	2568	1	2026-02-16 21:15:24.57256	registered
1111	37	137	2568	1	2026-02-16 23:44:42.794003	registered
1112	37	143	2568	1	2026-02-16 23:44:42.794003	registered
1113	37	158	2568	1	2026-02-16 23:44:42.794003	registered
1114	37	176	2568	1	2026-02-16 23:44:42.794003	registered
1115	37	108	2568	1	2026-02-16 23:44:42.794003	registered
1740	83	332	2568	1	2026-02-17 01:15:08.06137	registered
1810	83	403	2568	1	2026-02-17 01:22:47.829078	registered
1757	107	440	2568	1	2026-02-17 01:18:51.060114	registered
1758	107	382	2568	1	2026-02-17 01:18:56.361166	registered
1759	107	432	2568	1	2026-02-17 01:18:56.361166	registered
1866	83	719	2568	1	2026-02-17 01:28:40.738837	registered
1008	1	257	2568	1	2026-02-16 20:29:14.998849	cart
1009	1	273	2568	1	2026-02-16 20:29:14.998849	cart
1010	1	199	2568	1	2026-02-16 20:29:23.356102	cart
1011	1	259	2568	1	2026-02-16 20:29:23.356102	cart
1012	1	263	2568	1	2026-02-16 20:29:23.356102	cart
1859	103	392	2568	1	2026-02-17 01:28:10.607742	registered
1860	103	400	2568	1	2026-02-17 01:28:15.474455	registered
1006	2	199	2568	1	2026-02-16 19:53:40.249884	registered
1007	2	263	2568	1	2026-02-16 19:53:40.249884	registered
1016	2	694	2568	1	2026-02-16 21:10:36.853758	registered
966	11	6	2568	1	2026-02-13 16:47:39.702759	registered
967	11	258	2568	1	2026-02-13 16:47:39.702759	registered
969	11	3	2568	1	2026-02-13 16:49:17.799434	registered
1021	11	4	2568	1	2026-02-16 22:55:20.211553	registered
1022	11	74	2568	1	2026-02-16 22:55:20.211553	registered
1023	11	264	2568	1	2026-02-16 22:55:20.211553	registered
1861	103	334	2568	1	2026-02-17 01:28:20.3026	registered
1862	103	436	2568	1	2026-02-17 01:28:20.3026	registered
1863	103	442	2568	1	2026-02-17 01:28:24.839205	registered
1864	103	357	2568	1	2026-02-17 01:28:33.697041	registered
1865	103	440	2568	1	2026-02-17 01:28:40.187488	registered
1958	103	355	2568	1	2026-02-17 01:30:23.639176	registered
1959	103	444	2568	1	2026-02-17 01:30:28.797552	registered
1960	103	429	2568	1	2026-02-17 01:30:34.133529	registered
1993	85	352	2568	1	2026-02-17 01:32:52.126895	registered
1994	85	358	2568	1	2026-02-17 01:32:52.889173	registered
1995	85	359	2568	1	2026-02-17 01:32:52.889173	registered
1996	85	403	2568	1	2026-02-17 01:32:53.577245	registered
1997	85	45	2568	1	2026-02-17 01:32:57.902716	registered
1998	85	372	2568	1	2026-02-17 01:32:57.902716	registered
1999	85	399	2568	1	2026-02-17 01:32:57.902716	registered
1078	64	150	2568	1	2026-02-16 23:41:54.162814	registered
1079	64	159	2568	1	2026-02-16 23:41:54.162814	registered
1080	64	153	2568	1	2026-02-16 23:42:06.67098	registered
1081	64	154	2568	1	2026-02-16 23:42:06.67098	registered
1082	64	142	2568	1	2026-02-16 23:42:40.239729	registered
1086	64	139	2568	1	2026-02-16 23:42:47.844244	registered
1096	64	138	2568	1	2026-02-16 23:43:14.787888	registered
1097	64	152	2568	1	2026-02-16 23:43:14.787888	registered
1101	64	135	2568	1	2026-02-16 23:43:22.705796	registered
1102	64	157	2568	1	2026-02-16 23:43:22.705796	registered
1103	64	198	2568	1	2026-02-16 23:43:22.705796	registered
1104	64	130	2568	1	2026-02-16 23:43:30.588883	registered
1105	64	146	2568	1	2026-02-16 23:43:30.588883	registered
1106	64	194	2568	1	2026-02-16 23:43:30.588883	registered
1107	64	127	2568	1	2026-02-16 23:43:37.743227	registered
1108	64	129	2568	1	2026-02-16 23:43:37.743227	registered
1109	64	119	2568	1	2026-02-16 23:43:48.43764	registered
1110	64	121	2568	1	2026-02-16 23:43:48.43764	registered
1116	64	117	2568	1	2026-02-16 23:45:08.712082	registered
1117	64	123	2568	1	2026-02-16 23:45:08.712082	registered
1118	64	144	2568	1	2026-02-16 23:45:08.712082	registered
1075	155	477	2568	1	2026-02-16 23:41:42.218516	registered
1076	155	478	2568	1	2026-02-16 23:41:42.218516	registered
1077	155	493	2568	1	2026-02-16 23:41:42.218516	registered
1050	155	438	2568	1	2026-02-16 23:38:43.088972	registered
1051	155	480	2568	1	2026-02-16 23:38:43.088972	registered
1052	155	441	2568	1	2026-02-16 23:38:59.424534	registered
1053	155	463	2568	1	2026-02-16 23:38:59.424534	registered
1054	155	465	2568	1	2026-02-16 23:38:59.424534	registered
1055	155	445	2568	1	2026-02-16 23:39:11.033636	registered
1056	155	474	2568	1	2026-02-16 23:39:11.033636	registered
1057	155	499	2568	1	2026-02-16 23:39:19.369251	registered
1058	155	456	2568	1	2026-02-16 23:39:19.369251	registered
1060	155	458	2568	1	2026-02-16 23:39:19.369251	registered
1061	155	452	2568	1	2026-02-16 23:39:57.539943	registered
1062	155	490	2568	1	2026-02-16 23:39:57.539943	registered
1063	155	453	2568	1	2026-02-16 23:40:03.408209	registered
1064	155	488	2568	1	2026-02-16 23:40:03.408209	registered
1065	155	460	2568	1	2026-02-16 23:40:25.956093	registered
1066	155	447	2568	1	2026-02-16 23:40:50.05313	registered
1067	155	448	2568	1	2026-02-16 23:40:50.05313	registered
1068	155	468	2568	1	2026-02-16 23:40:50.05313	registered
1069	155	470	2568	1	2026-02-16 23:40:59.671346	registered
1070	155	485	2568	1	2026-02-16 23:41:14.11914	registered
1071	155	497	2568	1	2026-02-16 23:41:14.11914	registered
1072	155	486	2568	1	2026-02-16 23:41:22.507207	registered
1073	155	472	2568	1	2026-02-16 23:41:31.023975	registered
1074	155	502	2568	1	2026-02-16 23:41:31.023975	registered
1131	155	482	2568	1	2026-02-16 23:47:50.647989	registered
1132	155	512	2568	1	2026-02-16 23:48:01.631576	registered
1133	155	450	2568	1	2026-02-16 23:48:09.655037	registered
1136	156	482	2568	1	2026-02-16 23:49:48.484585	registered
1137	156	512	2568	1	2026-02-16 23:49:49.047875	registered
1138	156	450	2568	1	2026-02-16 23:49:49.597427	registered
1139	156	438	2568	1	2026-02-16 23:49:50.078773	registered
1140	156	480	2568	1	2026-02-16 23:49:50.078773	registered
1141	156	499	2568	1	2026-02-16 23:49:50.62247	registered
1142	156	456	2568	1	2026-02-16 23:49:50.62247	registered
1143	156	458	2568	1	2026-02-16 23:49:50.62247	registered
1144	156	460	2568	1	2026-02-16 23:49:51.508701	registered
1145	156	452	2568	1	2026-02-16 23:49:52.222203	registered
1146	156	490	2568	1	2026-02-16 23:49:52.222203	registered
1147	156	470	2568	1	2026-02-16 23:49:52.966404	registered
1148	156	445	2568	1	2026-02-16 23:49:53.378007	registered
1149	156	474	2568	1	2026-02-16 23:49:53.378007	registered
1150	156	447	2568	1	2026-02-16 23:49:54.346985	registered
1151	156	448	2568	1	2026-02-16 23:49:54.346985	registered
1152	156	468	2568	1	2026-02-16 23:49:54.346985	registered
1153	156	441	2568	1	2026-02-16 23:49:55.158865	registered
1154	156	463	2568	1	2026-02-16 23:49:55.158865	registered
1155	156	465	2568	1	2026-02-16 23:49:55.158865	registered
1156	156	477	2568	1	2026-02-16 23:49:56.22872	registered
1157	156	478	2568	1	2026-02-16 23:49:56.22872	registered
1158	156	493	2568	1	2026-02-16 23:49:56.22872	registered
1159	156	486	2568	1	2026-02-16 23:49:56.676512	registered
1160	156	453	2568	1	2026-02-16 23:49:57.672624	registered
1161	156	488	2568	1	2026-02-16 23:49:57.672624	registered
1162	156	485	2568	1	2026-02-16 23:49:58.386092	registered
1163	156	497	2568	1	2026-02-16 23:49:58.386092	registered
1164	156	472	2568	1	2026-02-16 23:49:59.226677	registered
1165	156	502	2568	1	2026-02-16 23:49:59.226677	registered
1134	37	134	2568	1	2026-02-16 23:49:22.382481	registered
1135	37	145	2568	1	2026-02-16 23:49:22.382481	registered
1166	37	147	2568	1	2026-02-16 23:50:03.371351	registered
1167	37	148	2568	1	2026-02-16 23:50:03.371351	registered
1197	37	696	2568	1	2026-02-16 23:58:39.079889	registered
1244	65	127	2568	1	2026-02-17 00:15:21.9758	registered
1245	65	129	2568	1	2026-02-17 00:15:21.9758	registered
1246	65	138	2568	1	2026-02-17 00:15:28.201811	registered
1247	65	152	2568	1	2026-02-17 00:15:28.201811	registered
1248	65	139	2568	1	2026-02-17 00:16:03.070363	registered
1249	65	142	2568	1	2026-02-17 00:16:10.493554	registered
1255	37	172	2568	1	2026-02-17 00:19:04.080502	registered
1256	63	698	2568	1	2026-02-17 00:19:37.000651	registered
1257	63	697	2568	1	2026-02-17 00:19:37.000651	registered
1258	65	698	2568	1	2026-02-17 00:20:28.864892	registered
1259	65	697	2568	1	2026-02-17 00:20:28.864892	registered
1811	56	660	2568	1	2026-02-17 01:22:55.575875	registered
1812	56	656	2568	1	2026-02-17 01:23:08.567487	registered
1760	107	375	2568	1	2026-02-17 01:19:09.131286	registered
1761	107	377	2568	1	2026-02-17 01:19:09.131286	registered
1762	107	433	2568	1	2026-02-17 01:19:09.131286	registered
1763	107	351	2568	1	2026-02-17 01:19:17.902705	registered
1764	107	353	2568	1	2026-02-17 01:19:24.259886	registered
1765	107	430	2568	1	2026-02-17 01:19:24.259886	registered
1766	107	385	2568	1	2026-02-17 01:19:32.828271	registered
1767	107	386	2568	1	2026-02-17 01:19:32.828271	registered
1867	55	660	2568	1	2026-02-17 01:28:53.276266	cart
1868	55	656	2568	1	2026-02-17 01:28:54.065068	cart
1869	55	643	2568	1	2026-02-17 01:28:55.985367	cart
1870	55	658	2568	1	2026-02-17 01:28:55.985367	cart
1873	55	644	2568	1	2026-02-17 01:28:57.178449	cart
1874	55	639	2568	1	2026-02-17 01:28:58.329322	cart
1875	55	651	2568	1	2026-02-17 01:28:58.329322	cart
1876	55	652	2568	1	2026-02-17 01:28:58.329322	cart
1877	55	667	2568	1	2026-02-17 01:28:58.329322	cart
1284	73	236	2568	1	2026-02-17 00:25:14.735229	registered
1285	73	288	2568	1	2026-02-17 00:25:14.735229	registered
1286	73	310	2568	1	2026-02-17 00:25:14.735229	registered
1287	73	87	2568	1	2026-02-17 00:25:38.634027	registered
1288	73	238	2568	1	2026-02-17 00:25:38.634027	registered
1289	73	298	2568	1	2026-02-17 00:25:38.634027	registered
1882	55	646	2568	1	2026-02-17 01:29:01.630699	cart
1883	55	647	2568	1	2026-02-17 01:29:01.630699	cart
1884	55	650	2568	1	2026-02-17 01:29:05.479647	cart
1260	33	125	2568	1	2026-02-17 00:21:38.730256	registered
1261	33	141	2568	1	2026-02-17 00:21:38.730256	registered
1262	33	180	2568	1	2026-02-17 00:21:38.730256	registered
1263	33	131	2568	1	2026-02-17 00:21:48.308145	registered
1264	33	133	2568	1	2026-02-17 00:21:48.308145	registered
1265	33	164	2568	1	2026-02-17 00:21:48.308145	registered
1266	33	165	2568	1	2026-02-17 00:21:48.308145	registered
1267	33	696	2568	1	2026-02-17 00:21:48.308145	registered
1268	33	104	2568	1	2026-02-17 00:21:57.810228	registered
1269	33	128	2568	1	2026-02-17 00:21:57.810228	registered
1270	33	140	2568	1	2026-02-17 00:21:57.810228	registered
1271	33	118	2568	1	2026-02-17 00:21:57.810228	registered
1272	33	300	2568	1	2026-02-17 00:21:57.810228	registered
1273	33	122	2568	1	2026-02-17 00:22:05.352392	registered
1274	33	162	2568	1	2026-02-17 00:22:05.352392	registered
1275	33	116	2568	1	2026-02-17 00:22:05.352392	registered
1276	33	137	2568	1	2026-02-17 00:22:18.322377	registered
1277	33	143	2568	1	2026-02-17 00:22:18.322377	registered
1278	33	158	2568	1	2026-02-17 00:22:18.322377	registered
1279	33	176	2568	1	2026-02-17 00:22:18.322377	registered
1280	33	108	2568	1	2026-02-17 00:22:18.322377	registered
1281	33	699	2568	1	2026-02-17 00:23:09.238363	registered
1282	33	134	2568	1	2026-02-17 00:24:16.257967	registered
1283	33	145	2568	1	2026-02-17 00:24:16.257967	registered
1290	33	147	2568	1	2026-02-17 00:26:00.318494	registered
1291	33	148	2568	1	2026-02-17 00:26:00.318494	registered
1292	33	179	2568	1	2026-02-17 00:26:35.419842	registered
1293	33	151	2568	1	2026-02-17 00:26:47.055843	registered
1294	33	156	2568	1	2026-02-17 00:26:47.055843	registered
1295	33	167	2568	1	2026-02-17 00:27:38.874835	registered
1296	33	170	2568	1	2026-02-17 00:27:54.429386	registered
1297	33	172	2568	1	2026-02-17 00:28:11.376277	registered
1813	56	655	2568	1	2026-02-17 01:23:34.449705	registered
1303	34	699	2568	1	2026-02-17 00:36:19.269872	registered
1304	34	179	2568	1	2026-02-17 00:36:48.383805	registered
1305	34	125	2568	1	2026-02-17 00:37:06.443185	registered
1306	34	141	2568	1	2026-02-17 00:37:06.443185	registered
1307	34	180	2568	1	2026-02-17 00:37:06.443185	registered
1308	34	131	2568	1	2026-02-17 00:37:17.071149	registered
1309	34	133	2568	1	2026-02-17 00:37:17.071149	registered
1310	34	164	2568	1	2026-02-17 00:37:17.071149	registered
1311	34	165	2568	1	2026-02-17 00:37:17.071149	registered
1312	34	696	2568	1	2026-02-17 00:37:17.071149	registered
1313	34	104	2568	1	2026-02-17 00:37:26.546719	registered
1314	34	128	2568	1	2026-02-17 00:37:26.546719	registered
1315	34	140	2568	1	2026-02-17 00:37:26.546719	registered
1316	34	118	2568	1	2026-02-17 00:37:26.546719	registered
1317	34	300	2568	1	2026-02-17 00:37:26.546719	registered
1318	34	122	2568	1	2026-02-17 00:38:01.71862	registered
1319	34	162	2568	1	2026-02-17 00:38:01.71862	registered
1320	34	116	2568	1	2026-02-17 00:38:01.71862	registered
1321	34	137	2568	1	2026-02-17 00:38:24.501285	registered
1322	34	143	2568	1	2026-02-17 00:38:24.501285	registered
1323	34	158	2568	1	2026-02-17 00:38:24.501285	registered
1324	34	176	2568	1	2026-02-17 00:38:24.501285	registered
1325	34	108	2568	1	2026-02-17 00:38:24.501285	registered
1326	34	151	2568	1	2026-02-17 00:38:39.12783	registered
1327	34	156	2568	1	2026-02-17 00:38:39.12783	registered
1328	34	170	2568	1	2026-02-17 00:38:56.006194	registered
1329	34	134	2568	1	2026-02-17 00:39:30.341252	registered
1330	34	145	2568	1	2026-02-17 00:39:30.341252	registered
1331	34	147	2568	1	2026-02-17 00:39:37.911486	registered
1332	34	148	2568	1	2026-02-17 00:39:37.911486	registered
1814	56	648	2568	1	2026-02-17 01:23:52.966463	registered
1815	56	649	2568	1	2026-02-17 01:23:52.966463	registered
1768	107	431	2568	1	2026-02-17 01:19:44.955273	registered
1339	34	167	2568	1	2026-02-17 00:41:18.24265	registered
1871	103	382	2568	1	2026-02-17 01:28:57.142879	registered
1872	103	432	2568	1	2026-02-17 01:28:57.142879	registered
2001	85	354	2568	1	2026-02-17 01:32:58.691683	registered
2002	85	390	2568	1	2026-02-17 01:32:58.691683	registered
2003	85	356	2568	1	2026-02-17 01:33:01.22096	registered
2004	85	388	2568	1	2026-02-17 01:33:01.22096	registered
2005	85	719	2568	1	2026-02-17 01:33:01.22096	registered
2008	85	378	2568	1	2026-02-17 01:33:06.59999	registered
2009	85	381	2568	1	2026-02-17 01:33:06.59999	registered
2010	85	90	2568	1	2026-02-17 01:33:07.604835	registered
2011	85	350	2568	1	2026-02-17 01:33:07.604835	registered
2012	85	401	2568	1	2026-02-17 01:33:07.604835	registered
2013	85	330	2568	1	2026-02-17 01:33:09.574022	registered
1298	73	57	2568	1	2026-02-17 00:32:24.888721	registered
1299	73	281	2568	1	2026-02-17 00:32:24.888721	registered
1300	73	285	2568	1	2026-02-17 00:32:24.888721	registered
1352	43	86	2568	1	2026-02-17 00:44:46.598531	registered
1353	43	519	2568	1	2026-02-17 00:44:46.598531	registered
1354	43	552	2568	1	2026-02-17 00:44:58.081993	registered
1355	43	627	2568	1	2026-02-17 00:44:58.081993	registered
1356	43	628	2568	1	2026-02-17 00:44:58.081993	registered
1357	43	522	2568	1	2026-02-17 00:45:05.448948	registered
1358	43	548	2568	1	2026-02-17 00:45:05.448948	registered
1359	43	629	2568	1	2026-02-17 00:45:05.448948	registered
1360	43	524	2568	1	2026-02-17 00:45:13.596829	registered
1361	43	566	2568	1	2026-02-17 00:45:13.596829	registered
1362	43	630	2568	1	2026-02-17 00:45:13.596829	registered
1364	43	525	2568	1	2026-02-17 00:45:57.828983	registered
1365	43	558	2568	1	2026-02-17 00:45:57.828983	registered
1366	43	534	2568	1	2026-02-17 00:46:23.537526	registered
1367	43	538	2568	1	2026-02-17 00:46:46.110715	registered
1368	43	574	2568	1	2026-02-17 00:46:46.110715	registered
1369	43	580	2568	1	2026-02-17 00:46:46.110715	registered
1370	43	542	2568	1	2026-02-17 00:46:55.648601	registered
1371	43	588	2568	1	2026-02-17 00:46:55.648601	registered
2015	85	327	2568	1	2026-02-17 01:33:11.785751	registered
1301	73	275	2568	1	2026-02-17 00:32:51.777006	registered
1302	73	313	2568	1	2026-02-17 00:32:51.777006	registered
1333	73	703	2568	1	2026-02-17 00:40:37.504555	registered
1334	73	704	2568	1	2026-02-17 00:40:37.504555	registered
1335	73	705	2568	1	2026-02-17 00:40:37.504555	registered
1336	73	706	2568	1	2026-02-17 00:40:47.312865	registered
1337	73	707	2568	1	2026-02-17 00:40:47.312865	registered
1338	73	249	2568	1	2026-02-17 00:41:10.552727	registered
1340	73	252	2568	1	2026-02-17 00:41:21.644793	registered
1341	73	304	2568	1	2026-02-17 00:41:21.644793	registered
1342	73	253	2568	1	2026-02-17 00:41:35.90512	registered
1343	73	254	2568	1	2026-02-17 00:41:47.311016	registered
1344	73	269	2568	1	2026-02-17 00:41:47.311016	registered
1345	73	290	2568	1	2026-02-17 00:42:03.161463	registered
1346	73	291	2568	1	2026-02-17 00:42:03.161463	registered
1347	73	301	2568	1	2026-02-17 00:42:43.719673	registered
1351	73	307	2568	1	2026-02-17 00:44:11.809136	registered
1363	73	312	2568	1	2026-02-17 00:45:34.817242	registered
1374	73	708	2568	1	2026-02-17 00:47:33.63971	registered
1383	73	242	2568	1	2026-02-17 00:50:44.273994	registered
1384	73	709	2568	1	2026-02-17 00:50:44.273994	registered
1171	164	591	2568	1	2026-02-16 23:51:35.909563	registered
1172	164	560	2568	1	2026-02-16 23:51:36.275934	registered
1173	164	536	2568	1	2026-02-16 23:51:36.891297	registered
1174	164	601	2568	1	2026-02-16 23:51:36.891297	registered
1175	164	518	2568	1	2026-02-16 23:51:37.372516	registered
1176	164	581	2568	1	2026-02-16 23:51:37.372516	registered
1177	164	568	2568	1	2026-02-16 23:51:37.795764	registered
1178	164	531	2568	1	2026-02-16 23:51:38.58756	registered
1179	164	598	2568	1	2026-02-16 23:51:38.58756	registered
1180	164	554	2568	1	2026-02-16 23:51:39.283137	registered
1181	164	563	2568	1	2026-02-16 23:51:39.283137	registered
1182	164	565	2568	1	2026-02-16 23:51:40.188841	registered
1183	164	577	2568	1	2026-02-16 23:51:40.188841	registered
1184	164	570	2568	1	2026-02-16 23:51:40.568086	registered
1185	164	544	2568	1	2026-02-16 23:51:41.253911	registered
1186	164	573	2568	1	2026-02-16 23:51:41.253911	registered
1187	164	594	2568	1	2026-02-16 23:51:42.120881	registered
1188	164	547	2568	1	2026-02-16 23:51:42.763339	registered
1189	164	517	2568	1	2026-02-16 23:51:43.502828	registered
1190	164	550	2568	1	2026-02-16 23:51:43.502828	registered
1191	164	589	2568	1	2026-02-16 23:51:44.205663	registered
1192	164	540	2568	1	2026-02-16 23:51:44.878613	registered
1193	164	584	2568	1	2026-02-16 23:51:44.878613	registered
1392	164	710	2568	1	2026-02-17 00:51:42.841214	registered
1372	43	583	2568	1	2026-02-17 00:46:55.648601	registered
1373	43	634	2568	1	2026-02-17 00:46:55.648601	registered
1375	43	562	2568	1	2026-02-17 00:48:23.452786	registered
1376	43	636	2568	1	2026-02-17 00:48:34.890084	registered
1377	43	637	2568	1	2026-02-17 00:48:34.890084	registered
1378	43	603	2568	1	2026-02-17 00:48:57.200441	registered
1379	43	597	2568	1	2026-02-17 00:49:19.634419	registered
1380	43	633	2568	1	2026-02-17 00:49:32.714501	registered
1381	43	631	2568	1	2026-02-17 00:50:00.691653	registered
1382	43	632	2568	1	2026-02-17 00:50:00.691653	registered
1385	43	635	2568	1	2026-02-17 00:50:45.233296	registered
1769	83	715	2568	1	2026-02-17 01:19:57.338346	registered
1770	83	716	2568	1	2026-02-17 01:19:57.338346	registered
1816	83	30	2568	1	2026-02-17 01:24:19.890416	registered
1817	83	352	2568	1	2026-02-17 01:24:19.890416	registered
1818	83	330	2568	1	2026-02-17 01:24:44.942909	registered
2016	85	335	2568	1	2026-02-17 01:33:11.785751	registered
2018	85	715	2568	1	2026-02-17 01:33:12.563548	registered
2019	85	716	2568	1	2026-02-17 01:33:12.563548	registered
1982	85	15	2568	1	2026-02-17 01:32:45.150924	registered
1962	104	368	2568	1	2026-02-17 01:31:33.199803	registered
1963	104	437	2568	1	2026-02-17 01:31:33.199803	registered
2043	55	720	2568	1	2026-02-17 01:35:47.68385	cart
2044	55	721	2568	1	2026-02-17 01:35:47.68385	cart
2014	17	374	2568	1	2026-02-17 01:33:10.484644	registered
2017	17	79	2568	1	2026-02-17 01:33:12.051476	registered
2021	17	343	2568	1	2026-02-17 01:33:15.772979	registered
2022	17	379	2568	1	2026-02-17 01:33:15.772979	registered
1408	167	591	2568	1	2026-02-17 00:52:49.662236	registered
1409	167	560	2568	1	2026-02-17 00:52:50.074694	registered
1410	167	536	2568	1	2026-02-17 00:52:50.546312	registered
1411	167	601	2568	1	2026-02-17 00:52:50.546312	registered
2024	17	102	2568	1	2026-02-17 01:33:17.932996	registered
2025	17	342	2568	1	2026-02-17 01:33:17.932996	registered
2026	17	80	2568	1	2026-02-17 01:33:19.28262	registered
1386	97	229	2568	1	2026-02-17 00:51:17.513875	registered
1387	97	317	2568	1	2026-02-17 00:51:17.513875	registered
1388	97	234	2568	1	2026-02-17 00:51:34.491748	registered
1389	97	245	2568	1	2026-02-17 00:51:34.491748	registered
1390	97	230	2568	1	2026-02-17 00:51:40.864908	registered
1391	97	268	2568	1	2026-02-17 00:51:40.864908	registered
1393	97	246	2568	1	2026-02-17 00:51:46.005905	registered
1394	97	233	2568	1	2026-02-17 00:51:54.489871	registered
1395	97	292	2568	1	2026-02-17 00:51:54.489871	registered
1396	97	239	2568	1	2026-02-17 00:51:59.440991	registered
1397	97	287	2568	1	2026-02-17 00:52:11.453177	registered
1398	97	328	2568	1	2026-02-17 00:52:19.042903	registered
1399	97	267	2568	1	2026-02-17 00:52:24.103068	registered
1400	97	270	2568	1	2026-02-17 00:52:24.103068	registered
1401	97	251	2568	1	2026-02-17 00:52:34.953858	registered
1402	97	266	2568	1	2026-02-17 00:52:34.953858	registered
1403	97	326	2568	1	2026-02-17 00:52:34.953858	registered
1412	167	518	2568	1	2026-02-17 00:52:50.932498	registered
1413	167	581	2568	1	2026-02-17 00:52:50.932498	registered
1414	167	700	2568	1	2026-02-17 00:52:51.371918	registered
1415	167	701	2568	1	2026-02-17 00:52:51.371918	registered
1416	167	702	2568	1	2026-02-17 00:52:51.371918	registered
1417	167	568	2568	1	2026-02-17 00:52:52.200859	registered
1418	167	531	2568	1	2026-02-17 00:52:53.017994	registered
1419	167	598	2568	1	2026-02-17 00:52:53.017994	registered
1420	167	554	2568	1	2026-02-17 00:52:54.136852	registered
1421	167	563	2568	1	2026-02-17 00:52:54.136852	registered
1422	167	565	2568	1	2026-02-17 00:52:54.596586	registered
1423	167	577	2568	1	2026-02-17 00:52:54.596586	registered
1424	167	570	2568	1	2026-02-17 00:52:55.413404	registered
1425	167	544	2568	1	2026-02-17 00:52:56.206378	registered
1426	167	573	2568	1	2026-02-17 00:52:56.206378	registered
1427	167	710	2568	1	2026-02-17 00:52:57.005041	registered
1428	167	594	2568	1	2026-02-17 00:52:57.846996	registered
1429	167	547	2568	1	2026-02-17 00:52:58.235808	registered
1430	167	517	2568	1	2026-02-17 00:52:59.023517	registered
1431	167	550	2568	1	2026-02-17 00:52:59.023517	registered
1432	167	589	2568	1	2026-02-17 00:52:59.706687	registered
1433	167	540	2568	1	2026-02-17 00:53:00.42785	registered
1434	167	584	2568	1	2026-02-17 00:53:00.42785	registered
1435	167	528	2568	1	2026-02-17 00:53:01.276864	registered
1404	97	315	2568	1	2026-02-17 00:52:41.088525	registered
1405	97	237	2568	1	2026-02-17 00:52:48.415437	registered
1406	97	279	2568	1	2026-02-17 00:52:48.415437	registered
1407	97	322	2568	1	2026-02-17 00:52:48.415437	registered
1436	97	232	2568	1	2026-02-17 00:53:03.985095	registered
1437	97	276	2568	1	2026-02-17 00:53:03.985095	registered
1438	97	278	2568	1	2026-02-17 00:53:03.985095	registered
1439	97	241	2568	1	2026-02-17 00:53:10.628163	registered
1440	97	293	2568	1	2026-02-17 00:53:10.628163	registered
1441	97	294	2568	1	2026-02-17 00:53:10.628163	registered
1442	97	250	2568	1	2026-02-17 00:53:20.20256	registered
1443	97	296	2568	1	2026-02-17 00:53:20.20256	registered
1446	97	316	2568	1	2026-02-17 00:53:29.677012	registered
1447	97	329	2568	1	2026-02-17 00:53:35.591618	registered
1448	97	289	2568	1	2026-02-17 00:53:40.915191	registered
1449	165	591	2568	1	2026-02-17 00:53:50.138774	registered
1450	165	560	2568	1	2026-02-17 00:53:50.620494	registered
1451	165	536	2568	1	2026-02-17 00:53:51.110104	registered
1452	165	601	2568	1	2026-02-17 00:53:51.110104	registered
1453	165	518	2568	1	2026-02-17 00:53:51.767185	registered
1454	165	581	2568	1	2026-02-17 00:53:51.767185	registered
1455	165	700	2568	1	2026-02-17 00:53:52.679292	registered
1456	165	701	2568	1	2026-02-17 00:53:52.679292	registered
1457	165	702	2568	1	2026-02-17 00:53:52.679292	registered
1458	165	568	2568	1	2026-02-17 00:53:53.508378	registered
1459	165	531	2568	1	2026-02-17 00:53:53.915706	registered
1460	165	598	2568	1	2026-02-17 00:53:53.915706	registered
1461	165	554	2568	1	2026-02-17 00:53:54.443519	registered
1462	165	563	2568	1	2026-02-17 00:53:54.443519	registered
1463	165	565	2568	1	2026-02-17 00:53:55.565932	registered
1464	165	577	2568	1	2026-02-17 00:53:55.565932	registered
1465	165	570	2568	1	2026-02-17 00:53:56.306841	registered
1466	165	544	2568	1	2026-02-17 00:53:56.988396	registered
1467	165	573	2568	1	2026-02-17 00:53:56.988396	registered
1468	165	710	2568	1	2026-02-17 00:53:58.061651	registered
1469	165	594	2568	1	2026-02-17 00:53:58.59581	registered
1470	165	547	2568	1	2026-02-17 00:53:59.348968	registered
1471	165	517	2568	1	2026-02-17 00:54:00.117128	registered
1472	165	550	2568	1	2026-02-17 00:54:00.117128	registered
1473	165	589	2568	1	2026-02-17 00:54:00.895436	registered
1474	165	540	2568	1	2026-02-17 00:54:01.759804	registered
1475	165	584	2568	1	2026-02-17 00:54:01.759804	registered
1476	165	528	2568	1	2026-02-17 00:54:02.55346	registered
1771	83	327	2568	1	2026-02-17 01:20:22.03198	registered
1772	83	335	2568	1	2026-02-17 01:20:22.03198	registered
1885	55	659	2568	1	2026-02-17 01:29:05.479647	cart
1889	55	640	2568	1	2026-02-17 01:29:09.358842	cart
1890	55	665	2568	1	2026-02-17 01:29:09.358842	cart
1891	55	666	2568	1	2026-02-17 01:29:09.358842	cart
1892	55	661	2568	1	2026-02-17 01:29:10.151504	cart
1893	55	642	2568	1	2026-02-17 01:29:10.151504	cart
1900	55	648	2568	1	2026-02-17 01:29:14.950638	cart
1901	55	649	2568	1	2026-02-17 01:29:14.950638	cart
1505	95	289	2568	1	2026-02-17 00:55:21.591699	registered
1509	95	329	2568	1	2026-02-17 00:55:31.886391	registered
1510	95	316	2568	1	2026-02-17 00:55:35.681891	registered
1513	95	250	2568	1	2026-02-17 00:55:44.081523	registered
1514	95	296	2568	1	2026-02-17 00:55:44.081523	registered
1515	95	241	2568	1	2026-02-17 00:55:56.044369	registered
1516	95	293	2568	1	2026-02-17 00:55:56.044369	registered
1517	95	294	2568	1	2026-02-17 00:55:56.044369	registered
1518	95	232	2568	1	2026-02-17 00:56:03.257713	registered
1477	178	611	2568	1	2026-02-17 00:54:58.2063	registered
1478	178	626	2568	1	2026-02-17 00:54:58.870907	registered
1479	178	610	2568	1	2026-02-17 00:54:59.629308	registered
1480	178	607	2568	1	2026-02-17 00:55:00.011209	registered
1481	178	620	2568	1	2026-02-17 00:55:00.011209	registered
1482	178	608	2568	1	2026-02-17 00:55:00.708285	registered
1483	178	604	2568	1	2026-02-17 00:55:01.105553	registered
1484	178	612	2568	1	2026-02-17 00:55:01.105553	registered
1485	178	615	2568	1	2026-02-17 00:55:01.7811	registered
1904	55	638	2568	1	2026-02-17 01:29:17.689639	cart
1905	55	653	2568	1	2026-02-17 01:29:17.689639	cart
1906	55	657	2568	1	2026-02-17 01:29:17.689639	cart
1907	55	655	2568	1	2026-02-17 01:29:18.623568	cart
1909	55	641	2568	1	2026-02-17 01:29:22.07036	cart
1910	55	645	2568	1	2026-02-17 01:29:22.07036	cart
1911	55	664	2568	1	2026-02-17 01:29:22.07036	cart
1496	74	236	2568	1	2026-02-17 00:55:06.041808	registered
1497	74	288	2568	1	2026-02-17 00:55:06.041808	registered
1498	74	310	2568	1	2026-02-17 00:55:06.041808	registered
1502	74	87	2568	1	2026-02-17 00:55:14.845443	registered
1503	74	238	2568	1	2026-02-17 00:55:14.845443	registered
1504	74	298	2568	1	2026-02-17 00:55:14.845443	registered
1506	74	57	2568	1	2026-02-17 00:55:29.989831	registered
1507	74	281	2568	1	2026-02-17 00:55:29.989831	registered
1508	74	285	2568	1	2026-02-17 00:55:29.989831	registered
1511	74	275	2568	1	2026-02-17 00:55:39.150537	registered
1512	74	313	2568	1	2026-02-17 00:55:39.150537	registered
1521	74	706	2568	1	2026-02-17 00:56:04.780575	registered
1522	74	707	2568	1	2026-02-17 00:56:04.780575	registered
1526	74	249	2568	1	2026-02-17 00:56:16.055381	registered
1527	74	252	2568	1	2026-02-17 00:56:23.55677	registered
1528	74	304	2568	1	2026-02-17 00:56:23.55677	registered
1529	74	253	2568	1	2026-02-17 00:56:31.310364	registered
1530	74	708	2568	1	2026-02-17 00:56:31.310364	registered
1532	74	254	2568	1	2026-02-17 00:56:38.79222	registered
1533	74	269	2568	1	2026-02-17 00:56:38.79222	registered
1537	74	290	2568	1	2026-02-17 00:56:46.975498	registered
1538	74	291	2568	1	2026-02-17 00:56:46.975498	registered
1542	74	301	2568	1	2026-02-17 00:56:56.03151	registered
1544	74	307	2568	1	2026-02-17 00:57:06.741133	registered
1548	74	242	2568	1	2026-02-17 00:57:22.911718	registered
1549	74	709	2568	1	2026-02-17 00:57:22.911718	registered
1519	95	276	2568	1	2026-02-17 00:56:03.257713	registered
1520	95	278	2568	1	2026-02-17 00:56:03.257713	registered
1523	95	237	2568	1	2026-02-17 00:56:09.3546	registered
1524	95	279	2568	1	2026-02-17 00:56:09.3546	registered
1525	95	322	2568	1	2026-02-17 00:56:09.3546	registered
1531	95	315	2568	1	2026-02-17 00:56:34.132259	registered
1534	95	251	2568	1	2026-02-17 00:56:38.885381	registered
1535	95	266	2568	1	2026-02-17 00:56:38.885381	registered
1536	95	326	2568	1	2026-02-17 00:56:38.885381	registered
1539	95	267	2568	1	2026-02-17 00:56:50.317415	registered
1540	95	270	2568	1	2026-02-17 00:56:50.317415	registered
1541	95	328	2568	1	2026-02-17 00:56:55.390604	registered
1543	95	287	2568	1	2026-02-17 00:57:01.607963	registered
1545	95	239	2568	1	2026-02-17 00:57:12.602347	registered
1546	95	233	2568	1	2026-02-17 00:57:17.723962	registered
1547	95	292	2568	1	2026-02-17 00:57:17.723962	registered
1550	95	246	2568	1	2026-02-17 00:57:27.986757	registered
1551	95	230	2568	1	2026-02-17 00:57:32.88254	registered
1552	95	268	2568	1	2026-02-17 00:57:32.88254	registered
1553	95	234	2568	1	2026-02-17 00:57:38.340582	registered
1554	95	245	2568	1	2026-02-17 00:57:38.340582	registered
1555	95	229	2568	1	2026-02-17 00:57:43.176867	registered
1556	95	317	2568	1	2026-02-17 00:57:43.176867	registered
1557	74	703	2568	1	2026-02-17 00:58:42.045759	registered
1558	74	704	2568	1	2026-02-17 00:58:42.045759	registered
1559	74	705	2568	1	2026-02-17 00:58:42.045759	registered
2438	148	596	2568	1	2026-02-18 02:00:20.71734	registered
1019	2	82	2568	1	2026-02-16 21:15:24.57256	registered
1020	2	695	2568	1	2026-02-16 21:17:43.373989	registered
1774	56	638	2568	1	2026-02-17 01:20:22.383401	registered
1775	56	653	2568	1	2026-02-17 01:20:22.383401	registered
1776	56	657	2568	1	2026-02-17 01:20:22.383401	registered
1777	56	639	2568	1	2026-02-17 01:20:30.747487	registered
1778	56	651	2568	1	2026-02-17 01:20:30.747487	registered
1592	44	86	2568	1	2026-02-17 01:01:54.258239	registered
1593	44	519	2568	1	2026-02-17 01:01:54.258239	registered
1600	44	538	2568	1	2026-02-17 01:02:08.275333	registered
1601	44	574	2568	1	2026-02-17 01:02:08.275333	registered
1602	44	580	2568	1	2026-02-17 01:02:08.275333	registered
1607	44	524	2568	1	2026-02-17 01:02:30.06055	registered
1608	44	566	2568	1	2026-02-17 01:02:30.06055	registered
1609	44	630	2568	1	2026-02-17 01:02:30.06055	registered
1611	44	552	2568	1	2026-02-17 01:02:38.849221	registered
1612	44	627	2568	1	2026-02-17 01:02:38.849221	registered
1613	44	628	2568	1	2026-02-17 01:02:38.849221	registered
1616	44	633	2568	1	2026-02-17 01:02:47.485561	registered
1560	93	229	2568	1	2026-02-17 00:59:10.871228	registered
1561	93	317	2568	1	2026-02-17 00:59:10.871228	registered
1562	93	234	2568	1	2026-02-17 00:59:17.475149	registered
1563	93	245	2568	1	2026-02-17 00:59:17.475149	registered
1564	93	230	2568	1	2026-02-17 00:59:23.056578	registered
1565	93	268	2568	1	2026-02-17 00:59:23.056578	registered
1566	93	246	2568	1	2026-02-17 00:59:27.894688	registered
1567	93	233	2568	1	2026-02-17 00:59:32.127902	registered
1568	93	292	2568	1	2026-02-17 00:59:32.127902	registered
1569	93	239	2568	1	2026-02-17 00:59:37.603841	registered
1570	93	287	2568	1	2026-02-17 01:00:17.291118	registered
1571	93	328	2568	1	2026-02-17 01:00:22.893213	registered
1572	93	267	2568	1	2026-02-17 01:00:28.757839	registered
1895	103	375	2568	1	2026-02-17 01:29:11.993221	registered
1896	103	377	2568	1	2026-02-17 01:29:11.993221	registered
1897	103	433	2568	1	2026-02-17 01:29:11.993221	registered
1916	103	353	2568	1	2026-02-17 01:29:25.488423	registered
1917	103	430	2568	1	2026-02-17 01:29:25.488423	registered
1926	103	351	2568	1	2026-02-17 01:29:36.691281	registered
1589	75	236	2568	1	2026-02-17 01:01:49.375754	registered
1590	75	288	2568	1	2026-02-17 01:01:49.375754	registered
1591	75	310	2568	1	2026-02-17 01:01:49.375754	registered
1594	75	87	2568	1	2026-02-17 01:02:00.545028	registered
1595	75	238	2568	1	2026-02-17 01:02:00.545028	registered
1596	75	298	2568	1	2026-02-17 01:02:00.545028	registered
1597	75	57	2568	1	2026-02-17 01:02:08.099266	registered
1598	75	281	2568	1	2026-02-17 01:02:08.099266	registered
1599	75	285	2568	1	2026-02-17 01:02:08.099266	registered
1603	75	275	2568	1	2026-02-17 01:02:16.899395	registered
1604	75	313	2568	1	2026-02-17 01:02:16.899395	registered
1605	75	706	2568	1	2026-02-17 01:02:24.671447	registered
1606	75	707	2568	1	2026-02-17 01:02:24.671447	registered
1610	75	249	2568	1	2026-02-17 01:02:32.306861	registered
1614	75	252	2568	1	2026-02-17 01:02:39.733483	registered
1615	75	304	2568	1	2026-02-17 01:02:39.733483	registered
1617	75	253	2568	1	2026-02-17 01:02:47.868626	registered
1618	75	708	2568	1	2026-02-17 01:02:47.868626	registered
1619	75	254	2568	1	2026-02-17 01:02:56.846299	registered
1620	75	269	2568	1	2026-02-17 01:02:56.846299	registered
1625	75	290	2568	1	2026-02-17 01:03:03.360637	registered
1626	75	291	2568	1	2026-02-17 01:03:03.360637	registered
1630	75	301	2568	1	2026-02-17 01:03:10.06983	registered
1631	75	307	2568	1	2026-02-17 01:03:19.123133	registered
1632	75	242	2568	1	2026-02-17 01:03:27.19924	registered
1633	75	709	2568	1	2026-02-17 01:03:27.19924	registered
1634	75	703	2568	1	2026-02-17 01:03:34.623725	registered
1635	75	704	2568	1	2026-02-17 01:03:34.623725	registered
1636	75	705	2568	1	2026-02-17 01:03:34.623725	registered
1781	83	354	2568	1	2026-02-17 01:20:36.836162	registered
1782	83	390	2568	1	2026-02-17 01:20:36.836162	registered
1838	107	717	2568	1	2026-02-17 01:25:52.884704	registered
1839	107	718	2568	1	2026-02-17 01:25:52.884704	registered
1912	55	654	2568	1	2026-02-17 01:29:22.971407	cart
1913	55	663	2568	1	2026-02-17 01:29:22.971407	cart
1964	104	339	2568	1	2026-02-17 01:31:37.796036	registered
1965	104	362	2568	1	2026-02-17 01:31:37.796036	registered
1966	104	344	2568	1	2026-02-17 01:31:43.303412	registered
1967	104	392	2568	1	2026-02-17 01:31:43.303412	registered
1968	104	400	2568	1	2026-02-17 01:31:49.378993	registered
1969	104	334	2568	1	2026-02-17 01:31:55.20449	registered
1970	104	436	2568	1	2026-02-17 01:31:55.20449	registered
1971	104	442	2568	1	2026-02-17 01:32:01.006235	registered
1972	104	357	2568	1	2026-02-17 01:32:09.253225	registered
1973	104	440	2568	1	2026-02-17 01:32:14.456117	registered
1974	104	382	2568	1	2026-02-17 01:32:19.484363	registered
1975	104	432	2568	1	2026-02-17 01:32:19.484363	registered
1976	104	375	2568	1	2026-02-17 01:32:28.896839	registered
1977	104	377	2568	1	2026-02-17 01:32:28.896839	registered
1978	104	433	2568	1	2026-02-17 01:32:28.896839	registered
1979	104	351	2568	1	2026-02-17 01:32:36.23638	registered
1980	104	353	2568	1	2026-02-17 01:32:41.42973	registered
1981	104	430	2568	1	2026-02-17 01:32:41.42973	registered
1987	104	385	2568	1	2026-02-17 01:32:48.622064	registered
1988	104	386	2568	1	2026-02-17 01:32:48.622064	registered
2000	104	431	2568	1	2026-02-17 01:32:58.223353	registered
2006	104	717	2568	1	2026-02-17 01:33:06.131941	registered
2007	104	718	2568	1	2026-02-17 01:33:06.131941	registered
2020	104	355	2568	1	2026-02-17 01:33:15.39041	registered
2027	104	444	2568	1	2026-02-17 01:33:21.135431	registered
2036	104	429	2568	1	2026-02-17 01:33:26.690524	registered
2410	148	723	2568	1	2026-02-18 02:00:01.064384	registered
2028	17	367	2568	1	2026-02-17 01:33:21.373723	registered
2029	17	384	2568	1	2026-02-17 01:33:21.373723	registered
2030	17	338	2568	1	2026-02-17 01:33:24.255133	registered
2031	17	333	2568	1	2026-02-17 01:33:24.255133	registered
1961	17	72	2568	1	2026-02-17 01:30:47.334351	registered
1879	17	348	2568	1	2026-02-17 01:29:00.398075	registered
1880	17	340	2568	1	2026-02-17 01:29:00.398075	registered
1881	17	363	2568	1	2026-02-17 01:29:00.398075	registered
1886	17	100	2568	1	2026-02-17 01:29:09.196054	registered
1887	17	341	2568	1	2026-02-17 01:29:09.196054	registered
1888	17	365	2568	1	2026-02-17 01:29:09.196054	registered
1898	17	78	2568	1	2026-02-17 01:29:13.80709	registered
1899	17	324	2568	1	2026-02-17 01:29:13.80709	registered
2032	17	347	2568	1	2026-02-17 01:33:24.255133	registered
2033	17	323	2568	1	2026-02-17 01:33:26.193637	registered
2034	17	321	2568	1	2026-02-17 01:33:26.193637	registered
2035	17	336	2568	1	2026-02-17 01:33:26.193637	registered
2038	17	71	2568	1	2026-02-17 01:33:29.041697	registered
2039	17	101	2568	1	2026-02-17 01:33:29.041697	registered
2411	148	732	2568	1	2026-02-18 02:00:02.142686	registered
2041	17	349	2568	1	2026-02-17 01:33:40.129178	registered
2042	17	383	2568	1	2026-02-17 01:33:40.129178	registered
2045	17	722	2568	1	2026-02-17 01:37:44.152695	registered
1915	17	369	2568	1	2026-02-17 01:29:24.190076	registered
1921	17	371	2568	1	2026-02-17 01:29:29.890913	registered
1922	17	373	2568	1	2026-02-17 01:29:29.890913	registered
2412	148	543	2568	1	2026-02-18 02:00:04.318596	registered
2413	148	586	2568	1	2026-02-18 02:00:04.318596	registered
2414	148	587	2568	1	2026-02-18 02:00:05.199177	registered
2415	148	555	2568	1	2026-02-18 02:00:06.052463	registered
2416	148	724	2568	1	2026-02-18 02:00:06.851936	registered
2417	148	725	2568	1	2026-02-18 02:00:06.851936	registered
2418	148	526	2568	1	2026-02-18 02:00:08.698637	registered
2419	148	600	2568	1	2026-02-18 02:00:08.698637	registered
2420	148	539	2568	1	2026-02-18 02:00:09.503184	registered
2421	148	541	2568	1	2026-02-18 02:00:09.503184	registered
2422	148	551	2568	1	2026-02-18 02:00:10.329446	registered
2423	148	535	2568	1	2026-02-18 02:00:11.34138	registered
2424	148	564	2568	1	2026-02-18 02:00:11.34138	registered
2425	148	728	2568	1	2026-02-18 02:00:13.369177	registered
2426	148	729	2568	1	2026-02-18 02:00:13.369177	registered
1621	44	542	2568	1	2026-02-17 01:02:57.286914	registered
1622	44	588	2568	1	2026-02-17 01:02:57.286914	registered
1623	44	583	2568	1	2026-02-17 01:02:57.286914	registered
1624	44	634	2568	1	2026-02-17 01:02:57.286914	registered
1627	44	522	2568	1	2026-02-17 01:03:05.558572	registered
1628	44	548	2568	1	2026-02-17 01:03:05.558572	registered
1629	44	629	2568	1	2026-02-17 01:03:05.558572	registered
1637	44	635	2568	1	2026-02-17 01:04:16.373316	registered
1638	44	636	2568	1	2026-02-17 01:04:25.674699	registered
1639	44	637	2568	1	2026-02-17 01:04:25.674699	registered
1640	44	631	2568	1	2026-02-17 01:04:32.932103	registered
1641	44	632	2568	1	2026-02-17 01:04:32.932103	registered
1642	44	525	2568	1	2026-02-17 01:05:09.258995	registered
1643	44	558	2568	1	2026-02-17 01:05:09.258995	registered
1644	44	562	2568	1	2026-02-17 01:05:38.21272	registered
1645	44	597	2568	1	2026-02-17 01:06:17.960445	registered
1646	73	714	2568	1	2026-02-17 01:06:36.569766	registered
1649	75	714	2568	1	2026-02-17 01:07:24.968472	registered
1650	75	312	2568	1	2026-02-17 01:08:00.529508	registered
1651	74	312	2568	1	2026-02-17 01:08:21.047419	registered
1486	178	618	2568	1	2026-02-17 00:55:02.650561	registered
1487	178	622	2568	1	2026-02-17 00:55:02.650561	registered
1488	178	613	2568	1	2026-02-17 00:55:02.999226	registered
1489	178	616	2568	1	2026-02-17 00:55:03.695359	registered
1490	178	617	2568	1	2026-02-17 00:55:03.695359	registered
1491	178	623	2568	1	2026-02-17 00:55:04.413809	registered
1492	178	614	2568	1	2026-02-17 00:55:04.82624	registered
1493	178	605	2568	1	2026-02-17 00:55:05.568927	registered
1494	178	624	2568	1	2026-02-17 00:55:05.568927	registered
1495	178	621	2568	1	2026-02-17 00:55:06.004066	registered
1499	178	625	2568	1	2026-02-17 00:55:06.710791	registered
1500	178	606	2568	1	2026-02-17 00:55:07.531209	registered
1501	178	619	2568	1	2026-02-17 00:55:08.39004	registered
1648	178	713	2568	1	2026-02-17 01:07:18.761857	registered
1652	74	714	2568	1	2026-02-17 01:09:08.125073	registered
1655	179	611	2568	1	2026-02-17 01:09:42.997344	registered
1656	179	626	2568	1	2026-02-17 01:09:43.574908	registered
1657	179	610	2568	1	2026-02-17 01:09:44.052401	registered
1658	179	607	2568	1	2026-02-17 01:09:45.008797	registered
1659	179	620	2568	1	2026-02-17 01:09:45.008797	registered
1660	179	608	2568	1	2026-02-17 01:09:45.435198	registered
1661	179	711	2568	1	2026-02-17 01:09:46.192987	registered
1662	179	712	2568	1	2026-02-17 01:09:46.192987	registered
1663	179	604	2568	1	2026-02-17 01:09:46.579253	registered
1664	179	612	2568	1	2026-02-17 01:09:46.579253	registered
1665	179	615	2568	1	2026-02-17 01:09:47.325087	registered
1666	179	618	2568	1	2026-02-17 01:09:48.064935	registered
1667	179	622	2568	1	2026-02-17 01:09:48.064935	registered
1668	179	613	2568	1	2026-02-17 01:09:48.434319	registered
1669	179	616	2568	1	2026-02-17 01:09:49.300359	registered
1670	179	617	2568	1	2026-02-17 01:09:49.300359	registered
1671	179	623	2568	1	2026-02-17 01:09:50.103437	registered
1672	179	614	2568	1	2026-02-17 01:09:51.062695	registered
1673	179	605	2568	1	2026-02-17 01:09:51.436532	registered
1674	179	624	2568	1	2026-02-17 01:09:51.436532	registered
1675	179	713	2568	1	2026-02-17 01:09:52.279135	registered
1676	179	621	2568	1	2026-02-17 01:09:52.658425	registered
1677	179	625	2568	1	2026-02-17 01:09:53.463297	registered
1678	179	606	2568	1	2026-02-17 01:09:54.137825	registered
1679	179	619	2568	1	2026-02-17 01:09:54.855754	registered
1791	83	356	2568	1	2026-02-17 01:20:51.231154	registered
1792	83	388	2568	1	2026-02-17 01:20:51.231154	registered
1680	180	611	2568	1	2026-02-17 01:10:41.258377	registered
1681	180	626	2568	1	2026-02-17 01:10:41.696308	registered
1682	180	610	2568	1	2026-02-17 01:10:42.154221	registered
1683	180	607	2568	1	2026-02-17 01:10:42.525856	registered
1684	180	620	2568	1	2026-02-17 01:10:42.525856	registered
1685	180	608	2568	1	2026-02-17 01:10:42.968494	registered
1686	180	711	2568	1	2026-02-17 01:10:43.687144	registered
1687	180	712	2568	1	2026-02-17 01:10:43.687144	registered
1688	180	604	2568	1	2026-02-17 01:10:44.394554	registered
1689	180	612	2568	1	2026-02-17 01:10:44.394554	registered
1690	180	615	2568	1	2026-02-17 01:10:46.017537	registered
1691	180	618	2568	1	2026-02-17 01:10:46.334476	registered
1692	180	622	2568	1	2026-02-17 01:10:46.334476	registered
1693	180	613	2568	1	2026-02-17 01:10:47.144467	registered
1694	180	616	2568	1	2026-02-17 01:10:47.857105	registered
1695	180	617	2568	1	2026-02-17 01:10:47.857105	registered
1696	180	623	2568	1	2026-02-17 01:10:48.537755	registered
1697	180	614	2568	1	2026-02-17 01:10:49.36631	registered
1698	180	605	2568	1	2026-02-17 01:10:50.175335	registered
1699	180	624	2568	1	2026-02-17 01:10:50.175335	registered
1700	180	713	2568	1	2026-02-17 01:10:50.986373	registered
1701	180	621	2568	1	2026-02-17 01:10:51.631682	registered
1793	83	358	2568	1	2026-02-17 01:21:01.632172	registered
1794	83	359	2568	1	2026-02-17 01:21:01.632172	registered
1779	56	652	2568	1	2026-02-17 01:20:30.747487	registered
1780	56	667	2568	1	2026-02-17 01:20:30.747487	registered
1783	56	640	2568	1	2026-02-17 01:20:36.923097	registered
1784	56	665	2568	1	2026-02-17 01:20:36.923097	registered
1785	56	666	2568	1	2026-02-17 01:20:36.923097	registered
1786	56	641	2568	1	2026-02-17 01:20:43.192524	registered
1787	56	645	2568	1	2026-02-17 01:20:43.192524	registered
1788	56	664	2568	1	2026-02-17 01:20:43.192524	registered
1789	56	646	2568	1	2026-02-17 01:20:49.306684	registered
1790	56	647	2568	1	2026-02-17 01:20:49.306684	registered
1795	56	650	2568	1	2026-02-17 01:21:06.465979	registered
1796	56	659	2568	1	2026-02-17 01:21:06.465979	registered
2427	148	557	2568	1	2026-02-18 02:00:14.300255	registered
2428	148	530	2568	1	2026-02-18 02:00:15.089276	registered
2429	148	582	2568	1	2026-02-18 02:00:15.089276	registered
2430	148	593	2568	1	2026-02-18 02:00:16.058076	registered
2431	148	590	2568	1	2026-02-18 02:00:16.912665	registered
1702	180	625	2568	1	2026-02-17 01:10:52.328638	registered
1703	180	606	2568	1	2026-02-17 01:10:53.143237	registered
1704	180	619	2568	1	2026-02-17 01:10:53.578066	registered
1573	93	270	2568	1	2026-02-17 01:00:28.757839	registered
1574	93	251	2568	1	2026-02-17 01:00:39.649473	registered
1575	93	266	2568	1	2026-02-17 01:00:39.649473	registered
1576	93	326	2568	1	2026-02-17 01:00:39.649473	registered
1577	93	315	2568	1	2026-02-17 01:00:46.129605	registered
1578	93	237	2568	1	2026-02-17 01:00:52.255979	registered
1579	93	279	2568	1	2026-02-17 01:00:52.255979	registered
1580	93	322	2568	1	2026-02-17 01:00:52.255979	registered
1581	93	232	2568	1	2026-02-17 01:00:57.280154	registered
1582	93	276	2568	1	2026-02-17 01:00:57.280154	registered
1583	93	278	2568	1	2026-02-17 01:00:57.280154	registered
1584	93	241	2568	1	2026-02-17 01:01:02.340741	registered
1585	93	293	2568	1	2026-02-17 01:01:02.340741	registered
1586	93	294	2568	1	2026-02-17 01:01:02.340741	registered
1587	93	250	2568	1	2026-02-17 01:01:16.625212	registered
1588	93	296	2568	1	2026-02-17 01:01:16.625212	registered
1705	93	316	2568	1	2026-02-17 01:11:29.244859	registered
1706	93	329	2568	1	2026-02-17 01:11:36.539079	registered
1708	93	289	2568	1	2026-02-17 01:11:41.344686	registered
1707	45	597	2568	1	2026-02-17 01:11:38.697567	registered
1709	45	636	2568	1	2026-02-17 01:11:48.429094	registered
1710	45	637	2568	1	2026-02-17 01:11:48.429094	registered
1711	45	631	2568	1	2026-02-17 01:11:55.143878	registered
1712	45	632	2568	1	2026-02-17 01:11:55.143878	registered
1713	45	633	2568	1	2026-02-17 01:12:05.473753	registered
1714	45	542	2568	1	2026-02-17 01:12:20.200249	registered
1715	45	588	2568	1	2026-02-17 01:12:20.200249	registered
1716	45	583	2568	1	2026-02-17 01:12:20.200249	registered
1717	45	634	2568	1	2026-02-17 01:12:20.200249	registered
1721	45	562	2568	1	2026-02-17 01:12:27.36663	registered
1718	83	90	2568	1	2026-02-17 01:12:26.99907	registered
1719	83	350	2568	1	2026-02-17 01:12:26.99907	registered
1720	83	401	2568	1	2026-02-17 01:12:26.99907	registered
1797	56	643	2568	1	2026-02-17 01:21:30.97207	registered
1798	56	658	2568	1	2026-02-17 01:21:30.97207	registered
1804	56	661	2568	1	2026-02-17 01:22:26.432293	registered
1805	56	642	2568	1	2026-02-17 01:22:26.432293	registered
1806	56	662	2568	1	2026-02-17 01:22:33.313029	registered
1807	56	654	2568	1	2026-02-17 01:22:39.909825	registered
1808	56	663	2568	1	2026-02-17 01:22:39.909825	registered
1747	107	368	2568	1	2026-02-17 01:17:57.229902	registered
1748	107	437	2568	1	2026-02-17 01:17:57.229902	registered
1749	107	339	2568	1	2026-02-17 01:18:01.773361	registered
1750	107	362	2568	1	2026-02-17 01:18:01.773361	registered
1751	107	344	2568	1	2026-02-17 01:18:09.504167	registered
1752	107	392	2568	1	2026-02-17 01:18:09.504167	registered
1753	107	400	2568	1	2026-02-17 01:18:14.367374	registered
1754	107	334	2568	1	2026-02-17 01:18:19.890399	registered
1843	107	355	2568	1	2026-02-17 01:26:08.097102	registered
1844	107	444	2568	1	2026-02-17 01:26:12.456704	registered
1845	107	429	2568	1	2026-02-17 01:26:16.760365	registered
2432	148	576	2568	1	2026-02-18 02:00:16.912665	registered
2433	148	726	2568	1	2026-02-18 02:00:18.81001	registered
2434	148	521	2568	1	2026-02-18 02:00:19.746524	registered
1918	84	15	2568	1	2026-02-17 01:29:29.223897	registered
1919	84	325	2568	1	2026-02-17 01:29:29.223897	registered
1923	84	366	2568	1	2026-02-17 01:29:30.630373	registered
1924	84	398	2568	1	2026-02-17 01:29:31.74891	registered
1925	84	376	2568	1	2026-02-17 01:29:32.342665	registered
1927	84	332	2568	1	2026-02-17 01:29:39.21541	registered
1928	84	360	2568	1	2026-02-17 01:29:39.21541	registered
1929	84	387	2568	1	2026-02-17 01:29:39.21541	registered
1930	84	358	2568	1	2026-02-17 01:29:40.987825	registered
1931	84	359	2568	1	2026-02-17 01:29:40.987825	registered
1932	84	403	2568	1	2026-02-17 01:29:43.734422	registered
1933	84	45	2568	1	2026-02-17 01:29:44.724789	registered
1934	84	372	2568	1	2026-02-17 01:29:44.724789	registered
1935	84	399	2568	1	2026-02-17 01:29:44.724789	registered
1936	84	354	2568	1	2026-02-17 01:29:46.485379	registered
1937	84	390	2568	1	2026-02-17 01:29:46.485379	registered
1940	84	356	2568	1	2026-02-17 01:29:52.38213	registered
1941	84	388	2568	1	2026-02-17 01:29:52.38213	registered
1942	84	719	2568	1	2026-02-17 01:29:52.38213	registered
1943	84	378	2568	1	2026-02-17 01:29:55.677649	registered
1944	84	381	2568	1	2026-02-17 01:29:55.677649	registered
1945	84	90	2568	1	2026-02-17 01:29:56.370742	registered
1946	84	350	2568	1	2026-02-17 01:29:56.370742	registered
1947	84	401	2568	1	2026-02-17 01:29:56.370742	registered
1948	84	330	2568	1	2026-02-17 01:29:57.159064	registered
1949	84	327	2568	1	2026-02-17 01:29:59.858259	registered
2435	148	579	2568	1	2026-02-18 02:00:19.746524	registered
2436	148	569	2568	1	2026-02-18 02:00:20.71734	registered
2437	148	572	2568	1	2026-02-18 02:00:20.71734	registered
2068	55	662	2568	1	2026-02-17 01:40:16.235588	cart
2046	113	461	2568	1	2026-02-17 01:38:26.655473	registered
2047	113	489	2568	1	2026-02-17 01:38:26.655473	registered
2048	113	446	2568	1	2026-02-17 01:38:32.47578	registered
2049	113	503	2568	1	2026-02-17 01:38:32.47578	registered
2050	113	462	2568	1	2026-02-17 01:38:38.040508	registered
2051	113	473	2568	1	2026-02-17 01:38:38.040508	registered
2052	113	496	2568	1	2026-02-17 01:38:43.789729	registered
2053	113	449	2568	1	2026-02-17 01:38:49.453383	registered
2054	113	491	2568	1	2026-02-17 01:38:49.453383	registered
2055	113	481	2568	1	2026-02-17 01:39:00.858925	registered
2056	113	501	2568	1	2026-02-17 01:39:10.374867	registered
2057	113	479	2568	1	2026-02-17 01:39:16.208839	registered
2058	113	475	2568	1	2026-02-17 01:39:20.71993	registered
2059	113	509	2568	1	2026-02-17 01:39:20.71993	registered
2060	113	483	2568	1	2026-02-17 01:39:25.979261	registered
2061	113	487	2568	1	2026-02-17 01:39:25.979261	registered
2062	113	515	2568	1	2026-02-17 01:39:30.151666	registered
2063	113	494	2568	1	2026-02-17 01:39:34.513554	registered
2064	113	451	2568	1	2026-02-17 01:39:45.711818	registered
2065	113	484	2568	1	2026-02-17 01:39:45.711818	registered
2066	113	492	2568	1	2026-02-17 01:39:56.464485	registered
2067	113	513	2568	1	2026-02-17 01:39:56.464485	registered
2069	113	506	2568	1	2026-02-17 01:40:17.435998	registered
2070	113	467	2568	1	2026-02-17 01:40:26.321497	registered
2071	113	498	2568	1	2026-02-17 01:40:26.321497	registered
2072	113	459	2568	1	2026-02-17 01:40:33.635552	registered
2073	114	461	2568	1	2026-02-17 01:41:59.050524	registered
2074	114	489	2568	1	2026-02-17 01:41:59.050524	registered
2075	114	446	2568	1	2026-02-17 01:42:03.66222	registered
2076	114	503	2568	1	2026-02-17 01:42:03.66222	registered
2077	114	462	2568	1	2026-02-17 01:42:08.150548	registered
2078	114	473	2568	1	2026-02-17 01:42:08.150548	registered
2079	114	496	2568	1	2026-02-17 01:42:13.270569	registered
2080	114	449	2568	1	2026-02-17 01:42:18.802153	registered
2081	114	491	2568	1	2026-02-17 01:42:18.802153	registered
2082	114	481	2568	1	2026-02-17 01:42:23.29493	registered
2083	114	501	2568	1	2026-02-17 01:42:31.46091	registered
2084	114	479	2568	1	2026-02-17 01:43:00.536083	registered
2085	114	475	2568	1	2026-02-17 01:43:09.575774	registered
2086	114	509	2568	1	2026-02-17 01:43:09.575774	registered
2087	114	483	2568	1	2026-02-17 01:43:16.584475	registered
2088	114	487	2568	1	2026-02-17 01:43:16.584475	registered
2089	114	515	2568	1	2026-02-17 01:43:21.517553	registered
2090	114	451	2568	1	2026-02-17 01:43:35.253872	registered
2091	114	484	2568	1	2026-02-17 01:43:35.253872	registered
2092	114	492	2568	1	2026-02-17 01:43:43.116172	registered
2093	114	513	2568	1	2026-02-17 01:43:43.116172	registered
2094	114	506	2568	1	2026-02-17 01:43:51.213625	registered
2095	114	467	2568	1	2026-02-17 01:43:59.488537	registered
2096	114	498	2568	1	2026-02-17 01:43:59.488537	registered
2097	114	459	2568	1	2026-02-17 01:44:06.165869	registered
2098	115	461	2568	1	2026-02-17 01:45:03.758576	registered
2099	115	489	2568	1	2026-02-17 01:45:03.758576	registered
2100	115	446	2568	1	2026-02-17 01:45:08.728601	registered
2101	115	503	2568	1	2026-02-17 01:45:08.728601	registered
2102	115	462	2568	1	2026-02-17 01:45:12.675666	registered
2103	115	473	2568	1	2026-02-17 01:45:12.675666	registered
2104	115	496	2568	1	2026-02-17 01:45:20.242976	registered
2105	115	449	2568	1	2026-02-17 01:45:25.664545	registered
2106	115	491	2568	1	2026-02-17 01:45:25.664545	registered
2107	115	481	2568	1	2026-02-17 01:45:29.730789	registered
2108	115	501	2568	1	2026-02-17 01:45:35.971453	registered
2109	115	479	2568	1	2026-02-17 01:45:41.211529	registered
2110	115	475	2568	1	2026-02-17 01:45:47.619608	registered
2111	115	509	2568	1	2026-02-17 01:45:47.619608	registered
2112	115	483	2568	1	2026-02-17 01:45:54.359164	registered
2113	115	487	2568	1	2026-02-17 01:45:54.359164	registered
2114	115	515	2568	1	2026-02-17 01:45:59.191284	registered
2115	115	494	2568	1	2026-02-17 01:46:03.306565	registered
2116	115	451	2568	1	2026-02-17 01:46:10.198159	registered
2117	115	484	2568	1	2026-02-17 01:46:10.198159	registered
2118	115	492	2568	1	2026-02-17 01:46:16.967263	registered
2119	115	513	2568	1	2026-02-17 01:46:16.967263	registered
2120	115	506	2568	1	2026-02-17 01:46:24.251946	registered
2121	115	467	2568	1	2026-02-17 01:46:33.159366	registered
2122	115	498	2568	1	2026-02-17 01:46:33.159366	registered
2123	115	459	2568	1	2026-02-17 01:46:40.348298	registered
2125	3	37	2568	1	2026-02-17 15:20:19.388723	registered
2126	3	73	2568	1	2026-02-17 15:20:20.761464	registered
2127	3	2	2568	1	2026-02-17 15:20:22.240495	registered
2128	3	4	2568	1	2026-02-17 15:20:24.919501	registered
2129	3	74	2568	1	2026-02-17 15:20:24.919501	registered
2130	3	264	2568	1	2026-02-17 15:20:24.919501	registered
2131	3	22	2568	1	2026-02-17 15:20:26.253612	registered
2132	3	274	2568	1	2026-02-17 15:20:26.253612	registered
2134	3	271	2568	1	2026-02-17 15:20:29.827622	registered
2135	3	260	2568	1	2026-02-17 15:20:30.949887	registered
2136	3	272	2568	1	2026-02-17 15:20:30.949887	registered
2138	3	81	2568	1	2026-02-17 15:20:35.772318	registered
2139	3	265	2568	1	2026-02-17 15:20:35.772318	registered
2140	3	99	2568	1	2026-02-17 15:20:37.062026	registered
2141	3	262	2568	1	2026-02-17 15:20:37.062026	registered
2142	3	694	2568	1	2026-02-17 15:20:37.062026	registered
2143	3	52	2568	1	2026-02-17 15:20:38.201494	registered
2144	3	82	2568	1	2026-02-17 15:20:38.201494	registered
2145	3	1	2568	1	2026-02-17 15:20:41.693551	registered
2146	3	67	2568	1	2026-02-17 15:20:42.746879	registered
2147	3	257	2568	1	2026-02-17 15:20:42.746879	registered
2148	3	273	2568	1	2026-02-17 15:20:42.746879	registered
2149	3	5	2568	1	2026-02-17 15:20:43.803586	registered
2150	3	261	2568	1	2026-02-17 15:20:43.803586	registered
2151	3	6	2568	1	2026-02-17 15:21:13.293351	registered
2152	3	3	2568	1	2026-02-17 15:21:13.293351	registered
2153	3	258	2568	1	2026-02-17 15:21:13.293351	registered
2154	3	199	2568	1	2026-02-17 15:27:37.739755	registered
2155	3	259	2568	1	2026-02-17 15:27:37.739755	registered
2156	3	263	2568	1	2026-02-17 15:27:37.739755	registered
2157	3	255	2568	1	2026-02-17 15:28:05.676086	registered
2158	3	695	2568	1	2026-02-17 15:28:05.676086	registered
2439	137	689	2568	1	2026-02-18 02:08:25.231115	registered
2159	4	37	2568	1	2026-02-17 15:31:33.298158	registered
2160	4	73	2568	1	2026-02-17 15:31:35.616333	registered
2161	4	2	2568	1	2026-02-17 15:31:36.874996	registered
2162	4	4	2568	1	2026-02-17 15:31:38.192784	registered
2163	4	74	2568	1	2026-02-17 15:31:38.192784	registered
2164	4	264	2568	1	2026-02-17 15:31:38.192784	registered
2165	4	22	2568	1	2026-02-17 15:31:40.694905	registered
2166	4	274	2568	1	2026-02-17 15:31:40.694905	registered
2167	4	255	2568	1	2026-02-17 15:31:42.13268	registered
2168	4	695	2568	1	2026-02-17 15:31:42.13268	registered
2169	4	271	2568	1	2026-02-17 15:31:45.396946	registered
2170	4	260	2568	1	2026-02-17 15:31:46.709779	registered
2171	4	272	2568	1	2026-02-17 15:31:46.709779	registered
2172	4	6	2568	1	2026-02-17 15:31:48.021172	registered
2173	4	3	2568	1	2026-02-17 15:31:48.021172	registered
2174	4	258	2568	1	2026-02-17 15:31:48.021172	registered
2176	4	81	2568	1	2026-02-17 15:31:52.537479	registered
2177	4	265	2568	1	2026-02-17 15:31:52.537479	registered
2178	4	99	2568	1	2026-02-17 15:31:53.787472	registered
2179	4	262	2568	1	2026-02-17 15:31:53.787472	registered
2180	4	694	2568	1	2026-02-17 15:31:53.787472	registered
2181	4	52	2568	1	2026-02-17 15:31:55.053902	registered
2182	4	82	2568	1	2026-02-17 15:31:55.053902	registered
2183	4	199	2568	1	2026-02-17 15:31:56.853574	registered
2184	4	259	2568	1	2026-02-17 15:31:56.853574	registered
2185	4	263	2568	1	2026-02-17 15:31:56.853574	registered
2186	4	1	2568	1	2026-02-17 15:31:58.154541	registered
2187	4	67	2568	1	2026-02-17 15:32:01.475735	registered
2188	4	257	2568	1	2026-02-17 15:32:01.475735	registered
2189	4	273	2568	1	2026-02-17 15:32:01.475735	registered
2190	4	5	2568	1	2026-02-17 15:32:02.653195	registered
2191	4	261	2568	1	2026-02-17 15:32:02.653195	registered
2440	137	693	2568	1	2026-02-18 02:08:26.454068	registered
2441	137	678	2568	1	2026-02-18 02:08:27.8513	registered
2442	137	684	2568	1	2026-02-18 02:08:31.188715	registered
2443	137	674	2568	1	2026-02-18 02:08:36.48514	registered
2444	137	685	2568	1	2026-02-18 02:08:36.48514	registered
2445	137	671	2568	1	2026-02-18 02:08:38.73319	registered
2446	137	672	2568	1	2026-02-18 02:08:38.73319	registered
2447	137	691	2568	1	2026-02-18 02:08:38.73319	registered
2448	137	682	2568	1	2026-02-18 02:08:40.920204	registered
2449	137	690	2568	1	2026-02-18 02:08:40.920204	registered
2450	137	681	2568	1	2026-02-18 02:08:42.253756	registered
2451	137	602	2568	1	2026-02-18 02:08:44.644303	registered
2452	137	688	2568	1	2026-02-18 02:08:44.644303	registered
2453	137	675	2568	1	2026-02-18 02:08:50.040808	registered
2454	137	669	2568	1	2026-02-18 02:08:54.440703	registered
2455	137	679	2568	1	2026-02-18 02:08:54.440703	registered
2456	137	683	2568	1	2026-02-18 02:08:56.63084	registered
2457	137	676	2568	1	2026-02-18 02:08:58.843046	registered
2458	137	680	2568	1	2026-02-18 02:09:00.781577	registered
2459	137	687	2568	1	2026-02-18 02:09:00.781577	registered
2460	137	673	2568	1	2026-02-18 02:09:01.690476	registered
2461	137	668	2568	1	2026-02-18 02:09:07.439748	registered
2462	137	677	2568	1	2026-02-18 02:09:07.439748	registered
2463	137	686	2568	1	2026-02-18 02:09:08.923994	registered
2464	137	692	2568	1	2026-02-18 02:09:08.923994	registered
2192	14	72	2568	1	2026-02-17 15:34:36.834838	registered
2193	14	374	2568	1	2026-02-17 15:34:38.396382	registered
2194	14	79	2568	1	2026-02-17 15:34:39.587461	registered
2195	14	348	2568	1	2026-02-17 15:34:42.673891	registered
2196	14	340	2568	1	2026-02-17 15:34:42.673891	registered
2197	14	363	2568	1	2026-02-17 15:34:42.673891	registered
2198	14	343	2568	1	2026-02-17 15:34:43.77914	registered
2199	14	379	2568	1	2026-02-17 15:34:43.77914	registered
2201	14	102	2568	1	2026-02-17 15:34:44.885904	registered
2202	14	342	2568	1	2026-02-17 15:34:44.885904	registered
2203	14	80	2568	1	2026-02-17 15:34:46.364708	registered
2204	14	367	2568	1	2026-02-17 15:34:47.761061	registered
2205	14	384	2568	1	2026-02-17 15:34:47.761061	registered
2206	14	100	2568	1	2026-02-17 15:34:51.125627	registered
2207	14	341	2568	1	2026-02-17 15:34:51.125627	registered
2208	14	365	2568	1	2026-02-17 15:34:51.125627	registered
2209	14	338	2568	1	2026-02-17 15:34:52.251286	registered
2210	14	333	2568	1	2026-02-17 15:34:52.251286	registered
2211	14	347	2568	1	2026-02-17 15:34:52.251286	registered
2212	14	323	2568	1	2026-02-17 15:34:53.520483	registered
2213	14	321	2568	1	2026-02-17 15:34:53.520483	registered
2214	14	336	2568	1	2026-02-17 15:34:53.520483	registered
2216	14	371	2568	1	2026-02-17 15:34:55.349148	registered
2217	14	373	2568	1	2026-02-17 15:34:55.349148	registered
2219	14	71	2568	1	2026-02-17 15:34:57.908173	registered
2220	14	101	2568	1	2026-02-17 15:34:57.908173	registered
2222	14	369	2568	1	2026-02-17 15:34:59.083449	registered
2223	14	78	2568	1	2026-02-17 15:35:00.160036	registered
2224	14	324	2568	1	2026-02-17 15:35:00.160036	registered
2225	14	722	2568	1	2026-02-17 15:35:00.160036	registered
2227	14	349	2568	1	2026-02-17 15:35:01.216172	registered
2228	14	383	2568	1	2026-02-17 15:35:01.216172	registered
2465	64	105	2568	1	2026-02-18 02:45:24.874829	registered
2229	20	72	2568	1	2026-02-17 15:38:15.785561	registered
2230	20	374	2568	1	2026-02-17 15:38:17.123907	registered
2231	20	79	2568	1	2026-02-17 15:38:18.521296	registered
2232	20	348	2568	1	2026-02-17 15:38:19.828161	registered
2233	20	340	2568	1	2026-02-17 15:38:19.828161	registered
2234	20	363	2568	1	2026-02-17 15:38:19.828161	registered
2235	20	343	2568	1	2026-02-17 15:38:23.764299	registered
2236	20	379	2568	1	2026-02-17 15:38:23.764299	registered
2238	20	102	2568	1	2026-02-17 15:38:24.893605	registered
2239	20	342	2568	1	2026-02-17 15:38:24.893605	registered
2240	20	80	2568	1	2026-02-17 15:38:26.230405	registered
2241	20	367	2568	1	2026-02-17 15:38:27.745174	registered
2242	20	384	2568	1	2026-02-17 15:38:27.745174	registered
2243	20	100	2568	1	2026-02-17 15:38:31.153182	registered
2244	20	341	2568	1	2026-02-17 15:38:31.153182	registered
2245	20	365	2568	1	2026-02-17 15:38:31.153182	registered
2246	20	338	2568	1	2026-02-17 15:38:32.128192	registered
2247	20	333	2568	1	2026-02-17 15:38:32.128192	registered
2248	20	347	2568	1	2026-02-17 15:38:32.128192	registered
2249	20	323	2568	1	2026-02-17 15:38:33.46988	registered
2250	20	321	2568	1	2026-02-17 15:38:33.46988	registered
2251	20	336	2568	1	2026-02-17 15:38:33.46988	registered
2253	20	371	2568	1	2026-02-17 15:38:34.653527	registered
2254	20	373	2568	1	2026-02-17 15:38:34.653527	registered
2256	20	71	2568	1	2026-02-17 15:38:35.929777	registered
2257	20	101	2568	1	2026-02-17 15:38:35.929777	registered
2259	20	369	2568	1	2026-02-17 15:38:39.444619	registered
2260	20	78	2568	1	2026-02-17 15:38:40.628631	registered
2261	20	324	2568	1	2026-02-17 15:38:40.628631	registered
2262	20	722	2568	1	2026-02-17 15:38:40.628631	registered
2264	20	349	2568	1	2026-02-17 15:38:41.64859	registered
2265	20	383	2568	1	2026-02-17 15:38:41.64859	registered
2266	30	75	2568	1	2026-02-17 15:41:10.374095	cart
2267	30	423	2568	1	2026-02-17 15:41:11.457337	cart
2268	30	69	2568	1	2026-02-17 15:41:13.676412	cart
2269	30	411	2568	1	2026-02-17 15:41:15.02903	cart
2270	30	410	2568	1	2026-02-17 15:41:15.02903	cart
2271	30	415	2568	1	2026-02-17 15:41:16.429693	cart
2272	30	416	2568	1	2026-02-17 15:41:16.429693	cart
2273	30	422	2568	1	2026-02-17 15:41:16.429693	cart
2275	30	427	2568	1	2026-02-17 15:41:17.593994	cart
2276	30	428	2568	1	2026-02-17 15:41:17.593994	cart
2277	30	404	2568	1	2026-02-17 15:41:20.774252	cart
2278	30	76	2568	1	2026-02-17 15:41:21.915962	cart
2279	30	417	2568	1	2026-02-17 15:41:21.915962	cart
2280	30	77	2568	1	2026-02-17 15:41:23.040269	cart
2281	30	395	2568	1	2026-02-17 15:41:23.040269	cart
2282	30	426	2568	1	2026-02-17 15:41:23.040269	cart
2283	30	68	2568	1	2026-02-17 15:41:24.332772	cart
2284	30	419	2568	1	2026-02-17 15:41:24.332772	cart
2285	30	412	2568	1	2026-02-17 15:41:27.030937	cart
2286	30	414	2568	1	2026-02-17 15:41:27.030937	cart
2287	30	421	2568	1	2026-02-17 15:41:27.030937	cart
2289	30	393	2568	1	2026-02-17 15:41:28.129212	cart
2290	30	391	2568	1	2026-02-17 15:41:28.129212	cart
2292	30	397	2568	1	2026-02-17 15:41:29.298509	cart
2293	30	405	2568	1	2026-02-17 15:41:29.298509	cart
2294	30	418	2568	1	2026-02-17 15:41:29.298509	cart
2296	30	70	2568	1	2026-02-17 15:41:30.566701	cart
2302	30	406	2568	1	2026-02-17 15:41:34.422771	cart
2303	30	424	2568	1	2026-02-17 15:41:34.422771	cart
2304	30	337	2568	1	2026-02-17 15:42:40.035046	cart
2305	30	396	2568	1	2026-02-17 15:42:40.035046	cart
2306	30	408	2568	1	2026-02-17 15:42:40.035046	cart
2307	30	420	2568	1	2026-02-17 15:42:40.035046	cart
2308	201	75	2568	1	2026-02-17 15:44:39.726883	cart
2309	201	423	2568	1	2026-02-17 15:44:40.985034	cart
2310	201	69	2568	1	2026-02-17 15:44:42.200413	cart
2311	201	411	2568	1	2026-02-17 15:44:44.504173	cart
2312	201	410	2568	1	2026-02-17 15:44:44.504173	cart
2313	201	415	2568	1	2026-02-17 15:44:45.673783	cart
2314	201	416	2568	1	2026-02-17 15:44:45.673783	cart
2315	201	422	2568	1	2026-02-17 15:44:45.673783	cart
2317	201	427	2568	1	2026-02-17 15:44:46.83384	cart
2318	201	428	2568	1	2026-02-17 15:44:46.83384	cart
2319	201	404	2568	1	2026-02-17 15:44:49.07894	cart
2320	201	76	2568	1	2026-02-17 15:44:50.339425	cart
2321	201	417	2568	1	2026-02-17 15:44:50.339425	cart
2322	201	77	2568	1	2026-02-17 15:44:51.557604	cart
2323	201	395	2568	1	2026-02-17 15:44:51.557604	cart
2324	201	426	2568	1	2026-02-17 15:44:51.557604	cart
2325	201	68	2568	1	2026-02-17 15:44:52.995702	cart
2326	201	419	2568	1	2026-02-17 15:44:52.995702	cart
2327	201	412	2568	1	2026-02-17 15:44:55.855279	cart
2328	201	414	2568	1	2026-02-17 15:44:55.855279	cart
2329	201	421	2568	1	2026-02-17 15:44:55.855279	cart
2331	201	393	2568	1	2026-02-17 15:44:56.956182	cart
2332	201	391	2568	1	2026-02-17 15:44:56.956182	cart
2334	201	397	2568	1	2026-02-17 15:44:58.415436	cart
2335	201	405	2568	1	2026-02-17 15:44:58.415436	cart
2336	201	418	2568	1	2026-02-17 15:44:58.415436	cart
2338	201	70	2568	1	2026-02-17 15:44:59.929966	cart
2339	201	337	2568	1	2026-02-17 15:45:01.683115	cart
2340	201	396	2568	1	2026-02-17 15:45:01.683115	cart
2341	201	408	2568	1	2026-02-17 15:45:01.683115	cart
2342	201	420	2568	1	2026-02-17 15:45:01.683115	cart
2344	201	406	2568	1	2026-02-17 15:45:03.265934	cart
2345	201	424	2568	1	2026-02-17 15:45:03.265934	cart
2346	129	527	2568	1	2026-02-17 15:48:40.581041	cart
2347	129	599	2568	1	2026-02-17 15:48:42.023021	cart
2348	129	454	2568	1	2026-02-17 15:48:43.22168	cart
2349	129	516	2568	1	2026-02-17 15:48:43.22168	cart
2350	129	466	2568	1	2026-02-17 15:48:45.626162	cart
2351	129	537	2568	1	2026-02-17 15:48:45.626162	cart
2352	129	592	2568	1	2026-02-17 15:48:45.626162	cart
2353	129	553	2568	1	2026-02-17 15:48:46.834215	cart
2354	129	529	2568	1	2026-02-17 15:48:48.145439	cart
2355	129	595	2568	1	2026-02-17 15:48:48.145439	cart
2356	129	500	2568	1	2026-02-17 15:48:50.852599	cart
2357	129	556	2568	1	2026-02-17 15:48:50.852599	cart
2358	129	455	2568	1	2026-02-17 15:48:52.181064	cart
2359	129	532	2568	1	2026-02-17 15:48:52.181064	cart
2360	129	533	2568	1	2026-02-17 15:48:52.181064	cart
2361	129	507	2568	1	2026-02-17 15:48:53.615525	cart
2362	129	510	2568	1	2026-02-17 15:48:53.615525	cart
2363	129	585	2568	1	2026-02-17 15:48:53.615525	cart
2364	129	469	2568	1	2026-02-17 15:48:54.942251	cart
2365	129	471	2568	1	2026-02-17 15:48:54.942251	cart
2366	129	559	2568	1	2026-02-17 15:48:54.942251	cart
2367	129	561	2568	1	2026-02-17 15:48:57.645387	cart
2368	129	476	2568	1	2026-02-17 15:48:58.825382	cart
2369	129	511	2568	1	2026-02-17 15:48:58.825382	cart
2370	129	571	2568	1	2026-02-17 15:48:58.825382	cart
2371	129	567	2568	1	2026-02-17 15:49:00.187561	cart
2372	129	514	2568	1	2026-02-17 15:51:51.249919	cart
2373	129	545	2568	1	2026-02-17 15:52:17.234123	cart
2374	129	546	2568	1	2026-02-17 15:52:17.234123	cart
2375	129	575	2568	1	2026-02-17 15:52:39.621204	cart
2376	129	464	2568	1	2026-02-17 15:52:57.175043	cart
2377	129	578	2568	1	2026-02-17 15:52:57.175043	cart
2466	70	105	2568	1	2026-02-18 02:48:50.683982	registered
\.


--
-- TOC entry 5308 (class 0 OID 28617)
-- Dependencies: 250
-- Data for Name: school_activities; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.school_activities (id, name, date, location, note, category) FROM stdin;
4	ประชุมผู้ปกครอง	2026-03-01	หอประชุม	ชี้แจงแนวทางการเรียนและระเบียบโรงเรียน	ประชุม
5	สอบกลางภาค	2026-03-07	อาคารเรียน	สอบตามตารางสอบกลางภาค	สอบ
6	กิจกรรมวันสตรีสากล	2026-03-08	ลานหน้าเสาธง	กิจกรรมรณรงค์และให้ความรู้	กิจกรรม
7	อบรมความปลอดภัย	2026-03-12	หอประชุม	ซ้อมอพยพหนีไฟและการปฐมพยาบาลเบื้องต้น	อบรม
8	ตรวจสุขภาพนักเรียน	2026-03-14	ห้องพยาบาล	ตรวจสุขภาพประจำปี	สุขภาพ
9	แข่งขันทักษะวิชาการ	2026-03-16	อาคารเรียน	แข่งขันตอบปัญหาและทักษะวิชาการ	แข่งขัน
10	กิจกรรมแนะแนวการศึกษา	2026-03-18	หอประชุม	แนะแนวสายการเรียนและอาชีพ	แนะแนว
11	วันต้นไม้โรงเรียน	2026-03-22	สนามกีฬา	ปลูกต้นไม้และทำความสะอาดบริเวณโรงเรียน	สิ่งแวดล้อม
12	อบรมคุณธรรมจริยธรรม	2026-03-24	หอประชุม	กิจกรรมเสริมสร้างคุณธรรม	อบรม
13	แข่งขันกีฬาเชื่อมสัมพันธ์	2026-03-26	สนามกีฬา	แข่งขันกีฬาระหว่างสี/ระดับชั้น	กีฬา
14	ทัศนศึกษา	2026-03-28	นอกสถานที่	ศึกษานอกสถานที่ตามแผนการเรียนรู้	ทัศนศึกษา
15	พิธีมอบเกียรติบัตร	2026-03-30	หอประชุม	มอบเกียรติบัตรนักเรียนดีเด่นและผู้ชนะการแข่งขัน	พิธีการ
1	กีฬาสี	2026-03-10	สนามกีฬา	กิจกรรมกีฬาสีประจำปีของโรงเรียน	\N
2	วันวิทยาศาสตร์	2026-03-20	หอประชุม	กิจกรรมวันวิทยาศาสตร์และการแสดงผลงานนักเรียน	\N
3	วันตรุษจีน	2026-02-17	หอประชุม	วันหยุดตามประกาศโรงเรียน	วันหยุด
\.


--
-- TOC entry 5310 (class 0 OID 28625)
-- Dependencies: 252
-- Data for Name: score_headers; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.score_headers (id, teacher_id, subject_id, class_level, room, header_name, max_score, year, semester, created_at) FROM stdin;
\.


--
-- TOC entry 5312 (class 0 OID 28636)
-- Dependencies: 254
-- Data for Name: score_items; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.score_items (id, section_id, title, max_score, created_at) FROM stdin;
1	\N	asd	123	2026-02-03 02:00:50.626252
7	1	ปลายภาค	30	2026-02-03 02:40:46.969902
276	255	ชิ้นงานที่ 3	20	2026-02-17 23:37:10.518642
279	102	ชิ้นงานที่ 1	10	2026-02-17 23:38:55.957361
14	2	คะแนนเก็บกลางภาค	100	2026-02-03 08:38:42.043364
15	3	คะแนนเก็บกลางภาค	100	2026-02-03 08:38:42.043364
282	102	ชิ้นงานที่ 2	20	2026-02-17 23:39:04.138222
284	397	ใบงานที่ 3	10	2026-02-17 23:39:09.171394
287	397	งานกลุ่ม 1	20	2026-02-17 23:39:25.811875
290	427	ชิ้นงานที่ 1	10	2026-02-17 23:41:38.391205
291	427	ชิ้นงานที่ 2	20	2026-02-17 23:41:46.312437
294	427	สอบปลายภาค	25	2026-02-17 23:42:08.476329
298	81	ทดสอบครั้งที่ 1	10	2026-02-17 23:43:54.433875
301	81	ปลายภาค	30	2026-02-17 23:44:32.037956
304	260	ชิ้นงานที่ 1	20	2026-02-17 23:45:48.063502
307	338	ใบงานที่ 1	5	2026-02-17 23:47:07.902162
308	338	ใบงานที่ 2	5	2026-02-17 23:47:13.192535
312	338	ทดสอบครั้งที่ 1	10	2026-02-17 23:47:45.525356
315	338	กลางภาค	30	2026-02-17 23:47:58.32576
318	367	สอบปลายภาค	30	2026-02-17 23:48:09.084821
321	68	ใบงานที่ 1	5	2026-02-17 23:49:34.086893
322	68	ใบงานที่ 2	5	2026-02-17 23:49:40.476572
324	68	ใบงานที่ 3	10	2026-02-17 23:50:04.57686
326	68	ทดสอบครั้งที่ 1	10	2026-02-17 23:50:10.760774
328	68	กลางภาค	30	2026-02-17 23:50:23.640996
330	76	สอบปลายภาค	30	2026-02-17 23:51:31.689631
332	369	QUIZ1	10	2026-02-17 23:53:11.518446
39	30	คะแนนเก็บกลางภาค	100	2026-02-03 08:38:42.043364
334	369	คะแนนเก็บกลางภาค	30	2026-02-17 23:54:08.569092
337	70	ปลายภาค	30	2026-02-17 23:56:11.455297
338	70	QUIZ1	10	2026-02-17 23:56:23.137376
79	70	คะแนนเก็บกลางภาค	30	2026-02-03 08:38:42.043364
339	224	กลางภาค	30	2026-02-17 23:59:28.225008
46	37	คะแนนเก็บกลางภาค	100	2026-02-03 08:38:42.043364
340	224	ปลายภาค	30	2026-02-17 23:59:41.38954
341	224	QUIZ1	10	2026-02-18 00:00:00.725372
342	224	คะแนนเก็บกลางภาค	30	2026-02-18 00:00:17.307413
343	271	งานที่ 1	10	2026-02-18 00:00:58.399338
344	271	งานที่ 2	10	2026-02-18 00:03:28.429717
345	271	งานที่ 3	10	2026-02-18 00:03:35.64308
346	271	ทดสอบย่อย 1	10	2026-02-18 00:03:51.861214
347	271	กลางภาค	30	2026-02-18 00:04:03.434528
348	271	ปลายภาค	30	2026-02-18 00:04:08.605317
349	80	งานที่ 1	10	2026-02-18 00:05:21.769532
350	80	งานที่ 2	10	2026-02-18 00:05:26.491737
351	80	งานที่ 3	10	2026-02-18 00:05:30.353658
352	80	ทดสอบย่อย 1	10	2026-02-18 00:05:36.860378
353	80	กลางภาค	30	2026-02-18 00:05:43.001947
354	80	ปลายภาค	30	2026-02-18 00:05:54.978226
356	404	งานที่ 1	10	2026-02-18 00:09:47.438228
357	404	งานที่ 2	10	2026-02-18 00:09:53.2684
66	57	คะแนนเก็บกลางภาค	100	2026-02-03 08:38:42.043364
358	404	งานที่ 3	10	2026-02-18 00:10:29.59272
359	404	ทดสอบย่อย 1	10	2026-02-18 00:10:47.217138
360	404	กลางภาค	30	2026-02-18 00:10:52.336254
361	404	ปลายภาค	30	2026-02-18 00:10:59.478808
362	125	กลางภาค	30	2026-02-18 00:16:44.628018
363	125	ปลายภาค	30	2026-02-18 00:16:52.762714
364	125	ใบงาน1	5	2026-02-18 00:17:20.767756
365	125	ใบงาน2	5	2026-02-18 00:17:34.486001
366	125	คะแนนเ	15	2026-02-18 00:18:20.269657
367	125	คะแนนเก็บปลายภาค	15	2026-02-18 00:18:41.457576
78	69	คะแนนเก็บกลางภาค	100	2026-02-03 08:38:42.043364
368	438	งานชิ้นที่ 1	10	2026-02-18 00:28:01.330275
81	72	คะแนนเก็บกลางภาค	100	2026-02-03 08:38:42.043364
82	73	คะแนนเก็บกลางภาค	100	2026-02-03 08:38:42.043364
83	74	คะแนนเก็บกลางภาค	100	2026-02-03 08:38:42.043364
84	75	คะแนนเก็บกลางภาค	100	2026-02-03 08:38:42.043364
369	438	งานชิ้นที่ 2	10	2026-02-18 00:28:23.423133
11	5	ชิ้นงานที่ 1	10	2026-02-03 08:38:42.043364
2	1	กลางภาค	30	2026-02-03 02:08:03.084873
5	1	QUIZ1	10	2026-02-03 02:22:18.589872
13	1	คะแนนเก็บกลางภาค	30	2026-02-03 08:38:42.043364
370	438	งานชิ้นที่ 3	10	2026-02-18 00:28:47.885268
371	438	งานชิ้นที่ 4	20	2026-02-18 00:29:20.698099
372	438	คะแนนกลางภาค	25	2026-02-18 00:29:52.27959
373	438	คะแนนปลายภาค	25	2026-02-18 00:30:36.319245
374	130	กลางภาค	30	2026-02-18 00:37:16.996172
375	130	ปลายภาค	30	2026-02-18 00:37:32.768731
376	130	คะแนนเก็บกลางภาค	15	2026-02-18 00:38:05.149826
377	130	คะแนนเก็บปลายภาค	15	2026-02-18 00:38:17.692544
378	130	QUIZ1	5	2026-02-18 00:38:28.510961
379	130	QUIZ2	5	2026-02-18 00:38:59.726183
380	236	กลางภาค	30	2026-02-18 00:43:27.559301
381	236	ปลายภาค	30	2026-02-18 00:43:48.908279
382	236	คะแนนเก็บกลางภาค	15	2026-02-18 00:44:08.047614
383	236	คะแนนเก็บปลายภาค	15	2026-02-18 00:44:21.465828
384	236	QUIZ1	5	2026-02-18 00:44:34.825834
385	236	QUIZ2	5	2026-02-18 00:44:45.559411
386	581	งานชิ้นที่ 1	10	2026-02-18 00:46:48.700428
387	581	งานชิ้นที่ 2	10	2026-02-18 00:46:59.78671
54	45	คะแนนเก็บกลางภาค	15	2026-02-03 08:38:42.043364
388	581	งานชิ้นที่ 3	10	2026-02-18 00:47:13.304032
395	45	QUIZ1	5	2026-02-18 00:48:04.252573
396	45	QUIZ2	5	2026-02-18 00:48:11.330172
277	255	สอบกลางภาค	25	2026-02-17 23:37:28.107601
88	79	คะแนนเก็บกลางภาค	100	2026-02-03 08:38:42.043364
91	82	คะแนนเก็บกลางภาค	100	2026-02-03 08:38:42.043364
280	397	ใบงานที่ 1	5	2026-02-17 23:38:56.814
281	397	ใบงานที่ 2	5	2026-02-17 23:39:03.111549
285	102	สอบกลางภาค	25	2026-02-17 23:39:18.934411
95	86	คะแนนเก็บกลางภาค	100	2026-02-03 08:38:42.043364
96	87	คะแนนเก็บกลางภาค	100	2026-02-03 08:38:42.043364
288	397	กลางภาค	30	2026-02-17 23:39:32.895379
292	427	ชิ้นงานที่ 3	20	2026-02-17 23:41:59.395929
99	90	คะแนนเก็บกลางภาค	100	2026-02-03 08:38:42.043364
295	81	ใบงานที่ 1	5	2026-02-17 23:43:07.706097
296	81	ใบงานที่ 2	5	2026-02-17 23:43:15.569829
299	81	ทดสอบครั้งที่ 2	10	2026-02-17 23:44:02.385938
302	260	ใบงานที่ 1	10	2026-02-17 23:45:25.708846
305	260	สอบกลางภาค	30	2026-02-17 23:46:01.832638
309	338	ใบงานที่ 3	10	2026-02-17 23:47:25.842038
313	338	ทดสอบครั้งที่ 2	10	2026-02-17 23:47:50.993031
108	4	ชิ้นงานที่1	10	2026-02-13 00:22:41.197178
109	74	งานชิ้นที่ 1	10	2026-02-15 17:06:55.889868
166	406	ชิ้นงานที่ 4	10	2026-02-17 22:40:38.70301
167	406	ชิ้นงานที่ 5	5	2026-02-17 22:40:43.431711
110	4	งานที่2	10	2026-02-16 23:04:22.551628
111	4	งานที่3	10	2026-02-16 23:04:43.328794
168	406	สอบปลายภาค	30	2026-02-17 22:40:50.087691
316	338	ปลายภาค	30	2026-02-17 23:48:03.244692
113	4	งานที่ 4	10	2026-02-17 21:33:21.557243
114	4	กลางภาค	30	2026-02-17 21:33:32.071191
115	4	ปลายภาค	30	2026-02-17 21:33:55.951924
319	76	ใบงานที่ 1	10	2026-02-17 23:49:15.773997
120	348	งานที่1	10	2026-02-17 21:53:22.233189
121	348	งานที่2	10	2026-02-17 21:53:33.146572
122	348	งานที่3	10	2026-02-17 21:53:43.863543
124	348	กลางภาค	30	2026-02-17 21:56:31.67616
125	348	ปลายภาค	30	2026-02-17 21:56:40.556702
123	348	งานที่4	10	2026-02-17 21:53:55.279064
126	411	งานที่1	10	2026-02-17 22:06:35.457909
127	411	งานที่ 2	10	2026-02-17 22:06:46.545157
128	411	งานที่ 3	10	2026-02-17 22:07:10.676006
129	411	งานที่ 4	10	2026-02-17 22:07:26.488683
130	411	กลางภาค	30	2026-02-17 22:08:05.614828
131	411	ปลายภาค	30	2026-02-17 22:08:24.160228
132	5	ชิ้นงานที่ 2	10	2026-02-17 22:11:59.962183
134	5	สอบกลางภาค	30	2026-02-17 22:12:28.010597
135	5	ชิ้นงานที่ 4	10	2026-02-17 22:12:40.65876
136	5	ชิ้นงานที่ 5	5	2026-02-17 22:12:48.156782
137	5	สอบปลายภาค	30	2026-02-17 22:13:08.194834
133	5	ชิ้นงานที่ 3	5	2026-02-17 22:12:11.081145
138	223	งานที่1	10	2026-02-17 22:20:54.137884
139	223	งาน1	10	2026-02-17 22:22:12.136599
140	274	งานที่ 1	10	2026-02-17 22:23:26.114314
141	349	ชิ้นงานที่ 1	10	2026-02-17 22:25:56.973495
142	349	ชิ้นงานที่ 2	10	2026-02-17 22:26:02.28523
169	415	งานที่ 1	10	2026-02-17 22:40:56.906142
143	349	ชิ้นงานที่ 3	5	2026-02-17 22:26:05.998441
147	349	สอบกลางภาค	30	2026-02-17 22:28:09.875701
148	349	ชิ้นงานที่ 4	10	2026-02-17 22:29:06.456854
149	349	ชิ้นงานที่ 5	5	2026-02-17 22:29:13.38261
150	349	สอบปลายภาค	30	2026-02-17 22:29:25.295646
151	274	งานที่ 2	10	2026-02-17 22:29:32.9163
152	274	งานที่ 3	10	2026-02-17 22:29:51.194959
153	274	งานที่ 4	10	2026-02-17 22:30:02.592199
154	274	กลางภาค	30	2026-02-17 22:30:10.19954
155	274	ปลายภาค	30	2026-02-17 22:30:17.20134
156	343	งานที่ 1	10	2026-02-17 22:36:03.680485
157	343	งานที่ 2	10	2026-02-17 22:36:16.516046
158	343	งานที่ 3	10	2026-02-17 22:36:39.086496
159	343	งานที่ 4	10	2026-02-17 22:36:45.599649
161	343	ปลายภาค	30	2026-02-17 22:37:05.695698
160	343	กลางภาค	30	2026-02-17 22:36:52.354455
162	406	ชิ้นงานที่ 1	10	2026-02-17 22:39:15.129706
163	406	ชิ้นงานที่ 2	10	2026-02-17 22:40:01.796611
164	406	ชิ้นงานที่ 3	5	2026-02-17 22:40:13.416651
165	406	สอบกลางภาค	30	2026-02-17 22:40:34.31261
170	415	งานที่ 2	10	2026-02-17 22:41:04.258302
171	415	งานที่ 3	10	2026-02-17 22:41:11.914873
172	415	งานที่ 4	10	2026-02-17 22:41:19.799385
173	415	กลางภาค	30	2026-02-17 22:41:28.530106
174	415	ปลายภาค	30	2026-02-17 22:41:41.047918
175	67	ชิ้นงานที่ 1	10	2026-02-17 22:47:36.064105
176	67	ชิ้นงานที่ 2	10	2026-02-17 22:47:40.206778
177	67	ชิ้นงานที่ 3	5	2026-02-17 22:47:44.744838
178	67	สอบกลางภาค	30	2026-02-17 22:47:50.517838
179	67	ชิ้นงานที่ 4	10	2026-02-17 22:47:54.88641
180	67	ชิ้นงานที่ 5	5	2026-02-17 22:48:04.257845
181	67	สอบปลายภาค	30	2026-02-17 22:48:10.127952
182	6	งานที่ 1	10	2026-02-17 22:52:05.715137
183	6	งานที่ 2	10	2026-02-17 22:52:12.586641
184	6	งานที่ 3	10	2026-02-17 22:52:19.833395
185	6	งานที่ 4	10	2026-02-17 22:52:27.542864
186	6	กลางภาค	30	2026-02-17 22:52:47.639356
187	6	ปลายภาค	30	2026-02-17 22:52:54.297583
188	78	ชิ้นงานที่ 1	10	2026-02-17 22:53:27.803348
189	78	ชิ้นงานที่ 2	10	2026-02-17 22:53:44.332951
190	78	ชิ้นงานที่ 3	5	2026-02-17 22:53:51.904604
191	78	สอบกลางภาค	30	2026-02-17 22:53:58.538736
192	78	ชิ้นงานที่ 4	10	2026-02-17 22:54:10.159949
193	78	ชิ้นงานที่ 5	5	2026-02-17 22:54:14.960894
194	78	สอบปลายภาค	30	2026-02-17 22:54:19.847283
195	337	ชิ้นงานที่ 1	10	2026-02-17 22:59:27.701134
196	337	ชิ้นงานที่ 2	10	2026-02-17 22:59:33.804066
197	337	ชิ้นงานที่ 3	5	2026-02-17 22:59:40.498925
198	337	สอบกลางภาค	30	2026-02-17 22:59:47.895816
199	337	ชิ้นงานที่ 4	10	2026-02-17 22:59:52.50589
200	337	ชิ้นงานที่ 5	5	2026-02-17 23:00:02.203934
201	337	สอบปลายภาค	30	2026-02-17 23:00:07.086255
202	100	งานที่ 1	10	2026-02-17 23:03:54.995613
203	100	งานที่ 2	10	2026-02-17 23:04:01.908183
204	100	งานที่ 3	10	2026-02-17 23:04:08.675589
205	100	งานที่ 4	10	2026-02-17 23:04:14.43403
206	100	กลางภาค	30	2026-02-17 23:04:21.896527
207	100	ปลายภาค	30	2026-02-17 23:04:32.189079
209	52	ชิ้นงานที่ 2	10	2026-02-17 23:06:37.61285
211	77	งานที่ 1	10	2026-02-17 23:07:17.808157
212	77	งานที่ 2	10	2026-02-17 23:07:24.169307
214	77	งานที่ 3	10	2026-02-17 23:07:32.973887
215	77	งานที่ 4	10	2026-02-17 23:07:40.51946
208	52	ชิ้นงานที่ 1	10	2026-02-17 23:06:22.669041
216	77	กลางภาค	30	2026-02-17 23:07:46.569517
217	77	ปลายภาค	30	2026-02-17 23:07:51.17684
218	52	ชิ้นงานที่ 4	15	2026-02-17 23:07:55.477056
219	52	ชิ้นงานที่ 5	25	2026-02-17 23:08:19.030627
220	52	สอบปลายภาค	15	2026-02-17 23:08:25.997685
213	52	สอบกลางภาค	15	2026-02-17 23:07:27.602967
210	52	ชิ้นงานที่ 3	10	2026-02-17 23:06:53.287731
221	99	งานที่ 1	5	2026-02-17 23:15:46.98548
222	99	งานที่ 2	5	2026-02-17 23:15:54.523289
223	99	งานที่ 3	10	2026-02-17 23:16:02.361742
224	99	การทดลอง 1	10	2026-02-17 23:16:11.048513
225	99	การทดลอง 2	10	2026-02-17 23:16:20.740324
226	99	กลางภาค	30	2026-02-17 23:16:33.879151
227	99	ปลายภาค	30	2026-02-17 23:16:42.003205
228	323	งานที่ 1	5	2026-02-17 23:18:56.600978
229	323	งานที่ 2	5	2026-02-17 23:19:02.930473
230	323	งานที่ 3	10	2026-02-17 23:19:10.068845
231	323	การทดลอง 1	10	2026-02-17 23:19:17.800057
232	323	การทดลอง 2	10	2026-02-17 23:19:26.070654
233	323	กลางภาค	30	2026-02-17 23:19:35.221874
234	323	ปลายภาค	30	2026-02-17 23:19:52.789049
235	412	งานที่ 1	5	2026-02-17 23:23:00.606737
236	412	งานที่ 2	5	2026-02-17 23:23:09.487479
237	412	งานที่ 3	10	2026-02-17 23:23:19.353563
238	412	การทดลอง 1	10	2026-02-17 23:23:28.747512
239	412	การทดลอง 2	10	2026-02-17 23:23:38.637946
240	412	กลางภาค	30	2026-02-17 23:23:45.368858
241	412	ปลายภาค	30	2026-02-17 23:23:49.116359
242	7	งานที่ 1	10	2026-02-17 23:25:39.493574
243	7	งานที่ 2	10	2026-02-17 23:25:51.359124
244	371	ชิ้นงานที่ 1	10	2026-02-17 23:26:03.984811
245	7	การทดลอง 1	10	2026-02-17 23:26:07.149294
246	371	ชิ้นงานที่ 2	10	2026-02-17 23:26:08.453563
247	7	การทดลอง 2	10	2026-02-17 23:26:12.679516
248	371	ชิ้นงานที่ 3	10	2026-02-17 23:26:16.636139
249	7	กลางภาค	30	2026-02-17 23:26:17.550886
250	7	ปลายภาค	30	2026-02-17 23:26:21.69529
251	371	สอบกลางภาค	15	2026-02-17 23:26:36.995781
252	371	ชิ้นงานที่ 4	15	2026-02-17 23:26:50.591738
254	371	สอบปลายภาค	15	2026-02-17 23:26:59.111202
253	371	ชิ้นงานที่ 5	25	2026-02-17 23:26:55.174432
255	393	ชิ้นงานที่ 1	10	2026-02-17 23:31:34.865046
256	393	ชิ้นงานที่ 2	10	2026-02-17 23:31:42.159631
257	393	ชิ้นงานที่ 3	10	2026-02-17 23:31:48.398191
258	393	สอบกลางภาค	15	2026-02-17 23:31:54.486347
259	393	ชิ้นงานที่ 4	15	2026-02-17 23:32:11.756161
260	199	ใบงานที่ 1	5	2026-02-17 23:32:18.260495
261	393	ชิ้นงานที่ 5	25	2026-02-17 23:32:18.491369
262	393	สอบปลายภาค	15	2026-02-17 23:32:27.622133
263	199	ใบงานที่ 2	5	2026-02-17 23:32:42.174323
264	199	ใบงานที่ 3	10	2026-02-17 23:33:09.231191
265	199	งานกลุ่ม 1	20	2026-02-17 23:33:35.46648
266	199	กลางภาค	30	2026-02-17 23:33:43.880691
267	199	ปลายภาค	30	2026-02-17 23:33:51.86465
268	71	ใบงานที่ 1	5	2026-02-17 23:36:08.064962
269	71	ใบงานที่ 2	5	2026-02-17 23:36:16.005515
270	71	ใบงานที่ 3	10	2026-02-17 23:36:24.620435
271	71	งานกลุ่ม 1	20	2026-02-17 23:36:35.52334
272	71	กลางภาค	30	2026-02-17 23:36:40.06917
273	71	ปลายภาค	30	2026-02-17 23:36:44.989717
275	255	ชิ้นงานที่ 2	20	2026-02-17 23:37:05.166683
274	255	ชิ้นงานที่ 1	10	2026-02-17 23:36:56.227547
278	255	สอบปลายภาค	25	2026-02-17 23:37:36.284756
283	102	ชิ้นงานที่ 3	20	2026-02-17 23:39:08.73933
286	102	สอบปลายภาค	25	2026-02-17 23:39:25.104009
289	397	ปลายภาค	30	2026-02-17 23:39:37.554947
293	427	สอบกลางภาค	25	2026-02-17 23:42:04.264148
297	81	ใบงานที่ 3	10	2026-02-17 23:43:27.675183
300	81	กลางภาค	30	2026-02-17 23:44:22.830131
303	260	ใบงานที่ 2	10	2026-02-17 23:45:36.785692
306	260	สอบปลายภาค	30	2026-02-17 23:46:11.626047
310	367	ใบงานที่ 1	10	2026-02-17 23:47:31.627887
311	367	ใบงานที่ 2	10	2026-02-17 23:47:40.614388
314	367	ชิ้นงานที่ 1	20	2026-02-17 23:47:54.38027
317	367	สอบกลางภาค	30	2026-02-17 23:48:04.524159
320	76	ใบงานที่ 2	10	2026-02-17 23:49:30.562087
327	68	ทดสอบครั้งที่ 2	10	2026-02-17 23:50:17.213988
329	68	ปลายภาค	30	2026-02-17 23:50:28.394299
323	76	ชิ้นงานที่ 1	20	2026-02-17 23:49:44.326401
325	76	สอบกลางภาค	30	2026-02-17 23:50:07.597183
331	369	กลางภาค	30	2026-02-17 23:52:28.938264
333	369	ปลายภาค	30	2026-02-17 23:53:25.305348
335	70	กลางภาค	30	2026-02-17 23:55:58.939344
390	45	คะแนนเก็บปลายภาค	15	2026-02-18 00:47:23.083661
389	581	งานชิ้นที่ 4	20	2026-02-18 00:47:23.055495
391	45	กลางภาค	30	2026-02-18 00:47:39.201382
392	581	คะแนนกลางภาค	25	2026-02-18 00:47:44.975693
393	45	ปลายภาค	30	2026-02-18 00:47:47.751849
394	581	คะแนนปลายภาค	25	2026-02-18 00:47:54.810685
397	620	งานชิ้นที่ 1	10	2026-02-18 00:49:21.487995
398	620	งานชิ้นที่ 2	10	2026-02-18 00:49:34.616971
399	620	งานชิ้นที่ 3	10	2026-02-18 00:50:53.126295
400	620	งานชิ้นที่ 4	20	2026-02-18 00:51:05.54069
401	620	คะแนนกลางภาค	25	2026-02-18 00:51:18.028206
402	620	คะแนนปลายภาค	25	2026-02-18 00:51:33.128082
403	229	กลางภาค	30	2026-02-18 00:55:50.607511
404	229	ปลายภาค	30	2026-02-18 00:56:00.408226
405	229	คะแนนเก็บกลางภาค	15	2026-02-18 00:56:28.696781
406	229	คะแนนเก็บปลาย	15	2026-02-18 00:56:40.211486
407	229	QUIZ1	5	2026-02-18 00:56:49.820814
408	229	QUIZ2	5	2026-02-18 00:56:55.142101
409	368	กลางภาค	30	2026-02-18 00:58:30.22345
410	368	ปลายภาค	30	2026-02-18 00:58:47.206971
411	368	คะแนนเก็บกลางภาค	15	2026-02-18 00:59:01.857427
412	368	คะแนนเก็บปลายภาค	15	2026-02-18 00:59:17.303444
413	368	QUIZ1	5	2026-02-18 00:59:31.78446
414	368	QUIZ2	5	2026-02-18 00:59:48.934012
415	461	กลางภาค	30	2026-02-18 01:03:06.926805
416	461	ปลายภาค	30	2026-02-18 01:03:19.118986
417	461	คะแนนเก็บกลางภาค	15	2026-02-18 01:03:31.041011
418	461	คะแนนเก็บปลายภาค	15	2026-02-18 01:03:52.646533
419	461	QUIZ1	5	2026-02-18 01:04:10.385907
420	461	QUIZ3	5	2026-02-18 01:04:17.510432
421	326	งานชิ้นที่ 1	10	2026-02-18 01:16:53.934872
422	326	งานชิ้นที่ 2	10	2026-02-18 01:17:13.189657
423	326	งานชิ้นที่ 3	10	2026-02-18 01:17:23.851162
424	326	งานชิ้นที่ 4	20	2026-02-18 01:18:14.706288
425	326	คะแนนกลางภาค	25	2026-02-18 01:18:25.228762
426	326	คะแนนปลายภาค	25	2026-02-18 01:18:38.522514
427	433	งานชิ้นที่ 1	10	2026-02-18 01:21:06.485824
428	433	งานชิ้นที่ 2	10	2026-02-18 01:21:15.310465
429	315	กลางภาค	25	2026-02-18 01:21:19.090803
430	433	งานชิ้นที่ 3	10	2026-02-18 01:21:24.346483
431	315	ปลายภาค	30	2026-02-18 01:21:30.00484
432	433	งานชิ้นที่ 4	20	2026-02-18 01:21:43.808236
433	315	งาน1	5	2026-02-18 01:21:54.277584
434	315	โปรเจค	40	2026-02-18 01:22:07.894961
435	433	คะแนนกลางภาค	25	2026-02-18 01:22:19.146398
436	433	คะแนนปลายภาค	25	2026-02-18 01:22:34.148595
437	351	กลางภาค	15	2026-02-18 01:25:00.314949
438	351	ปลายภาค	25	2026-02-18 01:25:07.314889
439	351	ชิ้นงาน	25	2026-02-18 01:25:27.881332
440	351	โปรเจค	35	2026-02-18 01:26:01.882755
444	484	กลางภาค	40	2026-02-18 01:28:40.052269
445	484	ปลายภาค	40	2026-02-18 01:28:47.103043
446	484	งาน1	20	2026-02-18 01:29:01.58817
447	458	งานชิ้นที่ 1	10	2026-02-18 01:31:54.883649
448	458	งานชิ้นที่ 2	10	2026-02-18 01:32:36.663477
449	458	งานชิ้นที่ 3	10	2026-02-18 01:32:45.91334
450	458	งานชิ้นที่ 4	20	2026-02-18 01:33:00.188124
451	458	คะแนนกลางภาค	25	2026-02-18 01:33:07.776337
452	458	คะแนนปลายภาค	25	2026-02-18 01:33:16.238491
453	466	งานชิ้นที่ 1	10	2026-02-18 01:39:07.912348
454	577	กลางภาค	30	2026-02-18 01:39:09.017612
455	466	งานชิ้นที่ 2	10	2026-02-18 01:39:15.5802
456	577	ปลายภาค	30	2026-02-18 01:39:17.901946
457	466	งานชิ้นที่ 3	10	2026-02-18 01:39:23.464156
458	577	คะแนนเก็บกลางภาค	15	2026-02-18 01:39:29.676051
459	466	งานชิ้นที่ 4	20	2026-02-18 01:39:30.484015
460	466	คะแนนกลางภาค	25	2026-02-18 01:39:37.953349
461	577	คะแนนเก็บปลายภาค	15	2026-02-18 01:39:39.633146
462	466	คะแนนปลายภาค	25	2026-02-18 01:39:45.932702
463	577	ใบงาน1	10	2026-02-18 01:40:02.791997
464	671	งานชิ้นที่ 1	10	2026-02-18 01:41:01.310948
465	671	งานชิ้นที่ 1	10	2026-02-18 01:41:17.892619
466	606	งานชิ้นที่ 1	10	2026-02-18 01:57:51.914469
467	606	งานชิ้นที่ 2	10	2026-02-18 01:58:13.329477
468	606	งานชิ้นที่ 3	10	2026-02-18 01:58:21.586104
469	606	งานชิ้นที่ 4	20	2026-02-18 01:58:29.881288
470	606	คะแนนกลางภาค	25	2026-02-18 01:58:40.792575
471	606	คะแนนปลายภาค	25	2026-02-18 01:58:49.275816
472	485	งานชิ้นที่ 1	10	2026-02-18 02:01:54.224361
473	485	งานชิ้นที่ 2	10	2026-02-18 02:02:04.193891
474	485	งานชิ้นที่ 3	10	2026-02-18 02:02:12.570633
475	485	งานชิ้นที่ 4	20	2026-02-18 02:02:21.581682
476	485	คะแนนกลางภาค	25	2026-02-18 02:02:28.712375
477	485	คะแนนปลายภาค	25	2026-02-18 02:02:36.202404
478	540	งานชิ้นที่ 1	10	2026-02-18 02:04:17.762821
479	540	งานชิ้นที่ 2	10	2026-02-18 02:04:26.761954
480	540	งานชิ้นที่ 3	10	2026-02-18 02:04:34.125677
481	540	งานชิ้นที่ 4	20	2026-02-18 02:04:42.997518
482	540	คะแนนกลางภาค	25	2026-02-18 02:04:55.450967
483	540	คะแนนปลายภาค	25	2026-02-18 02:05:04.188296
484	619	งานชิ้นที่ 1	10	2026-02-18 02:06:36.786777
485	619	งานชิ้นที่ 2	10	2026-02-18 02:06:48.377097
486	528	กลางภาค	30	2026-02-18 02:06:48.911005
487	528	ปลายภาค	30	2026-02-18 02:06:56.329348
488	619	งานชิ้นที่ 3	10	2026-02-18 02:07:03.344857
489	619	งานชิ้นที่ 4	20	2026-02-18 02:07:12.408306
490	528	คะแนนเก็บกลางภาค	15	2026-02-18 02:07:13.285186
491	619	คะแนนกลางภาค	25	2026-02-18 02:07:20.772518
492	619	คะแนนปลายภาค	25	2026-02-18 02:07:27.82043
493	528	คะแนนเก็บปลายภาค	15	2026-02-18 02:07:30.522778
494	528	QUIZ1	5	2026-02-18 02:08:00.133053
495	528	QUIZ2	5	2026-02-18 02:08:09.082014
496	353	กลางภาค	30	2026-02-18 02:11:31.877456
497	353	ปลายภาค	30	2026-02-18 02:11:54.774412
498	353	คะแนนเก็บกลางภาค	15	2026-02-18 02:12:07.7207
499	353	คะแนนเก็บปลายภาค	15	2026-02-18 02:12:25.682029
500	353	QUIZ1	5	2026-02-18 02:12:51.173531
501	353	QUIZ2	5	2026-02-18 02:12:58.765699
502	22	งานที่ 1	10	2026-02-18 02:16:30.477931
503	22	งานที่ 2	10	2026-02-18 02:16:42.800741
504	22	งานที่ 3	10	2026-02-18 02:16:48.004689
505	22	สอบเก็บคะแนน 1	10	2026-02-18 02:18:58.286755
506	22	กลางภาค	30	2026-02-18 02:19:05.579639
508	690	งานชิ้นที่ 1	10	2026-02-18 02:21:39.969823
509	690	งานชิ้นที่ 2	10	2026-02-18 02:21:49.088405
507	22	ปลายภาค	30	2026-02-18 02:19:13.543762
510	690	งานชิ้นที่ 3	10	2026-02-18 02:21:56.205839
512	690	คะแนนกลางภาค	25	2026-02-18 02:22:11.218497
513	690	คะแนนปลายภาค	25	2026-02-18 02:22:25.730827
511	690	งานชิ้นที่ 4	20	2026-02-18 02:22:02.823431
514	598	ปลายภาค	30	2026-02-18 02:22:50.189206
515	598	กลางภาค	30	2026-02-18 02:22:59.342603
516	598	คะแนนเก็บกลางภาค	15	2026-02-18 02:23:10.193464
517	598	คะแนนเก็บปลายภาค	15	2026-02-18 02:23:22.388168
518	598	QUIZ	10	2026-02-18 02:23:38.679616
519	712	กลางภาค	30	2026-02-18 02:25:17.925001
520	712	ปลายภาค	30	2026-02-18 02:25:25.038254
521	712	คะแนนเก็บกลางภาค	15	2026-02-18 02:25:34.56456
522	712	คะแนนเก็บปลายภาค	15	2026-02-18 02:25:43.042961
523	712	QUIZ	10	2026-02-18 02:25:57.01656
524	692	กลางภาค	30	2026-02-18 02:33:44.750621
525	121	งานชิ้นที่ 1	10	2026-02-18 02:33:55.228873
526	692	ปลายภาค	30	2026-02-18 02:34:02.139645
527	121	งานชิ้นที่ 2	10	2026-02-18 02:34:02.739252
528	121	งานชิ้นที่ 3	10	2026-02-18 02:34:09.847773
530	121	งานชิ้นที่ 4	20	2026-02-18 02:34:16.976026
531	121	คะแนนกลางภาค	25	2026-02-18 02:34:28.172091
529	692	คะแนนเก็บกลางภาค	15	2026-02-18 02:34:16.391259
532	121	คะแนนปลายภาค	25	2026-02-18 02:34:35.313586
533	692	คะแนนเก็บปลายภาค	15	2026-02-18 02:34:54.887744
534	692	QUIZ	10	2026-02-18 02:36:01.902656
535	269	งานชิ้นที่ 1	10	2026-02-18 02:36:38.099244
536	269	งานชิ้นที่ 2	10	2026-02-18 02:36:47.052165
537	269	งานชิ้นที่ 3	10	2026-02-18 02:36:55.631257
538	269	งานชิ้นที่ 4	20	2026-02-18 02:37:09.286219
539	596	กลางภาค	30	2026-02-18 02:37:14.946096
540	269	คะแนนกลางภาค	25	2026-02-18 02:37:28.135735
541	596	ปลายภาค	30	2026-02-18 02:37:32.18772
542	269	คะแนนปลายภาค	25	2026-02-18 02:37:38.359927
543	596	คะแนนเก็บกลางภาค	15	2026-02-18 02:37:50.508049
544	596	คะแนนเก็บปลายภาค	15	2026-02-18 02:38:14.470754
545	596	QUIZ	10	2026-02-18 02:38:41.314344
546	359	งานชิ้นที่ 1	10	2026-02-18 02:39:34.82998
547	359	งานชิ้นที่ 2	10	2026-02-18 02:39:45.346594
548	567	กลางภาค	30	2026-02-18 02:39:45.982929
549	567	ปลายภาค	30	2026-02-18 02:39:51.608531
550	359	งานชิ้นที่ 3	10	2026-02-18 02:39:53.744833
551	359	งานชิ้นที่ 4	20	2026-02-18 02:40:01.597859
552	567	คะแนนเก็บกลางภาค	15	2026-02-18 02:40:03.698566
553	105	คะแนนกลางภาค	30	2026-02-18 02:40:15.213823
554	359	คะแนนกลางภาค	25	2026-02-18 02:40:15.508901
555	567	คะแนนเก็บปลายภาค	15	2026-02-18 02:40:18.917696
556	359	คะแนนปลายภาค	25	2026-02-18 02:40:23.17708
557	105	คะแนนกลางภาค	30	2026-02-18 02:40:34.773565
558	567	QUIZ	10	2026-02-18 02:40:44.223018
560	287	งานชิ้นที่ 1	10	2026-02-18 02:44:12.148646
561	287	งานชิ้นที่ 2	10	2026-02-18 02:44:19.950623
562	287	งานชิ้นที่ 3	10	2026-02-18 02:44:33.334013
563	287	งานชิ้นที่ 4	20	2026-02-18 02:45:09.873242
564	287	คะแนนกลางภาค	25	2026-02-18 02:45:16.72114
565	287	คะแนนปลายภาค	25	2026-02-18 02:45:24.122125
566	357	งานชิ้นที่ 1	10	2026-02-18 02:46:20.569985
567	357	งานชิ้นที่ 2	10	2026-02-18 02:46:27.454246
568	357	งานชิ้นที่ 3	10	2026-02-18 02:46:34.457217
569	357	งานชิ้นที่ 4	20	2026-02-18 02:46:40.828898
570	357	คะแนนกลางภาค	25	2026-02-18 02:46:48.855784
559	105	สอบย่อย	15	2026-02-18 02:40:50.496973
571	357	คะแนนปลายภาค	25	2026-02-18 02:46:55.077335
572	105	ชิ้นงาน	25	2026-02-18 02:47:07.4827
573	501	งานชิ้นที่ 1	10	2026-02-18 02:47:32.384256
574	501	งานชิ้นที่ 2	10	2026-02-18 02:47:38.203537
575	501	งานชิ้นที่ 3	10	2026-02-18 02:47:45.836667
576	501	งานชิ้นที่ 4	20	2026-02-18 02:47:52.544167
577	501	คะแนนกลางภาค	25	2026-02-18 02:48:01.591698
578	501	คะแนนปลายภาค	25	2026-02-18 02:48:10.235654
579	575	งานที่ 1	10	2026-02-18 02:50:55.96102
580	575	งานที่ 2	10	2026-02-18 02:51:00.530613
581	575	งานที่ 3	10	2026-02-18 02:51:14.945726
582	575	งานที่ 4	10	2026-02-18 02:51:19.991659
583	575	คะแนนกลางภาค	30	2026-02-18 02:51:29.794656
584	575	คะแนนปลายภาค	30	2026-02-18 02:51:39.086176
585	676	งานที่ 1	10	2026-02-18 02:52:05.888088
586	676	งานที่ 2	10	2026-02-18 02:52:12.90868
587	676	งานที่ 3	10	2026-02-18 02:52:19.789565
588	676	งานที่ 4	10	2026-02-18 02:52:26.360506
589	676	คะแนนกลางภาค	30	2026-02-18 02:52:34.125047
590	676	คะแนนปลายภาค	30	2026-02-18 02:52:41.847075
591	124	คะแนนกลางภาค	40	2026-02-18 03:07:26.388915
592	124	คะแนนปลายภาค	30	2026-02-18 03:07:49.70659
593	124	งานชิ้นที่ 1	20	2026-02-18 03:07:58.963362
594	124	สอบย่อย	10	2026-02-18 03:08:15.30925
595	153	กลางภาค	25	2026-02-18 03:14:27.991446
596	153	ปลายภาค	35	2026-02-18 03:14:41.052647
597	153	QUIZ1	15	2026-02-18 03:15:18.52479
598	153	QUIZ2	15	2026-02-18 03:15:34.642243
599	153	ชิ้นงาน	10	2026-02-18 03:15:55.541721
602	684	คะแนนเก็บกลางภาค	20	2026-02-18 03:25:34.629898
603	234	งานชิ้นที่ 1	20	2026-02-18 03:35:01.071822
604	234	งานชิ้นที่ 2	20	2026-02-18 03:35:10.353208
605	234	งานชิ้นที่ 3	20	2026-02-18 03:35:21.880556
606	234	คะแนนกลางภาค	20	2026-02-18 03:35:31.973551
607	234	คะแนนปลายภาค	20	2026-02-18 03:35:38.846848
608	122	กลางภาค	25	2026-02-18 03:35:44.558058
609	122	ปลายภาค	25	2026-02-18 03:35:51.415802
610	122	งานที่1	10	2026-02-18 03:36:06.014031
611	122	งานที่2	10	2026-02-18 03:36:14.94005
612	122	งานกลุ่ม	20	2026-02-18 03:36:24.138951
613	122	งานที่3	10	2026-02-18 03:36:35.068675
614	339	งานชิ้นที่ 1	20	2026-02-18 03:36:50.387867
615	339	งานชิ้นที่ 2	20	2026-02-18 03:36:58.571315
616	339	งานชิ้นที่ 3	20	2026-02-18 03:37:05.603004
617	339	คะแนนกลางภาค	20	2026-02-18 03:37:15.180589
618	339	คะแนนปลายภาค	20	2026-02-18 03:37:22.209454
619	446	งานชิ้นที่ 1	20	2026-02-18 03:38:23.364619
620	446	งานชิ้นที่ 2	20	2026-02-18 03:38:33.083765
621	446	งานชิ้นที่ 3	20	2026-02-18 03:38:41.858049
622	446	คะแนนกลางภาค	20	2026-02-18 03:38:50.000241
623	446	คะแนนปลายภาค	20	2026-02-18 03:38:59.232199
624	303	กลางภาค	25	2026-02-18 03:39:22.516495
625	303	ปลายภาค	25	2026-02-18 03:39:27.296879
626	303	งานที่1	10	2026-02-18 03:39:34.991396
628	726	กลางภาค	25	2026-02-18 03:40:01.01521
627	726	ปลายภาค	25	2026-02-18 03:39:51.085166
629	726	งานกลุ่ม1	15	2026-02-18 03:40:14.085836
693	725	ปลายภาค	20	2026-02-18 03:52:10.343141
630	726	งานกลุ่ม3	15	2026-02-18 03:40:33.351033
631	726	งานพิเศษ	20	2026-02-18 03:41:15.763452
632	500	งานชิ้นที่ 1	20	2026-02-18 03:42:33.738704
633	500	งานชิ้นที่ 2	20	2026-02-18 03:42:40.639324
634	500	งานชิ้นที่ 3	20	2026-02-18 03:42:49.584148
635	500	คะแนนกลางภาค	20	2026-02-18 03:43:00.187548
636	500	คะแนนปลายภาค	20	2026-02-18 03:43:07.05926
637	331	กลางภาค	20	2026-02-18 03:43:24.021153
638	450	กลางภาค	20	2026-02-18 03:43:37.503669
639	450	ปลายภาค	20	2026-02-18 03:43:42.926521
640	450	งานที่1	10	2026-02-18 03:43:47.939887
641	450	งานที่2	10	2026-02-18 03:43:55.910326
642	669	งานชิ้นที่ 1	20	2026-02-18 03:44:00.717873
643	669	งานชิ้นที่ 2	20	2026-02-18 03:44:07.683492
644	450	งานกลุ่ม	15	2026-02-18 03:44:12.421021
645	669	งานชิ้นที่ 3	20	2026-02-18 03:44:14.455376
646	669	คะแนนกลางภาค	20	2026-02-18 03:44:21.876293
647	450	งานที่2	5	2026-02-18 03:44:22.536902
648	669	งานชิ้นที่ 4	20	2026-02-18 03:44:28.485891
649	450	งานที่3	10	2026-02-18 03:44:34.953158
650	450	งานที่4	10	2026-02-18 03:44:47.632751
651	535	งานชิ้นที่ 1	20	2026-02-18 03:44:58.82548
652	535	งานชิ้นที่ 2	20	2026-02-18 03:45:10.597122
653	535	งานชิ้นที่ 3	20	2026-02-18 03:45:18.926222
654	535	คะแนนกลางภาค	20	2026-02-18 03:45:27.891414
655	453	กลางภาค	20	2026-02-18 03:45:35.44352
656	535	คะแนนปลายภาค	20	2026-02-18 03:45:36.453487
657	453	ปลายภาค	20	2026-02-18 03:45:39.138226
658	453	งานที่1	10	2026-02-18 03:45:43.040875
659	453	งานที่2	10	2026-02-18 03:45:49.753276
660	453	งานกลุ่ม	15	2026-02-18 03:45:55.969152
661	453	งานกลุ่ม2	15	2026-02-18 03:46:04.938851
662	453	งานที่3	10	2026-02-18 03:46:17.356095
663	589	กลางภาค	20	2026-02-18 03:47:03.135745
664	589	ปลายภาค	20	2026-02-18 03:47:11.798041
665	589	งานที่1	10	2026-02-18 03:47:15.520523
666	589	งานที่2	10	2026-02-18 03:47:18.905289
667	589	งานกลุ่ม	15	2026-02-18 03:47:23.164804
668	589	งานกลุ่ม2	15	2026-02-18 03:47:30.864832
669	589	งานที่3	10	2026-02-18 03:47:51.764132
670	621	กลางภาค	25	2026-02-18 03:48:42.751794
671	621	ปลายภาค	25	2026-02-18 03:48:46.928118
672	621	งานที่1	10	2026-02-18 03:48:50.964037
673	621	งานที่2	10	2026-02-18 03:48:54.850933
674	621	งานที่3	10	2026-02-18 03:48:58.980961
675	621	งานกลุ่ม	20	2026-02-18 03:49:03.096352
676	237	งานชิ้นที่ 1	20	2026-02-18 03:49:55.497845
677	625	กลางภาค	25	2026-02-18 03:50:04.692782
678	237	งานชิ้นที่ 2	20	2026-02-18 03:50:05.006621
679	625	ปลายภาค	25	2026-02-18 03:50:08.663039
680	237	งานชิ้นที่ 3	20	2026-02-18 03:50:11.969028
681	625	งานที่1	10	2026-02-18 03:50:12.67504
682	625	งานที่2	10	2026-02-18 03:50:16.911701
683	237	คะแนนกลางภาค	20	2026-02-18 03:50:20.714361
684	625	งานที่3	15	2026-02-18 03:50:21.210589
685	237	คะแนนปลายภาค	20	2026-02-18 03:50:27.526768
686	625	งานกลุ่ม	15	2026-02-18 03:50:28.915213
687	447	งานชิ้นที่ 1	20	2026-02-18 03:51:37.391823
688	447	งานชิ้นที่ 2	20	2026-02-18 03:51:44.15576
689	447	งานชิ้นที่ 3	20	2026-02-18 03:51:50.269402
690	447	คะแนนกลางภาค	20	2026-02-18 03:51:57.021897
691	447	คะแนนปลายภาค	20	2026-02-18 03:52:03.198724
692	725	กลางภาค	20	2026-02-18 03:52:06.932451
694	725	งานที่1	10	2026-02-18 03:52:13.867612
695	725	งานที่2	10	2026-02-18 03:52:17.578645
696	725	งานที่3	10	2026-02-18 03:52:21.591197
697	725	งานที่4	10	2026-02-18 03:52:33.867124
698	725	งานกลุ่ม	20	2026-02-18 03:52:38.151231
699	513	กลางภาค	20	2026-02-18 03:53:18.268548
700	455	งานชิ้นที่ 1	20	2026-02-18 03:53:20.790553
701	513	ปลายภาค	20	2026-02-18 03:53:21.783065
702	513	งานที่1	10	2026-02-18 03:53:25.472975
703	455	งานชิ้นที่ 2	20	2026-02-18 03:53:27.198999
704	513	งานที่2	10	2026-02-18 03:53:29.005152
705	513	งานที่3	10	2026-02-18 03:53:33.795463
706	455	งานชิ้นที่ 3	20	2026-02-18 03:53:33.802945
707	513	งานกลุ่ม	30	2026-02-18 03:53:40.37446
708	455	คะแนนกลางภาค	20	2026-02-18 03:53:40.733596
709	455	คะแนนปลายภาค	20	2026-02-18 03:54:07.830296
710	487	กลางภาค	25	2026-02-18 03:55:24.583227
711	487	ปลายภาค	25	2026-02-18 03:55:28.836092
712	487	งานที่1	10	2026-02-18 03:55:33.486494
713	487	งานที่2	10	2026-02-18 03:55:37.120975
714	487	งานที่3	10	2026-02-18 03:55:40.441644
715	487	งานกลุ่ม	20	2026-02-18 03:55:45.559243
716	289	กลางภาค	30	2026-02-18 03:56:50.907014
717	289	ปลายภาค	30	2026-02-18 03:56:54.991408
718	289	งานที่1	15	2026-02-18 03:57:01.539653
719	289	งานที่2	15	2026-02-18 03:57:05.578909
720	289	งานกลุ่ม	10	2026-02-18 03:57:14.354901
721	232	งานชิ้นที่ 1	30	2026-02-18 03:58:09.134514
722	232	งานชิ้นที่ 2	30	2026-02-18 03:58:30.139512
723	731	กลางภาค	25	2026-02-18 03:58:40.623115
724	232	คะแนนกลางภาค	20	2026-02-18 03:58:40.669186
725	576	กลางภาค	25	2026-02-18 03:58:48.809418
726	232	คะแนนปลายภาค	20	2026-02-18 03:58:50.344411
727	576	ปลายภาค	25	2026-02-18 03:58:52.444189
728	576	งานที่1	15	2026-02-18 03:58:56.380194
729	576	งานที่2	15	2026-02-18 03:59:00.095978
730	576	งานที่3	10	2026-02-18 03:59:03.815123
731	576	งานกลุ่ม	10	2026-02-18 03:59:10.847007
732	587	กลางภาค	30	2026-02-18 04:00:26.448365
733	441	งานชิ้นที่ 1	20	2026-02-18 04:00:28.045621
734	587	ปลายภาค	30	2026-02-18 04:00:30.107
735	587	งานกลุ่ม	20	2026-02-18 04:00:44.3612
736	587	งานกลุ่ม2	20	2026-02-18 04:00:49.297612
737	441	งานชิ้นที่ 2	20	2026-02-18 04:00:55.266997
738	441	งานชิ้นที่ 3	20	2026-02-18 04:01:09.756811
739	441	คะแนนกลางภาค	20	2026-02-18 04:01:22.130887
740	441	คะแนนปลายภาค	20	2026-02-18 04:01:29.101467
741	138	กลางภาค	25	2026-02-18 04:02:19.513718
742	138	ปลายภาค	25	2026-02-18 04:02:23.061009
743	138	งานกลุ่ม	20	2026-02-18 04:02:29.238223
744	138	งานกลุ่ม2	20	2026-02-18 04:02:35.005845
745	138	โปรเจค	10	2026-02-18 04:02:46.441049
746	507	งานชิ้นที่ 1	20	2026-02-18 04:02:58.580566
747	507	งานชิ้นที่ 2	20	2026-02-18 04:03:17.682599
748	507	งานชิ้นที่ 3	20	2026-02-18 04:03:24.595005
749	507	คะแนนกลางภาค	20	2026-02-18 04:03:33.110244
750	507	คะแนนปลายภาค	20	2026-02-18 04:03:39.638812
751	398	กลางภาค	30	2026-02-18 04:03:59.057431
752	398	ปลายภาค	30	2026-02-18 04:04:03.613432
753	398	งานกลุ่ม	20	2026-02-18 04:04:07.180004
754	398	งานกลุ่ม2	20	2026-02-18 04:04:12.229897
601	290	กลางภาค	25	2026-02-18 03:23:00.799594
756	290	ปลายภาค	35	2026-02-18 04:04:32.352273
757	290	QUIZ1	15	2026-02-18 04:04:46.462976
758	290	QUIZ2	15	2026-02-18 04:05:07.936368
759	246	กลางภาค	30	2026-02-18 04:05:29.664591
760	290	ชิ้นงาน	10	2026-02-18 04:05:32.766459
761	246	ปลายภาค	30	2026-02-18 04:05:32.957211
762	246	งานที่1	15	2026-02-18 04:05:38.080809
763	246	งานที่2	15	2026-02-18 04:05:42.886442
764	246	งานที่3	10	2026-02-18 04:05:50.75982
765	15	กลางภาค	25	2026-02-18 04:06:21.049824
766	15	ปลายภาค	35	2026-02-18 04:06:30.77834
767	15	QUIZ1	15	2026-02-18 04:06:40.917715
768	15	QUIZ2	15	2026-02-18 04:06:47.757802
769	15	ชิ้นงาน	10	2026-02-18 04:07:00.18592
770	241	งานชิ้นที่ 1	20	2026-02-18 04:08:07.87916
771	241	งานชิ้นที่ 2	20	2026-02-18 04:08:14.289365
772	139	พูดบรรยาย	50	2026-02-18 04:08:22.174307
773	241	งานชิ้นที่ 3	20	2026-02-18 04:08:27.913415
774	241	งานชิ้นที่ 4	20	2026-02-18 04:08:39.990628
775	241	คะแนนกลางภาค	20	2026-02-18 04:08:49.471937
776	241	คะแนนปลายภาค	20	2026-02-18 04:08:57.59632
777	139	ศึกษาดูงานโบราณวัตถุ	20	2026-02-18 04:09:28.172449
778	139	กลางภาค	5	2026-02-18 04:09:48.303196
779	469	งานชิ้นที่ 1	30	2026-02-18 04:09:58.927161
780	139	ปลายภาค	5	2026-02-18 04:10:03.71268
781	469	งานชิ้นที่ 2	30	2026-02-18 04:10:04.745022
782	469	คะแนนกลางภาค	20	2026-02-18 04:10:15.322715
783	469	คะแนนปลายภาค	20	2026-02-18 04:10:21.409866
784	477	งานชิ้นที่ 1	30	2026-02-18 04:11:06.200335
785	477	งานชิ้นที่ 2	30	2026-02-18 04:11:13.254641
786	477	คะแนนกลางภาค	20	2026-02-18 04:11:20.238176
787	477	คะแนนปลายภาค	20	2026-02-18 04:11:27.710318
788	239	พูดบรรยาย	60	2026-02-18 04:13:39.91132
789	239	กลางภาค	20	2026-02-18 04:14:00.651557
790	239	ปลายภาค	20	2026-02-18 04:14:09.033135
791	442	พูดบรรยาย	60	2026-02-18 04:15:22.699932
792	442	กลางภาค	30	2026-02-18 04:15:31.473839
793	442	ปลายภาค	10	2026-02-18 04:15:38.160024
794	481	พูดบรรยาย	60	2026-02-18 04:16:18.230281
795	481	กลางภาค	20	2026-02-18 04:16:27.520547
796	481	ปลายภาค	20	2026-02-18 04:16:35.527361
\.


--
-- TOC entry 5314 (class 0 OID 28644)
-- Dependencies: 256
-- Data for Name: scores; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.scores (id, student_id, item_id, score) FROM stdin;
1	1	1	40
2	2	1	35
3	3	1	45
4190	2	502	7
4191	3	502	8
20	1	2	42
33	1	13	75
4192	134	502	9
4193	140	502	7
36	1	14	72
37	2	14	68
38	3	14	72
39	1	13	83
4194	150	502	7
4195	162	502	5
42	1	14	87
43	2	14	75
44	3	14	72
2640	2	208	10
48	9	14	81
49	10	14	99
50	11	13	97
51	12	14	87
52	13	13	64
53	14	14	70
54	15	14	81
55	16	14	84
56	17	14	71
4196	169	502	4
58	19	14	72
59	20	14	67
4197	191	502	6
61	22	14	100
62	23	14	90
4198	196	502	6
4199	199	502	9
65	26	14	91
66	27	14	71
67	28	14	88
4200	208	502	8
69	30	14	75
4201	4	502	7
71	32	14	91
72	33	14	82
73	34	14	62
4202	2	503	7
4203	3	503	7
76	37	14	82
77	38	14	72
78	39	14	72
79	40	14	100
4204	134	503	8
81	42	14	93
82	43	14	88
83	44	13	95
84	45	14	71
85	46	14	62
86	47	14	76
4205	140	503	8
88	49	14	94
4206	150	503	9
4207	162	503	7
91	52	14	72
92	53	14	75
4208	169	503	10
94	55	14	95
95	56	14	84
96	57	14	76
4209	191	503	7
98	59	14	90
99	60	14	81
4210	196	503	7
4211	199	503	9
102	63	14	82
103	64	13	61
104	65	13	73
4212	208	503	9
4213	4	503	9
4214	2	504	8
4215	3	504	8
109	70	13	82
110	71	14	84
4216	134	504	7
112	73	14	78
113	74	14	89
114	75	13	75
115	76	14	76
116	77	14	62
117	78	14	65
4217	140	504	8
119	80	14	61
120	81	14	90
4218	150	504	9
122	83	13	80
123	84	13	68
124	85	13	65
4219	162	504	7
4220	169	504	6
127	88	14	77
128	89	14	72
129	90	14	100
130	91	14	98
131	92	14	87
132	93	14	66
133	94	14	87
134	95	14	78
135	96	14	60
136	97	14	94
4221	191	504	7
138	99	14	74
139	100	14	87
4222	196	504	10
141	102	14	87
142	103	13	67
143	104	13	84
4223	199	504	7
4224	208	504	8
146	107	13	85
147	108	14	72
2641	3	208	8
4225	4	504	8
2642	134	208	9
2643	140	208	10
2644	150	208	10
4226	2	505	10
2645	162	208	5
4227	3	505	8
2646	169	208	7
2647	191	208	8
2648	196	208	8
4228	134	505	8
2649	199	208	8
161	111	88	82
2650	208	208	10
2651	4	208	8
2652	2	209	8
4229	140	505	8
166	112	95	67
4230	150	505	7
2653	3	209	7
2654	134	209	8
4231	162	505	7
4232	169	505	7
2655	140	209	8
173	113	82	100
2656	150	209	8
2657	162	209	7
2658	169	209	6
4233	191	505	5
2659	191	209	9
2660	196	209	6
2661	199	209	8
2662	208	209	8
2663	4	209	9
4234	196	505	6
184	115	96	61
185	115	81	89
186	115	66	97
2664	2	210	8
4235	199	505	9
4236	208	505	8
2665	3	210	6
2666	134	210	7
2667	140	210	9
2668	150	210	8
2669	162	210	5
4237	4	505	8
196	117	99	66
197	117	84	80
2670	169	210	10
4238	2	506	25
200	117	39	67
2671	191	210	5
4239	3	506	20
2672	196	210	9
2673	199	210	7
2674	208	210	8
4240	134	506	21
2675	4	210	9
2676	2	213	14
2677	3	213	13
2678	134	213	9
2679	140	213	12
4241	140	506	23
2680	150	213	13
2681	162	213	14
2682	169	213	15
2683	191	213	15
2684	196	213	12
2685	199	213	13
2686	208	213	14
2687	4	213	12
2688	2	218	13
2689	3	218	13
226	122	99	98
227	122	84	88
2690	134	218	14
230	122	39	72
2691	140	218	14
2692	150	218	15
2693	162	218	13
2694	169	218	12
2695	191	218	10
2696	196	218	15
2697	199	218	10
2698	208	218	15
2699	4	218	14
2700	2	219	20
2701	3	219	23
2702	134	219	15
2703	140	219	23
2704	150	219	21
2705	162	219	23
2706	169	219	20
251	126	82	99
2707	191	219	25
2708	196	219	20
2709	199	219	22
2710	208	219	21
2711	4	219	25
2712	2	220	14
2713	3	220	12
262	128	95	92
2714	134	220	15
2715	140	220	13
268	129	99	87
269	129	84	79
2716	150	220	10
271	129	54	90
272	129	39	77
2717	162	220	10
2718	169	220	12
2719	191	220	7
2720	196	220	10
2721	199	220	10
2722	208	220	10
2723	4	220	10
2829	30	255	10
2830	201	255	9
2831	30	256	8
2832	201	256	10
2833	30	257	9
292	133	95	69
2834	201	257	8
2835	30	258	14
298	134	91	87
2836	201	258	13
2837	30	259	12
301	134	46	100
2838	201	259	14
304	134	15	69
305	134	14	96
2839	30	261	23
2840	201	261	20
2841	30	262	14
2842	201	262	10
2936	30	280	5
2937	201	280	5
2938	30	281	4
317	136	82	95
2939	201	281	3
2940	30	284	8
2941	201	284	7
2942	30	287	18
2943	201	287	18
2944	30	288	20
2945	201	288	24
328	138	99	65
329	138	84	87
2946	30	289	27
332	138	39	65
2947	201	289	22
335	139	88	83
2992	176	296	4
2993	181	296	4
2994	188	296	4
340	140	91	70
2995	193	296	3
2996	4	296	4
2997	2	297	7
2998	3	297	7
2999	13	297	8
3000	127	297	8
3001	137	297	9
3002	148	297	9
3003	168	297	9
3004	176	297	9
3005	181	297	10
3006	188	297	10
3007	193	297	9
3008	4	297	9
3009	2	298	8
3010	3	298	8
3011	13	298	9
3012	127	298	9
3013	137	298	9
3014	148	298	9
3015	168	298	8
3016	176	298	8
3017	181	298	7
3018	188	298	7
3019	193	298	7
3020	4	298	9
3021	2	299	9
4242	150	506	25
343	140	46	98
4243	162	506	17
4244	169	506	18
346	140	15	98
347	140	14	98
4245	191	506	14
4246	196	506	16
4247	199	506	21
4248	208	506	27
4249	4	506	20
4250	2	507	25
4251	3	507	25
4252	134	507	27
2843	2	260	5
2844	3	260	4
2845	1	260	4
2846	13	260	5
2847	4	260	5
2848	2	263	3
2849	3	263	3
2850	1	263	4
2851	13	263	2
2852	4	263	3
2853	2	264	8
2854	3	264	8
2855	1	264	9
2856	13	264	9
2857	4	264	9
2858	2	265	15
2859	3	265	15
2860	1	265	17
2861	13	265	13
383	146	78	61
2862	4	265	13
2863	2	266	25
2864	3	266	26
2865	1	266	26
2866	13	266	26
2867	4	266	27
2868	2	267	27
2869	3	267	29
2870	1	267	15
2871	13	267	13
2872	4	267	13
2948	14	279	8
401	149	78	86
2949	17	279	7
2950	20	279	9
406	150	91	89
2951	14	282	18
2952	17	282	12
409	150	46	96
2953	20	282	19
412	150	15	64
413	150	14	77
2954	14	283	19
2955	17	283	17
2956	20	283	12
2957	14	285	20
424	152	96	91
425	152	81	93
426	152	66	67
2958	17	285	22
2959	20	285	24
2960	14	286	21
2961	17	286	21
2962	20	286	18
3022	3	299	9
3023	13	299	7
3024	127	299	10
3025	137	299	8
442	155	91	90
3026	148	299	9
3027	168	299	8
445	155	46	65
3028	176	299	7
448	155	15	98
449	155	14	66
450	155	13	99
452	155	11	87
3029	181	299	7
3030	188	299	8
3031	193	299	9
3032	4	299	10
3033	2	300	25
3034	3	300	25
3035	13	300	20
3036	127	300	19
3037	137	300	16
467	158	78	85
3038	148	300	16
3039	168	300	17
3040	176	300	28
473	159	88	66
3041	181	300	29
3042	188	300	25
3043	193	300	22
3044	4	300	21
479	160	88	67
3045	2	301	25
3046	3	301	21
3047	13	301	19
3048	127	301	20
3049	137	301	15
3050	148	301	20
3051	168	301	21
3052	176	301	22
490	162	91	90
3053	181	301	27
3054	188	301	27
493	162	46	61
3055	193	301	25
496	162	15	91
497	162	14	87
3056	4	301	25
3072	14	310	8
3073	17	310	7
3074	20	310	10
3075	14	311	8
3076	17	311	9
3077	20	311	8
3078	14	314	15
3079	17	314	14
3080	20	314	16
3081	14	317	23
3082	17	317	23
3083	20	317	25
3084	14	318	20
3085	17	318	24
3086	20	318	24
3108	2	2	29
3109	3	2	13
3110	18	2	16
3111	21	2	28
3112	24	2	29
3113	25	2	13
3114	29	2	29
3115	31	2	27
3116	35	2	29
3117	36	2	12
3118	41	2	23
3119	48	2	12
3120	50	2	24
3121	51	2	12
3122	54	2	19
3123	58	2	21
3124	61	2	14
3125	62	2	19
3126	66	2	26
3127	67	2	28
3128	68	2	20
3129	69	2	15
3130	72	2	17
4253	140	507	29
2733	134	242	7
509	164	88	74
2734	140	242	7
2735	150	242	7
2736	162	242	8
4254	150	507	25
514	165	91	75
2737	169	242	8
2738	191	242	8
517	165	46	85
4255	162	507	15
2739	196	242	9
520	165	15	100
521	165	14	99
522	165	13	74
524	165	11	61
2740	199	242	9
4256	169	507	16
2741	208	242	9
2742	134	243	10
4257	191	507	10
4258	196	507	17
2743	140	243	10
2744	150	243	9
2745	162	243	9
2746	169	243	9
2747	191	243	8
4259	199	507	19
2748	196	243	7
4260	208	507	12
2749	199	243	9
2750	208	243	9
2751	134	245	7
4261	4	507	28
544	169	91	85
2752	140	245	7
2753	150	245	7
547	169	46	70
4305	63	525	8
2754	162	245	7
550	169	15	80
551	169	14	72
4306	64	525	9
2755	169	245	7
2756	191	245	8
557	170	82	96
2757	196	245	8
2758	199	245	9
2759	208	245	8
4307	65	525	7
2760	134	247	8
4308	63	527	8
2761	140	247	8
2762	150	247	6
2763	162	247	6
2764	169	247	5
2765	191	247	10
2766	196	247	10
2767	199	247	9
2768	208	247	9
574	173	96	88
575	173	81	84
576	173	66	60
2769	134	249	24
580	174	99	80
581	174	84	76
2770	140	249	25
584	174	39	72
2771	150	249	20
2772	162	249	26
2773	169	249	21
2774	191	249	21
2775	196	249	15
2776	199	249	27
2777	208	249	28
2778	134	250	14
598	177	99	73
599	177	84	65
2779	140	250	28
602	177	39	99
604	178	91	94
2780	150	250	15
2781	162	250	30
607	178	46	87
2782	169	250	21
610	178	15	98
611	178	14	83
612	178	13	77
614	178	11	62
2783	191	250	25
2784	196	250	19
2785	199	250	15
2786	208	250	14
2873	14	268	5
2874	17	268	5
623	180	78	65
2875	20	268	5
2876	112	268	4
2877	133	268	4
2878	182	268	4
2879	197	268	5
2880	206	268	5
634	182	95	67
2881	14	269	4
2882	17	269	3
2883	20	269	3
2884	112	269	4
2885	133	269	5
646	184	99	61
647	184	84	74
2886	182	269	5
650	184	39	82
2887	197	269	5
2888	206	269	5
2889	14	270	10
2890	17	270	10
2891	20	270	10
658	186	96	81
659	186	81	97
660	186	66	81
2892	112	270	8
664	187	96	96
665	187	81	93
666	187	66	60
2893	133	270	8
2894	182	270	8
2895	197	270	10
2896	206	270	10
2897	14	271	17
2898	17	271	17
2899	20	271	15
2900	112	271	13
2901	133	271	15
2902	182	271	17
2903	197	271	13
2904	206	271	15
2905	14	272	20
2906	17	272	15
2907	20	272	21
2908	112	272	21
2909	133	272	25
2910	182	272	25
2911	197	272	27
2912	206	272	29
2913	14	273	20
2914	17	273	14
2915	20	273	28
2916	112	273	24
2917	133	273	16
2918	182	273	20
4262	164	514	28
4263	165	514	27
4264	167	514	22
4265	164	515	21
4266	165	515	25
4267	167	515	25
4268	164	516	12
4269	165	516	12
4270	167	516	10
4271	164	517	11
4272	165	517	11
4273	167	517	13
4274	164	518	8
688	191	91	79
691	191	46	91
694	191	15	91
695	191	14	77
701	192	88	87
2919	197	273	20
2920	206	273	27
2963	30	290	10
2964	201	290	7
2965	30	291	18
2966	201	291	19
2967	30	292	19
2968	201	292	14
719	195	88	78
2969	30	293	24
2970	201	293	21
2971	30	294	20
724	196	91	75
2972	201	294	19
3057	2	302	9
727	196	46	84
3058	3	302	10
730	196	15	70
731	196	14	71
3059	4	302	9
736	197	95	68
3060	2	303	10
3061	3	303	8
3062	4	303	5
3063	2	304	18
3064	3	304	15
3065	4	304	17
3066	2	305	15
748	199	91	76
3067	3	305	22
3068	4	305	20
751	199	46	77
3069	2	306	13
754	199	15	96
755	199	14	84
3070	3	306	28
3071	4	306	19
761	200	78	78
3087	14	307	5
3088	17	307	5
3089	20	307	5
767	201	82	62
3090	14	308	4
3091	17	308	3
3092	20	308	4
3093	14	309	7
773	202	88	72
3094	17	309	8
3095	20	309	9
3096	14	312	8
778	203	99	100
779	203	84	85
3097	17	312	9
782	203	39	77
3098	20	312	9
3099	14	313	9
3100	17	313	9
3101	20	313	10
3102	14	315	27
3103	17	315	20
3104	20	315	22
3105	14	316	25
796	206	95	79
3106	17	316	19
3107	20	316	17
3131	79	2	17
3132	82	2	19
3133	86	2	10
3134	87	2	23
808	208	91	93
3135	98	2	10
3136	101	2	30
811	208	46	79
3137	105	2	21
814	208	15	68
815	208	14	60
3138	106	2	12
3139	134	2	14
3140	140	2	14
3141	150	2	16
3142	162	2	14
3143	169	2	21
3144	191	2	23
3145	196	2	12
3146	199	2	22
3147	208	2	23
3148	4	2	21
3149	2	5	9
3150	3	5	3
3151	18	5	4
3152	21	5	8
3153	24	5	10
3154	25	5	3
3155	29	5	8
3156	31	5	7
3157	35	5	8
3158	36	5	7
3159	41	5	2
3160	48	5	7
3161	50	5	4
3162	51	5	10
3163	54	5	7
3164	58	5	10
3165	61	5	9
3166	62	5	6
3167	66	5	6
3168	67	5	9
3169	68	5	6
3170	69	5	8
3171	72	5	9
3172	79	5	1
3173	82	5	1
3174	86	5	2
3175	87	5	2
3176	98	5	4
3177	101	5	4
3178	105	5	7
3179	106	5	9
3180	134	5	8
3181	140	5	6
3182	150	5	5
3183	162	5	4
3184	169	5	2
3185	191	5	2
3186	196	5	3
3187	199	5	7
3188	208	5	4
3189	4	5	10
3190	2	7	27
3191	3	7	23
3192	18	7	21
3193	21	7	15
3194	24	7	17
3195	25	7	27
1892	2	140	8
1893	3	140	10
1894	4	140	9
1895	2	151	9
1896	3	151	8
1897	4	151	8
1898	2	152	10
1899	3	152	8
1900	4	152	7
1901	2	153	7
1902	3	153	5
1903	4	153	7
1904	2	154	18
1905	3	154	20
1906	4	154	25
1907	2	155	27
1908	3	155	22
1909	4	155	25
2808	14	244	10
2809	17	244	8
2810	20	244	9
2811	14	246	8
2812	17	246	8
2813	20	246	7
2814	14	248	10
2339	14	188	8
2340	17	188	7
2341	20	188	10
2342	119	188	9
2343	130	188	8
2344	141	188	7
2345	142	188	6
2346	144	188	8
2036	14	156	7
2037	17	156	10
2038	20	156	7
2039	14	157	8
2040	17	157	9
2041	20	157	7
2042	14	158	8
2043	17	158	9
2044	20	158	8
2045	14	159	9
2046	17	159	8
2047	20	159	8
2048	14	160	25
2049	17	160	26
2050	20	160	22
2051	14	161	20
2052	17	161	27
2053	20	161	21
2066	30	162	8
2067	201	162	7
2068	30	163	7
2069	201	163	9
2070	30	164	4
2071	201	164	5
2072	30	165	24
2073	201	165	28
2074	30	166	8
2075	201	166	9
2076	30	167	4
2077	201	167	5
2078	30	168	27
2079	201	168	21
2347	205	188	7
2348	14	189	10
2349	17	189	8
2350	20	189	9
2351	119	189	8
2352	130	189	7
2353	141	189	8
2354	142	189	7
2355	144	189	7
1436	14	120	10
1438	17	120	9
1440	20	120	9
1441	14	121	9
1442	17	121	6
1443	20	121	7
1444	14	122	8
1445	17	122	7
1446	20	122	7
1447	14	123	7
1448	17	123	8
1449	20	123	9
1450	14	124	20
1451	17	124	20
1452	20	124	25
1453	14	125	20
1454	17	125	18
1455	20	125	26
2356	205	189	6
2357	14	190	4
2358	17	190	4
2359	20	190	5
2360	119	190	3
2361	130	190	5
2362	141	190	5
2363	142	190	4
2364	144	190	3
2365	205	190	4
2366	14	191	24
2367	17	191	23
2368	20	191	25
2369	119	191	23
2370	130	191	19
2178	2	175	8
2179	3	175	7
2180	1	175	9
2181	13	175	7
2182	134	175	6
2183	140	175	5
2184	150	175	7
2185	162	175	7
2186	169	175	6
2187	191	175	7
2188	196	175	4
2189	199	175	5
2190	208	175	6
1097	2	83	10
1098	121	83	89
1099	125	83	72
1100	145	83	95
1101	154	83	79
1102	167	83	72
1103	172	83	65
1104	194	83	76
1105	2	109	\N
1106	121	109	\N
1107	125	109	\N
1108	145	109	\N
1109	154	109	\N
1110	167	109	\N
1111	172	109	\N
1112	194	109	\N
2191	4	175	9
2192	2	176	9
2193	3	176	8
2194	1	176	9
2195	13	176	5
2196	134	176	7
2197	140	176	6
2198	150	176	8
2199	162	176	6
2200	169	176	8
2201	191	176	7
2202	196	176	5
2203	199	176	8
2204	208	176	4
2205	4	176	10
2206	2	177	4
2207	3	177	3
2208	1	177	2
2209	13	177	4
2210	134	177	4
2211	140	177	4
1267	155	108	8
1269	165	108	9
1271	178	108	6
1282	155	110	0
1284	165	110	0
1286	178	110	0
1297	155	111	\N
1299	165	111	\N
1301	178	111	\N
1474	30	126	8
1475	201	126	8
1476	30	127	10
1477	201	127	7
1478	30	128	7
1479	201	128	10
1480	30	129	9
1481	201	129	8
1482	30	130	18
1483	201	130	20
1484	30	131	25
1485	201	131	27
1584	5	11	5
1585	2	11	7
1586	3	11	5
1587	1	11	6
1588	134	11	7
1589	140	11	7
1590	150	11	7
1591	162	11	9
1592	169	11	6
1593	191	11	9
1594	196	11	9
1595	199	11	6
1596	208	11	7
1597	4	11	8
1598	5	132	8
1599	2	132	8
1600	3	132	4
1601	1	132	5
1602	134	132	5
1603	140	132	7
1604	150	132	6
1605	162	132	8
1606	169	132	4
1607	191	132	5
1608	196	132	7
1609	199	132	9
1610	208	132	5
1611	4	132	4
1612	5	133	4
1613	2	133	3
1614	3	133	5
1615	1	133	4
1616	134	133	3
1617	140	133	5
1618	150	133	5
1619	162	133	2
1620	169	133	4
1621	191	133	3
1622	196	133	5
1623	199	133	5
1624	208	133	3
1625	4	133	1
1626	5	134	24
1627	2	134	27
1628	3	134	21
1629	1	134	24
1630	134	134	22
1631	140	134	23
1632	150	134	24
1633	162	134	18
1634	169	134	16
1635	191	134	20
1636	196	134	25
1637	199	134	16
1638	208	134	24
1639	4	134	25
1640	5	135	8
1641	2	135	5
1642	3	135	7
1643	1	135	8
1644	134	135	9
1645	140	135	7
1646	150	135	7
1647	162	135	7
1648	169	135	8
1649	191	135	8
1650	196	135	6
1651	199	135	4
1652	208	135	9
1653	4	135	10
1654	5	136	3
1655	2	136	3
1656	3	136	2
1657	1	136	3
1658	134	136	4
1659	140	136	5
1660	150	136	3
1661	162	136	2
1662	169	136	5
1663	191	136	3
1664	196	136	4
1665	199	136	2
1666	208	136	5
1667	4	136	5
1668	5	137	22
1669	2	137	20
1670	3	137	18
1671	1	137	21
1672	134	137	21
1673	140	137	22
1674	150	137	15
1675	162	137	14
1676	169	137	22
1677	191	137	25
1678	196	137	13
1679	199	137	5
1680	208	137	27
1681	4	137	22
2371	141	191	20
2372	142	191	22
2373	144	191	17
2374	205	191	19
2375	14	192	7
2376	17	192	8
2377	20	192	8
2378	119	192	9
2379	130	192	7
2380	141	192	5
2381	142	192	6
2382	144	192	6
2383	205	192	6
2384	14	193	4
2385	17	193	4
2386	20	193	4
2387	119	193	5
2388	130	193	3
2389	141	193	3
2390	142	193	3
2391	144	193	4
2392	205	193	2
2393	14	194	24
2394	17	194	23
2395	20	194	12
2396	119	194	24
2397	130	194	12
2398	141	194	22
2399	142	194	24
2400	144	194	28
2401	205	194	23
2416	2	182	7
2417	3	182	8
2418	11	182	9
2419	132	182	10
2420	134	182	10
2421	140	182	9
2422	150	182	8
2423	162	182	7
2424	169	182	7
2425	191	182	6
2426	196	182	5
2427	199	182	8
2428	208	182	5
2429	4	182	4
2015	14	141	10
2430	2	183	8
2016	17	141	8
2431	3	183	8
2017	20	141	8
2018	14	142	8
2432	11	183	9
2019	17	142	7
2433	132	183	9
2434	134	183	5
2435	140	183	7
2436	150	183	9
2437	162	183	8
2438	169	183	9
2439	191	183	7
2440	196	183	9
2441	199	183	8
2442	208	183	10
2443	4	183	8
2444	2	184	8
2445	3	184	7
2446	11	184	7
2447	132	184	7
2448	134	184	7
2449	140	184	5
2450	150	184	9
2451	162	184	8
2020	20	142	6
2021	14	143	4
2022	17	143	2
2023	20	143	3
2024	14	147	20
2025	17	147	25
2026	20	147	24
2027	14	148	7
2028	17	148	7
2029	20	148	9
2030	14	149	2
2031	17	149	3
2032	20	149	5
2033	14	150	25
2034	17	150	22
2035	20	150	26
2054	30	169	8
2055	201	169	9
2056	30	170	7
2057	201	170	10
2058	30	171	7
2059	201	171	8
2060	30	172	10
2061	201	172	7
2062	30	173	28
2063	201	173	25
2064	30	174	20
2065	201	174	20
2212	150	177	3
2213	162	177	5
2214	169	177	4
2215	191	177	2
2216	196	177	1
2217	199	177	4
2218	208	177	2
2219	4	177	3
2220	2	178	24
2221	3	178	22
2222	1	178	20
2223	13	178	12
2224	134	178	25
2225	140	178	23
2226	150	178	14
2227	162	178	25
2228	169	178	13
2229	191	178	15
2230	196	178	20
2231	199	178	22
2232	208	178	27
2233	4	178	29
2234	2	179	7
2235	3	179	8
2236	1	179	5
2237	13	179	5
2238	134	179	8
2239	140	179	7
2240	150	179	8
2241	162	179	9
2242	169	179	5
2243	191	179	9
2244	196	179	4
2245	199	179	10
2246	208	179	9
2247	4	179	10
2248	2	180	4
2249	3	180	3
2250	1	180	3
2251	13	180	4
2252	134	180	5
2253	140	180	2
2254	150	180	5
2255	162	180	3
2256	169	180	4
2257	191	180	3
2258	196	180	5
2259	199	180	4
2260	208	180	4
2261	4	180	3
2262	2	181	22
2263	3	181	18
2264	1	181	13
2265	13	181	27
2266	134	181	24
2267	140	181	22
2268	150	181	26
2269	162	181	25
2270	169	181	24
2271	191	181	22
2272	196	181	18
2273	199	181	17
2274	208	181	16
2275	4	181	28
2402	30	195	8
2403	201	195	9
2404	30	196	9
2405	201	196	10
2406	30	197	5
2407	201	197	5
2408	30	198	22
2409	201	198	24
2410	30	199	8
2411	201	199	7
2412	30	200	4
2413	201	200	3
2414	30	201	28
2415	201	201	20
2452	169	184	5
2453	191	184	8
2454	196	184	10
2455	199	184	5
2456	208	184	7
2457	4	184	7
2458	2	185	10
2459	3	185	9
2460	11	185	9
2461	132	185	8
2462	134	185	7
2463	140	185	6
2464	150	185	6
2465	162	185	5
2466	169	185	10
2467	191	185	7
2468	196	185	8
2469	199	185	9
2470	208	185	7
2471	4	185	10
2472	2	186	20
2473	3	186	21
2474	11	186	22
2475	132	186	22
2476	134	186	25
2477	140	186	26
2478	150	186	27
2479	162	186	28
2480	169	186	25
2481	191	186	24
2482	196	186	23
2483	199	186	22
2484	208	186	20
2485	4	186	20
2486	2	187	25
2487	3	187	27
2488	11	187	29
2489	132	187	22
2490	134	187	15
2491	140	187	15
2492	150	187	17
2493	162	187	20
2494	169	187	20
2495	191	187	25
2496	196	187	26
2497	199	187	21
2498	208	187	17
2499	4	187	18
2500	14	202	9
2501	17	202	10
2502	20	202	8
2503	14	203	10
2504	17	203	7
2505	20	203	8
2506	14	204	7
2507	17	204	7
2508	20	204	9
2509	14	205	7
2510	17	205	8
2511	20	205	10
2512	14	206	20
2513	17	206	25
2514	20	206	21
2515	14	207	30
2516	17	207	20
2517	20	207	19
2518	30	211	10
2519	120	211	9
2520	123	211	9
2521	124	211	7
2522	135	211	7
2523	147	211	6
2524	157	211	5
2525	161	211	7
2526	185	211	8
2527	198	211	9
2528	201	211	8
2529	30	212	9
2530	120	212	9
2531	123	212	9
2532	124	212	8
2533	135	212	8
2534	147	212	8
2535	157	212	7
2536	161	212	7
2537	185	212	5
2538	198	212	10
2539	201	212	10
2540	30	214	7
2541	120	214	7
2542	123	214	5
2543	124	214	8
2544	135	214	9
2545	147	214	8
2546	157	214	7
2547	161	214	10
2548	185	214	9
2549	198	214	8
2550	201	214	8
2551	30	215	8
2552	120	215	8
2553	123	215	7
2554	124	215	6
2555	135	215	6
2556	147	215	7
2557	157	215	8
2558	161	215	10
2559	185	215	9
2560	198	215	9
2561	201	215	9
2562	30	216	20
2563	120	216	18
2564	123	216	19
2565	124	216	24
2566	135	216	25
2567	147	216	26
2568	157	216	30
2569	161	216	29
2570	185	216	27
2571	198	216	28
2572	201	216	20
2573	30	217	25
2574	120	217	24
2575	123	217	29
2576	124	217	30
2577	135	217	27
2578	147	217	27
2579	157	217	15
2580	161	217	19
2581	185	217	13
2582	198	217	20
2583	201	217	19
2584	2	221	4
2585	3	221	4
2586	4	221	5
2587	2	222	3
2588	3	222	4
2589	4	222	3
2590	2	223	7
2591	3	223	9
2592	4	223	8
2593	2	224	8
2594	3	224	8
2595	4	224	8
2596	2	225	8
2597	3	225	8
2598	4	225	8
2599	2	226	25
2600	3	226	21
2601	4	226	22
2602	2	227	28
2603	3	227	15
2604	4	227	19
2605	14	228	5
2606	17	228	4
2607	20	228	4
2608	14	229	3
2609	17	229	3
2610	20	229	5
2611	14	230	7
2612	17	230	8
2613	20	230	9
2614	14	231	7
2615	17	231	7
2616	20	231	6
2617	14	232	8
2618	17	232	9
2619	20	232	9
2620	14	233	28
2621	17	233	27
2622	20	233	25
2623	14	234	20
2624	17	234	27
2625	20	234	29
2626	30	235	5
2627	201	235	5
2628	30	236	4
2629	201	236	4
2630	30	237	7
2631	201	237	9
2632	30	238	10
2633	201	238	10
2634	30	239	8
2635	201	239	8
2636	30	240	20
2637	201	240	27
2638	30	241	25
2639	201	241	26
2815	17	248	9
2816	20	248	8
2817	14	251	14
2818	17	251	12
2819	20	251	13
2820	14	252	15
2821	17	252	15
2822	20	252	13
2823	14	253	22
2824	17	253	20
2825	20	253	19
2826	14	254	15
2827	17	254	10
2828	20	254	11
2921	2	274	8
2922	3	274	10
2923	4	274	5
2924	2	275	15
2925	3	275	18
2926	4	275	14
2927	2	276	19
2928	3	276	15
2929	4	276	16
2930	2	277	20
2931	3	277	22
2932	4	277	20
2933	2	278	22
2934	3	278	21
2935	4	278	22
2973	2	295	5
2974	3	295	5
2975	13	295	5
2976	127	295	5
2977	137	295	5
2978	148	295	5
2979	168	295	5
2980	176	295	5
2981	181	295	5
2982	188	295	5
2983	193	295	5
2984	4	295	5
2985	2	296	4
2986	3	296	4
2987	13	296	4
2988	127	296	5
2989	137	296	5
2990	148	296	5
2991	168	296	5
3196	29	7	28
3197	31	7	30
3198	35	7	30
3199	36	7	19
3200	41	7	15
3201	48	7	25
3202	50	7	21
3203	51	7	23
3204	54	7	15
3205	58	7	25
3206	61	7	20
3207	62	7	19
3208	66	7	13
3209	67	7	15
3210	68	7	17
3211	69	7	13
3212	72	7	23
3213	79	7	14
3214	82	7	19
3215	86	7	23
3216	87	7	23
3217	98	7	10
3218	101	7	11
3219	105	7	15
3220	106	7	15
3221	134	7	24
3222	140	7	30
3223	150	7	26
3224	162	7	13
3225	169	7	24
3226	191	7	22
3227	196	7	26
3228	199	7	29
3229	208	7	12
3230	4	7	21
3231	2	13	28
3232	3	13	17
3233	18	13	9
3234	21	13	20
3235	24	13	26
3236	25	13	16
3237	29	13	27
3238	31	13	26
3239	35	13	12
3240	36	13	23
3241	41	13	20
3242	48	13	20
3243	50	13	20
3244	51	13	14
3245	54	13	13
3246	58	13	30
3247	61	13	10
3248	62	13	15
3249	66	13	20
3250	67	13	20
3251	68	13	19
3252	69	13	30
3253	72	13	23
3254	79	13	10
3255	82	13	10
3256	86	13	20
3257	87	13	20
3258	98	13	21
3259	101	13	25
3260	105	13	16
3261	106	13	27
3262	134	13	14
3263	140	13	23
3264	150	13	20
3265	162	13	25
3266	169	13	12
3267	191	13	21
3268	196	13	20
3269	199	13	20
3270	208	13	13
3271	4	13	30
3272	30	321	4
3273	151	321	4
3274	166	321	4
3275	183	321	5
3276	201	321	5
3277	30	322	5
3278	151	322	5
3279	166	322	5
3280	183	322	5
3281	201	322	5
3282	30	324	7
3283	151	324	8
3284	166	324	8
3285	183	324	9
3286	201	324	9
3287	30	326	10
3288	151	326	10
3289	166	326	9
3290	183	326	9
3291	201	326	9
3292	30	327	8
3293	151	327	8
3294	166	327	8
3295	183	327	9
3296	201	327	9
3297	30	328	25
3298	151	328	20
3299	166	328	20
3300	183	328	27
3301	201	328	21
3302	30	329	22
3303	151	329	23
3304	166	329	24
3305	183	329	24
3306	201	329	29
3307	30	319	8
3308	110	319	4
3309	118	319	8
3310	143	319	10
3311	201	319	2
3312	30	320	9
3313	110	320	10
3314	118	320	5
3315	143	320	5
3316	201	320	8
3317	30	323	15
3318	110	323	16
3319	118	323	12
3320	143	323	13
3321	201	323	19
3322	30	325	25
3323	110	325	27
3324	118	325	25
3325	143	325	15
3326	201	325	21
3327	30	330	24
3328	110	330	25
3329	118	330	27
3330	143	330	25
3331	201	330	20
3332	14	331	29
3333	17	331	28
3334	20	331	30
3335	14	332	9
3336	17	332	10
3337	20	332	9
3338	14	333	25
3339	17	333	29
3340	20	333	16
3341	14	334	20
3342	17	334	28
3343	20	334	29
3344	30	79	28
3345	132	79	28
3346	153	79	26
3347	190	79	27
3348	201	79	20
3349	204	79	30
3350	30	335	28
3351	132	335	19
3352	153	335	29
3353	190	335	25
3354	201	335	21
3355	204	335	17
3356	30	337	20
3357	132	337	26
3358	153	337	15
3359	190	337	24
3360	201	337	19
3361	204	337	18
3362	30	338	8
3363	132	338	6
3364	153	338	6
3365	190	338	8
3366	201	338	9
3367	204	338	6
3368	2	343	8
3369	3	343	8
3370	4	343	8
3371	2	344	9
3372	3	344	9
3373	4	344	10
3374	2	345	7
3375	3	345	8
3376	4	345	9
3377	2	346	8
3378	3	346	9
3379	4	346	8
3380	2	347	25
3381	3	347	27
3382	4	347	21
3383	2	348	28
3384	3	348	21
3385	4	348	22
3386	14	349	7
3387	17	349	7
3388	20	349	8
3389	109	349	8
3390	131	349	8
3391	163	349	7
3392	171	349	7
3393	175	349	7
3394	189	349	9
3395	207	349	9
3396	14	350	10
3397	17	350	10
3398	20	350	10
3399	109	350	9
3400	131	350	9
3401	163	350	9
3402	171	350	9
3403	175	350	8
3404	189	350	8
3405	207	350	8
3406	14	351	7
3407	17	351	8
3408	20	351	8
3409	109	351	8
3410	131	351	9
3411	163	351	9
3412	171	351	10
3413	175	351	10
3414	189	351	10
3415	207	351	10
3416	14	352	8
3417	17	352	7
3418	20	352	5
3419	109	352	5
3420	131	352	6
3421	163	352	6
3422	171	352	8
3423	175	352	8
3424	189	352	9
3425	207	352	10
3426	14	353	21
3427	17	353	22
3428	20	353	24
3429	109	353	25
3430	131	353	25
3431	163	353	26
3432	171	353	27
3433	175	353	28
3434	189	353	29
3435	207	353	19
3436	14	354	18
3437	17	354	27
3438	20	354	28
3439	109	354	28
3440	131	354	24
3441	163	354	21
3442	171	354	18
3443	175	354	17
3444	189	354	19
3445	207	354	20
3446	30	356	7
3447	201	356	8
3448	30	357	9
3449	201	357	9
3450	30	358	10
3451	201	358	7
3452	30	359	10
3453	201	359	10
3454	30	360	19
3455	201	360	22
3456	30	361	25
3457	201	361	22
3458	33	362	30
3459	34	362	27
3460	37	362	24
3461	33	363	26
3462	34	363	25
3463	37	363	17
3464	33	364	5
3465	34	364	4
3466	37	364	2
3467	33	365	5
3468	34	365	5
3469	37	365	4
3470	33	366	13
3471	34	366	13
3472	37	366	10
3473	33	367	12
3474	34	367	12
3475	37	367	13
3488	155	368	10
3489	156	368	8
3490	155	369	6
3491	156	369	7
3492	155	370	7
3493	156	370	6
3494	155	371	18
3495	156	371	15
3496	155	372	24
3497	156	372	23
3498	155	373	20
3499	156	373	22
3500	63	374	27
3501	64	374	28
3502	65	374	30
3503	70	374	26
3504	63	375	20
3505	64	375	26
3506	65	375	21
3507	70	375	28
3508	63	376	10
3509	64	376	13
3510	65	376	12
3511	70	376	10
3512	63	377	14
3513	64	377	10
3514	65	377	11
3515	70	377	12
3516	63	378	4
3517	64	378	5
3518	65	378	4
3519	70	378	5
3520	63	379	3
3521	64	379	2
3522	65	379	3
3523	70	379	3
3524	73	380	26
3525	74	380	10
3526	75	380	26
3527	73	381	27
3528	74	381	21
3529	75	381	28
3530	73	382	10
3531	74	382	14
3532	75	382	12
3533	73	383	13
3534	74	383	11
3535	75	383	14
3536	73	384	4
3537	74	384	4
3538	75	384	5
3539	73	385	2
3540	74	385	3
3541	75	385	2
3542	164	386	9
3543	165	386	8
3544	167	386	7
3545	164	387	5
3546	165	387	7
3547	167	387	8
3548	164	388	9
3549	165	388	7
3550	167	388	8
3551	164	389	15
3552	165	389	16
3553	167	389	18
3554	164	392	22
3555	165	392	23
3556	167	392	24
3557	164	394	20
3558	165	394	22
3559	167	394	21
3560	83	54	13
3561	84	54	10
3562	85	54	12
3563	117	54	12
3564	122	54	12
3565	138	54	15
3566	174	54	15
3567	177	54	10
3568	184	54	11
3569	203	54	15
3570	83	390	12
3571	84	390	12
3572	85	390	9
3573	117	390	13
3574	122	390	11
3575	138	390	12
3576	174	390	10
3577	177	390	14
3578	184	390	15
3579	203	390	12
3580	83	391	29
3581	84	391	21
3582	85	391	23
3583	117	391	19
3584	122	391	21
3585	138	391	22
3586	174	391	19
3587	177	391	24
3588	184	391	20
3589	203	391	28
3590	83	393	20
3591	84	393	23
3592	85	393	26
3593	117	393	21
3594	122	393	25
3595	138	393	29
3596	174	393	21
3597	177	393	20
3598	184	393	23
3599	203	393	19
3600	83	395	5
3601	84	395	4
3602	85	395	4
3603	117	395	5
3604	122	395	2
3605	138	395	4
3606	174	395	2
3607	177	395	4
3608	184	395	5
3609	203	395	4
3610	83	396	4
3611	84	396	2
3612	85	396	3
3613	117	396	3
3614	122	396	5
3615	138	396	2
3616	174	396	1
3617	177	396	2
3618	184	396	3
3619	203	396	3
3620	178	397	10
3621	179	397	8
3622	180	397	9
3623	178	398	7
3624	179	398	6
3625	180	398	8
3626	178	399	8
3627	179	399	9
3628	180	399	7
3629	178	400	19
3630	179	400	18
3631	180	400	17
3632	178	401	24
3633	179	401	22
3634	180	401	23
3635	178	402	20
3636	179	402	21
3637	180	402	20
3638	93	403	29
3639	95	403	21
3640	97	403	29
3641	93	404	26
3642	95	404	28
3643	97	404	25
3644	93	405	12
3645	95	405	11
3646	97	405	11
3647	93	406	12
3648	95	406	12
3649	97	406	12
3650	93	407	4
3651	95	407	5
3652	97	407	5
3653	93	408	2
3654	95	408	4
3655	97	408	2
3656	103	409	21
3657	104	409	19
3658	107	409	20
3659	103	410	28
3660	104	410	24
3661	107	410	28
3662	103	411	12
3663	104	411	11
3664	107	411	12
3665	103	412	11
3666	104	412	9
3667	107	412	13
3668	103	413	5
3669	104	413	3
3670	107	413	5
3671	103	414	3
3672	104	414	4
3673	107	414	2
3674	113	415	29
3675	114	415	25
3676	115	415	21
3677	113	416	21
3678	114	416	21
3679	115	416	20
3680	113	417	14
3681	114	417	11
3682	115	417	12
3683	113	418	12
3684	114	418	10
3685	115	418	13
3686	113	419	4
3687	114	419	4
3688	115	419	4
3689	113	420	2
3690	114	420	2
3691	115	420	3
3719	93	421	8
3720	95	421	9
3721	97	421	8
3722	93	422	8
3723	95	422	7
3724	97	422	9
3725	93	423	8
3726	95	423	9
3727	97	423	7
3728	93	424	18
3729	95	424	19
3730	97	424	18
3731	93	425	20
3732	95	425	24
3733	97	425	20
3734	93	426	24
3735	95	426	21
3736	97	426	19
3737	93	429	20
3738	95	429	17
3739	97	429	24
3740	93	431	17
3741	95	431	27
3742	97	431	29
3743	93	433	5
3744	95	433	4
3745	97	433	3
3746	93	434	37
3747	95	434	35
3748	97	434	30
3749	103	427	8
3750	104	427	7
3751	107	427	9
3752	103	428	7
3753	104	428	5
3754	107	428	6
3755	103	430	5
3756	104	430	7
3757	107	430	8
3758	103	432	17
3759	104	432	15
3760	107	432	18
3761	103	435	20
3762	104	435	21
3763	107	435	23
3764	103	436	24
3765	104	436	24
3766	107	436	20
3767	103	437	7
3768	104	437	8
3769	107	437	9
3770	103	438	17
3771	104	438	19
3772	107	438	23
3773	103	439	15
3774	104	439	17
3775	107	439	25
3776	103	440	30
3777	104	440	10
3778	107	440	34
3779	155	447	8
3780	156	447	9
3781	155	448	5
3782	156	448	6
3783	155	449	7
3784	156	449	8
3785	155	450	16
3786	156	450	11
3787	155	451	17
3788	156	451	16
3789	155	452	20
3790	156	452	25
3791	129	453	10
3792	129	455	8
3793	129	457	6
3794	129	459	18
3795	129	460	22
3796	129	462	22
3797	164	454	30
3798	165	454	21
3799	167	454	28
3800	164	456	21
3801	165	456	28
3802	167	456	21
3803	164	458	11
3804	165	458	15
3805	167	458	11
3806	164	461	10
3807	165	461	12
3808	167	461	12
3809	164	463	9
3810	165	463	9
3811	167	463	9
3812	178	466	6
3813	179	466	7
3814	180	466	8
3815	178	467	7
3816	179	467	8
3817	180	467	6
3818	178	468	8
3819	179	468	8
3820	180	468	7
3821	178	469	15
3822	179	469	17
3823	180	469	16
3824	178	470	20
3825	179	470	22
3826	180	470	21
3827	178	471	22
3828	179	471	20
3829	180	471	21
3830	155	472	8
3831	156	472	9
3832	155	473	8
3833	156	473	7
3834	155	474	7
3835	156	474	8
3836	155	475	17
3837	156	475	16
3838	155	476	20
3839	156	476	21
3840	155	477	19
3841	156	477	23
3842	164	478	8
3843	165	478	9
3844	167	478	10
3845	164	479	9
3846	165	479	7
3847	167	479	6
3848	164	480	7
3849	165	480	8
3850	167	480	7
3851	164	481	17
3852	165	481	18
3853	167	481	19
3854	164	482	20
3855	165	482	20
3856	167	482	20
3857	164	483	19
3858	165	483	20
3859	167	483	21
3860	178	484	10
3861	179	484	10
3862	180	484	10
3863	178	485	9
3864	179	485	8
3865	180	485	7
3866	178	488	8
3867	179	488	7
3868	180	488	8
3869	178	489	19
3870	179	489	18
3871	180	489	17
3872	178	491	20
3873	179	491	21
3874	180	491	23
3875	178	492	20
3876	179	492	20
3877	180	492	20
3878	164	486	29
3879	165	486	21
3880	167	486	19
3881	164	487	25
3882	165	487	20
3883	167	487	27
3884	164	490	15
3885	165	490	12
3886	167	490	15
3887	164	493	14
3888	165	493	11
3889	167	493	12
3890	164	494	5
3891	165	494	5
3892	167	494	2
3893	164	495	4
3894	165	495	2
3895	167	495	3
4275	165	518	9
4276	167	518	5
4309	64	527	7
4310	65	527	7
4311	63	528	8
4312	64	528	9
4313	65	528	7
4314	63	530	19
4315	64	530	17
4316	65	530	18
4317	63	531	20
4318	64	531	20
4319	65	531	20
4320	63	532	20
4321	64	532	20
4322	65	532	20
4346	148	539	21
4347	149	539	28
3914	103	496	21
3915	104	496	26
3916	107	496	21
3917	103	497	29
3918	104	497	28
3919	107	497	25
3920	103	498	12
3921	104	498	12
3922	107	498	10
3923	103	499	11
3924	104	499	9
3925	107	499	13
3926	103	500	4
3927	104	500	5
3928	107	500	5
3929	103	501	2
3930	104	501	3
3931	107	501	2
4348	148	541	22
4349	149	541	23
4350	148	543	12
4351	149	543	15
4352	148	544	13
4353	149	544	12
4354	148	545	8
4355	149	545	8
4379	93	560	8
4380	95	560	9
4381	97	560	9
4382	93	561	7
4383	95	561	7
4384	97	561	7
4385	93	562	9
4386	95	562	8
4387	97	562	9
4388	93	563	17
4389	95	563	18
4390	97	563	19
4391	93	564	20
4392	95	564	22
4393	97	564	21
4394	93	565	25
4395	95	565	24
4396	97	565	20
4427	129	579	10
4428	129	580	9
4429	129	581	8
4430	129	582	7
4431	129	583	27
4432	129	584	25
4451	63	591	37
4452	65	591	25
4453	63	592	17
4454	65	592	26
4455	63	593	17
4456	65	593	8
4457	63	594	2
4458	65	594	7
4559	103	614	16
4560	104	614	15
4561	107	614	14
4562	103	615	15
4563	104	615	16
4564	107	615	18
4565	103	616	19
4566	104	616	18
4277	179	519	29
4278	180	519	27
4279	179	520	21
4280	180	520	25
4281	179	521	14
4282	180	521	11
4283	179	522	12
4284	180	522	13
4285	179	523	9
4286	180	523	7
4323	137	524	21
4324	137	526	10
4325	137	529	12
4326	137	533	11
4327	137	534	7
4356	129	548	21
4357	129	549	24
4358	129	552	11
4359	129	555	13
4360	129	558	7
4397	103	566	10
4398	104	566	10
4399	103	567	8
4400	104	567	7
4401	103	568	9
4402	104	568	9
4403	103	569	15
4404	104	569	15
4405	103	570	21
4406	104	570	20
4407	103	571	24
4408	104	571	15
4433	137	585	9
4434	137	586	8
4435	137	587	8
4436	137	588	7
4437	137	589	21
4438	137	590	21
4567	107	616	17
4568	103	617	18
4569	104	617	19
4570	107	617	16
4571	103	618	18
4572	104	618	15
4573	107	618	15
4592	113	619	16
4593	114	619	18
4594	115	619	16
4595	116	619	18
4596	113	620	19
4597	114	620	15
4598	115	620	16
4599	116	620	18
4600	113	621	18
4601	114	621	17
4602	115	621	16
4603	116	621	18
4604	113	622	19
4605	114	622	18
4606	115	622	15
4607	116	622	14
4608	113	623	18
4609	114	623	16
4610	115	623	14
4611	116	623	15
4622	129	632	16
4623	129	633	14
4624	129	634	16
4625	129	635	18
4626	129	636	18
4632	155	638	18
4633	156	638	17
4634	155	639	16
4635	156	639	17
4636	155	640	8
4637	156	640	8
4638	155	641	7
4639	156	641	9
4640	155	644	13
4641	156	644	14
4642	155	647	3
4643	156	647	2
4644	155	649	6
4645	156	649	8
4646	155	650	7
4647	156	650	6
4658	155	655	15
4659	156	655	16
4660	155	657	18
4661	156	657	17
4662	155	658	7
4663	156	658	8
4664	155	659	5
4665	156	659	7
4666	155	660	13
4667	156	660	14
4668	155	661	15
4669	156	661	14
4670	155	662	8
4671	156	662	5
4695	70	599	1
4696	200	599	9
4697	164	663	17
4698	165	663	19
4699	167	663	18
4700	164	664	18
4701	165	664	17
4702	167	664	16
4703	164	665	7
4704	165	665	5
4705	167	665	6
4706	164	666	5
4707	165	666	8
4708	167	666	7
4709	164	667	12
4710	165	667	14
4711	167	667	13
4712	164	668	12
4713	165	668	10
4714	167	668	14
4715	164	669	7
4716	165	669	7
4717	167	669	6
4718	178	670	17
4719	179	670	20
4720	180	670	24
4721	178	671	23
4722	179	671	21
4723	180	671	23
4724	178	672	7
4725	179	672	8
4726	180	672	7
4727	178	673	7
4728	179	673	6
4729	180	673	7
4730	178	674	5
4731	179	674	6
4732	180	674	5
4733	178	675	17
4734	179	675	16
4735	180	675	18
4736	93	676	16
4184	137	508	9
4185	137	509	8
4186	137	510	7
4187	137	511	18
4188	137	512	20
4189	137	513	20
4328	73	535	8
4329	74	535	7
4330	75	535	9
4331	73	536	8
4332	74	536	8
4333	75	536	9
4334	73	537	10
4335	74	537	8
4336	75	537	8
4337	73	538	12
4338	74	538	15
4339	75	538	17
4340	73	540	17
4341	74	540	22
4342	75	540	21
4343	73	542	20
4344	74	542	19
4345	75	542	24
4361	83	546	8
4362	84	546	7
4363	85	546	9
4364	83	547	9
4365	84	547	8
4366	85	547	8
4367	83	550	8
4368	84	550	9
4369	85	550	10
4370	83	551	15
4371	84	551	17
4372	85	551	18
4373	83	554	20
4374	84	554	24
4375	85	554	19
4376	83	556	24
4377	84	556	14
4378	85	556	21
4409	113	573	7
4410	114	573	8
4411	115	573	8
4412	113	574	9
4413	114	574	9
4414	115	574	10
4415	113	575	10
4416	114	575	9
4417	115	575	8
4418	113	576	17
4419	114	576	18
4420	115	576	19
4421	113	577	21
4422	114	577	24
4423	115	577	20
4424	113	578	21
4425	114	578	24
4426	115	578	19
4439	64	553	28
4440	70	553	27
4441	200	553	25
4442	64	557	18
4443	70	557	24
4444	200	557	29
4445	64	559	8
4446	70	559	6
4447	200	559	8
4448	64	572	19
4449	70	572	24
4450	200	572	16
4544	93	603	15
4545	95	603	16
4546	97	603	14
4547	93	604	16
4548	95	604	12
4549	97	604	13
4550	93	605	14
4551	95	605	15
4552	97	605	16
4553	93	606	15
4554	95	606	14
4555	97	606	16
4556	93	607	15
4557	95	607	18
4558	97	607	19
4574	33	608	12
4575	34	608	16
4576	37	608	21
4577	33	609	18
4578	34	609	21
4579	37	609	25
4580	33	610	6
4581	34	610	7
4582	37	610	7
4583	33	611	8
4584	34	611	9
4585	37	611	10
4586	33	612	15
4587	34	612	14
4588	37	612	12
4589	33	613	6
4590	34	613	7
4591	37	613	6
4612	148	627	24
4613	149	627	20
4614	148	628	23
4615	149	628	18
4616	148	629	8
4617	149	629	10
4618	148	630	13
4619	149	630	12
4620	148	631	17
4621	149	631	18
4627	137	642	15
4628	137	643	16
4629	137	645	18
4630	137	646	17
4631	137	648	19
4648	148	651	16
4649	149	651	15
4650	148	652	16
4651	149	652	15
4652	148	653	16
4653	149	653	18
4654	148	654	19
4655	149	654	17
4656	148	656	15
4657	149	656	16
4672	63	595	23
4673	64	595	19
4674	65	595	20
4675	70	595	15
4676	200	595	18
4677	63	596	32
4678	64	596	30
4679	65	596	29
4680	70	596	20
4681	200	596	26
4682	63	597	9
4683	64	597	12
4684	65	597	13
4685	70	597	6
4686	200	597	4
4687	63	598	13
4688	64	598	15
4689	65	598	9
4690	70	598	5
4691	200	598	12
4692	63	599	10
4693	64	599	10
4694	65	599	10
4737	95	676	15
4738	97	676	16
4739	93	678	15
4740	95	678	16
4741	97	678	15
4742	93	680	16
4743	95	680	15
4744	97	680	18
4745	93	683	19
4746	95	683	16
4747	97	683	15
4748	93	685	15
4749	95	685	18
4750	97	685	18
4751	178	677	17
4752	179	677	21
4753	180	677	19
4754	178	679	21
4755	179	679	20
4756	180	679	19
4757	178	681	7
4758	179	681	6
4759	180	681	8
4760	178	682	8
4761	179	682	7
4762	180	682	6
4763	178	684	13
4764	179	684	12
4765	180	684	15
4766	178	686	12
4767	179	686	11
4768	180	686	13
4779	155	687	16
4780	156	687	15
4781	155	688	16
4782	156	688	14
4783	155	689	19
4784	156	689	15
4785	155	690	19
4786	156	690	17
4787	155	691	18
4788	156	691	17
4789	148	692	18
4790	149	692	16
4791	148	693	16
4792	149	693	17
4793	148	694	7
4794	149	694	8
4795	148	695	5
4796	149	695	6
4797	148	696	7
4798	149	696	7
4799	148	697	6
4800	149	697	5
4801	148	698	12
4802	149	698	15
4803	129	700	16
4804	129	703	18
4805	129	706	17
4806	129	708	18
4807	129	709	16
4808	113	699	15
4809	114	699	16
4810	115	699	17
4811	113	701	18
4812	114	701	17
4813	115	701	17
4814	113	702	6
4815	114	702	7
4816	115	702	6
4817	113	704	7
4818	114	704	5
4819	115	704	4
4820	113	705	5
4821	114	705	5
4822	115	705	6
4823	113	707	23
4824	114	707	21
4825	115	707	25
4826	113	710	21
4827	114	710	18
4828	115	710	24
4829	113	711	21
4830	114	711	17
4831	115	711	19
4832	113	712	7
4833	114	712	6
4834	115	712	6
4835	113	713	7
4836	114	713	8
4837	115	713	6
4838	113	714	6
4839	114	714	8
4840	115	714	7
4841	113	715	16
4842	114	715	18
4843	115	715	14
4859	93	716	25
4860	95	716	24
4861	97	716	28
4862	93	717	27
4863	95	717	26
4864	97	717	27
4865	93	718	7
4866	95	718	8
4867	97	718	12
4868	93	719	13
4869	95	719	12
4870	97	719	14
4871	93	720	7
4872	95	720	8
4873	97	720	6
4874	148	725	19
4875	149	725	21
4876	148	727	23
4877	149	727	22
4878	148	728	7
4879	149	728	8
4880	148	729	9
4881	149	729	11
4882	148	730	7
4883	149	730	6
4884	148	731	7
4885	149	731	8
4886	93	721	20
4887	95	721	25
4888	97	721	26
4889	93	722	24
4890	95	722	25
4891	97	722	27
4892	93	724	16
4893	95	724	18
4894	97	724	16
4895	93	726	19
4896	95	726	18
4897	97	726	11
4898	148	732	23
4899	149	732	24
4900	148	734	26
4901	149	734	25
4902	148	735	16
4903	149	735	17
4904	148	736	17
4905	149	736	17
4906	155	733	16
4907	156	733	15
4908	155	737	15
4909	156	737	14
4910	155	738	16
4911	156	738	15
4912	155	739	15
4913	156	739	15
4914	155	740	16
4915	156	740	18
4916	63	741	24
4917	64	741	23
4918	65	741	25
4919	70	741	24
4920	200	741	22
4921	63	742	23
4922	64	742	21
4923	65	742	23
4924	70	742	24
4925	200	742	25
4926	63	743	15
4927	64	743	16
4928	65	743	17
4929	70	743	15
4930	200	743	14
4931	63	744	12
4932	64	744	13
4933	65	744	15
4934	70	744	16
4935	200	744	15
4936	63	745	7
4937	64	745	8
4938	65	745	6
4939	70	745	8
4940	200	745	7
4941	129	746	16
4942	129	747	15
4943	129	748	19
4944	129	749	18
4945	129	750	16
4946	83	751	25
4947	84	751	27
4948	85	751	26
4949	83	752	27
4950	84	752	25
4951	85	752	24
4952	83	753	16
4953	84	753	17
4954	85	753	18
4955	83	754	15
4956	84	754	17
4957	85	754	16
4958	73	601	20
4959	74	601	21
4960	75	601	23
4961	73	756	30
4962	74	756	27
4963	75	756	29
4964	73	757	10
4965	74	757	11
4966	75	757	15
4967	73	758	14
4968	74	758	11
4969	75	758	11
4970	73	760	9
4971	74	760	8
4972	75	760	7
4973	93	759	27
4974	95	759	22
4975	97	759	26
4976	93	761	25
4977	95	761	26
4978	97	761	24
4979	93	762	8
4980	95	762	8
4981	97	762	7
4982	93	763	6
4983	95	763	7
4984	97	763	5
4985	93	764	5
4986	95	764	7
4987	97	764	6
4988	83	765	17
4989	84	765	19
4990	85	765	20
4991	117	765	22
4992	122	765	21
4993	138	765	21
4994	174	765	20
4995	177	765	18
4996	184	765	17
4997	203	765	14
4998	83	766	30
4999	84	766	35
5000	85	766	33
5001	117	766	32
5002	122	766	31
5003	138	766	29
5004	174	766	25
5005	177	766	21
5006	184	766	25
5007	203	766	22
5008	83	767	12
5009	84	767	13
5010	85	767	14
5011	117	767	11
5012	122	767	9
5013	138	767	15
5014	174	767	14
5015	177	767	13
5016	184	767	11
5017	203	767	12
5018	83	768	15
5019	84	768	12
5020	85	768	13
5021	117	768	14
5022	122	768	13
5023	138	768	13
5024	174	768	12
5025	177	768	13
5026	184	768	12
5027	203	768	11
5028	83	769	7
5029	84	769	7
5030	85	769	8
5031	117	769	8
5032	122	769	9
5033	138	769	9
5034	174	769	8
5035	177	769	7
5036	184	769	6
5037	203	769	7
5038	93	770	20
5039	95	770	15
5040	97	770	16
5041	93	771	15
5042	95	771	14
5043	97	771	16
5044	93	773	16
5045	95	773	15
5046	97	773	13
5047	93	774	15
5048	95	774	15
5049	97	774	15
5050	93	775	15
5051	95	775	16
5052	97	775	16
5053	93	776	11
5054	95	776	12
5055	97	776	14
5056	129	779	20
5057	129	781	26
5058	129	782	15
5059	129	783	15
5068	155	784	22
5069	156	784	23
5070	155	785	26
5071	156	785	25
5072	155	786	16
5073	156	786	15
5074	155	787	18
5075	156	787	16
5076	63	772	40
5077	64	772	29
5078	65	772	49
5079	70	772	32
5080	200	772	26
5081	63	777	10
5082	64	777	15
5083	65	777	20
5084	70	777	19
5085	200	777	17
5086	63	778	5
5087	64	778	5
5088	65	778	5
5089	70	778	5
5090	200	778	4
5091	63	780	4
5092	64	780	5
5093	65	780	4
5094	70	780	3
5095	200	780	4
5105	93	788	50
5106	95	788	55
5107	97	788	49
5108	93	789	19
5109	95	789	20
5110	97	789	15
5111	93	790	20
5112	95	790	14
5113	97	790	19
5114	103	791	55
5115	104	791	53
5116	107	791	25
5117	103	792	23
5118	104	792	26
5119	107	792	17
5120	103	793	6
5121	104	793	4
5122	107	793	4
5123	113	794	60
5124	114	794	40
5125	115	794	30
5126	113	795	20
5127	114	795	20
5128	115	795	20
5129	113	796	16
5130	114	796	17
5131	115	796	19
5300	5	108	7
5301	2	108	8
5302	3	108	5
5303	11	108	10
5304	134	108	9
5305	140	108	7
5306	150	108	10
5307	162	108	10
5308	169	108	7
5309	191	108	9
5310	196	108	7
5311	199	108	8
5312	208	108	7
5313	4	108	5
5314	5	110	8
5315	2	110	9
5316	3	110	7
5317	11	110	8
5318	134	110	8
5319	140	110	5
5320	150	110	7
5321	162	110	8
5322	169	110	7
5323	191	110	7
5324	196	110	10
5325	199	110	6
5326	208	110	7
5327	4	110	7
5328	5	111	8
5329	2	111	10
5330	3	111	7
5331	11	111	9
5332	134	111	8
5333	140	111	6
5334	150	111	9
5335	162	111	8
5336	169	111	8
5337	191	111	8
5338	196	111	7
5339	199	111	7
5340	208	111	7
5341	4	111	7
5342	5	113	6
5343	2	113	7
5344	3	113	9
5345	11	113	7
5346	134	113	10
5347	140	113	7
5348	150	113	8
5349	162	113	9
5350	169	113	8
5351	191	113	10
5352	196	113	9
5353	199	113	7
5354	208	113	8
5355	4	113	10
5356	5	114	20
5357	2	114	25
5358	3	114	20
5359	11	114	27
5360	134	114	20
5361	140	114	19
5362	150	114	24
5363	162	114	20
5364	169	114	18
5365	191	114	20
5366	196	114	23
5367	199	114	20
5368	208	114	15
5369	4	114	20
5370	5	115	26
5371	2	115	16
5372	3	115	20
5373	11	115	25
5374	134	115	20
5375	140	115	20
5376	150	115	27
5377	162	115	26
5378	169	115	20
5379	191	115	25
5380	196	115	24
5381	199	115	15
5382	208	115	15
5383	4	115	25
\.


--
-- TOC entry 5316 (class 0 OID 28651)
-- Dependencies: 258
-- Data for Name: student_conduct; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.student_conduct (id, student_id, log_date, event, point) FROM stdin;
\.


--
-- TOC entry 5318 (class 0 OID 28658)
-- Dependencies: 260
-- Data for Name: student_fitness_tests; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.student_fitness_tests (id, student_id, teacher_id, test_name, result_value, standard_value, status, year, semester, created_at) FROM stdin;
16	3	1	ลุกนั่ง 30 วินาที	31	25	ดี	2568	1	2026-02-11 16:14:53.765577
17	3	1	ดันพื้น 30 วินาที	30	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
18	3	1	วิ่งเก็บของ	28	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
19	3	1	วิ่ง 50 เมตร	22	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
20	3	1	วิ่ง 800 เมตร	32	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
21	3	1	นั่งงอตัวไปข้างหน้า	26	25	ดี	2568	1	2026-02-11 16:14:53.765577
22	4	1	ลุกนั่ง 30 วินาที	23	25	ดี	2568	1	2026-02-11 16:14:53.765577
23	4	1	ดันพื้น 30 วินาที	33	25	พอใช้	2568	1	2026-02-11 16:14:53.765577
24	4	1	วิ่งเก็บของ	23	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
25	4	1	วิ่ง 50 เมตร	24	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
26	4	1	วิ่ง 800 เมตร	22	25	ดี	2568	1	2026-02-11 16:14:53.765577
27	4	1	นั่งงอตัวไปข้างหน้า	34	25	ดี	2568	1	2026-02-11 16:14:53.765577
34	6	1	ลุกนั่ง 30 วินาที	20	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
35	6	1	ดันพื้น 30 วินาที	31	25	ดี	2568	1	2026-02-11 16:14:53.765577
36	6	1	วิ่งเก็บของ	21	25	ดี	2568	1	2026-02-11 16:14:53.765577
37	6	1	วิ่ง 50 เมตร	31	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
38	6	1	วิ่ง 800 เมตร	31	25	ดี	2568	1	2026-02-11 16:14:53.765577
39	6	1	นั่งงอตัวไปข้างหน้า	28	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
40	7	1	ลุกนั่ง 30 วินาที	22	25	ดี	2568	1	2026-02-11 16:14:53.765577
41	7	1	ดันพื้น 30 วินาที	23	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
42	7	1	วิ่งเก็บของ	23	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
43	7	1	วิ่ง 50 เมตร	29	25	ดี	2568	1	2026-02-11 16:14:53.765577
44	7	1	วิ่ง 800 เมตร	24	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
45	7	1	นั่งงอตัวไปข้างหน้า	24	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
52	9	1	ลุกนั่ง 30 วินาที	27	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
53	9	1	ดันพื้น 30 วินาที	21	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
54	9	1	วิ่งเก็บของ	21	25	ดี	2568	1	2026-02-11 16:14:53.765577
55	9	1	วิ่ง 50 เมตร	28	25	พอใช้	2568	1	2026-02-11 16:14:53.765577
56	9	1	วิ่ง 800 เมตร	32	25	ดี	2568	1	2026-02-11 16:14:53.765577
57	9	1	นั่งงอตัวไปข้างหน้า	29	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
58	10	1	ลุกนั่ง 30 วินาที	24	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
59	10	1	ดันพื้น 30 วินาที	32	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
60	10	1	วิ่งเก็บของ	24	25	ดี	2568	1	2026-02-11 16:14:53.765577
61	10	1	วิ่ง 50 เมตร	32	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
62	10	1	วิ่ง 800 เมตร	32	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
63	10	1	นั่งงอตัวไปข้างหน้า	27	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
64	11	1	ลุกนั่ง 30 วินาที	33	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
65	11	1	ดันพื้น 30 วินาที	20	25	ดี	2568	1	2026-02-11 16:14:53.765577
66	11	1	วิ่งเก็บของ	32	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
67	11	1	วิ่ง 50 เมตร	25	25	พอใช้	2568	1	2026-02-11 16:14:53.765577
68	11	1	วิ่ง 800 เมตร	20	25	พอใช้	2568	1	2026-02-11 16:14:53.765577
69	11	1	นั่งงอตัวไปข้างหน้า	20	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
70	12	1	ลุกนั่ง 30 วินาที	34	25	ดี	2568	1	2026-02-11 16:14:53.765577
71	12	1	ดันพื้น 30 วินาที	23	25	ดี	2568	1	2026-02-11 16:14:53.765577
72	12	1	วิ่งเก็บของ	32	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
73	12	1	วิ่ง 50 เมตร	31	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
74	12	1	วิ่ง 800 เมตร	23	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
75	12	1	นั่งงอตัวไปข้างหน้า	25	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
76	13	1	ลุกนั่ง 30 วินาที	20	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
77	13	1	ดันพื้น 30 วินาที	24	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
78	13	1	วิ่งเก็บของ	24	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
79	13	1	วิ่ง 50 เมตร	27	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
80	13	1	วิ่ง 800 เมตร	22	25	ดี	2568	1	2026-02-11 16:14:53.765577
81	13	1	นั่งงอตัวไปข้างหน้า	29	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
82	14	1	ลุกนั่ง 30 วินาที	22	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
83	14	1	ดันพื้น 30 วินาที	34	25	ดี	2568	1	2026-02-11 16:14:53.765577
84	14	1	วิ่งเก็บของ	25	25	ดี	2568	1	2026-02-11 16:14:53.765577
85	14	1	วิ่ง 50 เมตร	20	25	ดี	2568	1	2026-02-11 16:14:53.765577
86	14	1	วิ่ง 800 เมตร	25	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
87	14	1	นั่งงอตัวไปข้างหน้า	24	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
88	15	1	ลุกนั่ง 30 วินาที	29	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
89	15	1	ดันพื้น 30 วินาที	29	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
90	15	1	วิ่งเก็บของ	26	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
91	15	1	วิ่ง 50 เมตร	27	25	พอใช้	2568	1	2026-02-11 16:14:53.765577
92	15	1	วิ่ง 800 เมตร	30	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
93	15	1	นั่งงอตัวไปข้างหน้า	30	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
94	16	1	ลุกนั่ง 30 วินาที	28	25	ดี	2568	1	2026-02-11 16:14:53.765577
95	16	1	ดันพื้น 30 วินาที	29	25	ดี	2568	1	2026-02-11 16:14:53.765577
96	16	1	วิ่งเก็บของ	22	25	พอใช้	2568	1	2026-02-11 16:14:53.765577
97	16	1	วิ่ง 50 เมตร	25	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
98	16	1	วิ่ง 800 เมตร	22	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
99	16	1	นั่งงอตัวไปข้างหน้า	25	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
100	17	1	ลุกนั่ง 30 วินาที	26	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
101	17	1	ดันพื้น 30 วินาที	23	25	ดี	2568	1	2026-02-11 16:14:53.765577
102	17	1	วิ่งเก็บของ	28	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
103	17	1	วิ่ง 50 เมตร	29	25	ดี	2568	1	2026-02-11 16:14:53.765577
104	17	1	วิ่ง 800 เมตร	24	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
105	17	1	นั่งงอตัวไปข้างหน้า	28	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
106	18	1	ลุกนั่ง 30 วินาที	32	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
107	18	1	ดันพื้น 30 วินาที	21	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
108	18	1	วิ่งเก็บของ	22	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
109	18	1	วิ่ง 50 เมตร	22	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
110	18	1	วิ่ง 800 เมตร	33	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
111	18	1	นั่งงอตัวไปข้างหน้า	25	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
112	19	1	ลุกนั่ง 30 วินาที	31	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
113	19	1	ดันพื้น 30 วินาที	30	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
114	19	1	วิ่งเก็บของ	23	25	ดี	2568	1	2026-02-11 16:14:53.765577
115	19	1	วิ่ง 50 เมตร	20	25	ดี	2568	1	2026-02-11 16:14:53.765577
116	19	1	วิ่ง 800 เมตร	27	25	ดี	2568	1	2026-02-11 16:14:53.765577
117	19	1	นั่งงอตัวไปข้างหน้า	22	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
118	20	1	ลุกนั่ง 30 วินาที	29	25	ดี	2568	1	2026-02-11 16:14:53.765577
119	20	1	ดันพื้น 30 วินาที	21	25	ดี	2568	1	2026-02-11 16:14:53.765577
120	20	1	วิ่งเก็บของ	22	25	ดี	2568	1	2026-02-11 16:14:53.765577
121	20	1	วิ่ง 50 เมตร	25	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
122	20	1	วิ่ง 800 เมตร	26	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
123	20	1	นั่งงอตัวไปข้างหน้า	34	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
124	21	1	ลุกนั่ง 30 วินาที	20	25	ดี	2568	1	2026-02-11 16:14:53.765577
125	21	1	ดันพื้น 30 วินาที	21	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
126	21	1	วิ่งเก็บของ	24	25	ดี	2568	1	2026-02-11 16:14:53.765577
127	21	1	วิ่ง 50 เมตร	28	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
128	21	1	วิ่ง 800 เมตร	30	25	ดี	2568	1	2026-02-11 16:14:53.765577
129	21	1	นั่งงอตัวไปข้างหน้า	23	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
130	22	1	ลุกนั่ง 30 วินาที	31	25	ดี	2568	1	2026-02-11 16:14:53.765577
131	22	1	ดันพื้น 30 วินาที	20	25	ดี	2568	1	2026-02-11 16:14:53.765577
132	22	1	วิ่งเก็บของ	23	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
133	22	1	วิ่ง 50 เมตร	23	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
134	22	1	วิ่ง 800 เมตร	25	25	ดี	2568	1	2026-02-11 16:14:53.765577
135	22	1	นั่งงอตัวไปข้างหน้า	22	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
136	23	1	ลุกนั่ง 30 วินาที	22	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
137	23	1	ดันพื้น 30 วินาที	29	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
138	23	1	วิ่งเก็บของ	21	25	ดี	2568	1	2026-02-11 16:14:53.765577
139	23	1	วิ่ง 50 เมตร	22	25	ดี	2568	1	2026-02-11 16:14:53.765577
140	23	1	วิ่ง 800 เมตร	24	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
141	23	1	นั่งงอตัวไปข้างหน้า	20	25	ดี	2568	1	2026-02-11 16:14:53.765577
142	24	1	ลุกนั่ง 30 วินาที	31	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
143	24	1	ดันพื้น 30 วินาที	34	25	ดี	2568	1	2026-02-11 16:14:53.765577
144	24	1	วิ่งเก็บของ	31	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
145	24	1	วิ่ง 50 เมตร	25	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
146	24	1	วิ่ง 800 เมตร	31	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
147	24	1	นั่งงอตัวไปข้างหน้า	24	25	ดี	2568	1	2026-02-11 16:14:53.765577
148	25	1	ลุกนั่ง 30 วินาที	30	25	ดี	2568	1	2026-02-11 16:14:53.765577
149	25	1	ดันพื้น 30 วินาที	23	25	ดี	2568	1	2026-02-11 16:14:53.765577
150	25	1	วิ่งเก็บของ	32	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
151	25	1	วิ่ง 50 เมตร	30	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
152	25	1	วิ่ง 800 เมตร	31	25	ดี	2568	1	2026-02-11 16:14:53.765577
153	25	1	นั่งงอตัวไปข้างหน้า	34	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
154	26	1	ลุกนั่ง 30 วินาที	29	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
155	26	1	ดันพื้น 30 วินาที	34	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
156	26	1	วิ่งเก็บของ	33	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
157	26	1	วิ่ง 50 เมตร	32	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
158	26	1	วิ่ง 800 เมตร	23	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
159	26	1	นั่งงอตัวไปข้างหน้า	23	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
160	27	1	ลุกนั่ง 30 วินาที	30	25	พอใช้	2568	1	2026-02-11 16:14:53.765577
161	27	1	ดันพื้น 30 วินาที	22	25	พอใช้	2568	1	2026-02-11 16:14:53.765577
162	27	1	วิ่งเก็บของ	25	25	พอใช้	2568	1	2026-02-11 16:14:53.765577
163	27	1	วิ่ง 50 เมตร	32	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
164	27	1	วิ่ง 800 เมตร	26	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
165	27	1	นั่งงอตัวไปข้างหน้า	32	25	ดี	2568	1	2026-02-11 16:14:53.765577
166	28	1	ลุกนั่ง 30 วินาที	29	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
167	28	1	ดันพื้น 30 วินาที	34	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
168	28	1	วิ่งเก็บของ	29	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
169	28	1	วิ่ง 50 เมตร	33	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
170	28	1	วิ่ง 800 เมตร	23	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
171	28	1	นั่งงอตัวไปข้างหน้า	30	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
172	29	1	ลุกนั่ง 30 วินาที	20	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
173	29	1	ดันพื้น 30 วินาที	31	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
174	29	1	วิ่งเก็บของ	26	25	ดี	2568	1	2026-02-11 16:14:53.765577
175	29	1	วิ่ง 50 เมตร	24	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
176	29	1	วิ่ง 800 เมตร	24	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
177	29	1	นั่งงอตัวไปข้างหน้า	28	25	ดี	2568	1	2026-02-11 16:14:53.765577
178	30	1	ลุกนั่ง 30 วินาที	33	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
179	30	1	ดันพื้น 30 วินาที	25	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
180	30	1	วิ่งเก็บของ	20	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
181	30	1	วิ่ง 50 เมตร	21	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
182	30	1	วิ่ง 800 เมตร	24	25	ดี	2568	1	2026-02-11 16:14:53.765577
183	30	1	นั่งงอตัวไปข้างหน้า	28	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
184	31	1	ลุกนั่ง 30 วินาที	25	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
185	31	1	ดันพื้น 30 วินาที	23	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
186	31	1	วิ่งเก็บของ	24	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
187	31	1	วิ่ง 50 เมตร	34	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
188	31	1	วิ่ง 800 เมตร	23	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
189	31	1	นั่งงอตัวไปข้างหน้า	32	25	ดี	2568	1	2026-02-11 16:14:53.765577
190	32	1	ลุกนั่ง 30 วินาที	32	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
191	32	1	ดันพื้น 30 วินาที	34	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
192	32	1	วิ่งเก็บของ	26	25	ดี	2568	1	2026-02-11 16:14:53.765577
193	32	1	วิ่ง 50 เมตร	26	25	พอใช้	2568	1	2026-02-11 16:14:53.765577
194	32	1	วิ่ง 800 เมตร	26	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
195	32	1	นั่งงอตัวไปข้างหน้า	29	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
196	33	1	ลุกนั่ง 30 วินาที	30	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
197	33	1	ดันพื้น 30 วินาที	25	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
198	33	1	วิ่งเก็บของ	27	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
199	33	1	วิ่ง 50 เมตร	29	25	ดี	2568	1	2026-02-11 16:14:53.765577
200	33	1	วิ่ง 800 เมตร	22	25	ดี	2568	1	2026-02-11 16:14:53.765577
201	33	1	นั่งงอตัวไปข้างหน้า	20	25	พอใช้	2568	1	2026-02-11 16:14:53.765577
202	34	1	ลุกนั่ง 30 วินาที	34	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
203	34	1	ดันพื้น 30 วินาที	33	25	ดี	2568	1	2026-02-11 16:14:53.765577
204	34	1	วิ่งเก็บของ	32	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
205	34	1	วิ่ง 50 เมตร	31	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
206	34	1	วิ่ง 800 เมตร	23	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
207	34	1	นั่งงอตัวไปข้างหน้า	21	25	ดี	2568	1	2026-02-11 16:14:53.765577
208	35	1	ลุกนั่ง 30 วินาที	29	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
209	35	1	ดันพื้น 30 วินาที	33	25	ดี	2568	1	2026-02-11 16:14:53.765577
210	35	1	วิ่งเก็บของ	23	25	ดี	2568	1	2026-02-11 16:14:53.765577
211	35	1	วิ่ง 50 เมตร	29	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
212	35	1	วิ่ง 800 เมตร	31	25	ดี	2568	1	2026-02-11 16:14:53.765577
213	35	1	นั่งงอตัวไปข้างหน้า	28	25	ดี	2568	1	2026-02-11 16:14:53.765577
214	36	1	ลุกนั่ง 30 วินาที	20	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
215	36	1	ดันพื้น 30 วินาที	20	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
216	36	1	วิ่งเก็บของ	31	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
217	36	1	วิ่ง 50 เมตร	28	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
218	36	1	วิ่ง 800 เมตร	27	25	ดี	2568	1	2026-02-11 16:14:53.765577
219	36	1	นั่งงอตัวไปข้างหน้า	29	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
220	37	1	ลุกนั่ง 30 วินาที	31	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
221	37	1	ดันพื้น 30 วินาที	25	25	ดี	2568	1	2026-02-11 16:14:53.765577
222	37	1	วิ่งเก็บของ	27	25	ดี	2568	1	2026-02-11 16:14:53.765577
223	37	1	วิ่ง 50 เมตร	25	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
224	37	1	วิ่ง 800 เมตร	34	25	ดี	2568	1	2026-02-11 16:14:53.765577
225	37	1	นั่งงอตัวไปข้างหน้า	23	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
226	38	1	ลุกนั่ง 30 วินาที	21	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
227	38	1	ดันพื้น 30 วินาที	29	25	ดี	2568	1	2026-02-11 16:14:53.765577
228	38	1	วิ่งเก็บของ	27	25	ดี	2568	1	2026-02-11 16:14:53.765577
229	38	1	วิ่ง 50 เมตร	20	25	ดี	2568	1	2026-02-11 16:14:53.765577
230	38	1	วิ่ง 800 เมตร	28	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
231	38	1	นั่งงอตัวไปข้างหน้า	33	25	ดี	2568	1	2026-02-11 16:14:53.765577
232	39	1	ลุกนั่ง 30 วินาที	22	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
233	39	1	ดันพื้น 30 วินาที	25	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
234	39	1	วิ่งเก็บของ	33	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
235	39	1	วิ่ง 50 เมตร	22	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
236	39	1	วิ่ง 800 เมตร	30	25	ดี	2568	1	2026-02-11 16:14:53.765577
237	39	1	นั่งงอตัวไปข้างหน้า	33	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
238	40	1	ลุกนั่ง 30 วินาที	22	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
239	40	1	ดันพื้น 30 วินาที	31	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
240	40	1	วิ่งเก็บของ	27	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
241	40	1	วิ่ง 50 เมตร	23	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
242	40	1	วิ่ง 800 เมตร	22	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
243	40	1	นั่งงอตัวไปข้างหน้า	33	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
244	41	1	ลุกนั่ง 30 วินาที	21	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
245	41	1	ดันพื้น 30 วินาที	34	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
246	41	1	วิ่งเก็บของ	28	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
247	41	1	วิ่ง 50 เมตร	32	25	พอใช้	2568	1	2026-02-11 16:14:53.765577
248	41	1	วิ่ง 800 เมตร	25	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
249	41	1	นั่งงอตัวไปข้างหน้า	28	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
250	42	1	ลุกนั่ง 30 วินาที	33	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
251	42	1	ดันพื้น 30 วินาที	32	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
252	42	1	วิ่งเก็บของ	34	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
253	42	1	วิ่ง 50 เมตร	34	25	ดี	2568	1	2026-02-11 16:14:53.765577
254	42	1	วิ่ง 800 เมตร	31	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
255	42	1	นั่งงอตัวไปข้างหน้า	22	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
256	43	1	ลุกนั่ง 30 วินาที	24	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
257	43	1	ดันพื้น 30 วินาที	26	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
258	43	1	วิ่งเก็บของ	24	25	ดี	2568	1	2026-02-11 16:14:53.765577
259	43	1	วิ่ง 50 เมตร	31	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
260	43	1	วิ่ง 800 เมตร	26	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
261	43	1	นั่งงอตัวไปข้างหน้า	32	25	ดี	2568	1	2026-02-11 16:14:53.765577
262	44	1	ลุกนั่ง 30 วินาที	27	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
263	44	1	ดันพื้น 30 วินาที	32	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
264	44	1	วิ่งเก็บของ	21	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
265	44	1	วิ่ง 50 เมตร	29	25	ดี	2568	1	2026-02-11 16:14:53.765577
266	44	1	วิ่ง 800 เมตร	21	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
267	44	1	นั่งงอตัวไปข้างหน้า	30	25	ดี	2568	1	2026-02-11 16:14:53.765577
268	45	1	ลุกนั่ง 30 วินาที	30	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
269	45	1	ดันพื้น 30 วินาที	23	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
270	45	1	วิ่งเก็บของ	34	25	พอใช้	2568	1	2026-02-11 16:14:53.765577
271	45	1	วิ่ง 50 เมตร	30	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
272	45	1	วิ่ง 800 เมตร	34	25	ดี	2568	1	2026-02-11 16:14:53.765577
273	45	1	นั่งงอตัวไปข้างหน้า	34	25	พอใช้	2568	1	2026-02-11 16:14:53.765577
274	46	1	ลุกนั่ง 30 วินาที	23	25	ดี	2568	1	2026-02-11 16:14:53.765577
275	46	1	ดันพื้น 30 วินาที	21	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
276	46	1	วิ่งเก็บของ	22	25	ดี	2568	1	2026-02-11 16:14:53.765577
277	46	1	วิ่ง 50 เมตร	26	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
278	46	1	วิ่ง 800 เมตร	20	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
279	46	1	นั่งงอตัวไปข้างหน้า	20	25	ดี	2568	1	2026-02-11 16:14:53.765577
280	47	1	ลุกนั่ง 30 วินาที	20	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
281	47	1	ดันพื้น 30 วินาที	30	25	ดี	2568	1	2026-02-11 16:14:53.765577
282	47	1	วิ่งเก็บของ	25	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
283	47	1	วิ่ง 50 เมตร	29	25	พอใช้	2568	1	2026-02-11 16:14:53.765577
284	47	1	วิ่ง 800 เมตร	24	25	ดี	2568	1	2026-02-11 16:14:53.765577
285	47	1	นั่งงอตัวไปข้างหน้า	27	25	ดี	2568	1	2026-02-11 16:14:53.765577
286	48	1	ลุกนั่ง 30 วินาที	21	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
287	48	1	ดันพื้น 30 วินาที	32	25	ดี	2568	1	2026-02-11 16:14:53.765577
288	48	1	วิ่งเก็บของ	33	25	ดี	2568	1	2026-02-11 16:14:53.765577
289	48	1	วิ่ง 50 เมตร	25	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
290	48	1	วิ่ง 800 เมตร	30	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
291	48	1	นั่งงอตัวไปข้างหน้า	23	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
292	49	1	ลุกนั่ง 30 วินาที	26	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
293	49	1	ดันพื้น 30 วินาที	25	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
294	49	1	วิ่งเก็บของ	27	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
295	49	1	วิ่ง 50 เมตร	25	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
296	49	1	วิ่ง 800 เมตร	23	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
297	49	1	นั่งงอตัวไปข้างหน้า	29	25	ดี	2568	1	2026-02-11 16:14:53.765577
298	50	1	ลุกนั่ง 30 วินาที	34	25	ดี	2568	1	2026-02-11 16:14:53.765577
299	50	1	ดันพื้น 30 วินาที	20	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
300	50	1	วิ่งเก็บของ	34	25	ดี	2568	1	2026-02-11 16:14:53.765577
301	50	1	วิ่ง 50 เมตร	32	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
302	50	1	วิ่ง 800 เมตร	33	25	พอใช้	2568	1	2026-02-11 16:14:53.765577
303	50	1	นั่งงอตัวไปข้างหน้า	28	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
304	51	1	ลุกนั่ง 30 วินาที	34	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
305	51	1	ดันพื้น 30 วินาที	21	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
306	51	1	วิ่งเก็บของ	20	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
307	51	1	วิ่ง 50 เมตร	34	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
308	51	1	วิ่ง 800 เมตร	25	25	ดี	2568	1	2026-02-11 16:14:53.765577
309	51	1	นั่งงอตัวไปข้างหน้า	31	25	ดี	2568	1	2026-02-11 16:14:53.765577
310	52	1	ลุกนั่ง 30 วินาที	20	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
311	52	1	ดันพื้น 30 วินาที	24	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
312	52	1	วิ่งเก็บของ	26	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
313	52	1	วิ่ง 50 เมตร	31	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
314	52	1	วิ่ง 800 เมตร	22	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
315	52	1	นั่งงอตัวไปข้างหน้า	28	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
316	53	1	ลุกนั่ง 30 วินาที	25	25	ดี	2568	1	2026-02-11 16:14:53.765577
317	53	1	ดันพื้น 30 วินาที	20	25	ดี	2568	1	2026-02-11 16:14:53.765577
318	53	1	วิ่งเก็บของ	24	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
319	53	1	วิ่ง 50 เมตร	30	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
320	53	1	วิ่ง 800 เมตร	33	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
321	53	1	นั่งงอตัวไปข้างหน้า	25	25	ดี	2568	1	2026-02-11 16:14:53.765577
322	54	1	ลุกนั่ง 30 วินาที	27	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
323	54	1	ดันพื้น 30 วินาที	28	25	ดี	2568	1	2026-02-11 16:14:53.765577
324	54	1	วิ่งเก็บของ	28	25	ดี	2568	1	2026-02-11 16:14:53.765577
325	54	1	วิ่ง 50 เมตร	20	25	ดี	2568	1	2026-02-11 16:14:53.765577
326	54	1	วิ่ง 800 เมตร	28	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
327	54	1	นั่งงอตัวไปข้างหน้า	34	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
328	55	1	ลุกนั่ง 30 วินาที	28	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
329	55	1	ดันพื้น 30 วินาที	31	25	ดี	2568	1	2026-02-11 16:14:53.765577
330	55	1	วิ่งเก็บของ	33	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
331	55	1	วิ่ง 50 เมตร	31	25	ดี	2568	1	2026-02-11 16:14:53.765577
332	55	1	วิ่ง 800 เมตร	24	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
333	55	1	นั่งงอตัวไปข้างหน้า	30	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
334	56	1	ลุกนั่ง 30 วินาที	28	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
335	56	1	ดันพื้น 30 วินาที	29	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
336	56	1	วิ่งเก็บของ	25	25	ดี	2568	1	2026-02-11 16:14:53.765577
337	56	1	วิ่ง 50 เมตร	33	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
338	56	1	วิ่ง 800 เมตร	24	25	ดี	2568	1	2026-02-11 16:14:53.765577
339	56	1	นั่งงอตัวไปข้างหน้า	34	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
340	57	1	ลุกนั่ง 30 วินาที	33	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
341	57	1	ดันพื้น 30 วินาที	33	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
342	57	1	วิ่งเก็บของ	25	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
343	57	1	วิ่ง 50 เมตร	28	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
344	57	1	วิ่ง 800 เมตร	34	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
345	57	1	นั่งงอตัวไปข้างหน้า	24	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
346	58	1	ลุกนั่ง 30 วินาที	34	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
347	58	1	ดันพื้น 30 วินาที	25	25	ดี	2568	1	2026-02-11 16:14:53.765577
348	58	1	วิ่งเก็บของ	34	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
349	58	1	วิ่ง 50 เมตร	27	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
350	58	1	วิ่ง 800 เมตร	27	25	ดี	2568	1	2026-02-11 16:14:53.765577
351	58	1	นั่งงอตัวไปข้างหน้า	24	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
352	59	1	ลุกนั่ง 30 วินาที	31	25	ดี	2568	1	2026-02-11 16:14:53.765577
353	59	1	ดันพื้น 30 วินาที	20	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
354	59	1	วิ่งเก็บของ	28	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
355	59	1	วิ่ง 50 เมตร	34	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
356	59	1	วิ่ง 800 เมตร	23	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
357	59	1	นั่งงอตัวไปข้างหน้า	22	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
358	60	1	ลุกนั่ง 30 วินาที	28	25	ดี	2568	1	2026-02-11 16:14:53.765577
359	60	1	ดันพื้น 30 วินาที	25	25	ดี	2568	1	2026-02-11 16:14:53.765577
360	60	1	วิ่งเก็บของ	27	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
361	60	1	วิ่ง 50 เมตร	23	25	ดี	2568	1	2026-02-11 16:14:53.765577
362	60	1	วิ่ง 800 เมตร	34	25	ดี	2568	1	2026-02-11 16:14:53.765577
363	60	1	นั่งงอตัวไปข้างหน้า	32	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
364	61	1	ลุกนั่ง 30 วินาที	32	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
365	61	1	ดันพื้น 30 วินาที	20	25	ดี	2568	1	2026-02-11 16:14:53.765577
366	61	1	วิ่งเก็บของ	23	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
367	61	1	วิ่ง 50 เมตร	24	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
368	61	1	วิ่ง 800 เมตร	22	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
369	61	1	นั่งงอตัวไปข้างหน้า	27	25	ดี	2568	1	2026-02-11 16:14:53.765577
370	62	1	ลุกนั่ง 30 วินาที	25	25	ดี	2568	1	2026-02-11 16:14:53.765577
371	62	1	ดันพื้น 30 วินาที	27	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
372	62	1	วิ่งเก็บของ	21	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
373	62	1	วิ่ง 50 เมตร	21	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
374	62	1	วิ่ง 800 เมตร	31	25	ดี	2568	1	2026-02-11 16:14:53.765577
375	62	1	นั่งงอตัวไปข้างหน้า	29	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
394	66	1	ลุกนั่ง 30 วินาที	23	25	ดี	2568	1	2026-02-11 16:14:53.765577
395	66	1	ดันพื้น 30 วินาที	29	25	ดี	2568	1	2026-02-11 16:14:53.765577
396	66	1	วิ่งเก็บของ	23	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
397	66	1	วิ่ง 50 เมตร	33	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
398	66	1	วิ่ง 800 เมตร	26	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
399	66	1	นั่งงอตัวไปข้างหน้า	27	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
400	67	1	ลุกนั่ง 30 วินาที	27	25	ดี	2568	1	2026-02-11 16:14:53.765577
401	67	1	ดันพื้น 30 วินาที	30	25	ดี	2568	1	2026-02-11 16:14:53.765577
402	67	1	วิ่งเก็บของ	32	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
403	67	1	วิ่ง 50 เมตร	28	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
404	67	1	วิ่ง 800 เมตร	31	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
405	67	1	นั่งงอตัวไปข้างหน้า	21	25	ดี	2568	1	2026-02-11 16:14:53.765577
406	68	1	ลุกนั่ง 30 วินาที	25	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
407	68	1	ดันพื้น 30 วินาที	30	25	ดี	2568	1	2026-02-11 16:14:53.765577
408	68	1	วิ่งเก็บของ	30	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
409	68	1	วิ่ง 50 เมตร	21	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
410	68	1	วิ่ง 800 เมตร	32	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
411	68	1	นั่งงอตัวไปข้างหน้า	21	25	พอใช้	2568	1	2026-02-11 16:14:53.765577
412	69	1	ลุกนั่ง 30 วินาที	23	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
413	69	1	ดันพื้น 30 วินาที	31	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
414	69	1	วิ่งเก็บของ	29	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
415	69	1	วิ่ง 50 เมตร	28	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
416	69	1	วิ่ง 800 เมตร	34	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
417	69	1	นั่งงอตัวไปข้างหน้า	22	25	ดี	2568	1	2026-02-11 16:14:53.765577
418	70	1	ลุกนั่ง 30 วินาที	27	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
419	70	1	ดันพื้น 30 วินาที	31	25	ดี	2568	1	2026-02-11 16:14:53.765577
420	70	1	วิ่งเก็บของ	34	25	ดี	2568	1	2026-02-11 16:14:53.765577
421	70	1	วิ่ง 50 เมตร	29	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
422	70	1	วิ่ง 800 เมตร	22	25	พอใช้	2568	1	2026-02-11 16:14:53.765577
423	70	1	นั่งงอตัวไปข้างหน้า	30	25	ดี	2568	1	2026-02-11 16:14:53.765577
424	71	1	ลุกนั่ง 30 วินาที	29	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
425	71	1	ดันพื้น 30 วินาที	23	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
426	71	1	วิ่งเก็บของ	27	25	ดี	2568	1	2026-02-11 16:14:53.765577
427	71	1	วิ่ง 50 เมตร	30	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
428	71	1	วิ่ง 800 เมตร	32	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
429	71	1	นั่งงอตัวไปข้างหน้า	28	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
430	72	1	ลุกนั่ง 30 วินาที	27	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
431	72	1	ดันพื้น 30 วินาที	28	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
432	72	1	วิ่งเก็บของ	25	25	ดี	2568	1	2026-02-11 16:14:53.765577
433	72	1	วิ่ง 50 เมตร	23	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
434	72	1	วิ่ง 800 เมตร	28	25	ดี	2568	1	2026-02-11 16:14:53.765577
435	72	1	นั่งงอตัวไปข้างหน้า	23	25	ดี	2568	1	2026-02-11 16:14:53.765577
436	73	1	ลุกนั่ง 30 วินาที	32	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
437	73	1	ดันพื้น 30 วินาที	26	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
438	73	1	วิ่งเก็บของ	33	25	ดี	2568	1	2026-02-11 16:14:53.765577
439	73	1	วิ่ง 50 เมตร	31	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
440	73	1	วิ่ง 800 เมตร	24	25	ดี	2568	1	2026-02-11 16:14:53.765577
441	73	1	นั่งงอตัวไปข้างหน้า	27	25	ดี	2568	1	2026-02-11 16:14:53.765577
442	74	1	ลุกนั่ง 30 วินาที	20	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
443	74	1	ดันพื้น 30 วินาที	24	25	พอใช้	2568	1	2026-02-11 16:14:53.765577
444	74	1	วิ่งเก็บของ	21	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
445	74	1	วิ่ง 50 เมตร	31	25	ดี	2568	1	2026-02-11 16:14:53.765577
446	74	1	วิ่ง 800 เมตร	22	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
447	74	1	นั่งงอตัวไปข้างหน้า	31	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
448	75	1	ลุกนั่ง 30 วินาที	26	25	ดี	2568	1	2026-02-11 16:14:53.765577
449	75	1	ดันพื้น 30 วินาที	33	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
450	75	1	วิ่งเก็บของ	29	25	ดี	2568	1	2026-02-11 16:14:53.765577
451	75	1	วิ่ง 50 เมตร	28	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
452	75	1	วิ่ง 800 เมตร	21	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
453	75	1	นั่งงอตัวไปข้างหน้า	29	25	ดี	2568	1	2026-02-11 16:14:53.765577
454	76	1	ลุกนั่ง 30 วินาที	31	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
455	76	1	ดันพื้น 30 วินาที	24	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
456	76	1	วิ่งเก็บของ	26	25	ดี	2568	1	2026-02-11 16:14:53.765577
457	76	1	วิ่ง 50 เมตร	32	25	ดี	2568	1	2026-02-11 16:14:53.765577
458	76	1	วิ่ง 800 เมตร	23	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
459	76	1	นั่งงอตัวไปข้างหน้า	22	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
460	77	1	ลุกนั่ง 30 วินาที	27	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
461	77	1	ดันพื้น 30 วินาที	28	25	ดี	2568	1	2026-02-11 16:14:53.765577
462	77	1	วิ่งเก็บของ	20	25	ดี	2568	1	2026-02-11 16:14:53.765577
463	77	1	วิ่ง 50 เมตร	34	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
464	77	1	วิ่ง 800 เมตร	26	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
465	77	1	นั่งงอตัวไปข้างหน้า	25	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
466	78	1	ลุกนั่ง 30 วินาที	33	25	ดี	2568	1	2026-02-11 16:14:53.765577
467	78	1	ดันพื้น 30 วินาที	21	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
468	78	1	วิ่งเก็บของ	27	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
469	78	1	วิ่ง 50 เมตร	22	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
470	78	1	วิ่ง 800 เมตร	34	25	ดี	2568	1	2026-02-11 16:14:53.765577
471	78	1	นั่งงอตัวไปข้างหน้า	20	25	ดี	2568	1	2026-02-11 16:14:53.765577
472	79	1	ลุกนั่ง 30 วินาที	20	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
473	79	1	ดันพื้น 30 วินาที	29	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
474	79	1	วิ่งเก็บของ	32	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
475	79	1	วิ่ง 50 เมตร	28	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
476	79	1	วิ่ง 800 เมตร	27	25	ดี	2568	1	2026-02-11 16:14:53.765577
477	79	1	นั่งงอตัวไปข้างหน้า	34	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
478	80	1	ลุกนั่ง 30 วินาที	21	25	ดี	2568	1	2026-02-11 16:14:53.765577
479	80	1	ดันพื้น 30 วินาที	30	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
480	80	1	วิ่งเก็บของ	25	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
481	80	1	วิ่ง 50 เมตร	23	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
482	80	1	วิ่ง 800 เมตร	21	25	ดี	2568	1	2026-02-11 16:14:53.765577
483	80	1	นั่งงอตัวไปข้างหน้า	26	25	ดี	2568	1	2026-02-11 16:14:53.765577
553	92	1	วิ่ง 50 เมตร	26	25	ดี	2568	1	2026-02-11 16:14:53.765577
484	81	1	ลุกนั่ง 30 วินาที	33	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
485	81	1	ดันพื้น 30 วินาที	20	25	ดี	2568	1	2026-02-11 16:14:53.765577
486	81	1	วิ่งเก็บของ	34	25	พอใช้	2568	1	2026-02-11 16:14:53.765577
487	81	1	วิ่ง 50 เมตร	25	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
488	81	1	วิ่ง 800 เมตร	30	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
489	81	1	นั่งงอตัวไปข้างหน้า	33	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
490	82	1	ลุกนั่ง 30 วินาที	32	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
491	82	1	ดันพื้น 30 วินาที	21	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
492	82	1	วิ่งเก็บของ	24	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
493	82	1	วิ่ง 50 เมตร	34	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
494	82	1	วิ่ง 800 เมตร	28	25	พอใช้	2568	1	2026-02-11 16:14:53.765577
495	82	1	นั่งงอตัวไปข้างหน้า	21	25	ดี	2568	1	2026-02-11 16:14:53.765577
496	83	1	ลุกนั่ง 30 วินาที	30	25	พอใช้	2568	1	2026-02-11 16:14:53.765577
497	83	1	ดันพื้น 30 วินาที	24	25	ดี	2568	1	2026-02-11 16:14:53.765577
498	83	1	วิ่งเก็บของ	31	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
499	83	1	วิ่ง 50 เมตร	34	25	ดี	2568	1	2026-02-11 16:14:53.765577
500	83	1	วิ่ง 800 เมตร	29	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
501	83	1	นั่งงอตัวไปข้างหน้า	20	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
502	84	1	ลุกนั่ง 30 วินาที	26	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
503	84	1	ดันพื้น 30 วินาที	33	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
504	84	1	วิ่งเก็บของ	34	25	ดี	2568	1	2026-02-11 16:14:53.765577
505	84	1	วิ่ง 50 เมตร	28	25	ดี	2568	1	2026-02-11 16:14:53.765577
506	84	1	วิ่ง 800 เมตร	22	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
507	84	1	นั่งงอตัวไปข้างหน้า	33	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
508	85	1	ลุกนั่ง 30 วินาที	25	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
509	85	1	ดันพื้น 30 วินาที	22	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
510	85	1	วิ่งเก็บของ	29	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
511	85	1	วิ่ง 50 เมตร	21	25	ดี	2568	1	2026-02-11 16:14:53.765577
512	85	1	วิ่ง 800 เมตร	26	25	ดี	2568	1	2026-02-11 16:14:53.765577
513	85	1	นั่งงอตัวไปข้างหน้า	20	25	ดี	2568	1	2026-02-11 16:14:53.765577
514	86	1	ลุกนั่ง 30 วินาที	24	25	ดี	2568	1	2026-02-11 16:14:53.765577
515	86	1	ดันพื้น 30 วินาที	25	25	พอใช้	2568	1	2026-02-11 16:14:53.765577
516	86	1	วิ่งเก็บของ	33	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
517	86	1	วิ่ง 50 เมตร	31	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
518	86	1	วิ่ง 800 เมตร	20	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
519	86	1	นั่งงอตัวไปข้างหน้า	32	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
520	87	1	ลุกนั่ง 30 วินาที	25	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
521	87	1	ดันพื้น 30 วินาที	34	25	ดี	2568	1	2026-02-11 16:14:53.765577
522	87	1	วิ่งเก็บของ	33	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
523	87	1	วิ่ง 50 เมตร	28	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
524	87	1	วิ่ง 800 เมตร	21	25	ดี	2568	1	2026-02-11 16:14:53.765577
525	87	1	นั่งงอตัวไปข้างหน้า	33	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
526	88	1	ลุกนั่ง 30 วินาที	24	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
527	88	1	ดันพื้น 30 วินาที	20	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
528	88	1	วิ่งเก็บของ	22	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
529	88	1	วิ่ง 50 เมตร	34	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
530	88	1	วิ่ง 800 เมตร	22	25	พอใช้	2568	1	2026-02-11 16:14:53.765577
531	88	1	นั่งงอตัวไปข้างหน้า	33	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
532	89	1	ลุกนั่ง 30 วินาที	28	25	ดี	2568	1	2026-02-11 16:14:53.765577
533	89	1	ดันพื้น 30 วินาที	31	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
534	89	1	วิ่งเก็บของ	26	25	ดี	2568	1	2026-02-11 16:14:53.765577
535	89	1	วิ่ง 50 เมตร	33	25	ดี	2568	1	2026-02-11 16:14:53.765577
536	89	1	วิ่ง 800 เมตร	20	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
537	89	1	นั่งงอตัวไปข้างหน้า	29	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
538	90	1	ลุกนั่ง 30 วินาที	22	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
539	90	1	ดันพื้น 30 วินาที	33	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
540	90	1	วิ่งเก็บของ	27	25	ดี	2568	1	2026-02-11 16:14:53.765577
541	90	1	วิ่ง 50 เมตร	27	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
542	90	1	วิ่ง 800 เมตร	30	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
543	90	1	นั่งงอตัวไปข้างหน้า	20	25	ดี	2568	1	2026-02-11 16:14:53.765577
544	91	1	ลุกนั่ง 30 วินาที	24	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
545	91	1	ดันพื้น 30 วินาที	34	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
546	91	1	วิ่งเก็บของ	23	25	พอใช้	2568	1	2026-02-11 16:14:53.765577
547	91	1	วิ่ง 50 เมตร	34	25	ดี	2568	1	2026-02-11 16:14:53.765577
548	91	1	วิ่ง 800 เมตร	33	25	ดี	2568	1	2026-02-11 16:14:53.765577
549	91	1	นั่งงอตัวไปข้างหน้า	34	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
550	92	1	ลุกนั่ง 30 วินาที	21	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
551	92	1	ดันพื้น 30 วินาที	22	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
552	92	1	วิ่งเก็บของ	27	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
554	92	1	วิ่ง 800 เมตร	21	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
555	92	1	นั่งงอตัวไปข้างหน้า	21	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
556	93	1	ลุกนั่ง 30 วินาที	30	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
557	93	1	ดันพื้น 30 วินาที	24	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
558	93	1	วิ่งเก็บของ	34	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
559	93	1	วิ่ง 50 เมตร	34	25	ดี	2568	1	2026-02-11 16:14:53.765577
560	93	1	วิ่ง 800 เมตร	20	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
561	93	1	นั่งงอตัวไปข้างหน้า	32	25	พอใช้	2568	1	2026-02-11 16:14:53.765577
562	94	1	ลุกนั่ง 30 วินาที	22	25	ดี	2568	1	2026-02-11 16:14:53.765577
563	94	1	ดันพื้น 30 วินาที	21	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
564	94	1	วิ่งเก็บของ	21	25	ดี	2568	1	2026-02-11 16:14:53.765577
565	94	1	วิ่ง 50 เมตร	29	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
566	94	1	วิ่ง 800 เมตร	26	25	ดี	2568	1	2026-02-11 16:14:53.765577
567	94	1	นั่งงอตัวไปข้างหน้า	29	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
568	95	1	ลุกนั่ง 30 วินาที	25	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
569	95	1	ดันพื้น 30 วินาที	31	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
570	95	1	วิ่งเก็บของ	22	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
571	95	1	วิ่ง 50 เมตร	34	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
572	95	1	วิ่ง 800 เมตร	20	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
573	95	1	นั่งงอตัวไปข้างหน้า	27	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
574	96	1	ลุกนั่ง 30 วินาที	25	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
575	96	1	ดันพื้น 30 วินาที	26	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
576	96	1	วิ่งเก็บของ	33	25	ดี	2568	1	2026-02-11 16:14:53.765577
577	96	1	วิ่ง 50 เมตร	24	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
578	96	1	วิ่ง 800 เมตร	20	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
579	96	1	นั่งงอตัวไปข้างหน้า	21	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
580	97	1	ลุกนั่ง 30 วินาที	30	25	ดี	2568	1	2026-02-11 16:14:53.765577
581	97	1	ดันพื้น 30 วินาที	34	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
582	97	1	วิ่งเก็บของ	22	25	ดี	2568	1	2026-02-11 16:14:53.765577
583	97	1	วิ่ง 50 เมตร	26	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
584	97	1	วิ่ง 800 เมตร	27	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
585	97	1	นั่งงอตัวไปข้างหน้า	22	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
586	98	1	ลุกนั่ง 30 วินาที	25	25	พอใช้	2568	1	2026-02-11 16:14:53.765577
587	98	1	ดันพื้น 30 วินาที	29	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
588	98	1	วิ่งเก็บของ	34	25	พอใช้	2568	1	2026-02-11 16:14:53.765577
589	98	1	วิ่ง 50 เมตร	27	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
590	98	1	วิ่ง 800 เมตร	23	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
591	98	1	นั่งงอตัวไปข้างหน้า	29	25	พอใช้	2568	1	2026-02-11 16:14:53.765577
592	99	1	ลุกนั่ง 30 วินาที	28	25	ดี	2568	1	2026-02-11 16:14:53.765577
593	99	1	ดันพื้น 30 วินาที	28	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
594	99	1	วิ่งเก็บของ	29	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
595	99	1	วิ่ง 50 เมตร	26	25	ดี	2568	1	2026-02-11 16:14:53.765577
596	99	1	วิ่ง 800 เมตร	32	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
597	99	1	นั่งงอตัวไปข้างหน้า	25	25	ดี	2568	1	2026-02-11 16:14:53.765577
598	100	1	ลุกนั่ง 30 วินาที	33	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
599	100	1	ดันพื้น 30 วินาที	29	25	ดี	2568	1	2026-02-11 16:14:53.765577
600	100	1	วิ่งเก็บของ	24	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
601	100	1	วิ่ง 50 เมตร	20	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
602	100	1	วิ่ง 800 เมตร	30	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
603	100	1	นั่งงอตัวไปข้างหน้า	26	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
604	101	1	ลุกนั่ง 30 วินาที	26	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
605	101	1	ดันพื้น 30 วินาที	28	25	ดี	2568	1	2026-02-11 16:14:53.765577
606	101	1	วิ่งเก็บของ	22	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
607	101	1	วิ่ง 50 เมตร	33	25	พอใช้	2568	1	2026-02-11 16:14:53.765577
608	101	1	วิ่ง 800 เมตร	33	25	ดี	2568	1	2026-02-11 16:14:53.765577
609	101	1	นั่งงอตัวไปข้างหน้า	22	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
610	102	1	ลุกนั่ง 30 วินาที	26	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
611	102	1	ดันพื้น 30 วินาที	21	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
612	102	1	วิ่งเก็บของ	31	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
613	102	1	วิ่ง 50 เมตร	24	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
614	102	1	วิ่ง 800 เมตร	22	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
615	102	1	นั่งงอตัวไปข้างหน้า	26	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
616	103	1	ลุกนั่ง 30 วินาที	24	25	พอใช้	2568	1	2026-02-11 16:14:53.765577
617	103	1	ดันพื้น 30 วินาที	30	25	พอใช้	2568	1	2026-02-11 16:14:53.765577
618	103	1	วิ่งเก็บของ	26	25	ดี	2568	1	2026-02-11 16:14:53.765577
619	103	1	วิ่ง 50 เมตร	33	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
620	103	1	วิ่ง 800 เมตร	32	25	ดี	2568	1	2026-02-11 16:14:53.765577
621	103	1	นั่งงอตัวไปข้างหน้า	28	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
829	138	1	วิ่ง 50 เมตร	29	25	ดี	2568	1	2026-02-11 16:14:53.765577
622	104	1	ลุกนั่ง 30 วินาที	31	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
623	104	1	ดันพื้น 30 วินาที	30	25	ดี	2568	1	2026-02-11 16:14:53.765577
624	104	1	วิ่งเก็บของ	28	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
625	104	1	วิ่ง 50 เมตร	24	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
626	104	1	วิ่ง 800 เมตร	33	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
627	104	1	นั่งงอตัวไปข้างหน้า	21	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
628	105	1	ลุกนั่ง 30 วินาที	34	25	ดี	2568	1	2026-02-11 16:14:53.765577
629	105	1	ดันพื้น 30 วินาที	24	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
630	105	1	วิ่งเก็บของ	30	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
631	105	1	วิ่ง 50 เมตร	21	25	ดี	2568	1	2026-02-11 16:14:53.765577
632	105	1	วิ่ง 800 เมตร	31	25	ดี	2568	1	2026-02-11 16:14:53.765577
633	105	1	นั่งงอตัวไปข้างหน้า	23	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
634	106	1	ลุกนั่ง 30 วินาที	30	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
635	106	1	ดันพื้น 30 วินาที	29	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
636	106	1	วิ่งเก็บของ	28	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
637	106	1	วิ่ง 50 เมตร	24	25	พอใช้	2568	1	2026-02-11 16:14:53.765577
638	106	1	วิ่ง 800 เมตร	23	25	ดี	2568	1	2026-02-11 16:14:53.765577
639	106	1	นั่งงอตัวไปข้างหน้า	25	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
640	107	1	ลุกนั่ง 30 วินาที	23	25	ดี	2568	1	2026-02-11 16:14:53.765577
641	107	1	ดันพื้น 30 วินาที	22	25	ดี	2568	1	2026-02-11 16:14:53.765577
642	107	1	วิ่งเก็บของ	28	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
643	107	1	วิ่ง 50 เมตร	22	25	ดี	2568	1	2026-02-11 16:14:53.765577
644	107	1	วิ่ง 800 เมตร	26	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
645	107	1	นั่งงอตัวไปข้างหน้า	26	25	ดี	2568	1	2026-02-11 16:14:53.765577
646	108	1	ลุกนั่ง 30 วินาที	34	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
647	108	1	ดันพื้น 30 วินาที	25	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
648	108	1	วิ่งเก็บของ	32	25	ดี	2568	1	2026-02-11 16:14:53.765577
649	108	1	วิ่ง 50 เมตร	24	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
650	108	1	วิ่ง 800 เมตร	26	25	ดี	2568	1	2026-02-11 16:14:53.765577
651	108	1	นั่งงอตัวไปข้างหน้า	32	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
652	109	1	ลุกนั่ง 30 วินาที	25	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
653	109	1	ดันพื้น 30 วินาที	34	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
654	109	1	วิ่งเก็บของ	22	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
655	109	1	วิ่ง 50 เมตร	23	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
656	109	1	วิ่ง 800 เมตร	23	25	ดี	2568	1	2026-02-11 16:14:53.765577
657	109	1	นั่งงอตัวไปข้างหน้า	34	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
658	110	1	ลุกนั่ง 30 วินาที	31	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
659	110	1	ดันพื้น 30 วินาที	21	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
660	110	1	วิ่งเก็บของ	29	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
661	110	1	วิ่ง 50 เมตร	24	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
662	110	1	วิ่ง 800 เมตร	25	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
663	110	1	นั่งงอตัวไปข้างหน้า	21	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
664	111	1	ลุกนั่ง 30 วินาที	30	25	ดี	2568	1	2026-02-11 16:14:53.765577
665	111	1	ดันพื้น 30 วินาที	27	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
666	111	1	วิ่งเก็บของ	24	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
667	111	1	วิ่ง 50 เมตร	32	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
668	111	1	วิ่ง 800 เมตร	26	25	ดี	2568	1	2026-02-11 16:14:53.765577
669	111	1	นั่งงอตัวไปข้างหน้า	24	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
670	112	1	ลุกนั่ง 30 วินาที	22	25	พอใช้	2568	1	2026-02-11 16:14:53.765577
671	112	1	ดันพื้น 30 วินาที	25	25	ดี	2568	1	2026-02-11 16:14:53.765577
672	112	1	วิ่งเก็บของ	28	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
673	112	1	วิ่ง 50 เมตร	33	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
674	112	1	วิ่ง 800 เมตร	28	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
675	112	1	นั่งงอตัวไปข้างหน้า	29	25	ดี	2568	1	2026-02-11 16:14:53.765577
676	113	1	ลุกนั่ง 30 วินาที	26	25	ดี	2568	1	2026-02-11 16:14:53.765577
677	113	1	ดันพื้น 30 วินาที	31	25	ดี	2568	1	2026-02-11 16:14:53.765577
678	113	1	วิ่งเก็บของ	22	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
679	113	1	วิ่ง 50 เมตร	20	25	พอใช้	2568	1	2026-02-11 16:14:53.765577
680	113	1	วิ่ง 800 เมตร	29	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
681	113	1	นั่งงอตัวไปข้างหน้า	22	25	พอใช้	2568	1	2026-02-11 16:14:53.765577
682	114	1	ลุกนั่ง 30 วินาที	30	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
683	114	1	ดันพื้น 30 วินาที	30	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
684	114	1	วิ่งเก็บของ	20	25	ดี	2568	1	2026-02-11 16:14:53.765577
685	114	1	วิ่ง 50 เมตร	31	25	ดี	2568	1	2026-02-11 16:14:53.765577
686	114	1	วิ่ง 800 เมตร	25	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
687	114	1	นั่งงอตัวไปข้างหน้า	25	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
688	115	1	ลุกนั่ง 30 วินาที	28	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
689	115	1	ดันพื้น 30 วินาที	29	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
690	115	1	วิ่งเก็บของ	21	25	ดี	2568	1	2026-02-11 16:14:53.765577
691	115	1	วิ่ง 50 เมตร	24	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
692	115	1	วิ่ง 800 เมตร	32	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
693	115	1	นั่งงอตัวไปข้างหน้า	23	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
694	116	1	ลุกนั่ง 30 วินาที	23	25	พอใช้	2568	1	2026-02-11 16:14:53.765577
695	116	1	ดันพื้น 30 วินาที	30	25	ดี	2568	1	2026-02-11 16:14:53.765577
696	116	1	วิ่งเก็บของ	33	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
697	116	1	วิ่ง 50 เมตร	25	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
698	116	1	วิ่ง 800 เมตร	23	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
699	116	1	นั่งงอตัวไปข้างหน้า	24	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
700	117	1	ลุกนั่ง 30 วินาที	33	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
701	117	1	ดันพื้น 30 วินาที	22	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
702	117	1	วิ่งเก็บของ	33	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
703	117	1	วิ่ง 50 เมตร	31	25	ดี	2568	1	2026-02-11 16:14:53.765577
704	117	1	วิ่ง 800 เมตร	24	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
705	117	1	นั่งงอตัวไปข้างหน้า	34	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
706	118	1	ลุกนั่ง 30 วินาที	32	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
707	118	1	ดันพื้น 30 วินาที	26	25	ดี	2568	1	2026-02-11 16:14:53.765577
708	118	1	วิ่งเก็บของ	23	25	ดี	2568	1	2026-02-11 16:14:53.765577
709	118	1	วิ่ง 50 เมตร	30	25	ดี	2568	1	2026-02-11 16:14:53.765577
710	118	1	วิ่ง 800 เมตร	30	25	ดี	2568	1	2026-02-11 16:14:53.765577
711	118	1	นั่งงอตัวไปข้างหน้า	28	25	ดี	2568	1	2026-02-11 16:14:53.765577
712	119	1	ลุกนั่ง 30 วินาที	28	25	ดี	2568	1	2026-02-11 16:14:53.765577
713	119	1	ดันพื้น 30 วินาที	31	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
714	119	1	วิ่งเก็บของ	21	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
715	119	1	วิ่ง 50 เมตร	29	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
716	119	1	วิ่ง 800 เมตร	28	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
717	119	1	นั่งงอตัวไปข้างหน้า	28	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
718	120	1	ลุกนั่ง 30 วินาที	21	25	ดี	2568	1	2026-02-11 16:14:53.765577
719	120	1	ดันพื้น 30 วินาที	33	25	ดี	2568	1	2026-02-11 16:14:53.765577
720	120	1	วิ่งเก็บของ	33	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
721	120	1	วิ่ง 50 เมตร	26	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
722	120	1	วิ่ง 800 เมตร	27	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
723	120	1	นั่งงอตัวไปข้างหน้า	34	25	ดี	2568	1	2026-02-11 16:14:53.765577
724	121	1	ลุกนั่ง 30 วินาที	29	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
725	121	1	ดันพื้น 30 วินาที	29	25	พอใช้	2568	1	2026-02-11 16:14:53.765577
726	121	1	วิ่งเก็บของ	33	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
727	121	1	วิ่ง 50 เมตร	22	25	ดี	2568	1	2026-02-11 16:14:53.765577
728	121	1	วิ่ง 800 เมตร	32	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
729	121	1	นั่งงอตัวไปข้างหน้า	25	25	ดี	2568	1	2026-02-11 16:14:53.765577
730	122	1	ลุกนั่ง 30 วินาที	31	25	ดี	2568	1	2026-02-11 16:14:53.765577
731	122	1	ดันพื้น 30 วินาที	31	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
732	122	1	วิ่งเก็บของ	33	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
733	122	1	วิ่ง 50 เมตร	32	25	ดี	2568	1	2026-02-11 16:14:53.765577
734	122	1	วิ่ง 800 เมตร	24	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
735	122	1	นั่งงอตัวไปข้างหน้า	33	25	ดี	2568	1	2026-02-11 16:14:53.765577
736	123	1	ลุกนั่ง 30 วินาที	27	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
737	123	1	ดันพื้น 30 วินาที	26	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
738	123	1	วิ่งเก็บของ	30	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
739	123	1	วิ่ง 50 เมตร	34	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
740	123	1	วิ่ง 800 เมตร	21	25	ดี	2568	1	2026-02-11 16:14:53.765577
741	123	1	นั่งงอตัวไปข้างหน้า	25	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
742	124	1	ลุกนั่ง 30 วินาที	28	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
743	124	1	ดันพื้น 30 วินาที	21	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
744	124	1	วิ่งเก็บของ	33	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
745	124	1	วิ่ง 50 เมตร	24	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
746	124	1	วิ่ง 800 เมตร	29	25	พอใช้	2568	1	2026-02-11 16:14:53.765577
747	124	1	นั่งงอตัวไปข้างหน้า	26	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
748	125	1	ลุกนั่ง 30 วินาที	20	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
749	125	1	ดันพื้น 30 วินาที	21	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
750	125	1	วิ่งเก็บของ	20	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
751	125	1	วิ่ง 50 เมตร	21	25	ดี	2568	1	2026-02-11 16:14:53.765577
752	125	1	วิ่ง 800 เมตร	22	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
753	125	1	นั่งงอตัวไปข้างหน้า	25	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
754	126	1	ลุกนั่ง 30 วินาที	27	25	ดี	2568	1	2026-02-11 16:14:53.765577
755	126	1	ดันพื้น 30 วินาที	29	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
756	126	1	วิ่งเก็บของ	24	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
757	126	1	วิ่ง 50 เมตร	23	25	ดี	2568	1	2026-02-11 16:14:53.765577
758	126	1	วิ่ง 800 เมตร	27	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
759	126	1	นั่งงอตัวไปข้างหน้า	28	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
760	127	1	ลุกนั่ง 30 วินาที	21	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
761	127	1	ดันพื้น 30 วินาที	28	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
762	127	1	วิ่งเก็บของ	21	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
763	127	1	วิ่ง 50 เมตร	34	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
764	127	1	วิ่ง 800 เมตร	30	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
765	127	1	นั่งงอตัวไปข้างหน้า	22	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
766	128	1	ลุกนั่ง 30 วินาที	24	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
767	128	1	ดันพื้น 30 วินาที	33	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
768	128	1	วิ่งเก็บของ	21	25	ดี	2568	1	2026-02-11 16:14:53.765577
769	128	1	วิ่ง 50 เมตร	24	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
770	128	1	วิ่ง 800 เมตร	29	25	ดี	2568	1	2026-02-11 16:14:53.765577
771	128	1	นั่งงอตัวไปข้างหน้า	24	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
772	129	1	ลุกนั่ง 30 วินาที	23	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
773	129	1	ดันพื้น 30 วินาที	24	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
774	129	1	วิ่งเก็บของ	34	25	ดี	2568	1	2026-02-11 16:14:53.765577
775	129	1	วิ่ง 50 เมตร	28	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
776	129	1	วิ่ง 800 เมตร	28	25	ดี	2568	1	2026-02-11 16:14:53.765577
777	129	1	นั่งงอตัวไปข้างหน้า	23	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
778	130	1	ลุกนั่ง 30 วินาที	26	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
779	130	1	ดันพื้น 30 วินาที	25	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
780	130	1	วิ่งเก็บของ	34	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
781	130	1	วิ่ง 50 เมตร	33	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
782	130	1	วิ่ง 800 เมตร	34	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
783	130	1	นั่งงอตัวไปข้างหน้า	29	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
784	131	1	ลุกนั่ง 30 วินาที	30	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
785	131	1	ดันพื้น 30 วินาที	30	25	ดี	2568	1	2026-02-11 16:14:53.765577
786	131	1	วิ่งเก็บของ	24	25	ดี	2568	1	2026-02-11 16:14:53.765577
787	131	1	วิ่ง 50 เมตร	21	25	ดี	2568	1	2026-02-11 16:14:53.765577
788	131	1	วิ่ง 800 เมตร	29	25	ดี	2568	1	2026-02-11 16:14:53.765577
789	131	1	นั่งงอตัวไปข้างหน้า	30	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
790	132	1	ลุกนั่ง 30 วินาที	22	25	ดี	2568	1	2026-02-11 16:14:53.765577
791	132	1	ดันพื้น 30 วินาที	29	25	พอใช้	2568	1	2026-02-11 16:14:53.765577
792	132	1	วิ่งเก็บของ	28	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
793	132	1	วิ่ง 50 เมตร	23	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
794	132	1	วิ่ง 800 เมตร	30	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
795	132	1	นั่งงอตัวไปข้างหน้า	24	25	ดี	2568	1	2026-02-11 16:14:53.765577
796	133	1	ลุกนั่ง 30 วินาที	34	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
797	133	1	ดันพื้น 30 วินาที	22	25	ดี	2568	1	2026-02-11 16:14:53.765577
798	133	1	วิ่งเก็บของ	33	25	ดี	2568	1	2026-02-11 16:14:53.765577
799	133	1	วิ่ง 50 เมตร	33	25	พอใช้	2568	1	2026-02-11 16:14:53.765577
800	133	1	วิ่ง 800 เมตร	23	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
801	133	1	นั่งงอตัวไปข้างหน้า	31	25	ดี	2568	1	2026-02-11 16:14:53.765577
802	134	1	ลุกนั่ง 30 วินาที	31	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
803	134	1	ดันพื้น 30 วินาที	32	25	ดี	2568	1	2026-02-11 16:14:53.765577
804	134	1	วิ่งเก็บของ	30	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
805	134	1	วิ่ง 50 เมตร	28	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
806	134	1	วิ่ง 800 เมตร	24	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
807	134	1	นั่งงอตัวไปข้างหน้า	20	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
808	135	1	ลุกนั่ง 30 วินาที	30	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
809	135	1	ดันพื้น 30 วินาที	28	25	พอใช้	2568	1	2026-02-11 16:14:53.765577
810	135	1	วิ่งเก็บของ	28	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
811	135	1	วิ่ง 50 เมตร	23	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
812	135	1	วิ่ง 800 เมตร	26	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
813	135	1	นั่งงอตัวไปข้างหน้า	32	25	ดี	2568	1	2026-02-11 16:14:53.765577
814	136	1	ลุกนั่ง 30 วินาที	34	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
815	136	1	ดันพื้น 30 วินาที	27	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
816	136	1	วิ่งเก็บของ	20	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
817	136	1	วิ่ง 50 เมตร	31	25	ดี	2568	1	2026-02-11 16:14:53.765577
818	136	1	วิ่ง 800 เมตร	32	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
819	136	1	นั่งงอตัวไปข้างหน้า	21	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
820	137	1	ลุกนั่ง 30 วินาที	31	25	ดี	2568	1	2026-02-11 16:14:53.765577
821	137	1	ดันพื้น 30 วินาที	24	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
822	137	1	วิ่งเก็บของ	29	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
823	137	1	วิ่ง 50 เมตร	21	25	ดี	2568	1	2026-02-11 16:14:53.765577
824	137	1	วิ่ง 800 เมตร	20	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
825	137	1	นั่งงอตัวไปข้างหน้า	33	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
826	138	1	ลุกนั่ง 30 วินาที	30	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
827	138	1	ดันพื้น 30 วินาที	29	25	ดี	2568	1	2026-02-11 16:14:53.765577
828	138	1	วิ่งเก็บของ	32	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
830	138	1	วิ่ง 800 เมตร	20	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
831	138	1	นั่งงอตัวไปข้างหน้า	20	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
832	139	1	ลุกนั่ง 30 วินาที	26	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
833	139	1	ดันพื้น 30 วินาที	26	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
834	139	1	วิ่งเก็บของ	23	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
835	139	1	วิ่ง 50 เมตร	34	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
836	139	1	วิ่ง 800 เมตร	23	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
837	139	1	นั่งงอตัวไปข้างหน้า	32	25	ดี	2568	1	2026-02-11 16:14:53.765577
838	140	1	ลุกนั่ง 30 วินาที	24	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
839	140	1	ดันพื้น 30 วินาที	25	25	ดี	2568	1	2026-02-11 16:14:53.765577
840	140	1	วิ่งเก็บของ	25	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
841	140	1	วิ่ง 50 เมตร	31	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
842	140	1	วิ่ง 800 เมตร	27	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
843	140	1	นั่งงอตัวไปข้างหน้า	28	25	พอใช้	2568	1	2026-02-11 16:14:53.765577
844	141	1	ลุกนั่ง 30 วินาที	32	25	ดี	2568	1	2026-02-11 16:14:53.765577
845	141	1	ดันพื้น 30 วินาที	31	25	ดี	2568	1	2026-02-11 16:14:53.765577
846	141	1	วิ่งเก็บของ	24	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
847	141	1	วิ่ง 50 เมตร	26	25	พอใช้	2568	1	2026-02-11 16:14:53.765577
848	141	1	วิ่ง 800 เมตร	22	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
849	141	1	นั่งงอตัวไปข้างหน้า	32	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
850	142	1	ลุกนั่ง 30 วินาที	30	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
851	142	1	ดันพื้น 30 วินาที	26	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
852	142	1	วิ่งเก็บของ	27	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
853	142	1	วิ่ง 50 เมตร	32	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
854	142	1	วิ่ง 800 เมตร	24	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
855	142	1	นั่งงอตัวไปข้างหน้า	34	25	ดี	2568	1	2026-02-11 16:14:53.765577
856	143	1	ลุกนั่ง 30 วินาที	27	25	ดี	2568	1	2026-02-11 16:14:53.765577
857	143	1	ดันพื้น 30 วินาที	31	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
858	143	1	วิ่งเก็บของ	20	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
859	143	1	วิ่ง 50 เมตร	32	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
860	143	1	วิ่ง 800 เมตร	23	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
861	143	1	นั่งงอตัวไปข้างหน้า	29	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
862	144	1	ลุกนั่ง 30 วินาที	26	25	ดี	2568	1	2026-02-11 16:14:53.765577
863	144	1	ดันพื้น 30 วินาที	20	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
864	144	1	วิ่งเก็บของ	29	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
865	144	1	วิ่ง 50 เมตร	28	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
866	144	1	วิ่ง 800 เมตร	21	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
867	144	1	นั่งงอตัวไปข้างหน้า	30	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
868	145	1	ลุกนั่ง 30 วินาที	33	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
869	145	1	ดันพื้น 30 วินาที	24	25	ดี	2568	1	2026-02-11 16:14:53.765577
870	145	1	วิ่งเก็บของ	21	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
871	145	1	วิ่ง 50 เมตร	27	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
872	145	1	วิ่ง 800 เมตร	25	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
873	145	1	นั่งงอตัวไปข้างหน้า	32	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
874	146	1	ลุกนั่ง 30 วินาที	33	25	ดี	2568	1	2026-02-11 16:14:53.765577
875	146	1	ดันพื้น 30 วินาที	31	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
876	146	1	วิ่งเก็บของ	20	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
877	146	1	วิ่ง 50 เมตร	22	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
878	146	1	วิ่ง 800 เมตร	20	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
879	146	1	นั่งงอตัวไปข้างหน้า	27	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
880	147	1	ลุกนั่ง 30 วินาที	28	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
881	147	1	ดันพื้น 30 วินาที	28	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
882	147	1	วิ่งเก็บของ	22	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
883	147	1	วิ่ง 50 เมตร	23	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
884	147	1	วิ่ง 800 เมตร	22	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
885	147	1	นั่งงอตัวไปข้างหน้า	32	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
886	148	1	ลุกนั่ง 30 วินาที	25	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
887	148	1	ดันพื้น 30 วินาที	31	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
888	148	1	วิ่งเก็บของ	30	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
889	148	1	วิ่ง 50 เมตร	28	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
890	148	1	วิ่ง 800 เมตร	28	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
891	148	1	นั่งงอตัวไปข้างหน้า	29	25	ดี	2568	1	2026-02-11 16:14:53.765577
892	149	1	ลุกนั่ง 30 วินาที	32	25	พอใช้	2568	1	2026-02-11 16:14:53.765577
893	149	1	ดันพื้น 30 วินาที	24	25	ดี	2568	1	2026-02-11 16:14:53.765577
894	149	1	วิ่งเก็บของ	25	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
895	149	1	วิ่ง 50 เมตร	22	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
896	149	1	วิ่ง 800 เมตร	23	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
897	149	1	นั่งงอตัวไปข้างหน้า	23	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
898	150	1	ลุกนั่ง 30 วินาที	29	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
899	150	1	ดันพื้น 30 วินาที	30	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
900	150	1	วิ่งเก็บของ	26	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
901	150	1	วิ่ง 50 เมตร	23	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
902	150	1	วิ่ง 800 เมตร	27	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
903	150	1	นั่งงอตัวไปข้างหน้า	22	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
904	151	1	ลุกนั่ง 30 วินาที	32	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
905	151	1	ดันพื้น 30 วินาที	21	25	ดี	2568	1	2026-02-11 16:14:53.765577
906	151	1	วิ่งเก็บของ	25	25	ดี	2568	1	2026-02-11 16:14:53.765577
907	151	1	วิ่ง 50 เมตร	23	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
908	151	1	วิ่ง 800 เมตร	33	25	ดี	2568	1	2026-02-11 16:14:53.765577
909	151	1	นั่งงอตัวไปข้างหน้า	33	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
910	152	1	ลุกนั่ง 30 วินาที	32	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
911	152	1	ดันพื้น 30 วินาที	27	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
912	152	1	วิ่งเก็บของ	31	25	ดี	2568	1	2026-02-11 16:14:53.765577
913	152	1	วิ่ง 50 เมตร	20	25	ดี	2568	1	2026-02-11 16:14:53.765577
914	152	1	วิ่ง 800 เมตร	32	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
915	152	1	นั่งงอตัวไปข้างหน้า	21	25	ดี	2568	1	2026-02-11 16:14:53.765577
916	153	1	ลุกนั่ง 30 วินาที	30	25	ดี	2568	1	2026-02-11 16:14:53.765577
917	153	1	ดันพื้น 30 วินาที	24	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
918	153	1	วิ่งเก็บของ	24	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
919	153	1	วิ่ง 50 เมตร	32	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
920	153	1	วิ่ง 800 เมตร	31	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
921	153	1	นั่งงอตัวไปข้างหน้า	20	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
922	154	1	ลุกนั่ง 30 วินาที	20	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
923	154	1	ดันพื้น 30 วินาที	28	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
924	154	1	วิ่งเก็บของ	27	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
925	154	1	วิ่ง 50 เมตร	27	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
926	154	1	วิ่ง 800 เมตร	27	25	ดี	2568	1	2026-02-11 16:14:53.765577
927	154	1	นั่งงอตัวไปข้างหน้า	34	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
928	155	1	ลุกนั่ง 30 วินาที	28	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
929	155	1	ดันพื้น 30 วินาที	24	25	ดี	2568	1	2026-02-11 16:14:53.765577
930	155	1	วิ่งเก็บของ	22	25	ดี	2568	1	2026-02-11 16:14:53.765577
931	155	1	วิ่ง 50 เมตร	29	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
932	155	1	วิ่ง 800 เมตร	34	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
933	155	1	นั่งงอตัวไปข้างหน้า	24	25	ดี	2568	1	2026-02-11 16:14:53.765577
934	156	1	ลุกนั่ง 30 วินาที	29	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
935	156	1	ดันพื้น 30 วินาที	30	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
936	156	1	วิ่งเก็บของ	31	25	ดี	2568	1	2026-02-11 16:14:53.765577
937	156	1	วิ่ง 50 เมตร	24	25	ดี	2568	1	2026-02-11 16:14:53.765577
938	156	1	วิ่ง 800 เมตร	25	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
939	156	1	นั่งงอตัวไปข้างหน้า	25	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
940	157	1	ลุกนั่ง 30 วินาที	20	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
941	157	1	ดันพื้น 30 วินาที	30	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
942	157	1	วิ่งเก็บของ	29	25	ดี	2568	1	2026-02-11 16:14:53.765577
943	157	1	วิ่ง 50 เมตร	26	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
944	157	1	วิ่ง 800 เมตร	30	25	ดี	2568	1	2026-02-11 16:14:53.765577
945	157	1	นั่งงอตัวไปข้างหน้า	29	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
946	158	1	ลุกนั่ง 30 วินาที	25	25	ดี	2568	1	2026-02-11 16:14:53.765577
947	158	1	ดันพื้น 30 วินาที	28	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
948	158	1	วิ่งเก็บของ	22	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
949	158	1	วิ่ง 50 เมตร	26	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
950	158	1	วิ่ง 800 เมตร	33	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
951	158	1	นั่งงอตัวไปข้างหน้า	29	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
952	159	1	ลุกนั่ง 30 วินาที	22	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
953	159	1	ดันพื้น 30 วินาที	31	25	ดี	2568	1	2026-02-11 16:14:53.765577
954	159	1	วิ่งเก็บของ	28	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
955	159	1	วิ่ง 50 เมตร	21	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
956	159	1	วิ่ง 800 เมตร	21	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
957	159	1	นั่งงอตัวไปข้างหน้า	20	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
958	160	1	ลุกนั่ง 30 วินาที	31	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
959	160	1	ดันพื้น 30 วินาที	27	25	พอใช้	2568	1	2026-02-11 16:14:53.765577
960	160	1	วิ่งเก็บของ	26	25	ดี	2568	1	2026-02-11 16:14:53.765577
961	160	1	วิ่ง 50 เมตร	24	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
962	160	1	วิ่ง 800 เมตร	27	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
963	160	1	นั่งงอตัวไปข้างหน้า	21	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
964	161	1	ลุกนั่ง 30 วินาที	26	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
965	161	1	ดันพื้น 30 วินาที	25	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
966	161	1	วิ่งเก็บของ	26	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
967	161	1	วิ่ง 50 เมตร	28	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
968	161	1	วิ่ง 800 เมตร	23	25	ดี	2568	1	2026-02-11 16:14:53.765577
969	161	1	นั่งงอตัวไปข้างหน้า	26	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
970	162	1	ลุกนั่ง 30 วินาที	25	25	ดี	2568	1	2026-02-11 16:14:53.765577
971	162	1	ดันพื้น 30 วินาที	27	25	ดี	2568	1	2026-02-11 16:14:53.765577
972	162	1	วิ่งเก็บของ	27	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
973	162	1	วิ่ง 50 เมตร	28	25	ดี	2568	1	2026-02-11 16:14:53.765577
974	162	1	วิ่ง 800 เมตร	24	25	ดี	2568	1	2026-02-11 16:14:53.765577
975	162	1	นั่งงอตัวไปข้างหน้า	21	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
976	163	1	ลุกนั่ง 30 วินาที	33	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
977	163	1	ดันพื้น 30 วินาที	21	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
978	163	1	วิ่งเก็บของ	29	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
979	163	1	วิ่ง 50 เมตร	29	25	ดี	2568	1	2026-02-11 16:14:53.765577
980	163	1	วิ่ง 800 เมตร	31	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
981	163	1	นั่งงอตัวไปข้างหน้า	34	25	ดี	2568	1	2026-02-11 16:14:53.765577
982	164	1	ลุกนั่ง 30 วินาที	31	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
983	164	1	ดันพื้น 30 วินาที	31	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
984	164	1	วิ่งเก็บของ	27	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
985	164	1	วิ่ง 50 เมตร	23	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
986	164	1	วิ่ง 800 เมตร	25	25	ดี	2568	1	2026-02-11 16:14:53.765577
987	164	1	นั่งงอตัวไปข้างหน้า	29	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
988	165	1	ลุกนั่ง 30 วินาที	20	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
989	165	1	ดันพื้น 30 วินาที	21	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
990	165	1	วิ่งเก็บของ	26	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
991	165	1	วิ่ง 50 เมตร	20	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
992	165	1	วิ่ง 800 เมตร	28	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
993	165	1	นั่งงอตัวไปข้างหน้า	26	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
994	166	1	ลุกนั่ง 30 วินาที	31	25	พอใช้	2568	1	2026-02-11 16:14:53.765577
995	166	1	ดันพื้น 30 วินาที	32	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
996	166	1	วิ่งเก็บของ	30	25	ดี	2568	1	2026-02-11 16:14:53.765577
997	166	1	วิ่ง 50 เมตร	22	25	ดี	2568	1	2026-02-11 16:14:53.765577
998	166	1	วิ่ง 800 เมตร	28	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
999	166	1	นั่งงอตัวไปข้างหน้า	34	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1000	167	1	ลุกนั่ง 30 วินาที	27	25	ดี	2568	1	2026-02-11 16:14:53.765577
1001	167	1	ดันพื้น 30 วินาที	34	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1002	167	1	วิ่งเก็บของ	27	25	ดี	2568	1	2026-02-11 16:14:53.765577
1003	167	1	วิ่ง 50 เมตร	34	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1004	167	1	วิ่ง 800 เมตร	21	25	ดี	2568	1	2026-02-11 16:14:53.765577
1005	167	1	นั่งงอตัวไปข้างหน้า	24	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1006	168	1	ลุกนั่ง 30 วินาที	26	25	ดี	2568	1	2026-02-11 16:14:53.765577
1007	168	1	ดันพื้น 30 วินาที	22	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1008	168	1	วิ่งเก็บของ	22	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1009	168	1	วิ่ง 50 เมตร	21	25	ดี	2568	1	2026-02-11 16:14:53.765577
1010	168	1	วิ่ง 800 เมตร	29	25	ดี	2568	1	2026-02-11 16:14:53.765577
1011	168	1	นั่งงอตัวไปข้างหน้า	25	25	พอใช้	2568	1	2026-02-11 16:14:53.765577
1012	169	1	ลุกนั่ง 30 วินาที	23	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1013	169	1	ดันพื้น 30 วินาที	27	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1014	169	1	วิ่งเก็บของ	33	25	ดี	2568	1	2026-02-11 16:14:53.765577
1015	169	1	วิ่ง 50 เมตร	30	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1016	169	1	วิ่ง 800 เมตร	32	25	ดี	2568	1	2026-02-11 16:14:53.765577
1017	169	1	นั่งงอตัวไปข้างหน้า	20	25	ดี	2568	1	2026-02-11 16:14:53.765577
1018	170	1	ลุกนั่ง 30 วินาที	32	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1019	170	1	ดันพื้น 30 วินาที	32	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1020	170	1	วิ่งเก็บของ	23	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1021	170	1	วิ่ง 50 เมตร	33	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1022	170	1	วิ่ง 800 เมตร	34	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1023	170	1	นั่งงอตัวไปข้างหน้า	34	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1024	171	1	ลุกนั่ง 30 วินาที	22	25	ดี	2568	1	2026-02-11 16:14:53.765577
1025	171	1	ดันพื้น 30 วินาที	27	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1026	171	1	วิ่งเก็บของ	20	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1027	171	1	วิ่ง 50 เมตร	34	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1028	171	1	วิ่ง 800 เมตร	24	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1029	171	1	นั่งงอตัวไปข้างหน้า	29	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1030	172	1	ลุกนั่ง 30 วินาที	28	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1031	172	1	ดันพื้น 30 วินาที	27	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1032	172	1	วิ่งเก็บของ	21	25	ดี	2568	1	2026-02-11 16:14:53.765577
1033	172	1	วิ่ง 50 เมตร	29	25	ดี	2568	1	2026-02-11 16:14:53.765577
1034	172	1	วิ่ง 800 เมตร	24	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1035	172	1	นั่งงอตัวไปข้างหน้า	30	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1036	173	1	ลุกนั่ง 30 วินาที	27	25	ดี	2568	1	2026-02-11 16:14:53.765577
1037	173	1	ดันพื้น 30 วินาที	25	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1038	173	1	วิ่งเก็บของ	26	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1039	173	1	วิ่ง 50 เมตร	32	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1040	173	1	วิ่ง 800 เมตร	21	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1041	173	1	นั่งงอตัวไปข้างหน้า	29	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1042	174	1	ลุกนั่ง 30 วินาที	23	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1043	174	1	ดันพื้น 30 วินาที	21	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1044	174	1	วิ่งเก็บของ	26	25	ดี	2568	1	2026-02-11 16:14:53.765577
1045	174	1	วิ่ง 50 เมตร	27	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1046	174	1	วิ่ง 800 เมตร	23	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1047	174	1	นั่งงอตัวไปข้างหน้า	33	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1048	175	1	ลุกนั่ง 30 วินาที	32	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1049	175	1	ดันพื้น 30 วินาที	21	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1050	175	1	วิ่งเก็บของ	27	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1051	175	1	วิ่ง 50 เมตร	21	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1052	175	1	วิ่ง 800 เมตร	29	25	ดี	2568	1	2026-02-11 16:14:53.765577
1053	175	1	นั่งงอตัวไปข้างหน้า	25	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1054	176	1	ลุกนั่ง 30 วินาที	20	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1055	176	1	ดันพื้น 30 วินาที	27	25	ดี	2568	1	2026-02-11 16:14:53.765577
1056	176	1	วิ่งเก็บของ	22	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1057	176	1	วิ่ง 50 เมตร	25	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1058	176	1	วิ่ง 800 เมตร	24	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1059	176	1	นั่งงอตัวไปข้างหน้า	24	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1060	177	1	ลุกนั่ง 30 วินาที	32	25	ดี	2568	1	2026-02-11 16:14:53.765577
1061	177	1	ดันพื้น 30 วินาที	21	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1062	177	1	วิ่งเก็บของ	25	25	พอใช้	2568	1	2026-02-11 16:14:53.765577
1063	177	1	วิ่ง 50 เมตร	24	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1064	177	1	วิ่ง 800 เมตร	28	25	ดี	2568	1	2026-02-11 16:14:53.765577
1065	177	1	นั่งงอตัวไปข้างหน้า	30	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1066	178	1	ลุกนั่ง 30 วินาที	33	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1067	178	1	ดันพื้น 30 วินาที	30	25	ดี	2568	1	2026-02-11 16:14:53.765577
1068	178	1	วิ่งเก็บของ	27	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1069	178	1	วิ่ง 50 เมตร	24	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1070	178	1	วิ่ง 800 เมตร	29	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1071	178	1	นั่งงอตัวไปข้างหน้า	33	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1072	179	1	ลุกนั่ง 30 วินาที	26	25	ดี	2568	1	2026-02-11 16:14:53.765577
1073	179	1	ดันพื้น 30 วินาที	32	25	ดี	2568	1	2026-02-11 16:14:53.765577
1074	179	1	วิ่งเก็บของ	31	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1075	179	1	วิ่ง 50 เมตร	27	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1076	179	1	วิ่ง 800 เมตร	28	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1077	179	1	นั่งงอตัวไปข้างหน้า	25	25	ดี	2568	1	2026-02-11 16:14:53.765577
1078	180	1	ลุกนั่ง 30 วินาที	22	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1079	180	1	ดันพื้น 30 วินาที	27	25	ดี	2568	1	2026-02-11 16:14:53.765577
1080	180	1	วิ่งเก็บของ	24	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1081	180	1	วิ่ง 50 เมตร	24	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1082	180	1	วิ่ง 800 เมตร	28	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1083	180	1	นั่งงอตัวไปข้างหน้า	23	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1084	181	1	ลุกนั่ง 30 วินาที	27	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1085	181	1	ดันพื้น 30 วินาที	25	25	ดี	2568	1	2026-02-11 16:14:53.765577
1086	181	1	วิ่งเก็บของ	31	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1087	181	1	วิ่ง 50 เมตร	22	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1088	181	1	วิ่ง 800 เมตร	21	25	ดี	2568	1	2026-02-11 16:14:53.765577
1089	181	1	นั่งงอตัวไปข้างหน้า	20	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1090	182	1	ลุกนั่ง 30 วินาที	20	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1091	182	1	ดันพื้น 30 วินาที	28	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1092	182	1	วิ่งเก็บของ	34	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1093	182	1	วิ่ง 50 เมตร	26	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1094	182	1	วิ่ง 800 เมตร	33	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1095	182	1	นั่งงอตัวไปข้างหน้า	20	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1096	183	1	ลุกนั่ง 30 วินาที	21	25	พอใช้	2568	1	2026-02-11 16:14:53.765577
1097	183	1	ดันพื้น 30 วินาที	20	25	ดี	2568	1	2026-02-11 16:14:53.765577
1098	183	1	วิ่งเก็บของ	31	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1099	183	1	วิ่ง 50 เมตร	33	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1100	183	1	วิ่ง 800 เมตร	26	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1101	183	1	นั่งงอตัวไปข้างหน้า	34	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1102	184	1	ลุกนั่ง 30 วินาที	33	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1103	184	1	ดันพื้น 30 วินาที	23	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1104	184	1	วิ่งเก็บของ	24	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1105	184	1	วิ่ง 50 เมตร	24	25	ดี	2568	1	2026-02-11 16:14:53.765577
1106	184	1	วิ่ง 800 เมตร	33	25	ดี	2568	1	2026-02-11 16:14:53.765577
1107	184	1	นั่งงอตัวไปข้างหน้า	24	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1108	185	1	ลุกนั่ง 30 วินาที	26	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1109	185	1	ดันพื้น 30 วินาที	22	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1110	185	1	วิ่งเก็บของ	32	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1111	185	1	วิ่ง 50 เมตร	21	25	ดี	2568	1	2026-02-11 16:14:53.765577
1112	185	1	วิ่ง 800 เมตร	32	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1113	185	1	นั่งงอตัวไปข้างหน้า	33	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1114	186	1	ลุกนั่ง 30 วินาที	23	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1115	186	1	ดันพื้น 30 วินาที	27	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1116	186	1	วิ่งเก็บของ	28	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1117	186	1	วิ่ง 50 เมตร	34	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1118	186	1	วิ่ง 800 เมตร	23	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1119	186	1	นั่งงอตัวไปข้างหน้า	33	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1120	187	1	ลุกนั่ง 30 วินาที	25	25	ดี	2568	1	2026-02-11 16:14:53.765577
1121	187	1	ดันพื้น 30 วินาที	21	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1122	187	1	วิ่งเก็บของ	24	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1123	187	1	วิ่ง 50 เมตร	22	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1124	187	1	วิ่ง 800 เมตร	27	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1125	187	1	นั่งงอตัวไปข้างหน้า	30	25	ดี	2568	1	2026-02-11 16:14:53.765577
1126	188	1	ลุกนั่ง 30 วินาที	26	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1127	188	1	ดันพื้น 30 วินาที	22	25	ดี	2568	1	2026-02-11 16:14:53.765577
1128	188	1	วิ่งเก็บของ	23	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1129	188	1	วิ่ง 50 เมตร	21	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1130	188	1	วิ่ง 800 เมตร	28	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1131	188	1	นั่งงอตัวไปข้างหน้า	31	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1132	189	1	ลุกนั่ง 30 วินาที	31	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1133	189	1	ดันพื้น 30 วินาที	24	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1134	189	1	วิ่งเก็บของ	21	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1135	189	1	วิ่ง 50 เมตร	26	25	ดี	2568	1	2026-02-11 16:14:53.765577
1136	189	1	วิ่ง 800 เมตร	27	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1137	189	1	นั่งงอตัวไปข้างหน้า	30	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1138	190	1	ลุกนั่ง 30 วินาที	27	25	ดี	2568	1	2026-02-11 16:14:53.765577
1139	190	1	ดันพื้น 30 วินาที	31	25	ดี	2568	1	2026-02-11 16:14:53.765577
1140	190	1	วิ่งเก็บของ	21	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1141	190	1	วิ่ง 50 เมตร	26	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1142	190	1	วิ่ง 800 เมตร	26	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1143	190	1	นั่งงอตัวไปข้างหน้า	20	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1144	191	1	ลุกนั่ง 30 วินาที	23	25	ดี	2568	1	2026-02-11 16:14:53.765577
1145	191	1	ดันพื้น 30 วินาที	28	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1146	191	1	วิ่งเก็บของ	27	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1147	191	1	วิ่ง 50 เมตร	21	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1148	191	1	วิ่ง 800 เมตร	26	25	ดี	2568	1	2026-02-11 16:14:53.765577
1149	191	1	นั่งงอตัวไปข้างหน้า	23	25	พอใช้	2568	1	2026-02-11 16:14:53.765577
1150	192	1	ลุกนั่ง 30 วินาที	26	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1151	192	1	ดันพื้น 30 วินาที	28	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1152	192	1	วิ่งเก็บของ	30	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1153	192	1	วิ่ง 50 เมตร	29	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1154	192	1	วิ่ง 800 เมตร	34	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1155	192	1	นั่งงอตัวไปข้างหน้า	28	25	ดี	2568	1	2026-02-11 16:14:53.765577
1156	193	1	ลุกนั่ง 30 วินาที	28	25	ดี	2568	1	2026-02-11 16:14:53.765577
1157	193	1	ดันพื้น 30 วินาที	22	25	ดี	2568	1	2026-02-11 16:14:53.765577
1158	193	1	วิ่งเก็บของ	25	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1159	193	1	วิ่ง 50 เมตร	28	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1160	193	1	วิ่ง 800 เมตร	20	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1161	193	1	นั่งงอตัวไปข้างหน้า	27	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1162	194	1	ลุกนั่ง 30 วินาที	27	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1163	194	1	ดันพื้น 30 วินาที	34	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1164	194	1	วิ่งเก็บของ	27	25	ดี	2568	1	2026-02-11 16:14:53.765577
1165	194	1	วิ่ง 50 เมตร	29	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1166	194	1	วิ่ง 800 เมตร	27	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1167	194	1	นั่งงอตัวไปข้างหน้า	27	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1168	195	1	ลุกนั่ง 30 วินาที	20	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1169	195	1	ดันพื้น 30 วินาที	31	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1170	195	1	วิ่งเก็บของ	33	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1171	195	1	วิ่ง 50 เมตร	23	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1172	195	1	วิ่ง 800 เมตร	25	25	ดี	2568	1	2026-02-11 16:14:53.765577
1173	195	1	นั่งงอตัวไปข้างหน้า	33	25	ดี	2568	1	2026-02-11 16:14:53.765577
1174	196	1	ลุกนั่ง 30 วินาที	27	25	ดี	2568	1	2026-02-11 16:14:53.765577
1175	196	1	ดันพื้น 30 วินาที	32	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1176	196	1	วิ่งเก็บของ	28	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1177	196	1	วิ่ง 50 เมตร	29	25	ดี	2568	1	2026-02-11 16:14:53.765577
1178	196	1	วิ่ง 800 เมตร	26	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1179	196	1	นั่งงอตัวไปข้างหน้า	24	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1180	197	1	ลุกนั่ง 30 วินาที	22	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1181	197	1	ดันพื้น 30 วินาที	21	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1182	197	1	วิ่งเก็บของ	29	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1183	197	1	วิ่ง 50 เมตร	34	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1184	197	1	วิ่ง 800 เมตร	33	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1185	197	1	นั่งงอตัวไปข้างหน้า	34	25	ดี	2568	1	2026-02-11 16:14:53.765577
1186	198	1	ลุกนั่ง 30 วินาที	28	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1187	198	1	ดันพื้น 30 วินาที	32	25	ดี	2568	1	2026-02-11 16:14:53.765577
1188	198	1	วิ่งเก็บของ	20	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1189	198	1	วิ่ง 50 เมตร	25	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1190	198	1	วิ่ง 800 เมตร	28	25	ดี	2568	1	2026-02-11 16:14:53.765577
1191	198	1	นั่งงอตัวไปข้างหน้า	21	25	ดี	2568	1	2026-02-11 16:14:53.765577
1192	199	1	ลุกนั่ง 30 วินาที	34	25	ดี	2568	1	2026-02-11 16:14:53.765577
1193	199	1	ดันพื้น 30 วินาที	27	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1194	199	1	วิ่งเก็บของ	24	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1195	199	1	วิ่ง 50 เมตร	25	25	ดี	2568	1	2026-02-11 16:14:53.765577
1196	199	1	วิ่ง 800 เมตร	23	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1197	199	1	นั่งงอตัวไปข้างหน้า	25	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1198	200	1	ลุกนั่ง 30 วินาที	24	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1199	200	1	ดันพื้น 30 วินาที	20	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1200	200	1	วิ่งเก็บของ	29	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1201	200	1	วิ่ง 50 เมตร	24	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1202	200	1	วิ่ง 800 เมตร	29	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1203	200	1	นั่งงอตัวไปข้างหน้า	31	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1204	201	1	ลุกนั่ง 30 วินาที	33	25	พอใช้	2568	1	2026-02-11 16:14:53.765577
1205	201	1	ดันพื้น 30 วินาที	22	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1206	201	1	วิ่งเก็บของ	22	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1207	201	1	วิ่ง 50 เมตร	22	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1208	201	1	วิ่ง 800 เมตร	26	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1209	201	1	นั่งงอตัวไปข้างหน้า	23	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1210	202	1	ลุกนั่ง 30 วินาที	22	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1211	202	1	ดันพื้น 30 วินาที	30	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1212	202	1	วิ่งเก็บของ	23	25	ดี	2568	1	2026-02-11 16:14:53.765577
1213	202	1	วิ่ง 50 เมตร	24	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1214	202	1	วิ่ง 800 เมตร	21	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1215	202	1	นั่งงอตัวไปข้างหน้า	33	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1216	203	1	ลุกนั่ง 30 วินาที	27	25	ดี	2568	1	2026-02-11 16:14:53.765577
1217	203	1	ดันพื้น 30 วินาที	26	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1218	203	1	วิ่งเก็บของ	32	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1219	203	1	วิ่ง 50 เมตร	20	25	ดี	2568	1	2026-02-11 16:14:53.765577
1220	203	1	วิ่ง 800 เมตร	31	25	ดี	2568	1	2026-02-11 16:14:53.765577
1221	203	1	นั่งงอตัวไปข้างหน้า	29	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1222	204	1	ลุกนั่ง 30 วินาที	23	25	ดี	2568	1	2026-02-11 16:14:53.765577
1223	204	1	ดันพื้น 30 วินาที	29	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1224	204	1	วิ่งเก็บของ	28	25	ดี	2568	1	2026-02-11 16:14:53.765577
1225	204	1	วิ่ง 50 เมตร	29	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1226	204	1	วิ่ง 800 เมตร	32	25	ดี	2568	1	2026-02-11 16:14:53.765577
1227	204	1	นั่งงอตัวไปข้างหน้า	34	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1228	205	1	ลุกนั่ง 30 วินาที	25	25	ดี	2568	1	2026-02-11 16:14:53.765577
1229	205	1	ดันพื้น 30 วินาที	24	25	ดี	2568	1	2026-02-11 16:14:53.765577
1230	205	1	วิ่งเก็บของ	23	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1231	205	1	วิ่ง 50 เมตร	20	25	ดี	2568	1	2026-02-11 16:14:53.765577
1232	205	1	วิ่ง 800 เมตร	23	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1233	205	1	นั่งงอตัวไปข้างหน้า	32	25	ดี	2568	1	2026-02-11 16:14:53.765577
1234	206	1	ลุกนั่ง 30 วินาที	30	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1235	206	1	ดันพื้น 30 วินาที	24	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1236	206	1	วิ่งเก็บของ	24	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1237	206	1	วิ่ง 50 เมตร	27	25	ดี	2568	1	2026-02-11 16:14:53.765577
1238	206	1	วิ่ง 800 เมตร	28	25	ดี	2568	1	2026-02-11 16:14:53.765577
1239	206	1	นั่งงอตัวไปข้างหน้า	27	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1240	207	1	ลุกนั่ง 30 วินาที	33	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1241	207	1	ดันพื้น 30 วินาที	21	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1242	207	1	วิ่งเก็บของ	33	25	พอใช้	2568	1	2026-02-11 16:14:53.765577
1243	207	1	วิ่ง 50 เมตร	24	25	พอใช้	2568	1	2026-02-11 16:14:53.765577
1244	207	1	วิ่ง 800 เมตร	29	25	ดี	2568	1	2026-02-11 16:14:53.765577
1245	207	1	นั่งงอตัวไปข้างหน้า	22	25	ดี	2568	1	2026-02-11 16:14:53.765577
1246	208	1	ลุกนั่ง 30 วินาที	34	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1247	208	1	ดันพื้น 30 วินาที	32	25	พอใช้	2568	1	2026-02-11 16:14:53.765577
1248	208	1	วิ่งเก็บของ	31	25	ดี	2568	1	2026-02-11 16:14:53.765577
1249	208	1	วิ่ง 50 เมตร	27	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1250	208	1	วิ่ง 800 เมตร	20	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1251	208	1	นั่งงอตัวไปข้างหน้า	31	25	ดีมาก	2568	1	2026-02-11 16:14:53.765577
1258	8	1	ลุกนั่ง 30 วินาที	10	25	ดีมาก	2568	1	2026-02-11 16:19:28.100335
1259	8	1	ดันพื้น 30 วินาที	23	25		2568	1	2026-02-11 16:19:28.183928
1260	8	1	วิ่งเก็บของ	26	25	ดีมาก	2568	1	2026-02-11 16:19:28.263429
1261	8	1	วิ่ง 50 เมตร	20	25	ดีมาก	2568	1	2026-02-11 16:19:28.343473
1262	8	1	วิ่ง 800 เมตร	26	25	ดีมาก	2568	1	2026-02-11 16:19:28.694947
1263	8	1	นั่งงอตัวไปข้างหน้า	20	25	ดีมาก	2568	1	2026-02-11 16:19:28.771339
1270	63	3	ลุกนั่ง 30 วินาที	32	25	ดีมาก	2568	1	2026-02-11 16:25:52.599973
1271	63	3	ดันพื้น 30 วินาที	28	25		2568	1	2026-02-11 16:25:52.67981
1272	63	3	วิ่งเก็บของ	30	25		2568	1	2026-02-11 16:25:52.758076
1273	63	3	วิ่ง 50 เมตร	33	25	ดีมาก	2568	1	2026-02-11 16:25:52.839963
1274	63	3	วิ่ง 800 เมตร	33	25	พอใช้	2568	1	2026-02-11 16:25:52.917458
1275	63	3	นั่งงอตัวไปข้างหน้า	34	25	ดีมาก	2568	1	2026-02-11 16:25:52.995035
1276	64	3	ลุกนั่ง 30 วินาที	34	25	ดีมาก	2568	1	2026-02-11 16:25:56.878746
1277	64	3	ดันพื้น 30 วินาที	34	25	ดีมาก	2568	1	2026-02-11 16:25:56.95526
1278	64	3	วิ่งเก็บของ	21	25	ดีมาก	2568	1	2026-02-11 16:25:57.033271
1279	64	3	วิ่ง 50 เมตร	29	25		2568	1	2026-02-11 16:25:57.109568
1280	64	3	วิ่ง 800 เมตร	27	25		2568	1	2026-02-11 16:25:57.185591
1281	64	3	นั่งงอตัวไปข้างหน้า	25	25	พอใช้	2568	1	2026-02-11 16:25:57.263678
1282	65	3	ลุกนั่ง 30 วินาที	23	25	ดีมาก	2568	1	2026-02-11 16:25:59.923769
1283	65	3	ดันพื้น 30 วินาที	31	25	พอใช้	2568	1	2026-02-11 16:26:00.001763
1284	65	3	วิ่งเก็บของ	20	25	ดีมาก	2568	1	2026-02-11 16:26:00.080163
1285	65	3	วิ่ง 50 เมตร	21	25		2568	1	2026-02-11 16:26:00.158098
1286	65	3	วิ่ง 800 เมตร	34	25	ดีมาก	2568	1	2026-02-11 16:26:00.234614
1287	65	3	นั่งงอตัวไปข้างหน้า	21	25		2568	1	2026-02-11 16:26:00.314576
1288	1	2	ลุกนั่ง 30 วินาที	21	28	ดีมาก	2568	1	2026-02-18 17:26:30.080239
1289	1	2	ดันพื้น 30 วินาที	26	25	ดีมาก	2568	1	2026-02-18 17:26:30.088951
1290	1	2	วิ่งเก็บของ	27	25		2568	1	2026-02-18 17:26:30.095663
1291	1	2	วิ่ง 50 เมตร	31	25	ดีมาก	2568	1	2026-02-18 17:26:30.101927
1292	1	2	วิ่ง 800 เมตร	34	25	ดีมาก	2568	1	2026-02-18 17:26:30.108717
1293	1	2	นั่งงอตัวไปข้างหน้า	31	25	พอใช้	2568	1	2026-02-18 17:26:30.116412
1300	2	1	ลุกนั่ง 30 วินาที	24	23	ดีมาก	2568	1	2026-02-18 17:58:22.775418
1301	2	1	ดันพื้น 30 วินาที	23	23	ดีมาก	2568	1	2026-02-18 17:58:22.784359
1302	2	1	วิ่งเก็บของ	21	25	ดีมาก	2568	1	2026-02-18 17:58:22.791002
1303	2	1	วิ่ง 50 เมตร	28	25	ดีมาก	2568	1	2026-02-18 17:58:22.797877
1304	2	1	วิ่ง 800 เมตร	22	25		2568	1	2026-02-18 17:58:22.807782
1305	2	1	นั่งงอตัวไปข้างหน้า	28	25		2568	1	2026-02-18 17:58:22.818632
1306	5	1	ลุกนั่ง 30 วินาที	31	25	พอใช้	2568	1	2026-02-18 19:28:35.216012
1307	5	1	ดันพื้น 30 วินาที	32	25	พอใช้	2568	1	2026-02-18 19:28:35.225496
1308	5	1	วิ่งเก็บของ	28	25	ดีมาก	2568	1	2026-02-18 19:28:35.232289
1309	5	1	วิ่ง 50 เมตร	32	25	ดีมาก	2568	1	2026-02-18 19:28:35.241308
1310	5	1	วิ่ง 800 เมตร	22	25	ปรับปรุง	2568	1	2026-02-18 19:28:35.250148
1311	5	1	นั่งงอตัวไปข้างหน้า	24	25	ดีมาก	2568	1	2026-02-18 19:28:35.25733
\.


--
-- TOC entry 5320 (class 0 OID 28671)
-- Dependencies: 262
-- Data for Name: student_health; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.student_health (id, student_id, weight, height, blood_pressure, blood_type, allergies, chronic_illness, updated_at) FROM stdin;
1	106	51	168	120/80	B	แพ้อาหารทะเล	\N	2026-02-11 16:12:36.56668
2	120	41	164	120/80	A	\N	\N	2026-02-11 16:12:36.56668
3	151	78	161	120/80	B	\N	\N	2026-02-11 16:12:36.56668
4	119	60	183	120/80	A	แพ้ยาเพนนิซิลลิน	\N	2026-02-11 16:12:36.56668
5	101	70	146	120/80	AB	\N	\N	2026-02-11 16:12:36.56668
6	20	54	149	120/80	B	\N	\N	2026-02-11 16:12:36.56668
7	82	43	163	120/80	A	แพ้ยาเพนนิซิลลิน	\N	2026-02-11 16:12:36.56668
8	25	51	167	120/80	AB	แพ้ยาเพนนิซิลลิน	\N	2026-02-11 16:12:36.56668
9	26	61	160	120/80	O	แพ้อาหารทะเล	\N	2026-02-11 16:12:36.56668
10	137	56	152	120/80	A	\N	\N	2026-02-11 16:12:36.56668
11	168	72	157	120/80	O	\N	\N	2026-02-11 16:12:36.56668
12	136	72	152	120/80	O	\N	\N	2026-02-11 16:12:36.56668
13	196	42	156	120/80	B	แพ้อาหารทะเล	\N	2026-02-11 16:12:36.56668
14	27	60	174	120/80	AB	แพ้อาหารทะเล	\N	2026-02-11 16:12:36.56668
15	149	81	182	120/80	O	แพ้ยาเพนนิซิลลิน	\N	2026-02-11 16:12:36.56668
16	93	49	167	120/80	B	แพ้อาหารทะเล	หอบหืด	2026-02-11 16:12:36.56668
17	191	56	168	120/80	B	\N	\N	2026-02-11 16:12:36.56668
18	11	45	181	120/80	AB	\N	\N	2026-02-11 16:12:36.56668
19	135	72	148	120/80	O	แพ้อาหารทะเล	\N	2026-02-11 16:12:36.56668
20	39	71	171	120/80	B	\N	\N	2026-02-11 16:12:36.56668
21	131	46	161	120/80	A	\N	\N	2026-02-11 16:12:36.56668
22	178	65	153	120/80	AB	\N	\N	2026-02-11 16:12:36.56668
23	17	76	176	120/80	AB	\N	หอบหืด	2026-02-11 16:12:36.56668
24	142	65	156	120/80	AB	แพ้อาหารทะเล	\N	2026-02-11 16:12:36.56668
25	66	73	169	120/80	AB	\N	\N	2026-02-11 16:12:36.56668
26	89	69	172	120/80	AB	\N	\N	2026-02-11 16:12:36.56668
27	160	62	183	120/80	AB	แพ้ยาเพนนิซิลลิน	\N	2026-02-11 16:12:36.56668
28	33	68	179	120/80	B	แพ้อาหารทะเล	\N	2026-02-11 16:12:36.56668
29	109	55	173	120/80	O	\N	\N	2026-02-11 16:12:36.56668
30	57	69	145	120/80	O	แพ้อาหารทะเล	\N	2026-02-11 16:12:36.56668
31	31	42	159	120/80	B	\N	\N	2026-02-11 16:12:36.56668
32	34	48	146	120/80	B	\N	\N	2026-02-11 16:12:36.56668
33	12	44	170	120/80	AB	แพ้ยาเพนนิซิลลิน	\N	2026-02-11 16:12:36.56668
34	10	43	163	120/80	AB	\N	\N	2026-02-11 16:12:36.56668
35	18	75	152	120/80	AB	\N	\N	2026-02-11 16:12:36.56668
36	139	51	176	120/80	O	แพ้ยาเพนนิซิลลิน	\N	2026-02-11 16:12:36.56668
37	146	67	151	120/80	AB	\N	\N	2026-02-11 16:12:36.56668
38	143	49	147	120/80	B	แพ้อาหารทะเล	\N	2026-02-11 16:12:36.56668
39	98	68	175	120/80	B	แพ้ยาเพนนิซิลลิน	\N	2026-02-11 16:12:36.56668
40	193	77	156	120/80	AB	\N	\N	2026-02-11 16:12:36.56668
41	167	72	167	120/80	A	แพ้ยาเพนนิซิลลิน	\N	2026-02-11 16:12:36.56668
42	64	82	155	120/80	O	\N	\N	2026-02-11 16:12:36.56668
43	145	75	177	120/80	A	\N	\N	2026-02-11 16:12:36.56668
44	198	60	162	120/80	A	แพ้อาหารทะเล	หอบหืด	2026-02-11 16:12:36.56668
45	104	76	147	120/80	A	\N	\N	2026-02-11 16:12:36.56668
46	163	43	169	120/80	A	\N	หอบหืด	2026-02-11 16:12:36.56668
47	102	76	179	120/80	AB	แพ้อาหารทะเล	\N	2026-02-11 16:12:36.56668
48	71	61	176	120/80	O	\N	\N	2026-02-11 16:12:36.56668
49	2	56	161	120/80	B	แพ้อาหารทะเล	\N	2026-02-11 16:12:36.56668
50	72	53	183	120/80	B	\N	\N	2026-02-11 16:12:36.56668
51	186	49	158	120/80	AB	แพ้อาหารทะเล	\N	2026-02-11 16:12:36.56668
52	177	66	153	120/80	A	แพ้ยาเพนนิซิลลิน	\N	2026-02-11 16:12:36.56668
53	47	42	163	120/80	A	แพ้อาหารทะเล	\N	2026-02-11 16:12:36.56668
54	46	51	184	120/80	B	แพ้อาหารทะเล	\N	2026-02-11 16:12:36.56668
55	83	84	147	120/80	O	แพ้ยาเพนนิซิลลิน	\N	2026-02-11 16:12:36.56668
56	15	80	173	120/80	B	\N	\N	2026-02-11 16:12:36.56668
57	125	40	151	120/80	O	\N	\N	2026-02-11 16:12:36.56668
58	77	53	178	120/80	B	แพ้ยาเพนนิซิลลิน	\N	2026-02-11 16:12:36.56668
59	140	56	153	120/80	B	\N	\N	2026-02-11 16:12:36.56668
60	153	41	158	120/80	B	\N	\N	2026-02-11 16:12:36.56668
61	73	66	168	120/80	O	แพ้อาหารทะเล	\N	2026-02-11 16:12:36.56668
62	182	68	164	120/80	A	\N	\N	2026-02-11 16:12:36.56668
63	56	60	146	120/80	AB	แพ้อาหารทะเล	\N	2026-02-11 16:12:36.56668
64	40	42	148	120/80	B	แพ้อาหารทะเล	\N	2026-02-11 16:12:36.56668
65	123	59	179	120/80	A	แพ้อาหารทะเล	\N	2026-02-11 16:12:36.56668
66	189	41	159	120/80	A	\N	\N	2026-02-11 16:12:36.56668
67	13	44	150	120/80	A	\N	\N	2026-02-11 16:12:36.56668
68	91	78	176	120/80	AB	\N	หอบหืด	2026-02-11 16:12:36.56668
69	165	72	157	120/80	O	\N	\N	2026-02-11 16:12:36.56668
70	21	73	167	120/80	B	แพ้อาหารทะเล	\N	2026-02-11 16:12:36.56668
71	152	78	167	120/80	AB	\N	\N	2026-02-11 16:12:36.56668
72	5	54	171	120/80	O	แพ้ยาเพนนิซิลลิน	\N	2026-02-11 16:12:36.56668
73	181	70	178	120/80	A	\N	\N	2026-02-11 16:12:36.56668
74	112	74	179	120/80	B	\N	\N	2026-02-11 16:12:36.56668
75	96	68	151	120/80	AB	\N	\N	2026-02-11 16:12:36.56668
76	107	42	166	120/80	AB	แพ้อาหารทะเล	\N	2026-02-11 16:12:36.56668
77	108	45	147	120/80	A	\N	\N	2026-02-11 16:12:36.56668
78	19	50	145	120/80	A	แพ้อาหารทะเล	หอบหืด	2026-02-11 16:12:36.56668
79	65	46	155	120/80	A	\N	\N	2026-02-11 16:12:36.56668
80	52	62	182	120/80	A	แพ้ยาเพนนิซิลลิน	\N	2026-02-11 16:12:36.56668
81	37	54	158	120/80	AB	แพ้อาหารทะเล	\N	2026-02-11 16:12:36.56668
82	85	66	148	120/80	AB	\N	\N	2026-02-11 16:12:36.56668
83	32	45	175	120/80	O	\N	\N	2026-02-11 16:12:36.56668
84	164	82	179	120/80	AB	\N	\N	2026-02-11 16:12:36.56668
85	78	83	172	120/80	A	\N	\N	2026-02-11 16:12:36.56668
86	133	56	160	120/80	A	\N	\N	2026-02-11 16:12:36.56668
87	100	69	150	120/80	O	\N	\N	2026-02-11 16:12:36.56668
88	158	67	183	120/80	O	แพ้ยาเพนนิซิลลิน	\N	2026-02-11 16:12:36.56668
89	172	55	173	120/80	A	\N	\N	2026-02-11 16:12:36.56668
90	113	45	151	120/80	AB	\N	\N	2026-02-11 16:12:36.56668
91	184	53	153	120/80	A	\N	\N	2026-02-11 16:12:36.56668
92	24	75	149	120/80	O	แพ้ยาเพนนิซิลลิน	\N	2026-02-11 16:12:36.56668
93	170	47	157	120/80	O	แพ้ยาเพนนิซิลลิน	\N	2026-02-11 16:12:36.56668
94	55	82	148	120/80	AB	\N	\N	2026-02-11 16:12:36.56668
95	68	41	167	120/80	B	\N	หอบหืด	2026-02-11 16:12:36.56668
96	128	64	148	120/80	O	แพ้ยาเพนนิซิลลิน	\N	2026-02-11 16:12:36.56668
97	38	83	168	120/80	A	\N	หอบหืด	2026-02-11 16:12:36.56668
98	202	72	177	120/80	A	\N	\N	2026-02-11 16:12:36.56668
99	195	79	152	120/80	A	\N	หอบหืด	2026-02-11 16:12:36.56668
100	129	49	172	120/80	O	แพ้ยาเพนนิซิลลิน	\N	2026-02-11 16:12:36.56668
101	8	56	152	120/80	A	\N	\N	2026-02-11 16:12:36.56668
102	80	56	181	120/80	A	\N	หอบหืด	2026-02-11 16:12:36.56668
103	179	79	168	120/80	A	\N	\N	2026-02-11 16:12:36.56668
104	110	60	150	120/80	B	แพ้ยาเพนนิซิลลิน	\N	2026-02-11 16:12:36.56668
105	175	63	167	120/80	AB	\N	\N	2026-02-11 16:12:36.56668
106	99	47	158	120/80	O	\N	\N	2026-02-11 16:12:36.56668
107	48	51	155	120/80	B	\N	หอบหืด	2026-02-11 16:12:36.56668
108	28	83	181	120/80	A	\N	\N	2026-02-11 16:12:36.56668
109	94	47	169	120/80	O	\N	\N	2026-02-11 16:12:36.56668
110	204	63	156	120/80	B	\N	\N	2026-02-11 16:12:36.56668
111	162	52	175	120/80	AB	\N	\N	2026-02-11 16:12:36.56668
112	30	55	171	120/80	A	\N	\N	2026-02-11 16:12:36.56668
113	95	47	152	120/80	AB	\N	\N	2026-02-11 16:12:36.56668
114	122	64	157	120/80	B	แพ้ยาเพนนิซิลลิน	\N	2026-02-11 16:12:36.56668
115	62	77	151	120/80	A	\N	\N	2026-02-11 16:12:36.56668
116	180	66	172	120/80	A	\N	\N	2026-02-11 16:12:36.56668
117	127	59	157	120/80	AB	\N	\N	2026-02-11 16:12:36.56668
118	117	55	176	120/80	AB	\N	\N	2026-02-11 16:12:36.56668
119	185	63	174	120/80	O	แพ้ยาเพนนิซิลลิน	\N	2026-02-11 16:12:36.56668
120	155	79	172	120/80	O	แพ้อาหารทะเล	\N	2026-02-11 16:12:36.56668
121	97	84	145	120/80	A	\N	\N	2026-02-11 16:12:36.56668
122	205	81	158	120/80	A	แพ้ยาเพนนิซิลลิน	\N	2026-02-11 16:12:36.56668
123	197	59	154	120/80	B	\N	หอบหืด	2026-02-11 16:12:36.56668
124	187	83	147	120/80	AB	แพ้ยาเพนนิซิลลิน	\N	2026-02-11 16:12:36.56668
125	114	77	168	120/80	O	\N	\N	2026-02-11 16:12:36.56668
126	156	67	168	120/80	A	\N	\N	2026-02-11 16:12:36.56668
127	194	64	183	120/80	B	\N	\N	2026-02-11 16:12:36.56668
128	126	80	159	120/80	A	\N	\N	2026-02-11 16:12:36.56668
129	132	62	156	120/80	A	แพ้ยาเพนนิซิลลิน	\N	2026-02-11 16:12:36.56668
130	67	46	165	120/80	B	\N	\N	2026-02-11 16:12:36.56668
131	50	69	148	120/80	B	\N	\N	2026-02-11 16:12:36.56668
132	51	62	169	120/80	O	แพ้อาหารทะเล	\N	2026-02-11 16:12:36.56668
133	76	67	178	120/80	AB	แพ้อาหารทะเล	\N	2026-02-11 16:12:36.56668
134	69	62	171	120/80	B	แพ้อาหารทะเล	\N	2026-02-11 16:12:36.56668
135	203	71	163	120/80	AB	แพ้อาหารทะเล	\N	2026-02-11 16:12:36.56668
136	81	79	165	120/80	B	\N	\N	2026-02-11 16:12:36.56668
137	79	44	151	120/80	O	\N	\N	2026-02-11 16:12:36.56668
138	42	65	169	120/80	AB	\N	\N	2026-02-11 16:12:36.56668
139	90	58	147	120/80	A	แพ้อาหารทะเล	\N	2026-02-11 16:12:36.56668
140	134	70	166	120/80	AB	แพ้อาหารทะเล	\N	2026-02-11 16:12:36.56668
141	59	54	150	120/80	B	\N	หอบหืด	2026-02-11 16:12:36.56668
142	192	46	173	120/80	B	\N	หอบหืด	2026-02-11 16:12:36.56668
143	116	45	183	120/80	A	\N	\N	2026-02-11 16:12:36.56668
144	84	45	172	120/80	A	\N	\N	2026-02-11 16:12:36.56668
145	207	55	154	120/80	AB	\N	\N	2026-02-11 16:12:36.56668
146	74	64	176	120/80	B	\N	\N	2026-02-11 16:12:36.56668
147	6	47	165	120/80	B	\N	\N	2026-02-11 16:12:36.56668
148	29	71	181	120/80	AB	\N	\N	2026-02-11 16:12:36.56668
149	159	68	164	120/80	O	\N	\N	2026-02-11 16:12:36.56668
150	41	45	183	120/80	A	แพ้อาหารทะเล	\N	2026-02-11 16:12:36.56668
151	141	44	181	120/80	AB	\N	\N	2026-02-11 16:12:36.56668
152	171	76	161	120/80	B	\N	\N	2026-02-11 16:12:36.56668
153	138	66	183	120/80	AB	\N	\N	2026-02-11 16:12:36.56668
154	190	80	184	120/80	AB	แพ้อาหารทะเล	\N	2026-02-11 16:12:36.56668
155	16	77	183	120/80	A	\N	\N	2026-02-11 16:12:36.56668
156	54	50	159	120/80	A	แพ้ยาเพนนิซิลลิน	\N	2026-02-11 16:12:36.56668
157	103	56	146	120/80	AB	\N	\N	2026-02-11 16:12:36.56668
158	115	65	178	120/80	A	\N	\N	2026-02-11 16:12:36.56668
159	148	78	164	120/80	O	แพ้ยาเพนนิซิลลิน	\N	2026-02-11 16:12:36.56668
160	208	65	178	120/80	B	\N	\N	2026-02-11 16:12:36.56668
161	36	81	184	120/80	O	แพ้ยาเพนนิซิลลิน	\N	2026-02-11 16:12:36.56668
162	174	53	164	120/80	A	แพ้ยาเพนนิซิลลิน	\N	2026-02-11 16:12:36.56668
163	4	43	175	120/80	AB	\N	\N	2026-02-11 16:12:36.56668
164	200	79	173	120/80	A	\N	\N	2026-02-11 16:12:36.56668
165	53	77	157	120/80	AB	\N	\N	2026-02-11 16:12:36.56668
166	92	70	159	120/80	A	\N	\N	2026-02-11 16:12:36.56668
167	23	61	158	120/80	O	แพ้ยาเพนนิซิลลิน	\N	2026-02-11 16:12:36.56668
168	44	41	153	120/80	O	\N	หอบหืด	2026-02-11 16:12:36.56668
169	58	82	177	120/80	AB	\N	\N	2026-02-11 16:12:36.56668
170	1	72	145	120/80	B	\N	\N	2026-02-11 16:12:36.56668
171	111	64	172	120/80	AB	แพ้อาหารทะเล	\N	2026-02-11 16:12:36.56668
172	206	60	151	120/80	O	\N	\N	2026-02-11 16:12:36.56668
173	86	77	174	120/80	B	แพ้ยาเพนนิซิลลิน	\N	2026-02-11 16:12:36.56668
174	49	68	174	120/80	A	แพ้อาหารทะเล	หอบหืด	2026-02-11 16:12:36.56668
175	22	65	169	120/80	O	\N	\N	2026-02-11 16:12:36.56668
176	70	71	169	120/80	A	แพ้ยาเพนนิซิลลิน	\N	2026-02-11 16:12:36.56668
177	45	61	159	120/80	A	\N	\N	2026-02-11 16:12:36.56668
178	199	81	171	120/80	AB	แพ้อาหารทะเล	\N	2026-02-11 16:12:36.56668
179	60	52	175	120/80	AB	แพ้อาหารทะเล	\N	2026-02-11 16:12:36.56668
180	105	70	155	120/80	AB	\N	\N	2026-02-11 16:12:36.56668
181	75	65	151	120/80	B	\N	\N	2026-02-11 16:12:36.56668
182	124	45	147	120/80	B	แพ้อาหารทะเล	\N	2026-02-11 16:12:36.56668
183	43	71	153	120/80	B	แพ้ยาเพนนิซิลลิน	\N	2026-02-11 16:12:36.56668
184	166	55	184	120/80	O	\N	\N	2026-02-11 16:12:36.56668
185	3	79	181	120/80	O	แพ้อาหารทะเล	\N	2026-02-11 16:12:36.56668
186	201	76	155	120/80	O	\N	\N	2026-02-11 16:12:36.56668
187	61	49	176	120/80	O	\N	หอบหืด	2026-02-11 16:12:36.56668
188	176	67	166	120/80	O	แพ้อาหารทะเล	\N	2026-02-11 16:12:36.56668
189	87	61	156	120/80	A	\N	\N	2026-02-11 16:12:36.56668
190	169	81	171	120/80	A	แพ้อาหารทะเล	\N	2026-02-11 16:12:36.56668
191	14	71	181	120/80	O	แพ้อาหารทะเล	\N	2026-02-11 16:12:36.56668
192	147	83	161	120/80	B	\N	\N	2026-02-11 16:12:36.56668
193	121	62	160	120/80	AB	\N	\N	2026-02-11 16:12:36.56668
194	161	66	152	120/80	B	แพ้อาหารทะเล	\N	2026-02-11 16:12:36.56668
195	157	64	157	120/80	AB	\N	หอบหืด	2026-02-11 16:12:36.56668
196	154	54	168	120/80	A	แพ้ยาเพนนิซิลลิน	\N	2026-02-11 16:12:36.56668
197	35	81	155	120/80	AB	แพ้อาหารทะเล	\N	2026-02-11 16:12:36.56668
198	173	84	145	120/80	B	แพ้อาหารทะเล	\N	2026-02-11 16:12:36.56668
199	188	47	184	120/80	O	\N	\N	2026-02-11 16:12:36.56668
200	150	59	181	120/80	AB	แพ้อาหารทะเล	\N	2026-02-11 16:12:36.56668
201	63	57	148	120/80	A	\N	\N	2026-02-11 16:12:36.56668
202	183	67	177	120/80	B	\N	หอบหืด	2026-02-11 16:12:36.56668
203	9	56	182	120/80	A	\N	\N	2026-02-11 16:12:36.56668
204	88	76	165	120/80	B	\N	\N	2026-02-11 16:12:36.56668
205	118	44	178	120/80	AB	\N	\N	2026-02-11 16:12:36.56668
206	130	84	165	120/80	B	\N	\N	2026-02-11 16:12:36.56668
207	144	55	176	120/80	O	แพ้ยาเพนนิซิลลิน	\N	2026-02-11 16:12:36.56668
208	7	83	159	120/80	B	แพ้อาหารทะเล	\N	2026-02-11 16:12:36.56668
\.


--
-- TOC entry 5322 (class 0 OID 28679)
-- Dependencies: 264
-- Data for Name: student_vaccinations; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.student_vaccinations (id, student_id, vaccine_name, vaccine_date, status, created_at) FROM stdin;
\.


--
-- TOC entry 5324 (class 0 OID 28689)
-- Dependencies: 266
-- Data for Name: students; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.students (id, student_code, first_name, last_name, password_hash, class_level, classroom, created_at, birthday, phone, address, room, photo_url, prefix, gender, status, parent_name, parent_phone) FROM stdin;
202	6503094	อัครพล	เจริญสุข	$2b$10$08E86ywRm01jb0FLS.pip.TS0M9rCMNl24SU0HKFSvBqTDPJXGx6	ม.1	5	2026-02-03 08:36:24.970647	2012-03-26	0934502351	สมุทรปราการ	5	/uploads/students/default.png	เด็กชาย	ชาย	กำลังศึกษา	สมชาย ใจดี	0913697936
205	6503097	นันธิดา	แสงทอง	$2b$10$08E86ywRm01jb0FLS.pip.TS0M9rCMNl24SU0HKFSvBqTDPJXGx6	ม.3	4	2026-02-03 08:36:24.970647	2010-10-09	0879057793	นครปฐม	4	/uploads/students/default.png	เด็กชาย	ชาย	กำลังศึกษา	สมหญิง รักลูก	0840834426
207	6503099	วีรภัทร	สิริวัฒนา	$2b$10$08E86ywRm01jb0FLS.pip.TS0M9rCMNl24SU0HKFSvBqTDPJXGx6	ม.2	5	2026-02-03 08:36:24.970647	2011-12-03	0828850633	ปทุมธานี	5	/uploads/students/default.png	เด็กชาย	ชาย	กำลังศึกษา	วิชัย บุญมี	0929115652
1	6501004	คะนิ้ง	ดีงาม	$2b$10$IbrnXepcf5p/kgXWc7K4WOdE.SR6m0aYQhW.2zRzyDIzTOf9s3WOe	ม.1	1	2026-02-02 21:22:53.275157	2012-03-21	0942224021	นนทบุรี	1	/uploads/students/default.png	\N	ชาย	กำลังศึกษา	สมชาย ใจดี	0862026043
9	6502001	พรพิมพ์	ขยันยิ่ง	$2b$10$VzSXFXjidtBQ/o0dDB6mlONHfVME04EDUeqxEMNrR7ZLuP7KMUNOO	ม.1	1	2026-02-03 08:35:27.460128	2012-08-04	0956765845	กรุงเทพมหานคร	1	/uploads/students/default.png	\N	ชาย	กำลังศึกษา	สมหญิง รักลูก	0889444107
10	6502002	สมชาย	รักเรียน	$2b$10$EvrfxFk6oMfcOM7/2GRTHO1VBZAuoVYlVKEfcK2zIrOZ7KJXy3d1O	ม.1	1	2026-02-03 08:35:27.460128	2012-11-03	0876958422	สมุทรปราการ	1	/uploads/students/default.png	\N	ชาย	กำลังศึกษา	สมชาย ใจดี	0993587586
11	6502003	พรพิมล	ขยันยิ่ง	$2b$10$tUwed2EBOG90yxG3uzhKXOvjFobJJGkeY.dphiAU1vdLv9deg4Wi2	ม.1	1	2026-02-03 08:35:27.460128	2012-06-27	0974335976	สมุทรปราการ	1	/uploads/students/default.png	\N	หญิง	กำลังศึกษา	สมหญิง รักลูก	0962937503
12	6502004	กิตติ	พูนผล	$2b$10$gkDOuNVUc.o87Ww41XEHnuO7NcwTh/C4PCujxT1oIwOm297dLjCCq	ม.1	1	2026-02-03 08:35:27.460128	2012-05-05	0862872593	นครปฐม	1	/uploads/students/default.png	\N	ชาย	กำลังศึกษา	สมหญิง รักลูก	0887645233
199	6503091	ภานุพงศ์	ปัญญาดี	$2b$10$7NROGLfe312xMY/bT9HCtOqiDzVbGNaLRVMXhVh4Tgb1ds9uQ0TCm	ม.1	1	2026-02-03 08:36:24.970647	2012-10-25	0879240852	นนทบุรี	1	/uploads/students/default.png	\N	หญิง	กำลังศึกษา	วิชัย บุญมี	0910738669
208	6503100	มณีรัตน์	แสงทอง	$2b$10$UUTlC2cYC3RVoCC7/9C4HepaTHThX82x7MiYxop.sK55MtmS2sxeq	ม.1	1	2026-02-03 08:36:24.970647	2012-01-04	0839368243	นนทบุรี	1	/uploads/students/default.png	\N	หญิง	กำลังศึกษา	อนันต์ แสนดี	0821079318
7	S003	ปาล์ม	เพชรดี	$2b$10$8wbmCuUcI.DpslykTGG/9.uZ8jlBfcdDlEd8Lcg8tj/A/nQNdQANW	ม.1	1	2026-02-03 02:07:30.387198	2012-09-15	0833333333	ปทุมธานี	1	/uploads/students/default.png	\N	ชาย	กำลังศึกษา	อนันต์ แสนดี	0994498154
14	6502006	อนันต์	ยิ่งรวย	$2b$10$Qr9OuIzNxUAg0w.sEvNDGuJVbhCBk1nHXzxB4i7MDImi/XfP9D7Uq	ม.1	2	2026-02-03 08:35:27.460128	2012-12-22	0914817615	นครปฐม	2	/uploads/students/default.png	\N	หญิง	กำลังศึกษา	สมหญิง รักลูก	0811109665
13	6502005	ธนพล	ยิ่งรวย	$2b$10$5xh7tRlc2msbG0cgJw7aiur.NDcWgPOXLJ4fAq/bUmE0uqylyE2sO	ม.1	2	2026-02-03 08:35:27.460128	2012-12-05	0898809601	นครปฐม	2	/uploads/students/default.png	\N	หญิง	กำลังศึกษา	สมชาย ใจดี	0984596041
5	6501001	เมฆ	ทองดี	$2b$10$Ex/pGhQRJsInIrbDPViP1unSmNesTSkn48SY.k/OpeYLNK2Od/xFe	ม.1	1	2026-02-03 02:07:30.387198	2012-03-09	0812345678	กรุงเทพ	1	/uploads/students/default.png	\N	ชาย	กำลังศึกษา	สมชาย ใจดี	0992146939
204	6503096	รินรดา	วิเศษศรี	$2b$10$kPf/PqdxSHLo9AtV7Sb39ux3qLYldSB5RzpLa0I7AIv8.6q2Wu6Wq	ม.1	2	2026-02-03 08:36:24.970647	2012-12-17	0926222438	กรุงเทพมหานคร	2	/uploads/students/default.png	\N	หญิง	กำลังศึกษา	วิชัย บุญมี	0993671377
16	6502008	วิภา	สะอาด	$2b$10$60yRNMLiW3QXa9mmeXTvbe.oTUHygGlwtP1dh3rsEAk93s/ydaKOG	ม.1	2	2026-02-03 08:35:27.460128	2012-12-02	0932757789	สมุทรปราการ	2	/uploads/students/default.png	\N	ชาย	กำลังศึกษา	สมหญิง รักลูก	0811931741
201	6503093	ภานุพงศ์	แสงทอง	$2b$10$E91nax6cQMGa4CJj9qDGNOa5sBR/pZ43PCSVykonZVFJ0K3a53vUa	ม.1	3	2026-02-03 08:36:24.970647	2012-04-05	0932560871	สมุทรปราการ	3	/uploads/students/default.png	\N	ชาย	กำลังศึกษา	วิชัย บุญมี	0966934794
206	6503098	พงศธร	รัตนวงค์	$2b$10$Dizh0sUgFmFzBoKqULfYzekXmHJ4gtM3uyKGg1squY.0sRIuW/bz.	ม.2	2	2026-02-03 08:36:24.970647	2010-12-31	0887744965	นนทบุรี	2	/uploads/students/default.png	\N	ชาย	กำลังศึกษา	อนันต์ แสนดี	0817860838
200	6503092	กัญญา	ตั้งมั่น	$2b$10$pDCdWWOiLmakz/QLSshXKeYl5pzzhUOoEpVAUxqM8CUcvwdYLyK92	ม.3	1	2026-02-03 08:36:24.970647	2010-08-22	0940290097	นครปฐม	1	/uploads/students/default.png	\N	ชาย	กำลังศึกษา	สมชาย ใจดี	0874658456
203	6503095	อัครพล	แสงทอง	$2b$10$z5StAfNeWmJyOvmAUGDgx.YrhxPX4rDJ3lljXlgZ.WFWyCQBL./Tq	ม.3	3	2026-02-03 08:36:24.970647	2010-09-13	0860155902	กรุงเทพมหานคร	3	/uploads/students/default.png	\N	หญิง	กำลังศึกษา	สมหญิง รักลูก	0949429648
15	6502007	พรรัตน์	ทองดี	$2b$10$HefGWmZSUUtu1ssBnvG9/eQaeBGUqAdnydtqTrubQNuLkEk5C6bNa	ม.1	2	2026-02-03 08:35:27.460128	2012-04-02	0927993510	นครปฐม	2	/uploads/students/default.png	\N	ชาย	กำลังศึกษา	วิชัย บุญมี	0915978970
6	S002	นิรันดร์	สดใส	$2b$10$IQ64.RA2dC1fDPFmxpxK1u4Tpjm8umh5LjRmBMLhvLp4lATu68qHi	ม.1	1	2026-02-03 02:07:30.387198	2012-03-01	0822222222	นนทบุรี	1	/uploads/students/default.png	\N	หญิง	กำลังศึกษา	สมหญิง รักลูก	0925344990
31	6502023	จิราภรณ์	ใจดี	$2b$10$08E86ywRm01jb0FLS.pip.TS0M9rCMNl24SU0HKFSvBqTDPJXGx6	ม.1	3	2026-02-03 08:35:27.460128	2012-01-08	0844396064	นนทบุรี	3	/uploads/students/default.png	เด็กชาย	ชาย	กำลังศึกษา	สมชาย ใจดี	0810856616
18	6502010	สมชาย	รักเรียน	$2b$10$aPOaAYw24Td/wwWV8k3AN.3w0/Xjz/WmMBWyjxzA.MZcKwx/Ha2se	ม.1	2	2026-02-03 08:35:27.460128	2012-10-27	0942186583	นครปฐม	2	/uploads/students/default.png	\N	ชาย	กำลังศึกษา	สุภาพร ศรีสุข	0910878473
19	6502011	วิภา	ทองดี	$2b$10$tpp5ofo7NzPEA/FZ3dUkKeosHyhhoRqKmFeT.lRU3Y2Lf0FFbBWGG	ม.1	2	2026-02-03 08:35:27.460128	2012-07-08	0823083889	นครปฐม	2	/uploads/students/default.png	\N	ชาย	กำลังศึกษา	สมหญิง รักลูก	0920064878
20	6502012	เบญจมาศ	มั่งคั่ง	$2b$10$fJXzCO8lsT0.OLrAaVGBl.zBEMay3zyA/6kzQ7Yfp0yoUnLiAZFRW	ม.1	2	2026-02-03 08:35:27.460128	2012-08-11	0921130447	นนทบุรี	2	/uploads/students/default.png	\N	ชาย	กำลังศึกษา	สมชาย ใจดี	0849401995
21	6502013	พรพิมล	มั่งคั่ง	$2b$10$Gh6io76DDuJk5pPjej6NH.I5G9Rp7XJfZD/CH0Hw9Q9dkgfVCJAWC	ม.1	2	2026-02-03 08:35:27.460128	2012-06-15	0968932072	ปทุมธานี	2	/uploads/students/default.png	\N	ชาย	กำลังศึกษา	สมหญิง รักลูก	0873017457
23	6502015	เบญจมาศ	คงกะพัน	$2b$10$i1jI.e3H5t1p14pVrS/CjOtUi7DZPjZeTzZTp5ULvDQfqczQEJ7hG	ม.1	3	2026-02-03 08:35:27.460128	2012-02-05	0881832893	นครปฐม	3	/uploads/students/default.png	\N	หญิง	กำลังศึกษา	สุภาพร ศรีสุข	0978013065
34	6502026	เบญจมาศ	ยิ่งรวย	$2b$10$.P/ymZOy6sTwzMe/9BZksO.ifcP3rWHnhb7C.mJb1w46IOlzciBTu	ม.2	1	2026-02-03 08:35:27.460128	2011-04-09	0988189524	ปทุมธานี	1	/uploads/students/default.png	\N	หญิง	กำลังศึกษา	สมหญิง รักลูก	0800115499
22	6502014	สมชาย	รักเรียน	$2b$10$2rXlAjJSF2.H0JdoqXA3eegIrqy.NLVBMw6bk8pNzFse6uxwUg/He	ม.1	2	2026-02-03 08:35:27.460128	2012-06-28	0815487886	กรุงเทพมหานคร	2	/uploads/students/default.png	\N	หญิง	กำลังศึกษา	สมหญิง รักลูก	0853823097
24	6502016	วิภา	ทองดี	$2b$10$YIlyrKXDfq3fqF9lmjOWxOnumrBzVleoxxLoFfq3WMzfWIouaLB7K	ม.1	3	2026-02-03 08:35:27.460128	2012-02-25	0941095614	สมุทรปราการ	3	/uploads/students/default.png	\N	หญิง	กำลังศึกษา	วิชัย บุญมี	0931027157
26	6502018	ธนพล	ขยันยิ่ง	$2b$10$tSWwcK4Nh.TKgn027rtCdOQgugT/UwKjAKea9Ik6mnnUbZNnD9ICm	ม.1	3	2026-02-03 08:35:27.460128	2012-11-02	0805362308	นครปฐม	3	/uploads/students/default.png	\N	ชาย	กำลังศึกษา	สมหญิง รักลูก	0961740896
25	6502017	จิราภรณ์	ใจดี	$2b$10$PMqIllGBGzx7Ua9k7RS5E.BCPu3Xl5qRLSMjGpW4N8eRoKspkfsLG	ม.1	3	2026-02-03 08:35:27.460128	2012-12-04	0894917729	กรุงเทพมหานคร	3	/uploads/students/default.png	\N	ชาย	กำลังศึกษา	สมหญิง รักลูก	0870007608
27	6502019	ธนพล	ทองดี	$2b$10$dSs4Eic5Vaf/4IhFuB1/WeV2Nk58OzkrvwLmrzq5ABCeEuEmVquBq	ม.1	3	2026-02-03 08:35:27.460128	2012-04-20	0830602319	ปทุมธานี	3	/uploads/students/default.png	\N	ชาย	กำลังศึกษา	สมหญิง รักลูก	0940832528
29	6502021	ธนพล	มั่งคั่ง	$2b$10$fTzd2Pfby97rgrUYzjNTA.NcykXcfCHpJZeMCZYN/q8zjHIuXn29W	ม.1	3	2026-02-03 08:35:27.460128	2012-01-11	0875535294	กรุงเทพมหานคร	3	/uploads/students/default.png	\N	ชาย	กำลังศึกษา	สุภาพร ศรีสุข	0910237547
28	6502020	ณัฐพล	พูนผล	$2b$10$zGEDDAc9DtT.nB2f2D34Begf5BTWfbGn0RbkxA9OYjj7EXnPbRvHy	ม.1	3	2026-02-03 08:35:27.460128	2012-06-04	0842821327	สมุทรปราการ	3	/uploads/students/default.png	\N	หญิง	กำลังศึกษา	สมชาย ใจดี	0994123897
30	6502022	จิราภรณ์	ขยันยิ่ง	$2b$10$JS6MxdSSkN4vir5q6isHU.Hs8bOZTAdGXC3JgZ6VIF3ZEKSEAXcmK	ม.1	3	2026-02-03 08:35:27.460128	2012-02-27	0958454449	นนทบุรี	3	/uploads/students/default.png	\N	หญิง	กำลังศึกษา	สมชาย ใจดี	0855400520
32	6502024	สมชาย	พูนผล	$2b$10$orjri/zKNHV34Gvewnbefue8TyCZIopQ9rRtBKQDTyxYXJnXTBuYC	ม.1	3	2026-02-03 08:35:27.460128	2012-04-14	0896158155	สมุทรปราการ	3	/uploads/students/default.png	\N	ชาย	กำลังศึกษา	อนันต์ แสนดี	0945910806
37	6502029	วิภา	มั่งคั่ง	$2b$10$JKqmuQhoCCr8SG/pAolTmOjxwsByC2WFNm4Fl1LmAQ2NVUH4CZnE.	ม.2	1	2026-02-03 08:35:27.460128	2011-08-10	0924446678	ปทุมธานี	1	/uploads/students/default.png	\N	ชาย	กำลังศึกษา	อนันต์ แสนดี	0853312415
33	6502025	จิราภรณ์	ทองดี	$2b$10$knYxDzOQzHEi9SQXd5ialeEF0ZPqFRDMfAsRfuBtVIuk/xujNFUEy	ม.2	1	2026-02-03 08:35:27.460128	2011-10-10	0963972381	สมุทรปราการ	1	/uploads/students/default.png	\N	หญิง	กำลังศึกษา	สมชาย ใจดี	0828889687
36	6502028	เบญญา	พูนผล	$2b$10$4WxKWinxzMtOOEmdbf1pculYLC98n/sGKgwMjoB5fOFsFqmtJPA/q	ม.2	1	2026-02-03 08:35:27.460128	2011-12-21	0958082207	นครปฐม	1	/uploads/students/default.png	\N	ชาย	กำลังศึกษา	สมหญิง รักลูก	0806976851
39	6502031	สมชาย	คงกะพัน	$2b$10$gDScRQ9433so2xFLTdVHUug8kXpa4gToqHRFAnT3vdk5tO7pkmIl.	ม.2	1	2026-02-03 08:35:27.460128	2011-11-11	0827297341	ปทุมธานี	1	/uploads/students/default.png	\N	ชาย	กำลังศึกษา	วิชัย บุญมี	0811574315
38	6502030	ธนพล	พูนผล	$2b$10$lwBOBL/T97UJpw8CaKgL7.IqcnalVQ3e3EdQEZDr1jcZteIVL1GtS	ม.2	1	2026-02-03 08:35:27.460128	2011-06-14	0955739529	ปทุมธานี	1	/uploads/students/default.png	\N	ชาย	กำลังศึกษา	อนันต์ แสนดี	0985410890
35	6502027	เบญจรัตน์	ยิ่งสวย	$2b$10$DvJjyFS5CSWm./4CfI2bfO7UH/MyJe6Ndx9QAEbX7QEx8y.Qi9YXe	ม.2	1	2026-02-03 08:35:27.460128	2011-06-13	0833814841	สมุทรปราการ	1	/uploads/students/default.png	\N	หญิง	กำลังศึกษา	วิชัย บุญมี	0878308085
59	6502051	ศิริ	คงกะพัน	$2b$10$08E86ywRm01jb0FLS.pip.TS0M9rCMNl24SU0HKFSvBqTDPJXGx6	ม.2	3	2026-02-03 08:35:27.460128	2011-11-12	0805990955	ปทุมธานี	3	/uploads/students/default.png	เด็กชาย	ชาย	กำลังศึกษา	วิชัย บุญมี	0937907278
40	6502032	เบญจมาศ	มั่งคั่ง	$2b$10$Wb8FuxenzOVTNZS/cmZTUem7Dxf4EXhSvi93FIL4lEqbttD4BWtIW	ม.2	1	2026-02-03 08:35:27.460128	2011-01-24	0872473085	สมุทรปราการ	1	/uploads/students/default.png	\N	ชาย	กำลังศึกษา	สมหญิง รักลูก	0854195576
41	6502033	ศิริ	ทองดี	$2b$10$JpxRSi0/DEG1U6xZhtFqR.cdIjTuRqBlHJLy6zUPF3EH/pP0kwPii	ม.2	1	2026-02-03 08:35:27.460128	2011-10-28	0825088706	นนทบุรี	1	/uploads/students/default.png	\N	หญิง	กำลังศึกษา	สมชาย ใจดี	0840100388
43	6502035	เบญจมาศ	พูนผล	$2b$10$EyLQ.HuZx0qyqyh50iOD3.ofHkHV47NnA/i85RlXpVTdZkF2lX7Ri	ม.2	2	2026-02-03 08:35:27.460128	2011-05-27	0926823822	กรุงเทพมหานคร	2	/uploads/students/default.png	\N	หญิง	กำลังศึกษา	อนันต์ แสนดี	0808522858
44	6502036	จิราภรณ์	รักเรียน	$2b$10$9p7ihORQcX0Vi09zXmZn0eMsA.9VcITAsBvR1ZH9Szgc/Zv11l1cy	ม.2	2	2026-02-03 08:35:27.460128	2011-06-28	0812157187	นนทบุรี	2	/uploads/students/default.png	\N	ชาย	กำลังศึกษา	วิชัย บุญมี	0839257160
45	6502037	สมชาย	มั่งคั่ง	$2b$10$GDfJ8Z50d.clhLMxUoF8M.sZTp.wbhBfrz6bBEt3JAefJGM0BbYG.	ม.2	2	2026-02-03 08:35:27.460128	2011-09-16	0898266259	ปทุมธานี	2	/uploads/students/default.png	\N	ชาย	กำลังศึกษา	วิชัย บุญมี	0882387285
46	6502038	สมชาย	สะอาด	$2b$10$OK9Gdiy.w1v5BN15B4izV.UPEwAhTZgDmTg2EnFd6fHFKBYYjdgsK	ม.2	2	2026-02-03 08:35:27.460128	2011-02-17	0891860958	นครปฐม	2	/uploads/students/default.png	\N	หญิง	กำลังศึกษา	สมหญิง รักลูก	0947261565
48	6502040	ธนพล	ยิ่งรวย	$2b$10$PTwS2F.1sokOwwJLKFx.aucyplyOpfnQ5EUChgMq6R4uIL8LgH10S	ม.2	2	2026-02-03 08:35:27.460128	2011-12-10	0968748592	ปทุมธานี	2	/uploads/students/default.png	\N	ชาย	กำลังศึกษา	อนันต์ แสนดี	0832341121
47	6502039	กิตติ	มั่งคั่ง	$2b$10$8.hGTJGZY5WFBb25BiXB9ex.UltDhO5Q93wGMAxK7nLiMfA7ztYdC	ม.2	2	2026-02-03 08:35:27.460128	2011-07-04	0891110044	สมุทรปราการ	2	/uploads/students/default.png	\N	ชาย	กำลังศึกษา	สุภาพร ศรีสุข	0806810196
50	6502042	ศิริ	พูนผล	$2b$10$.FIX/3qlXTCGpmn4yXw85uTWHe4NhJ.MJDwgEBcbhfYRF1z.zm6hy	ม.2	2	2026-02-03 08:35:27.460128	2011-04-30	0941450261	ปทุมธานี	2	/uploads/students/default.png	\N	หญิง	กำลังศึกษา	สมหญิง รักลูก	0987489746
49	6502041	อนันต์	ศรีสุข	$2b$10$HueLwjyFT/AL255tFrLKIOqh9Hx0Qf5k6esvPOliFMFchMiu/rKLC	ม.2	2	2026-02-03 08:35:27.460128	2011-04-02	0921917748	นครปฐม	2	/uploads/students/default.png	\N	หญิง	กำลังศึกษา	สมชาย ใจดี	0885747854
51	6502043	จิราภรณ์	มั่งคั่ง	$2b$10$apE28HKeyR4vi4WQJF1fQOCbFp.K4PxGNwmeQgyw8vuW3kEVbapba	ม.2	2	2026-02-03 08:35:27.460128	2011-10-09	0846468035	ปทุมธานี	2	/uploads/students/default.png	\N	ชาย	กำลังศึกษา	สมชาย ใจดี	0918359752
52	6502044	จิราภรณ์	คงกะพัน	$2b$10$xazFEYWQHwpmomfVYhJjkeqiC1eXce2h25STTGKl9T1ccqWpktFzS	ม.2	2	2026-02-03 08:35:27.460128	2011-12-21	0999501147	ปทุมธานี	2	/uploads/students/default.png	\N	ชาย	กำลังศึกษา	สมชาย ใจดี	0937924074
53	6502045	ศิริ	พูนผล	$2b$10$IlRjQg2JxaVdKuMKBbBUK.B1BPyvLoL67l3z8Y03buO4PC2kFpexW	ม.2	3	2026-02-03 08:35:27.460128	2011-10-16	0905070664	กรุงเทพมหานคร	3	/uploads/students/default.png	\N	หญิง	กำลังศึกษา	วิชัย บุญมี	0824909906
54	6502046	วิภา	พูนผล	$2b$10$ThDAuNgkJlyvnvE45F54jewfQ.2XrRrXCvYr.EyO5lGgRsr0xpm2W	ม.2	3	2026-02-03 08:35:27.460128	2011-06-24	0880510333	สมุทรปราการ	3	/uploads/students/default.png	\N	ชาย	กำลังศึกษา	สมชาย ใจดี	0849582628
57	6502049	จิราภรณ์	สะอาด	$2b$10$scOzPMaRLIHo3CvzaGFBaOr.kWUkixVRS2PnACrdlWB2lIMtTb3da	ม.2	3	2026-02-03 08:35:27.460128	2011-01-27	0899901687	ปทุมธานี	3	/uploads/students/default.png	\N	หญิง	กำลังศึกษา	อนันต์ แสนดี	0995151072
55	6502047	พรพิมล	พูนผล	$2b$10$F1rj1Ny5QT3hb.5RLfMoUueXB1UrMRctglqxdROWjpHEtmrsZS5pS	ม.2	3	2026-02-03 08:35:27.460128	2011-05-29	0984055011	สมุทรปราการ	3	/uploads/students/default.png	\N	หญิง	กำลังศึกษา	วิชัย บุญมี	0894986355
56	6502048	อนันต์	ขยันยิ่ง	$2b$10$eUzldxOvwDEkNlHTxe1hAu6303f1YB0KV71h5uhtTwodsJaDvg7/i	ม.2	3	2026-02-03 08:35:27.460128	2011-07-29	0883705737	กรุงเทพมหานคร	3	/uploads/students/default.png	\N	หญิง	กำลังศึกษา	สุภาพร ศรีสุข	0846289713
58	6502050	อนันต์	มั่งคั่ง	$2b$10$jMGc21T47NkRze3nOkrxQObd2pqQANZg9gZ6n495CmV.7Ud/zovb.	ม.2	3	2026-02-03 08:35:27.460128	2011-12-25	0919119810	สมุทรปราการ	3	/uploads/students/default.png	\N	ชาย	กำลังศึกษา	อนันต์ แสนดี	0843035175
61	6502053	สมชาย	ทองดี	$2b$10$P9Bx9vWi8lfxR3rawe0c6e/QWVqJDci021RF80lAg9I7zwjOaEZby	ม.2	3	2026-02-03 08:35:27.460128	2011-01-05	0898661302	นครปฐม	3	/uploads/students/default.png	\N	ชาย	กำลังศึกษา	วิชัย บุญมี	0978943406
60	6502052	กิตติ	พูนผล	$2b$10$QABHgRetJC2zLXUniq/3SefsSYX5nSg/0aaLqHdqu2v7AwsOmxgLG	ม.2	3	2026-02-03 08:35:27.460128	2011-09-13	0940593282	นนทบุรี	3	/uploads/students/default.png	\N	ชาย	กำลังศึกษา	อนันต์ แสนดี	0875701951
42	6502034	นารีรัตน์	รักเรียน	$2b$10$DVkrT1psgeSHiJCsnBwNQ.FmvfO9M6xr3Y4DfkOx8Y9djEmh7gW0K	ม.2	1	2026-02-03 08:35:27.460128	2011-02-06	0967163576	นครปฐม	1	/uploads/students/default.png	\N	ชาย	กำลังศึกษา	สมชาย ใจดี	0841675289
63	6502055	กิตติ	ใจดี	$2b$10$ELC2eKZnn/rWBoLd0sBRwOKKNuFrcRx7.TnCRFKUZSYZNaTkpO/Ra	ม.3	1	2026-02-03 08:35:27.460128	2010-02-19	0875721147	นนทบุรี	1	/uploads/students/default.png	\N	หญิง	กำลังศึกษา	อนันต์ แสนดี	0985010154
64	6502056	ศิริ	มั่งคั่ง	$2b$10$w6hm8arKv7No0GLF2MLtrumtFrIPGN/2niKW8ePrkxIZy4pg7e.xi	ม.3	1	2026-02-03 08:35:27.460128	2010-12-31	0804926074	กรุงเทพมหานคร	1	/uploads/students/default.png	\N	หญิง	กำลังศึกษา	วิชัย บุญมี	0921957663
65	6502057	ศิริ	ขยันยิ่ง	$2b$10$n6rU5Llo5jErmsapCAPue..VVK5HtVjzl15nZUDjpiX6.VlMI1OSi	ม.3	1	2026-02-03 08:35:27.460128	2010-03-16	0891645555	กรุงเทพมหานคร	1	/uploads/students/default.png	\N	ชาย	กำลังศึกษา	สุภาพร ศรีสุข	0999024694
68	6502060	พรพิมล	คงกะพัน	$2b$10$otAaPW/zvFC8a89pyK2USOLeuKY4Ls30TTEJe/PmifN9qeeSGCLau	ม.3	1	2026-02-03 08:35:27.460128	2010-09-29	0955800625	นนทบุรี	1	/uploads/students/default.png	\N	หญิง	กำลังศึกษา	อนันต์ แสนดี	0840079544
67	6502059	ธนพล	ใจดี	$2b$10$ez5FtRaupYbCegkVoTmk8umVA2c01mNRDymZkpZlupdk5MS9pIkX.	ม.3	1	2026-02-03 08:35:27.460128	2010-05-06	0913262069	สมุทรปราการ	1	/uploads/students/default.png	\N	หญิง	กำลังศึกษา	อนันต์ แสนดี	0917604986
66	6502058	จิราภรณ์	รักเรียน	$2b$10$6gh3kDT4QkEaf3C4ddf9xufqeGEjUflma1wTbRAHOmfvve/XKrz1.	ม.3	1	2026-02-03 08:35:27.460128	2010-01-19	0969052449	นนทบุรี	1	/uploads/students/default.png	นาย	ชาย	กำลังศึกษา	วิชัย บุญมี	0980175505
71	6502063	ณัฐพล	ขยันยิ่ง	$2b$10$omXYCuUZSVM.nG7rhK069upzh/k5BxsyFSTQaAieeSMftjeV8RkoC	ม.3	1	2026-02-03 08:35:27.460128	2010-05-15	0931748115	สมุทรปราการ	1	/uploads/students/default.png	\N	หญิง	กำลังศึกษา	สมชาย ใจดี	0884388212
69	6502061	วิภา	ทองดี	$2b$10$TK.3FtUw4MjAWRpa94P.veXnkNEuiHJFd1lvmRudSZ0uzX4.k5LbK	ม.3	1	2026-02-03 08:35:27.460128	2010-04-23	0855956383	กรุงเทพมหานคร	1	/uploads/students/default.png	\N	ชาย	กำลังศึกษา	อนันต์ แสนดี	0814690544
72	6502064	วิภา	สะอาด	$2b$10$QaO4HvjdWRooDpyd.PvUz.rf9DphaeLsV1qWTcQyIRKzpPGQLzqF2	ม.3	1	2026-02-03 08:35:27.460128	2010-05-01	0955882125	นครปฐม	1	/uploads/students/default.png	\N	หญิง	กำลังศึกษา	สุภาพร ศรีสุข	0816854787
73	6502065	วิภา	ทองดี	$2b$10$OVpcv7z74w/NQeAJGnKK0eodR/GIQhQQNpknRFlTGsZTvSXC9r2C2	ม.3	2	2026-02-03 08:35:27.460128	2010-12-26	0983211173	นครปฐม	2	/uploads/students/default.png	\N	หญิง	กำลังศึกษา	สุภาพร ศรีสุข	0909186624
74	6502066	วิภา	พูนผล	$2b$10$ZnqrOHkQv7K9kxhOUebi.usdlU6Wyaaw/Q0ygurALxodOFbB4JTU6	ม.3	2	2026-02-03 08:35:27.460128	2010-05-11	0812538630	สมุทรปราการ	2	/uploads/students/default.png	\N	หญิง	กำลังศึกษา	สมหญิง รักลูก	0898920787
76	6502068	พรพิมล	คงกะพัน	$2b$10$UF58i7GEgWgYd4SswpECjeCcQTsuQL7rDilL/j/RaIc8djIEfvpey	ม.3	2	2026-02-03 08:35:27.460128	2010-08-17	0893941263	นนทบุรี	2	/uploads/students/default.png	\N	ชาย	กำลังศึกษา	วิชัย บุญมี	0883258834
75	6502067	อนันต์	ศรีสุข	$2b$10$5L7BNq1zwkblAyrGu1rPBOI16j6UC5Fxpl3hwk8q35R3NRpF9B.c2	ม.3	2	2026-02-03 08:35:27.460128	2010-03-07	0961183791	สมุทรปราการ	2	/uploads/students/default.png	\N	ชาย	กำลังศึกษา	อนันต์ แสนดี	0865758888
78	6502070	วิภา	มั่งคั่ง	$2b$10$KwMjdid/Mspr8jvPe.AJ4OFq.UbQuWgWoCOxrnburSeXTG3x2qswa	ม.3	2	2026-02-03 08:35:27.460128	2010-08-24	0818152682	นครปฐม	2	/uploads/students/default.png	\N	ชาย	กำลังศึกษา	วิชัย บุญมี	0829028993
77	6502069	กิตติ	ทองดี	$2b$10$9KPg8bC.N4zW8twst8bn6Oor7g4D7Mnzp8qgVNaHkXdtcDhK9s6uK	ม.3	2	2026-02-03 08:35:27.460128	2010-01-28	0803594482	นครปฐม	2	/uploads/students/default.png	นาย	ชาย	กำลังศึกษา	สมชาย ใจดี	0911666477
79	6502071	ธนพล	ขยันยิ่ง	$2b$10$gXUpjxZN7eS7uUEnukMc5uMEAw.ZzEUcHTZmlxynBUqv4hKS2W7za	ม.3	2	2026-02-03 08:35:27.460128	2010-09-01	0931913098	กรุงเทพมหานคร	2	/uploads/students/default.png	\N	หญิง	กำลังศึกษา	สุภาพร ศรีสุข	0885689820
81	6502073	สมชาย	คงกะพัน	$2b$10$U.4lSIXt/WYtB9rsAhveJuLSbuicl9aVid9vr3Yyb/MTNlYHls1Ry	ม.3	2	2026-02-03 08:35:27.460128	2010-12-03	0881767689	กรุงเทพมหานคร	2	/uploads/students/default.png	\N	หญิง	กำลังศึกษา	สมหญิง รักลูก	0879107835
82	6502074	จิราภรณ์	ขยันยิ่ง	$2b$10$ibhnZOZaoGXFQvHK8KGuBOwmTPokHBPnQ2w6esQGb4mw7QL0cbvf6	ม.3	2	2026-02-03 08:35:27.460128	2010-09-16	0890495486	ปทุมธานี	2	/uploads/students/default.png	\N	หญิง	กำลังศึกษา	สมหญิง รักลูก	0924631946
83	6502075	สมชาย	สะอาด	$2b$10$VwansnYzz/F1fi5wOhaRWu.qHuF2xh.NRxnECiqZ2B5hnYrYtYEq6	ม.3	3	2026-02-03 08:35:27.460128	2010-01-17	0895567118	กรุงเทพมหานคร	3	/uploads/students/default.png	นาย	ชาย	กำลังศึกษา	สุภาพร ศรีสุข	0951223631
84	6502076	วิภา	รักเรียน	$2b$10$MxR.ivE.StrOdf5TD9.yTOSqudvyUkdgK7aU9Poj4Si2FxMkUhCSu	ม.3	3	2026-02-03 08:35:27.460128	2010-09-18	0967750403	สมุทรปราการ	3	/uploads/students/default.png	\N	ชาย	กำลังศึกษา	วิชัย บุญมี	0853565511
70	6502062	ธนพล	คงกะพัน	$2b$10$EfENoGCuGVj0dSRT4O64uO5dT01vpUyGbktIb5O.m5Y3GGMB8pw3K	ม.3	1	2026-02-03 08:35:27.460128	2010-09-08	0964919680	สมุทรปราการ	1	/uploads/students/default.png	\N	ชาย	กำลังศึกษา	สุภาพร ศรีสุข	0973029131
80	6502072	จิราพันธ์	คงกะพัน	$2b$10$/lYdfIF8PZtPsH5cccDhp.PFxdrq9htjmKfroUNfozwtiEGhp/Fzu	ม.3	2	2026-02-03 08:35:27.460128	2010-09-12	0877990986	ปทุมธานี	2	/uploads/students/default.png	\N	หญิง	กำลังศึกษา	วิชัย บุญมี	0912835759
187	6503079	ธนกฤต	รัตนวงค์	$2b$10$kYl.iaZrjgJ8dYaH9/zl4OWNmtmkmz1EsW8nc5ouTlTZ.dw/kM9pa	ม.3	2	2026-02-03 08:36:24.970647	2010-10-13	0952662771	กรุงเทพมหานคร	2	/uploads/students/default.png	\N	หญิง	กำลังศึกษา	สมหญิง รักลูก	0991294434
97	6502089	ศิริ	ยิ่งรวย	$2b$10$NyIwb26VH1yC/4grGt05UODmLm3luCg115o9gLrdMtbQDuElAI6Ye	ม.4	1	2026-02-03 08:35:27.460128	2009-06-14	0938363435	สมุทรปราการ	1	/uploads/students/default.png	นาย	ชาย	กำลังศึกษา	อนันต์ แสนดี	0867440010
185	6503077	ภานุพงศ์	สิริวัฒนา	$2b$10$08E86ywRm01jb0FLS.pip.TS0M9rCMNl24SU0HKFSvBqTDPJXGx6	ม.2	4	2026-02-03 08:36:24.970647	2011-03-07	0805679854	ปทุมธานี	4	/uploads/students/default.png	เด็กหญิง	หญิง	กำลังศึกษา	สมหญิง รักลูก	0919366258
184	6503076	มณีรัตน์	แสงทอง	$2b$10$deBR1h/3i9zQYAUeJJCZhOHoyhg70BEb4kUaHnjGGYuQJCZNO6tt.	ม.3	3	2026-02-03 08:36:24.970647	2010-03-04	0935609699	กรุงเทพมหานคร	3	/uploads/students/default.png	\N	หญิง	กำลังศึกษา	สุภาพร ศรีสุข	0833005556
95	6502087	วิภา	ใจดี	$2b$10$P2xEgcvNG0mRy3StRCN7YOMhtDqhkYc3Hh.oTk30BXwKVmHUZgYn6	ม.4	1	2026-02-03 08:35:27.460128	2009-10-22	0875415184	ปทุมธานี	1	/uploads/students/default.png	นาย	ชาย	กำลังศึกษา	อนันต์ แสนดี	0925490064
188	6503080	กัญญา	รุ่งเรือง	$2b$10$08E86ywRm01jb0FLS.pip.TS0M9rCMNl24SU0HKFSvBqTDPJXGx6	ม.3	5	2026-02-03 08:36:24.970647	2010-10-13	0993805460	นนทบุรี	5	/uploads/students/default.png	เด็กชาย	ชาย	กำลังศึกษา	สมชาย ใจดี	0910724021
189	6503081	ธนกฤต	รัตนวงค์	$2b$10$08E86ywRm01jb0FLS.pip.TS0M9rCMNl24SU0HKFSvBqTDPJXGx6	ม.2	5	2026-02-03 08:36:24.970647	2011-05-14	0852723078	กรุงเทพมหานคร	5	/uploads/students/default.png	เด็กหญิง	หญิง	กำลังศึกษา	สุภาพร ศรีสุข	0892541091
93	6502085	สมหวัง	ทองดี	$2b$10$PLkQ2plbq6vDm.94ch2vn.S/1ByRuOJyVwpYgMYWrXEE./ry6qjdy	ม.4	1	2026-02-03 08:35:27.460128	2009-02-21	0809147139	สมุทรปราการ	1	/uploads/students/default.png	นาย	ชาย	กำลังศึกษา	อนันต์ แสนดี	0931597244
183	6503075	อัครพล	บุญรักษา	$2b$10$1rX4GR0ieKs8m5zng5nZMeyr.QdAY6zWD9..cftq28PdS9uBGVJPa	ม.2	1	2026-02-03 08:36:24.970647	2011-08-17	0882941106	กรุงเทพมหานคร	1	/uploads/students/default.png	\N	หญิง	กำลังศึกษา	อนันต์ แสนดี	0813966595
186	6503078	ภานุพงศ์	เจริญสุข	$2b$10$vlwKk89xu0GaNXt5lQi9yubjICQ/RGnntjBgUch.yTQM8NJjUcB8W	ม.3	2	2026-02-03 08:36:24.970647	2010-02-11	0888525666	กรุงเทพมหานคร	2	/uploads/students/default.png	\N	ชาย	กำลังศึกษา	สุภาพร ศรีสุข	0806827075
2	6501002	น้ำฝน	สดใส	$2b$10$zwQbJYuKthMUiQRDHdqQZugLu8k1tRBIFD/iB3iLmNC7/7EHWTDLS	ม.1	1	2026-02-02 21:22:53.275157	2012-09-07	0934461941	กรุงเทพมหานคร	1	/uploads/student_2_1770184881578.jpg	\N	ชาย	กำลังศึกษา	สุภาพร ศรีสุข	0984831513
94	6502086	สมชาย	พูนผล	$2b$10$vQzDO7MIdjxeEW15ci68r.Rf9..tyV.6epf.7chNdDic1Cw/aXOfG	ม.4	1	2026-02-03 08:35:27.460128	2009-03-21	0885810323	กรุงเทพมหานคร	1	/uploads/students/default.png	นาย	ชาย	กำลังศึกษา	สมหญิง รักลูก	0958847910
102	6502094	พรพิมล	รักเรียน	$2b$10$SYdwPIcT6CwzHVv9FwK5SO0mEA0KU2JNS3SjZ3kmphOesMBYbuDSG	ม.4	1	2026-02-03 08:35:27.460128	2009-02-08	0859033252	กรุงเทพมหานคร	1	/uploads/students/default.png	นางสาว	หญิง	กำลังศึกษา	สมหญิง รักลูก	0904741011
96	6502088	วิภา	ทองดี	$2b$10$k6A6pTpZNSLbNSDzOGxLZ.J8MvlAIXpQ8iE9Hrp8XT/bswuYPKZBO	ม.4	1	2026-02-03 08:35:27.460128	2009-06-11	0978163446	สมุทรปราการ	1	/uploads/students/default.png	นาย	ชาย	กำลังศึกษา	สุภาพร ศรีสุข	0862809071
98	6502090	ณัฐพล	คงกะพัน	$2b$10$3tcD1awaP1LGK7K.Svq6ReB4WrCXOmEnk9JHEhNUBmWZvmE.wWUzu	ม.4	1	2026-02-03 08:35:27.460128	2009-01-08	0952160276	นนทบุรี	1	/uploads/students/default.png	นางสาว	หญิง	กำลังศึกษา	วิชัย บุญมี	0985873785
99	6502091	พรพิมล	ทองดี	$2b$10$y0RJzJSc8HmeLk2BQDSW7ehs/f2WCxKiqdyhrjCfseIV8cBmfenXy	ม.4	1	2026-02-03 08:35:27.460128	2009-11-20	0944063010	สมุทรปราการ	1	/uploads/students/default.png	นางสาว	หญิง	กำลังศึกษา	สมชาย ใจดี	0859914191
136	6503028	สมพร	ปัญญาดี	$2b$10$fndGFI.Z0.vt8KIVJaIBpOpSMxrr8x0zaaDG3IAbA5IdHF8mJ3PGi	ม.5	2	2026-02-03 08:36:24.970647	2008-09-01	0937069440	ปทุมธานี	2	/uploads/students/default.png	นาย	ชาย	กำลังศึกษา	อนันต์ แสนดี	0877395369
140	6503032	รินรดารัตน์	ปัญญาดี	$2b$10$TWKCtvevt.eC.maAu/Byn.8/cBLeMcSKfhp6a7sjSSCPnxOcsAKR2	ม.5	2	2026-02-03 08:36:24.970647	2008-12-08	0822851097	สมุทรปราการ	2	/uploads/students/default.png	นางสาว	หญิง	กำลังศึกษา	อนันต์ แสนดี	0821087461
142	6503034	เขมจิรา	พาณิชย์	$2b$10$pQ6d46qjtLsYlbbDbzXLee9lAxohjO1RSqJq6Vpo48YXMOEesyzS2	ม.5	2	2026-02-03 08:36:24.970647	2008-11-12	0961478246	นครปฐม	2	/uploads/students/default.png	นาย	ชาย	กำลังศึกษา	สมชาย ใจดี	0800235333
3	6501003	ปาล์ม	เพชรดี	$2b$10$19Auce2oMLrJWgAvaGZf1eNtOblNl6gKdb3x2MdYPFbVHErm1qNF2	ม.1	1	2026-02-02 21:22:53.275157	2012-01-17	0822640341	กรุงเทพมหานคร	1	/uploads/students/default.png	\N	หญิง	กำลังศึกษา	อนันต์ แสนดี	0806234861
8	6501005	ไชยพศ	โสดโปรดจีบ	$2b$10$CrZsYtvNM.POARouqBwGM.xwACYRYBC8tIUgU.L4ya7ifZrz3BMmm	ม.2	1	2026-02-11 00:59:40.075654	2012-03-19	0942224020	พิจิตร	1	/uploads/students/default.png	\N	ชาย	กำลังศึกษา	พงศธร โสด	0862026044
126	6503018	พงศธร	ตั้งมั่น	$2b$10$quVG8mnVboZRspMgzAzMNO3Yb8IGASJy9jGxw42Mn9vXSUbP1Jjfe	ม.5	1	2026-02-03 08:36:24.970647	2008-11-22	0960455318	นครปฐม	1	/uploads/students/default.png	นาย	ชาย	กำลังศึกษา	วิชัย บุญมี	0840813313
124	6503016	ชลดา	บุญรักษา	$2b$10$MTDXDjooZDDtH5939BZxCOPdHbx5joHiuPYO5IpfN9XJx3yXW/rLi	ม.5	1	2026-02-03 08:36:24.970647	2008-06-24	0891050126	ปทุมธานี	1	/uploads/students/default.png	นางสาว	หญิง	กำลังศึกษา	สมหญิง รักลูก	0900932251
107	6502099	ธนพล	คงกะพัน	$2b$10$uPxqCK9GwsdMbHwyFwWB.eRAr0GP9oXCV5phGzigCOn3aOb9.cCP6	ม.4	2	2026-02-03 08:35:27.460128	2009-05-17	0828563752	นครปฐม	2	/uploads/students/default.png	นางสาว	หญิง	กำลังศึกษา	วิชัย บุญมี	0909961912
123	6503015	กัญญา	รัตนวงค์	$2b$10$eEC0wwrMuskoKRme8SUjvO1tek484WgkmtshgCWhJgjDyvwyYdHwS	ม.5	1	2026-02-03 08:36:24.970647	2008-07-25	0838768425	นนทบุรี	1	/uploads/students/default.png	นาย	ชาย	กำลังศึกษา	อนันต์ แสนดี	0987653356
104	6502096	พรพิมล	ขยันยิ่ง	$2b$10$FVdGPUjzjjTMSiQrxRzDSO7xqpLmi1MbqSkiCAktMetgBY31PJ7ha	ม.4	2	2026-02-03 08:35:27.460128	2009-03-03	0802854272	นนทบุรี	2	/uploads/students/default.png	นางสาว	หญิง	กำลังศึกษา	สุภาพร ศรีสุข	0855661682
113	6503005	วีรภัทร	พาณิช	$2b$10$rikkZi7TfVOiB9S4DmSfMOLh5OvQL/8h/G8N3XOeuweJgVsllkNna	ม.4	3	2026-02-03 08:36:24.970647	2009-11-08	0844813030	ปทุมธานี	3	/uploads/students/default.png	นางสาว	หญิง	กำลังศึกษา	อนันต์ แสนดี	0822463631
105	6502097	ศิริ	ใจดี	$2b$10$MBd7dTtQLI/.2dz5FgWe5etS4OdSq9b2TYOtt9veAPfY89/bes5J6	ม.4	2	2026-02-03 08:35:27.460128	2009-06-22	0928561679	สมุทรปราการ	2	/uploads/students/default.png	นางสาว	หญิง	กำลังศึกษา	อนันต์ แสนดี	0911073466
108	6502100	พรพิมล	ใจดี	$2b$10$TgZY9tklu0fRSay8Yq5q9uuevjlYcVH8.UvJB77pnrhUpX8Gy6oT6	ม.4	2	2026-02-03 08:35:27.460128	2009-06-18	0955339474	สมุทรปราการ	2	/uploads/students/default.png	นาย	ชาย	กำลังศึกษา	สุภาพร ศรีสุข	0921136668
106	6502098	กิตติ	ใจดี	$2b$10$JYen4yLQEaAA2s9laVY/H.gGoh/J8sGkZSs/yuqWrWgURd6z3oIqO	ม.4	2	2026-02-03 08:35:27.460128	2009-04-17	0985031134	นครปฐม	2	/uploads/students/default.png	นางสาว	หญิง	กำลังศึกษา	อนันต์ แสนดี	0938470902
125	6503017	พรพรรณ	ตั้งมั่น	$2b$10$Vi3xPFeSt8s7N6jvsR.jfObrBaN49WqYT34SWlDsVIMlT/9mIu.By	ม.5	1	2026-02-03 08:36:24.970647	2008-06-03	0900810927	ปทุมธานี	1	/uploads/students/default.png	นางสาว	หญิง	กำลังศึกษา	วิชัย บุญมี	0900959624
111	6503003	ธนกฤต	บุญรักษา	$2b$10$ywdRiyuGX5qVOAfsc3WsduIGC18NVhMKrFfNai8/PfjpLIU3a7Fta	ม.4	2	2026-02-03 08:36:24.970647	2009-02-17	0847368847	กรุงเทพมหานคร	2	/uploads/students/default.png	นาย	ชาย	กำลังศึกษา	อนันต์ แสนดี	0861886419
110	6503002	ชลดา	ปัญญาดี	$2b$10$1hwyE8nGLS2qLfA/PsWxI.5F2JtyUUmUEAUlV6MFP2A.M9EdJ4/9e	ม.4	2	2026-02-03 08:36:24.970647	2009-09-02	0859752506	สมุทรปราการ	2	/uploads/students/default.png	นาย	ชาย	กำลังศึกษา	อนันต์ แสนดี	0987871015
117	6503009	ภานุพงศ์	ปัญญาดี	$2b$10$trUK8Dg1SlgtBe830lcdGuxXczeldOgD3G/YLIgqWWzor9SvVw4hi	ม.4	3	2026-02-03 08:36:24.970647	2009-02-13	0987300043	นนทบุรี	3	/uploads/students/default.png	นางสาว	หญิง	กำลังศึกษา	สมหญิง รักลูก	0953295731
118	6503010	วีรภัทร	แสงทอง	$2b$10$UkglCzFi4GgMn9I/o45wZuMHTpkLRRboAq4q3jyKkjDmD6pBoumK6	ม.4	3	2026-02-03 08:36:24.970647	2009-05-02	0945534646	สมุทรปราการ	3	/uploads/students/default.png	นาย	ชาย	กำลังศึกษา	สมชาย ใจดี	0912613089
119	6503011	มณีรัตน์	พาณิชย์	$2b$10$AiRRRw4S4UJXxXO3bWbtzOs/QSu03Tp1h9VKM/TYIO6uATRS7bLnu	ม.4	3	2026-02-03 08:36:24.970647	2009-03-09	0889175953	นนทบุรี	3	/uploads/students/default.png	นาย	ชาย	กำลังศึกษา	สมชาย ใจดี	0887423079
120	6503012	นันธิดา	วิเศษศรี	$2b$10$l.lFvbDSiP8TLam0Ipp08u.pVfuiMv7ZEBdMQab/8LNC3Fj7qNZUa	ม.4	3	2026-02-03 08:36:24.970647	2009-02-25	0988169884	กรุงเทพมหานคร	3	/uploads/students/default.png	นาย	ชาย	กำลังศึกษา	วิชัย บุญมี	0868369403
109	6503001	ชลดาพร	เจริญสุข	$2b$10$jrCalb5adi5TivBxiNYYbel3EcFlLXMoxuY33hFVqX2waspvR7z36	ม.4	2	2026-02-03 08:36:24.970647	2009-03-09	0901361291	กรุงเทพมหานคร	2	/uploads/students/default.png	นาย	ชาย	กำลังศึกษา	สมชาย ใจดี	0833937537
114	6503006	นันธิดา	ปัญญาดี	$2b$10$2ORKshKly8fraA3yny58auve.DsFHLu1vREzcK2mUrOlAvDaSOo4i	ม.4	3	2026-02-03 08:36:24.970647	2009-09-19	0800787429	นนทบุรี	3	/uploads/students/default.png	นาย	ชาย	กำลังศึกษา	วิชัย บุญมี	0849996292
115	6503007	นันธิภัทร	รุ่งเรือง	$2b$10$7n/2PTNd0vAbyweQl41dQes6cDuy.2K5/8glOWI7S1zcjYkp3L7hC	ม.4	3	2026-02-03 08:36:24.970647	2009-12-21	0991880513	กรุงเทพมหานคร	3	/uploads/students/default.png	นางสาว	หญิง	กำลังศึกษา	สมชาย ใจดี	0868126366
121	6503013	นันณภัทร	สิริวัฒนา	$2b$10$iJ.eEjFFjCMr95bFc09ciOJTxqWqB9IWP8JTOKGd4oRykspBpVUH.	ม.4	3	2026-02-03 08:36:24.970647	2009-09-30	0927814614	นครปฐม	3	/uploads/students/default.png	นาย	ชาย	กำลังศึกษา	สุภาพร ศรีสุข	0996728307
116	6503008	กัญญา	ตั้งมั่น	$2b$10$zAgzTh0Wh5ymtfg9tC.RFO/nUFN3PdxmJ/VbqjHoRHmkO2IVlkUIW	ม.4	3	2026-02-03 08:36:24.970647	2009-09-20	0828375463	นนทบุรี	3	/uploads/students/default.png	นาย	ชาย	กำลังศึกษา	สุภาพร ศรีสุข	0892947572
103	6502095	สมชาย	ศรีสุข	$2b$10$CGxN.Ml3.2FFVxYCmpy8cuZQwsIacHsOGY.lHV6MxkklM2C8OP.gq	ม.4	2	2026-02-03 08:35:27.460128	2009-07-18	0886761845	กรุงเทพมหานคร	2	/uploads/students/default.png	นาย	ชาย	กำลังศึกษา	สมหญิง รักลูก	0987519767
138	6503030	กัญญา	สิริวัฒนา	$2b$10$08E86ywRm01jb0FLS.pip.TS0M9rCMNl24SU0HKFSvBqTDPJXGx6	ม.5	2	2026-02-03 08:36:24.970647	2008-03-22	0993919132	สมุทรปราการ	2	/uploads/students/default.png	นางสาว	หญิง	กำลังศึกษา	สมชาย ใจดี	0913836816
141	6503033	นันธิดา	ตั้งมั่น	$2b$10$08E86ywRm01jb0FLS.pip.TS0M9rCMNl24SU0HKFSvBqTDPJXGx6	ม.5	2	2026-02-03 08:36:24.970647	2008-07-28	0832524891	สมุทรปราการ	2	/uploads/students/default.png	นางสาว	หญิง	กำลังศึกษา	สุภาพร ศรีสุข	0830216461
145	6503037	ภานุพงศ์	แสงทอง	$2b$10$08E86ywRm01jb0FLS.pip.TS0M9rCMNl24SU0HKFSvBqTDPJXGx6	ม.5	3	2026-02-03 08:36:24.970647	2008-08-30	0865996316	กรุงเทพมหานคร	3	/uploads/students/default.png	นาย	ชาย	กำลังศึกษา	วิชัย บุญมี	0853610632
130	6503022	อัครพล	บุญรักษา	$2b$10$x43AIUqfeQ.d6IlUTCSBi.4hb76Z.4TdEjfnLT/L6iG7vTyiQn3KO	ม.5	1	2026-02-03 08:36:24.970647	2008-08-09	0908815107	นนทบุรี	1	/uploads/students/default.png	นาย	ชาย	กำลังศึกษา	วิชัย บุญมี	0987813785
129	6503021	รินรดา	วิเศษศรี	$2b$10$iUcKyaVl/0k/iw6p53oPkeQencqYlcyoemu7DI9L2JJCFlnViUiY.	ม.5	1	2026-02-03 08:36:24.970647	2008-10-29	0957972798	ปทุมธานี	1	/uploads/students/default.png	นาย	ชาย	กำลังศึกษา	สุภาพร ศรีสุข	0936300623
132	6503024	ธนกฤต	วิเศษศรี	$2b$10$OIrdu2E18oUtyVKgx0jgPes8wpnX5Em3dhJ.NpS/0aceI0XYA4P1a	ม.5	1	2026-02-03 08:36:24.970647	2008-01-17	หก	ฟหก	1	/uploads/students/default.png	นางสาว	หญิง	กำลังศึกษา	สมหญิง รักลูก	0837637220
131	6503023	กัญญา	รัตนวงค์	$2b$10$bzIRnfuw2iynE15mEn3N1enk8lAkSzYWkdi/XuxTY9zXJi16fLepe	ม.5	1	2026-02-03 08:36:24.970647	2008-03-27	0884566554	กรุงเทพมหานคร	1	/uploads/students/default.png	นาย	ชาย	กำลังศึกษา	สมหญิง รักลูก	0989721433
149	6503041	รินรดา	แสงทอง	$2b$10$LlueD2sLBHaKs/qEH7A9f./UKME5x5Jp6Ec59a7pRrFBCamxPrapG	ม.5	3	2026-02-03 08:36:24.970647	2008-07-31	0963340643	สมุทรปราการ	3	/uploads/students/default.png	นางสาว	หญิง	กำลังศึกษา	สมชาย ใจดี	0982399129
143	6503035	อัครพล	ตั้งมั่น	$2b$10$XuicqVx69zGhMlrx7AuqgeVTHZLGLLTHP9xJ37T4hLrH8uWXB5FcO	ม.5	3	2026-02-03 08:36:24.970647	2008-01-29	0994480611	นนทบุรี	3	/uploads/students/default.png	นางสาว	หญิง	กำลังศึกษา	อนันต์ แสนดี	0855578073
144	6503036	มณีรัตน์	รัตนวงค์	$2b$10$DTxVOMRG4hMJR2eXcxz0R.foa1YcpmUw8P/t9Bgcuv5PViwWbBPUS	ม.5	3	2026-02-03 08:36:24.970647	2008-08-13	0823378536	นครปฐม	3	/uploads/students/default.png	นาย	ชาย	กำลังศึกษา	สมชาย ใจดี	0996296104
146	6503038	อัครพล	รุ่งเรือง	$2b$10$msPCqltQZIpvpdiZ0FCDousy5wICOJDPtJB82oEAtlam0qjCAtwDq	ม.5	3	2026-02-03 08:36:24.970647	2008-05-10	0896657759	กรุงเทพมหานคร	3	/uploads/students/default.png	นางสาว	หญิง	กำลังศึกษา	อนันต์ แสนดี	0873498814
133	6503025	ชลดา	ตั้งมั่น	$2b$10$E164IYZF.hmMQ0ZYyAJXUOlkCoHlHSfbu5M1Dm6lF70hq.g64dAy6	ม.5	2	2026-02-03 08:36:24.970647	2008-07-31	0917249654	นนทบุรี	2	/uploads/students/default.png	นาย	ชาย	กำลังศึกษา	วิชัย บุญมี	0944890343
135	6503027	กุลนิษ	รัตนวงค์	$2b$10$pyeQCyCnb1UMKFmgmxBnIOMY9CD0r/g0yVrh9D6UImYDYNf/DQigu	ม.5	2	2026-02-03 08:36:24.970647	2008-04-07	0938429532	นครปฐม	2	/uploads/students/default.png	นางสาว	หญิง	กำลังศึกษา	อนันต์ แสนดี	0968697885
147	6503039	อัครเดช	รัตนวงค์	$2b$10$7DBtlpELSPj85D8Uzf3qq.Twytnjn0yDXR/gPRBHVsaMsN6O9eG/G	ม.5	3	2026-02-03 08:36:24.970647	2008-08-14	0822154039	ปทุมธานี	3	/uploads/students/default.png	นาย	ชาย	กำลังศึกษา	วิชัย บุญมี	0954570148
139	6503031	รินรดา	รุ่งเรือง	$2b$10$JqFnWNIFNWUN5oo0GGguEOLi4VuLJkXLZfF.QRCIxYrGXpTrHzoyG	ม.5	2	2026-02-03 08:36:24.970647	2008-09-13	0967886785	กรุงเทพมหานคร	2	/uploads/students/default.png	นางสาว	หญิง	กำลังศึกษา	อนันต์ แสนดี	0983881734
137	6503029	ชลดา	พาณิชย์	$2b$10$z7y6GNrwVhzRrwuP5XGsceeGUmQ2vqZ.tdpOd3umBGSbYcLzW81oi	ม.5	2	2026-02-03 08:36:24.970647	2008-12-09	0923823381	นครปฐม	2	/uploads/students/default.png	นางสาว	หญิง	กำลังศึกษา	สมหญิง รักลูก	0910984864
148	6503040	ชญารัตน์	เจริญสุข	$2b$10$axR3kDq4AyVCfC2oG2e4SOcx8xaCaodyAUoMRBBHwfDLWG3guyDpS	ม.5	3	2026-02-03 08:36:24.970647	2008-09-05	0895934998	กรุงเทพมหานคร	3	/uploads/students/default.png	นางสาว	หญิง	กำลังศึกษา	สมชาย ใจดี	0841212387
112	6503004	รินรดา	รุ่งเรือง	$2b$10$6rRHhIjc95yx8a3ectDsJ.8hjWPXnRqDS21887S9xgyQLT2whL4Py	ม.4	2	2026-02-03 08:36:24.970647	2009-04-16	0843496891	กรุงเทพมหานคร	2	/uploads/students/default.png	นางสาว	หญิง	กำลังศึกษา	สมหญิง รักลูก	0844847368
134	6503026	มณีรัตน์	วิเศษศรี	$2b$10$qZeQWYnxPWyRcKJRS8wgaeuLbWN1tSUtIqzTeMDBbwlSde0Uo7gDG	ม.5	2	2026-02-03 08:36:24.970647	2008-05-05	0888765189	ปทุมธานี	2	/uploads/students/default.png	นางสาว	หญิง	กำลังศึกษา	สมชาย ใจดี	0848854427
166	6503058	ภานุพงศ์	เจริญสุข	$2b$10$08E86ywRm01jb0FLS.pip.TS0M9rCMNl24SU0HKFSvBqTDPJXGx6	ม.6	2	2026-02-03 08:36:24.970647	2007-11-11	0981125981	สมุทรปราการ	2	/uploads/students/default.png	นางสาว	หญิง	กำลังศึกษา	สมชาย ใจดี	0989139761
151	6503043	อัครพล	เจริญสุข	$2b$10$EPTfdEmD6e22Oc5pqudgdO5wSWKuPEwgQhASMVJoOqlIxGUuvQZUe	ม.5	3	2026-02-03 08:36:24.970647	2008-10-02	0939361884	นนทบุรี	3	/uploads/students/default.png	นาย	ชาย	กำลังศึกษา	สมหญิง รักลูก	0839608345
150	6503042	ชลดา	รัตนวงค์	$2b$10$dOGWX6duWDvn2jo7BfEh7uifKNGB.7TTxAZ.M4y0moruVEFc1d9hm	ม.5	3	2026-02-03 08:36:24.970647	2008-09-02	0965379112	สมุทรปราการ	3	/uploads/students/default.png	นางสาว	หญิง	กำลังศึกษา	อนันต์ แสนดี	0991988931
153	6503045	รินรดา	แสงทอง	$2b$10$pY.tR.Na.CwwU6pbc7uRse6uBFONd.moRZczPp0ACVOtZ6Hs7mee6	ม.6	1	2026-02-03 08:36:24.970647	2007-12-11	0888331086	นครปฐม	1	/uploads/students/default.png	นางสาว	หญิง	กำลังศึกษา	วิชัย บุญมี	0984363944
154	6503046	พงศธร	รัตนวงค์	$2b$10$74/wHsIdMo.eWrtRxD6od.jgrAJ7PaVTWA1wn/STjdVo028kIa4qi	ม.6	1	2026-02-03 08:36:24.970647	2007-03-26	0996272412	สมุทรปราการ	1	/uploads/students/default.png	นาย	ชาย	กำลังศึกษา	สมชาย ใจดี	0952356425
155	6503047	นันธิดา	เจริญสุข	$2b$10$kXz0IAwEdGNofHI/t353DOVS/Muwr5YrUvJDdCSD7GyG2A04UabSu	ม.6	1	2026-02-03 08:36:24.970647	2007-06-05	0920933071	กรุงเทพมหานคร	1	/uploads/students/default.png	นาย	ชาย	กำลังศึกษา	วิชัย บุญมี	0940666698
156	6503048	กัญญา	แสงทอง	$2b$10$AvM6.gKWSga.2U6pXhoLK.Ns82Sp3BcsddOxvFySX1VKii6FP5FA2	ม.6	1	2026-02-03 08:36:24.970647	2007-03-21	0971869169	นครปฐม	1	/uploads/students/default.png	นาย	ชาย	กำลังศึกษา	สุภาพร ศรีสุข	0970452910
158	6503050	ชลดา	รัตนวงค์	$2b$10$c.Fel1EdYQBcomhAjnItH.zmDexZ8DJl2/HRyIPMFqn0JUnZ5lfsS	ม.6	1	2026-02-03 08:36:24.970647	2007-02-22	0928703523	นนทบุรี	1	/uploads/students/default.png	นางสาว	หญิง	กำลังศึกษา	สมชาย ใจดี	0862612230
157	6503049	กัญญา	แสงทอง	$2b$10$U4azAc0OAfxtLGvS4LvMZuzLqhWmGf6iOsQOM2Un49eb4G99Y8kKe	ม.6	1	2026-02-03 08:36:24.970647	2007-06-01	0871499506	สมุทรปราการ	1	/uploads/students/default.png	นางสาว	หญิง	กำลังศึกษา	สมชาย ใจดี	0805834219
159	6503051	พงศธร	ปัญญาดี	$2b$10$Dv6vV7wa4Y3hGUq65FIdxe0meKS1D5tV2zBOVl8hd4LRNFRYp5dWG	ม.6	1	2026-02-03 08:36:24.970647	2007-07-18	0824304651	นครปฐม	1	/uploads/students/default.png	นาย	ชาย	กำลังศึกษา	สุภาพร ศรีสุข	0978435259
160	6503052	รินรดา	สิริวัฒนา	$2b$10$QXegArD11nCUZW1chNNOCenGa8dUSfJ.BBeL5Neq0URA1JeiRal6W	ม.6	1	2026-02-03 08:36:24.970647	2007-09-10	0992374919	ปทุมธานี	1	/uploads/students/default.png	นาย	ชาย	กำลังศึกษา	สมชาย ใจดี	0985639159
161	6503053	ชลดา	พาณิชย์	$2b$10$ls0cm73YaJBjKNxrvJMw1uTIajmia/LmKNnbnB09gkSS1/Z3dtOFu	ม.6	1	2026-02-03 08:36:24.970647	2007-05-27	0861341847	ปทุมธานี	1	/uploads/students/default.png	นางสาว	หญิง	กำลังศึกษา	สมหญิง รักลูก	0877830285
162	6503054	ภานุพงศ์	บุญรักษา	$2b$10$llku6ZFceti1kGNWv8VWyO28ORKf4eTeRMjOZRbEgWw75r3gN3Td.	ม.6	1	2026-02-03 08:36:24.970647	2007-12-07	0884779212	ปทุมธานี	1	/uploads/students/default.png	นาย	ชาย	กำลังศึกษา	สมหญิง รักลูก	0914117682
163	6503055	ภานุพงศ์	รัตนวงค์	$2b$10$pH/4tax6ryoX0GJnrjnG3./Rf5P3dPZSi4S9CZT03xTgXQbx6IOp.	ม.6	2	2026-02-03 08:36:24.970647	2007-01-21	0920893831	กรุงเทพมหานคร	2	/uploads/students/default.png	นาย	ชาย	กำลังศึกษา	อนันต์ แสนดี	0825155672
164	6503056	วีรภัทร	เจริญสุข	$2b$10$vwL8OEVGqIi/UHNoQeEreORYDlKCMGvhrpPq6A07JSQxcdVkZr.be	ม.6	2	2026-02-03 08:36:24.970647	2007-12-07	0867841668	กรุงเทพมหานคร	2	/uploads/students/default.png	นาย	ชาย	กำลังศึกษา	อนันต์ แสนดี	0876449649
167	6503059	ธนกฤต	เจริญสุข	$2b$10$gt3hxcoY/Fs7Kj3BnrhHWeDcfeGd8WSh6MEozekELlVyyf1QkbQT.	ม.6	2	2026-02-03 08:36:24.970647	2007-06-27	0988581173	สมุทรปราการ	2	/uploads/students/default.png	นาย	ชาย	กำลังศึกษา	สมชาย ใจดี	0866668268
165	6503057	มณีรัตน์	แสงทอง	$2b$10$IIJTNOL2lK4ZBehNKXYY.uq5D2xBWax9GzAbEWKJJg8.12LSgEK4a	ม.6	2	2026-02-03 08:36:24.970647	2007-03-10	0870153305	สมุทรปราการ	2	/uploads/students/default.png	นางสาว	หญิง	กำลังศึกษา	สุภาพร ศรีสุข	0987780705
168	6503060	ธนกฤต	สิริวัฒนา	$2b$10$BsnhejFGmN.uDMolzFy.w.H0xzOBlKLOO6kmd1enkLtJzrzpNi0Ie	ม.6	2	2026-02-03 08:36:24.970647	2007-04-28	0914210056	ปทุมธานี	2	/uploads/students/default.png	นาย	ชาย	กำลังศึกษา	สมชาย ใจดี	0943032988
169	6503061	รินรดา	สิริวัฒนา	$2b$10$LdTvvB66Ht/fkd698MSk0ufnrAUXQ5noDp6NyP6wb0t3GXNeMyD/u	ม.6	2	2026-02-03 08:36:24.970647	2007-12-11	0921167030	นนทบุรี	2	/uploads/students/default.png	นาย	ชาย	กำลังศึกษา	สมหญิง รักลูก	0859715963
172	6503064	พงศธร	รุ่งเรือง	$2b$10$E2DD.iUIVNinj8FxJfv9NeuLa0gwDwFM02RE.CvjMR7S1l0DoMQDK	ม.6	2	2026-02-03 08:36:24.970647	2007-09-29	0976007639	สมุทรปราการ	2	/uploads/students/default.png	นาย	ชาย	กำลังศึกษา	อนันต์ แสนดี	0826595564
173	6503065	อัครพล	พาณิชย์	$2b$10$D3tVWTESqwLSl.VjvEKc4.kv7pSPaM1xScviOMczEMaebwdgfxd0.	ม.6	3	2026-02-03 08:36:24.970647	2007-06-11	0967976081	นครปฐม	3	/uploads/students/default.png	นาย	ชาย	กำลังศึกษา	สุภาพร ศรีสุข	0971248303
174	6503066	รินรดา	สิริวัฒนา	$2b$10$byBsm.Nl5A7WAXHce1GG5.61LoDqsccZi4m8XLlR8qJiyAehQWGPC	ม.6	3	2026-02-03 08:36:24.970647	2007-01-16	0858571016	สมุทรปราการ	3	/uploads/students/default.png	นางสาว	หญิง	กำลังศึกษา	อนันต์ แสนดี	0961053288
198	6503090	ภานุพงศ์	เจริญสุข	$2b$10$08E86ywRm01jb0FLS.pip.TS0M9rCMNl24SU0HKFSvBqTDPJXGx6	ม.2	4	2026-02-03 08:36:24.970647	2011-01-07	0806376360	นครปฐม	4	/uploads/students/default.png	เด็กชาย	ชาย	กำลังศึกษา	วิชัย บุญมี	0959119831
122	6503014	ชญานิษ	รัตนวงค์	$2b$10$aXbpzn5fLYf7GQseAp.gcuyhFd9Cj3Ip4fb5A6FWlovR8X2c9TY3K	ม.4	3	2026-02-03 08:36:24.970647	2009-09-18	0986093245	นครปฐม	3	/uploads/students/default.png	นาย	ชาย	กำลังศึกษา	สมชาย ใจดี	0941305941
192	6503084	พงศธร	วิเศษศรี	$2b$10$08E86ywRm01jb0FLS.pip.TS0M9rCMNl24SU0HKFSvBqTDPJXGx6	ม.1	5	2026-02-03 08:36:24.970647	2012-05-20	0872797357	นนทบุรี	5	/uploads/students/default.png	เด็กหญิง	หญิง	กำลังศึกษา	วิชัย บุญมี	0879373557
193	6503085	ธนกฤต	บุญรักษา	$2b$10$08E86ywRm01jb0FLS.pip.TS0M9rCMNl24SU0HKFSvBqTDPJXGx6	ม.3	5	2026-02-03 08:36:24.970647	2010-04-12	0928250384	กรุงเทพมหานคร	5	/uploads/students/default.png	เด็กหญิง	หญิง	กำลังศึกษา	อนันต์ แสนดี	0983575456
195	6503087	ธนกฤต	แสงทอง	$2b$10$08E86ywRm01jb0FLS.pip.TS0M9rCMNl24SU0HKFSvBqTDPJXGx6	ม.1	5	2026-02-03 08:36:24.970647	2012-02-07	0912390294	กรุงเทพมหานคร	5	/uploads/students/default.png	เด็กชาย	ชาย	กำลังศึกษา	อนันต์ แสนดี	0932492254
191	6503083	วีรภัทร	บุญรักษา	$2b$10$hkpyFvj/NGjUthFp.A0LeOpZ5fdr3vd3oaZasE3yV/I/9ZGsT24OK	ม.1	1	2026-02-03 08:36:24.970647	2012-07-23	0801812185	นนทบุรี	1	/uploads/students/default.png	\N	ชาย	กำลังศึกษา	อนันต์ แสนดี	0943062115
196	6503088	นันธิดา	ตั้งมั่น	$2b$10$vb6piX4FeHoL5.a37cw.FOPLAgQoBmATsJ2rTNKhLlCrxz2oueutq	ม.1	1	2026-02-03 08:36:24.970647	2012-11-07	0948616427	สมุทรปราการ	1	/uploads/students/default.png	\N	หญิง	กำลังศึกษา	อนันต์ แสนดี	0876037959
4	6503159	มูตี้	ปาละมี	$2b$10$5kBl0Vrd9QKtqfyS/Yqsp.XANei8U2cYcIia5kP..u/0RNZ56wFui	ม.1	1	2026-02-02 21:22:53.275157	2012-02-17	0812345679	กรุงเทพ	1	/uploads/students/default.png	\N	หญิง	กำลังศึกษา	สมหญิง รักลูก	0966225563
197	6503089	ธนกฤต	วิเศษศรี	$2b$10$GbR7IpfFMe0PoHng/sklB.sayr6uMMApwavUta9Cwcf9adKXp6N5e	ม.2	2	2026-02-03 08:36:24.970647	2011-09-21	0889850666	นครปฐม	2	/uploads/students/default.png	\N	ชาย	กำลังศึกษา	อนันต์ แสนดี	0880661493
194	6503086	อัครพล	เจริญสุข	$2b$10$rVjs0HC31/Cp/t8sp20ziexQ9souznzHrxumVvXplIf.z0c7AZInm	ม.2	3	2026-02-03 08:36:24.970647	2011-08-13	0832854620	ปทุมธานี	3	/uploads/students/default.png	\N	ชาย	กำลังศึกษา	อนันต์ แสนดี	0811623784
175	6503067	วีรภัทร	ปัญญาดี	$2b$10$jNfZsFfJOQ6/bRhq3Hr41.hY.aPvRifA9Ywb7a/FU4AVUgNM1NKty	ม.6	3	2026-02-03 08:36:24.970647	2007-10-23	0810769349	กรุงเทพมหานคร	3	/uploads/students/default.png	นางสาว	หญิง	กำลังศึกษา	สุภาพร ศรีสุข	0860171590
176	6503068	กัญญา	พาณิชย์	$2b$10$oM5fLr8xRhd.uiKFhUve6.xVcTjTDTgNtNNs9KuRISN/HSpOc6BYq	ม.6	3	2026-02-03 08:36:24.970647	2007-11-23	0807529352	นครปฐม	3	/uploads/students/default.png	นาย	ชาย	กำลังศึกษา	สุภาพร ศรีสุข	0883003588
177	6503069	พงศธร	ตั้งมั่น	$2b$10$WMRUWvXPZxqpZkaRrSulPO726eJzv33HuPlwE5LtwN8K2LEtsBtfm	ม.6	3	2026-02-03 08:36:24.970647	2007-12-11	0873997716	ปทุมธานี	3	/uploads/students/default.png	นาย	ชาย	กำลังศึกษา	วิชัย บุญมี	0854640479
178	6503070	อัครพล	บุญรักษา	$2b$10$5lsaGpAMB9.6jGiek1v1POIEB1TFOsgKY96ceTVnKSKeterR0zb1O	ม.6	3	2026-02-03 08:36:24.970647	2007-07-20	0907627624	กรุงเทพมหานคร	3	/uploads/students/default.png	นาย	ชาย	กำลังศึกษา	สมหญิง รักลูก	0876276134
179	6503071	นันธิดา	แสงทอง	$2b$10$0/PYff2bmH6A47zQ.ZpeK.74jMDF.Xofd7zeNbJvF9FLGnnkySiw.	ม.6	3	2026-02-03 08:36:24.970647	2007-02-26	0968159679	นครปฐม	3	/uploads/students/default.png	นาย	ชาย	กำลังศึกษา	อนันต์ แสนดี	0886789417
180	6503072	อัครพล	พาณิชย์	$2b$10$RvaerXd5kM8SkKaUz8/07u0Zw4Z8axDWwyLlnqaXHYqGhoJwiufeC	ม.6	3	2026-02-03 08:36:24.970647	2007-04-18	0858316088	กรุงเทพมหานคร	3	/uploads/students/default.png	นาย	ชาย	กำลังศึกษา	สมชาย ใจดี	0810237768
181	6503073	นันธิดา	บุญรักษา	$2b$10$0uftyiYlYDGth6k7CbQXDeimHr/dMzUSasyWamtKmRWLEvco3Ek0i	ม.6	3	2026-02-03 08:36:24.970647	2007-04-18	0955942706	สมุทรปราการ	3	/uploads/students/default.png	นาย	ชาย	กำลังศึกษา	สุภาพร ศรีสุข	0987082380
182	6503074	อัครพล	วิเศษศรี	$2b$10$bl3zE9wkREqoMis5U7T0w.fSG7AYl8wMeoCtRHGclq6ojirEc10U.	ม.6	3	2026-02-03 08:36:24.970647	2007-03-24	0815688241	สมุทรปราการ	3	/uploads/students/default.png	นางสาว	หญิง	กำลังศึกษา	สมหญิง รักลูก	0905490056
190	6503082	วีรภา	บุญรักษา	$2b$10$wtcsRZydovH7MK0RLBH/3u2p2ksnYS.jTHjq9QqmQdBN2IqUyXgUa	ม.1	2	2026-02-03 08:36:24.970647	2012-12-25	0949203494	สมุทรปราการ	2	/uploads/students/default.png	\N	หญิง	กำลังศึกษา	อนันต์ แสนดี	0994800450
17	6502009	อนันต์	ยิ่งรวย	$2b$10$i7/GomOuNtUtY64a14PkiObVOdw5fAECt76U11jkFhTQF9MbcYA5K	ม.1	2	2026-02-03 08:35:27.460128	2012-12-16	0955249053	กรุงเทพมหานคร	2	/uploads/students/default.png	ด.ช.	ชาย	กำลังศึกษา	สมหญิง รักลูก	0838322929
62	6502054	ธนพล	สะอาด	$2b$10$r3OQ3dnl6XJKC/yrBwQU3eQgeP2sqjMzNh5vT9TkN7ZSbKo3gv4V.	ม.2	3	2026-02-03 08:35:27.460128	2011-04-29	0919465273	กรุงเทพมหานคร	3	/uploads/students/default.png	\N	ชาย	กำลังศึกษา	สมหญิง รักลูก	0921272997
128	6503020	พงศธร	วิเศษศรี	$2b$10$wQB8li65njx4zK5FWUDG.uCO1.h8EuNqMgJDLKJVn0ohboOEuXiLq	ม.5	1	2026-02-03 08:36:24.970647	2008-10-16	0839912582	นนทบุรี	1	/uploads/students/default.png	นางสาว	หญิง	กำลังศึกษา	สมชาย ใจดี	0959578155
127	6503019	อัครพล	แสงทอง	$2b$10$gkG5AilwMR3IpqWX6IuFFeTWqi1ScXZS9zzxTzalgJ42JIWO9V32i	ม.5	1	2026-02-03 08:36:24.970647	2008-08-20	0850521531	ปทุมธานี	1	/uploads/students/default.png	นางสาว	หญิง	กำลังศึกษา	สมหญิง รักลูก	0828054657
152	6503044	สมพงษ์	ปัญญาดี	$2b$10$m9hhx/41vYE9VOUtu12HiuZCKuNLm7g4WxaGFgLfBG.RAyt1XZ3Dy	ม.5	3	2026-02-03 08:36:24.970647	2008-02-16	0906526554	นนทบุรี	3	/uploads/students/default.png	นางสาว	หญิง	กำลังศึกษา	วิชัย บุญมี	0975616918
85	6502077	พรพิมล	ขยันยิ่ง	$2b$10$ZAKNCRXswGqfL1DKWOOAauGUzQ.UqMNOOk9HcFZMv9NE11SyygiiW	ม.3	3	2026-02-03 08:35:27.460128	2010-08-31	0950836135	นครปฐม	3	/uploads/students/default.png	\N	หญิง	กำลังศึกษา	สุภาพร ศรีสุข	0957033869
86	6502078	จิราภรณ์	มั่งคั่ง	$2b$10$YuG8a0pc.RBga.ZtH6IMG.70KXyZ6k5Df1Ebg9Cgm9vr/oQVNnkiS	ม.3	3	2026-02-03 08:35:27.460128	2010-09-23	0966862016	นนทบุรี	3	/uploads/students/default.png	\N	ชาย	กำลังศึกษา	สุภาพร ศรีสุข	0910307035
87	6502079	พรพิมล	คงกะพัน	$2b$10$z/DyRxZ0bN9siDSAszgjeOp4lynvLc1/LGFqvm.ucCeK/0ecxXqQK	ม.3	3	2026-02-03 08:35:27.460128	2010-03-17	0861305813	นครปฐม	3	/uploads/students/default.png	\N	หญิง	กำลังศึกษา	สมชาย ใจดี	0820549701
88	6502080	เบญจมาศ	รักเรียน	$2b$10$gpjm7.DksXk1jacQY6CTi.54XzUusYQ/x1/jiIFlogsAyRCW6U2ma	ม.3	3	2026-02-03 08:35:27.460128	2010-11-14	0858702005	ปทุมธานี	3	/uploads/students/default.png	\N	หญิง	กำลังศึกษา	สมหญิง รักลูก	0802494411
90	6502082	เบญจมาศ	มั่งคั่ง	$2b$10$ss/Y0Oe2d2OGzGAWC/TrW.yjA/1gTqc/0G2e4K0Tqp7sQqWAsZZbS	ม.3	3	2026-02-03 08:35:27.460128	2010-05-15	0991009373	กรุงเทพมหานคร	3	/uploads/students/default.png	\N	หญิง	กำลังศึกษา	วิชัย บุญมี	0959762225
91	6502083	สมชาย	ศรีสุข	$2b$10$rnf9htpZTCQAAtOx6bLz/eSuRnzZmCgO.wUt4i0vaqD7quKtkPBra	ม.3	3	2026-02-03 08:35:27.460128	2010-09-02	0957969121	สมุทรปราการ	3	/uploads/students/default.png	\N	ชาย	กำลังศึกษา	สมหญิง รักลูก	0979755346
92	6502084	วิภา	คงกะพัน	$2b$10$JvGQJw2ShO3cEOSVrvPNZeMjzZ8aS94ErchZPLDVxmorN8LCu9Mfu	ม.3	3	2026-02-03 08:35:27.460128	2010-01-21	0902865378	นครปฐม	3	/uploads/students/default.png	นางสาว	หญิง	กำลังศึกษา	สมหญิง รักลูก	0956955150
89	6502081	นารีพร	ทองดี	$2b$10$2DQRqp1cRFnKsMgEiby1auyeR5yaeGJi9uDX//APV5waLBCKR4T3i	ม.3	3	2026-02-03 08:35:27.460128	2010-03-31	0934072787	นครปฐม	3	/uploads/students/default.png	\N	ชาย	กำลังศึกษา	อนันต์ แสนดี	0952983042
100	6502092	อนันต์	คงกะพัน	$2b$10$Lhax9rgarCBGMeQBaNA0H.toU7GB3EFamU4AM8neqlxar5dwpvNje	ม.4	1	2026-02-03 08:35:27.460128	2009-10-24	0888208956	ปทุมธานี	1	/uploads/students/default.png	นาย	ชาย	กำลังศึกษา	วิชัย บุญมี	0991266483
101	6502093	วิภา	คงกะพัน	$2b$10$tlIH2.g69b9JkahM33Y7u.DaJhM7wJneDpln7.drZoEdL32PwECam	ม.4	1	2026-02-03 08:35:27.460128	2009-10-11	0968541710	กรุงเทพมหานคร	1	/uploads/students/default.png	นางสาว	หญิง	กำลังศึกษา	สมชาย ใจดี	0892376792
170	6503062	วีรภัทร	รัตนวงค์	$2b$10$baUlNB9WM8WDuICNUOlsveq1Zge3/dp9gg9hdxxQMP/T.PetWJSHi	ม.6	2	2026-02-03 08:36:24.970647	2007-04-26	0850992072	ปทุมธานี	2	/uploads/students/default.png	นางสาว	หญิง	กำลังศึกษา	อนันต์ แสนดี	0891570052
171	6503063	อัครพล	รัตนวงค์	$2b$10$hdpspHaIMNdA9w8kQ6bUdu/trd9R9Dk4qLQIu6CHY3mT9hCfNgML.	ม.6	2	2026-02-03 08:36:24.970647	2007-02-23	0881145005	สมุทรปราการ	2	/uploads/students/default.png	นาย	ชาย	กำลังศึกษา	สมหญิง รักลูก	0822043218
\.


--
-- TOC entry 5326 (class 0 OID 28699)
-- Dependencies: 268
-- Data for Name: subject_evaluation_results; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.subject_evaluation_results (id, student_id, teacher_id, section_id, topic, score, year, semester, created_at) FROM stdin;
6	2	1	4	ความรับผิดชอบ	5	2568	1	2026-02-07 14:09:03.978426
7	2	1	4	วินัยและการตรงต่อเวลา	5	2568	1	2026-02-07 14:09:03.980759
8	2	1	4	ความร่วมมือและการทำงานเป็นทีม	5	2568	1	2026-02-07 14:09:03.981224
9	2	1	4	ความตั้งใจในการเรียน	5	2568	1	2026-02-07 14:09:03.98165
10	2	1	4	มารยาทและการเคารพกติกา	5	2568	1	2026-02-07 14:09:03.981988
\.


--
-- TOC entry 5328 (class 0 OID 28711)
-- Dependencies: 270
-- Data for Name: subject_sections; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.subject_sections (id, subject_id, teacher_id, year, semester, class_level, classroom, day_of_week, time_range, room) FROM stdin;
90	57	28	2568	1	ม.3	3	จันทร์	08:00-08:50	SC1-303
4	3	1	2568	1	ม.1	1	จันทร์	08:00-08:50	SC1-101
103	366	45	2568	1	ม.2	1	จันทร์	15:00-15:50	SC1-201
5	10	3	2568	1	ม.1	1	อังคาร	14:00-14:50	SC1-101
74	3	1	2568	1	ม.1	1	อังคาร	10:00-10:50	SC1-101
81	4	10	2568	1	ม.1	1	พุธ	14:00-14:50	Dorm
37	77	6	2568	1	ม.1	1	จันทร์	15:00-15:50	ห้องแนะแนว
80	12	12	2568	1	ม.1	2	จันทร์	14:00-14:50	SC1-102
72	77	6	2568	1	ม.1	2	พุธ	15:00-15:50	SC1-102
78	9	3	2568	1	ม.1	2	จันทร์	15:00-15:50	SC1-102
75	77	6	2568	1	ม.1	3	จันทร์	14:00-14:50	SC1-103
79	79	5	2568	1	ม.1	2	อังคาร	15:00-15:50	SC1-102
70	6	4	2568	1	ม.1	3	ศุกร์	08:00-08:50	SC1-103
76	13	11	2568	1	ม.1	3	อังคาร	14:00-14:50	SC1-103
2	79	5	2568	1	ม.1	1	อังคาร	15:00-15:50	SC1-101
57	55	26	2568	1	ม.3	2	จันทร์	12:00-12:50	SC1-302
86	34	9	2568	1	ม.2	2	จันทร์	08:00-08:50	SC1-202
71	5	8	2568	1	ม.1	2	ศุกร์	08:00-08:50	SC1-102
68	4	10	2568	1	ม.1	3	จันทร์	15:00-15:50	Dorm
77	1	2	2568	1	ม.1	3	พฤหัสบดี	08:00-08:50	SC1-103
69	79	5	2568	1	ม.1	3	อังคาร	15:00-15:50	SC1-103
52	7	5	2568	1	ม.1	1	จันทร์	14:00-14:50	SC1-101
105	28	24	2568	1	ม.3	1	จันทร์	08:00-08:50	SC1-301
22	11	1	2568	1	ม.1	1	อังคาร	12:00-12:50	SC1-101
87	54	24	2568	1	ม.3	2	จันทร์	10:00-10:50	SC1-302
99	2	7	2568	1	ม.1	1	อังคาร	09:00-09:50	SC1-101
73	78	5	2568	1	ม.1	1	พฤหัสบดี	15:00-15:50	Dorm
6	1	2	2568	1	ม.1	1	อังคาร	13:00-13:50	SC1-101
104	29	15	2568	1	ม.2	1	จันทร์	14:00-14:50	SC1-201
45	53	25	2568	1	ม.3	3	จันทร์	10:00-10:50	SC1-303
15	63	34	2568	1	ม.3	3	จันทร์	13:00-13:50	SC1-303
100	1	2	2568	1	ม.1	2	จันทร์	13:00-13:50	SC1-102
102	8	9	2568	1	ม.1	2	พุธ	14:00-14:50	SC1-301
3	1	2	2568	1	ม.1	1	จันทร์	09:00-09:50	SC1-101
122	31	16	2568	1	ม.2	1	อังคาร	08:00-08:50	SC1-202
125	27	13	2568	1	ม.2	1	อังคาร	09:00-09:50	SC1-202
128	29	15	2568	1	ม.2	1	อังคาร	10:00-10:50	SC1-202
131	28	14	2568	1	ม.2	1	อังคาร	12:00-12:50	SC1-202
133	28	14	2568	1	ม.2	1	อังคาร	13:00-13:50	SC1-202
134	30	18	2568	1	ม.2	1	อังคาร	14:00-14:50	SC1-202
137	35	17	2568	1	ม.2	1	อังคาร	15:00-15:50	SC1-202
140	29	15	2568	1	ม.2	1	พุธ	08:00-08:50	SC1-202
141	27	13	2568	1	ม.2	1	พุธ	09:00-09:50	SC1-202
143	35	17	2568	1	ม.2	1	พุธ	10:00-10:50	SC1-202
145	30	18	2568	1	ม.2	1	พุธ	12:00-12:50	SC1-202
147	33	19	2568	1	ม.2	1	พุธ	13:00-13:50	SC1-202
151	34	20	2568	1	ม.2	1	พฤหัสบดี	08:00-08:50	SC1-202
148	33	19	2568	1	ม.2	1	พุธ	14:00-14:50	SC1-202
156	34	20	2568	1	ม.2	1	พฤหัสบดี	09:00-09:50	SC1-202
158	35	17	2568	1	ม.2	1	พฤหัสบดี	10:00-10:50	SC1-202
162	31	16	2568	1	ม.2	1	พฤหัสบดี	12:00-12:50	SC1-202
164	28	14	2568	1	ม.2	1	พฤหัสบดี	13:00-13:50	
165	28	14	2568	1	ม.2	1	พฤหัสบดี	14:00-14:50	SC1-202
167	39	21	2568	1	ม.2	1	พฤหัสบดี	15:00-15:50	SC1-202
170	32	22	2568	1	ม.2	1	ศุกร์	09:00-09:50	SC1-202
171	85	30	2568	1	ม.3	1	พุธ	15:00-15:50	Dorm
172	80	23	2568	1	ม.2	1	ศุกร์	10:00-10:50	ห้องแนะแนว
173	84	33	2568	1	ม.3	1	พฤหัสบดี	15:00-15:50	Dorm
175	83	35	2568	1	ม.3	1	ศุกร์	09:00-09:50	ห้องแนะแนว
176	35	17	2568	1	ม.2	1	ศุกร์	12:00-12:50	SC1-202
114	29	26	2568	1	ม.3	1	จันทร์	10:00-10:50	SC1-301
115	61	27	2568	1	ม.3	1	จันทร์	12:00-12:50	SC1-301
124	54	24	2568	1	ม.3	1	จันทร์	08:00-08:50	SC3-301
117	57	28	2568	1	ม.3	1	จันทร์	13:00-13:50	SC1-301
119	60	29	2568	1	ม.3	1	จันทร์	14:00-14:50	SC1-301
121	60	29	2568	1	ม.3	1	จันทร์	15:00-15:50	SC1-301
123	57	28	2568	1	ม.3	1	อังคาร	08:00-08:50	SC1-301
126	54	24	2568	1	ม.3	1	อังคาร	10:00-10:50	SC1-301
127	59	30	2568	1	ม.3	1	อังคาร	12:00-12:50	SC1-301
129	59	30	2568	1	ม.3	1	อังคาร	13:00-13:50	SC1-301
130	53	25	2568	1	ม.3	1	อังคาร	14:00-14:50	SC1-301
135	55	26	2568	1	ม.3	1	พุธ	08:00-08:50	SC1-301
138	56	31	2568	1	ม.3	1	พุธ	10:00-10:50	SC1-301
139	58	32	2568	1	ม.3	1	พุธ	12:00-12:50	SC1-301
142	64	33	2568	1	ม.3	1	พุธ	13:00-13:50	SC1-301
144	57	28	2568	1	ม.3	1	พุธ	14:00-14:50	SC1-301
146	53	25	2568	1	ม.3	1	พฤหัสบดี	08:00-08:50	SC1-301
149	61	27	2568	1	ม.3	1	พฤหัสบดี	09:00-09:50	SC1-301
120	15	14	2568	1	ม.2	1	จันทร์	09:00-09:50	SC1-201
118	29	15	2568	1	ม.2	1	จันทร์	10:00-10:50	SC1-201
116	31	16	2568	1	ม.2	1	จันทร์	12:00-12:50	SC1-201
108	35	17	2568	1	ม.2	1	จันทร์	13:00-13:50	SC1-201
179	81	13	2568	1	ม.2	1	พุธ	15:00-15:50	Dorm
180	27	13	2568	1	ม.2	1	จันทร์	08:00-08:50	SC1-201
246	89	39	2568	1	ม.4	1	อังคาร	10:00-10:50	SC2-101
261	10	3	2568	1	ม.1	1	พฤหัสบดี	13:00-13:50	SC1-101
199	5	8	2568	1	ม.1	1	ศุกร์	13:00-13:50	SC1-101
218	14	2	2568	2	ม.1	1	พฤหัสบดี	08:00-08:50	SC1-101
219	18	8	2568	2	ม.1	1	พฤหัสบดี	09:00-09:50	SC1-101
220	17	10	2568	2	ม.1	1	พฤหัสบดี	10:00-10:50	SC1-101
221	22	3	2568	2	ม.1	1	พฤหัสบดี	12:00-12:50	SC1-101
222	15	7	2568	2	ม.1	1	พฤหัสบดี	13:00-13:50	SC1-101
223	24	1	2568	2	ม.1	1	พฤหัสบดี	14:00-14:50	SC1-101
209	18	8	2568	2	ม.1	1	อังคาร	12:00-12:50	SC1-101
152	56	31	2568	1	ม.3	1	พฤหัสบดี	12:00-12:50	SC1-301
153	63	34	2568	1	ม.3	1	พฤหัสบดี	13:00-13:50	SC1-301
154	63	34	2568	1	ม.3	1	พฤหัสบดี	14:00-14:50	SC1-301
157	55	27	2568	1	ม.3	1	ศุกร์	10:00-10:50	SC1-301
193	54	24	2568	1	ม.3	1	อังคาร	09:00-09:50	SC1-301
194	53	25	2568	1	ม.3	1	จันทร์	09:00-09:50	SC1-301
198	55	26	2568	1	ม.3	1	จันทร์	10:00-10:50	SC1-301
229	86	36	2568	1	ม.4	1	จันทร์	08:00-08:50	SC2-101
230	88	38	2568	1	ม.4	1	จันทร์	09:00-09:50	SC2-101
232	97	47	2568	1	ม.4	1	จันทร์	10:00-10:50	SC2-101
1	6	4	2568	1	ม.1	1	จันทร์	12:00-12:50	SC1-101
233	90	40	2568	1	ม.4	1	จันทร์	11:00-11:50	SC2-101
234	87	37	2568	1	ม.4	1	จันทร์	13:00-13:50	SC2-101
237	96	46	2568	1	ม.4	1	จันทร์	15:00-15:50	SC2-101
82	7	5	2568	1	ม.1	1	จันทร์	13:00-13:50	SC1-101
239	91	41	2568	1	ม.4	1	จันทร์	14:00-14:50	SC2-101
67	9	3	2568	1	ม.1	1	จันทร์	10:00-10:50	SC1-101
241	98	48	2568	1	ม.4	1	อังคาร	08:00-08:50	SC2-101
262	2	7	2568	1	ม.1	1	พฤหัสบดี	12:00-12:50	SC1-101
245	87	37	2568	1	ม.4	1	อังคาร	09:00-09:50	SC2-101
250	100	44	2568	1	ม.4	1	อังคาร	11:00-11:50	SC2-101
251	95	38	2568	1	ม.4	1	อังคาร	13:00-13:50	SC2-101
7	295	7	2568	1	ม.1	1	อังคาร	08:00-08:50	SC1-101
254	60	29	2568	1	ม.3	2	อังคาร	13:00-13:50	SC1-302
253	56	31	2568	1	ม.3	2	อังคาร	12:00-12:50	SC1-302
252	57	28	2568	1	ม.3	2	อังคาร	10:00-10:50	SC1-302
249	83	6	2568	1	ม.3	2	อังคาร	09:00-09:50	SC1-302
259	5	8	2568	1	ม.1	1	พุธ	08:00-08:50	SC1-101
258	1	2	2568	1	ม.1	1	พุธ	09:00-09:50	SC1-101
257	9	3	2568	1	ม.1	1	พุธ	10:00-10:50	SC1-101
236	53	25	2568	1	ม.3	2	จันทร์	08:00-08:50	SC1-302
238	54	24	2568	1	ม.3	2	จันทร์	09:00-09:50	SC1-302
266	95	38	2568	1	ม.4	1	อังคาร	14:00-14:50	SC2-101
240	269	27	2568	1	ม.3	2	จันทร์	13:00-13:50	SC1-302
242	59	19	2568	1	ม.3	2	จันทร์	14:00-14:50	SC1-302
264	3	1	2568	1	ม.1	1	พฤหัสบดี	09:00-09:50	SC1-101
267	94	44	2568	1	ม.4	1	อังคาร	15:00-15:50	SC2-101
265	4	10	2568	1	ม.1	1	พฤหัสบดี	08:00-08:50	SC1-101
260	13	11	2568	1	ม.1	1	พฤหัสบดี	14:00-14:50	SC1-101
224	19	4	2568	2	ม.1	1	ศุกร์	15:00-15:50	SC1-101
225	23	3	2568	2	ม.1	1	ศุกร์	14:00-14:50	SC1-101
226	14	2	2568	2	ม.1	1	ศุกร์	13:00-13:50	SC1-101
227	21	9	2568	2	ม.1	1	ศุกร์	12:00-12:50	SC1-101
228	21	9	2568	2	ม.1	1	ศุกร์	10:00-10:50	SC1-101
204	14	2	2568	2	ม.1	1	จันทร์	10:00-10:50	SC1-101
202	20	5	2568	2	ม.1	1	จันทร์	13:00-13:50	SC1-101
205	22	3	2568	2	ม.1	1	จันทร์	09:00-09:50	SC1-101
201	364	6	2568	2	ม.1	1	จันทร์	14:00-14:50	SC1-101
203	20	5	2568	2	ม.1	1	จันทร์	12:00-12:50	SC1-101
200	17	10	2568	2	ม.1	1	จันทร์	15:00-15:50	Dorm
211	22	3	2568	2	ม.1	1	อังคาร	09:00-09:50	SC1-101
210	22	3	2568	2	ม.1	1	อังคาร	10:00-10:50	SC1-101
207	26	11	2568	2	ม.1	1	อังคาร	14:00-14:50	SC1-101
208	25	9	2568	2	ม.1	1	อังคาร	13:00-13:50	SC1-101
206	366	9	2568	2	ม.1	1	อังคาร	15:00-15:50	SC1-101
217	16	1	2568	2	ม.1	1	พุธ	08:00-08:50	SC1-101
216	15	7	2568	2	ม.1	1	พุธ	09:00-09:50	SC1-101
215	15	7	2568	2	ม.1	1	พุธ	10:00-10:50	SC1-101
214	16	1	2568	2	ม.1	1	พุธ	12:00-12:50	SC1-101
213	24	1	2568	2	ม.1	1	พุธ	13:00-13:50	SC1-101
212	26	11	2568	2	ม.1	1	พุธ	14:00-14:50	SC1-101
341	1	2	2568	1	ม.1	2	อังคาร	08:00-08:50	SC1-102
150	62	26	2568	1	ม.3	1	พฤหัสบดี	10:00-10:50	
159	62	27	2568	1	ม.3	1	ศุกร์	12:00-12:50	
263	5	8	2568	1	ม.1	1	พฤหัสบดี	10:00-10:50	SC1-101
268	88	38	2568	1	ม.4	1	พุธ	08:00-08:50	SC2-101
269	60	29	2568	1	ม.3	2	อังคาร	14:00-14:50	SC1-302
270	94	44	2568	1	ม.4	1	พุธ	09:00-09:50	SC2-101
275	62	26	2568	1	ม.3	2	อังคาร	15:00-15:50	SC1-302
274	11	1	2568	1	ม.1	1	ศุกร์	08:00-08:50	SC1-101
276	97	47	2568	1	ม.4	1	พุธ	10:00-10:50	SC2-101
273	9	3	2568	1	ม.1	1	ศุกร์	09:00-09:50	SC1-101
278	97	47	2568	1	ม.4	1	พุธ	11:00-11:50	SC2-101
272	13	11	2568	1	ม.1	1	ศุกร์	10:00-10:50	SC1-101
271	12	12	2568	1	ม.1	1	ศุกร์	12:00-12:50	SC1-101
279	96	46	2568	1	ม.4	1	พุธ	13:00-13:50	SC2-101
280	100	27	2568	1	ม.3	2	พุธ	08:00-08:50	SC1-302
281	55	26	2568	1	ม.3	2	พุธ	09:00-09:50	SC1-302
285	55	26	2568	1	ม.3	2	พุธ	10:00-10:50	SC1-302
287	92	42	2568	1	ม.4	1	พุธ	14:00-14:50	SC2-101
288	53	25	2568	1	ม.3	2	พุธ	12:00-12:50	SC1-302
331	369	73	2568	2	ม.2	1	จันทร์	15:00-15:50	SC1-201
290	63	34	2568	1	ม.3	2	พุธ	13:00-13:50	SC1-302
291	63	34	2568	1	ม.3	2	พุธ	14:00-14:50	SC1-302
292	90	40	2568	1	ม.4	1	พฤหัสบดี	08:00-08:50	SC2-101
293	98	48	2568	1	ม.4	1	พฤหัสบดี	09:00-09:50	SC2-101
282	18	8	2568	2	ม.1	1	จันทร์	08:00-08:50	SC1-101
294	98	48	2568	1	ม.4	1	พฤหัสบดี	10:00-10:50	SC2-101
296	100	44	2568	1	ม.4	1	พฤหัสบดี	11:00-11:50	SC2-101
298	54	24	2568	1	ม.3	2	พฤหัสบดี	09:00-09:50	SC1-302
300	29	15	2568	1	ม.2	1	ศุกร์	08:00-08:50	SC1-201
301	64	33	2568	1	ม.3	2	พฤหัสบดี	12:00-12:50	SC1-302
303	44	16	2568	2	ม.2	1	จันทร์	08:00-08:50	SC1-201
304	57	28	2568	1	ม.3	2	พฤหัสบดี	14:00-14:50	SC1-302
305	50	15	2568	2	ม.2	1	จันทร์	09:00-09:50	SC1-201
306	16	1	2568	2	ม.1	1	อังคาร	08:00-08:50	SC1-101
307	84	33	2568	1	ม.3	2	พฤหัสบดี	15:00-15:50	Dorm
308	41	14	2568	2	ม.2	1	จันทร์	10:00-10:50	SC1-201
310	53	25	2568	1	ม.3	2	ศุกร์	09:00-09:50	SC1-302
311	48	17	2568	2	ม.2	1	จันทร์	12:00-12:50	SC1-201
312	58	28	2568	1	ม.3	2	ศุกร์	10:00-10:50	SC1-302
314	43	18	2568	2	ม.2	1	จันทร์	13:00-13:50	Dorm
315	373	52	2568	1	ม.4	1	พฤหัสบดี	13:00-13:50	SC2-101
316	101	82	2568	1	ม.4	1	พฤหัสบดี	14:00-14:50	SC2-101
317	86	36	2568	1	ม.4	1	พฤหัสบดี	15:00-15:50	SC2-101
319	42	15	2568	2	ม.2	1	จันทร์	14:00-14:50	SC1-201
30	62	26	2568	1	ม.3	3	จันทร์	12:00-12:50	SC1-303
322	96	46	2568	1	ม.4	1	ศุกร์	08:00-08:50	SC2-101
325	63	34	2568	1	ม.3	3	จันทร์	14:00-14:50	SC1-303
326	95	45	2568	1	ม.4	1	ศุกร์	09:00-09:50	SC2-101
324	9	3	2568	1	ม.1	2	จันทร์	08:00-08:50	SC1-102
323	2	7	2568	1	ม.1	2	จันทร์	09:00-09:50	SC1-102
321	2	7	2568	1	ม.1	2	จันทร์	10:00-10:50	SC1-102
327	61	27	2568	1	ม.3	3	จันทร์	15:00-15:50	SC1-303
328	93	43	2568	1	ม.4	1	ศุกร์	10:00-10:50	SC2-101
101	5	8	2568	1	ม.1	2	จันทร์	12:00-12:50	SC1-102
329	102	46	2568	1	ม.4	1	ศุกร์	13:00-13:50	SC2-101
330	58	28	2568	1	ม.3	3	อังคาร	08:00-08:50	SC1-303
332	55	26	2568	1	ม.3	3	อังคาร	09:00-09:50	SC1-303
334	90	40	2568	1	ม.4	2	จันทร์	08:00-08:50	SC2-102
335	61	27	2568	1	ม.3	3	อังคาร	10:00-10:50	SC1-303
339	87	37	2568	1	ม.4	2	จันทร์	09:00-09:50	SC2-102
344	88	38	2568	1	ม.4	2	จันทร์	10:00-10:50	SC2-102
345	48	17	2568	2	ม.2	1	อังคาร	08:00-08:50	SC1-201
350	57	28	2568	1	ม.3	3	อังคาร	13:00-13:50	SC1-303
338	4	10	2568	1	ม.1	2	อังคาร	10:00-10:50	SC1-102
313	62	26	2568	1	ม.3	2	พฤหัสบดี	08:00-08:50	
336	2	7	2568	1	ม.1	2	อังคาร	13:00-13:50	SC1-102
333	4	10	2568	1	ม.1	2	อังคาร	14:00-14:50	Dorm
349	10	3	2568	1	ม.1	2	พุธ	08:00-08:50	SC1-102
348	3	1	2568	1	ม.1	2	พุธ	09:00-09:50	SC1-102
347	4	10	2568	1	ม.1	2	พุธ	10:00-10:50	SC1-102
343	11	1	2568	1	ม.1	2	พุธ	12:00-12:50	SC1-102
342	8	9	2568	1	ม.1	2	พุธ	13:00-13:50	SC1-102
289	103	53	2568	1	ม.4	1	พุธ	15:00-15:50	
337	9	3	2568	1	ม.1	3	อังคาร	12:00-12:50	SC1-102
340	3	1	2568	1	ม.1	2	อังคาร	09:00-09:50	SC1-102
351	295	52	2568	1	ม.4	2	จันทร์	11:00-11:50	SC2-102
352	62	26	2568	1	ม.3	3	อังคาร	14:00-14:50	SC1-303
353	296	49	2568	1	ม.4	2	จันทร์	13:00-13:50	SC2-102
354	56	31	2568	1	ม.3	3	อังคาร	15:00-15:50	Dorm
355	101	63	2568	1	ม.4	2	จันทร์	14:00-14:50	SC2-102
356	54	24	2568	1	ม.3	3	พุธ	08:00-08:50	SC1-303
357	92	42	2568	1	ม.4	2	จันทร์	15:00-15:50	SC2-102
358	60	29	2568	1	ม.3	3	พุธ	09:00-09:50	SC1-303
359	60	29	2568	1	ม.3	3	พุธ	10:00-10:50	SC1-303
360	55	26	2568	1	ม.3	3	พุธ	12:00-12:50	SC1-303
361	47	9	2568	2	ม.2	1	อังคาร	09:00-09:50	SC1-201
363	3	1	2568	1	ม.1	2	พฤหัสบดี	08:00-08:50	SC1-102
364	47	9	2568	2	ม.2	1	อังคาร	10:00-10:50	SC1-201
365	1	2	2568	1	ม.1	2	พฤหัสบดี	09:00-09:50	SC1-102
366	83	35	2568	1	ม.3	3	พุธ	13:00-13:50	SC1-303
367	13	11	2568	1	ม.1	2	พฤหัสบดี	10:00-10:50	SC1-102
368	86	36	2568	1	ม.4	2	อังคาร	09:00-09:50	SC2-102
411	3	1	2568	1	ม.1	3	พุธ	08:00-08:50	SC1-103
369	6	4	2568	1	ม.1	2	พฤหัสบดี	12:00-12:50	SC1-102
362	87	37	2568	1	ม.4	2	อังคาร	08:00-08:50	SC2-102
370	46	19	2568	2	ม.2	1	อังคาร	12:00-12:50	SC1-201
371	7	5	2568	1	ม.1	2	พฤหัสบดี	13:00-13:50	SC1-102
372	53	25	2568	1	ม.3	3	พุธ	14:00-14:50	SC1-303
373	7	5	2568	1	ม.1	2	พฤหัสบดี	14:00-14:50	SC1-102
374	78	5	2568	1	ม.1	2	พฤหัสบดี	15:00-15:50	Dorm
375	95	45	2568	1	ม.4	2	อังคาร	10:00-10:50	SC2-102
376	85	24	2568	1	ม.3	3	พุธ	15:00-15:50	SC1-303
377	95	45	2568	1	ม.4	2	อังคาร	11:00-11:50	SC2-102
378	59	19	2568	1	ม.3	3	พฤหัสบดี	08:00-08:50	SC1-303
379	11	1	2568	1	ม.1	2	ศุกร์	09:00-09:50	SC1-102
380	46	19	2568	2	ม.2	1	อังคาร	13:00-13:50	SC1-201
381	59	19	2568	1	ม.3	3	พฤหัสบดี	09:00-09:50	SC1-303
382	94	44	2568	1	ม.4	2	อังคาร	13:00-13:50	SC2-102
383	10	3	2568	1	ม.1	2	ศุกร์	10:00-10:50	SC1-102
384	13	11	2568	1	ม.1	2	ศุกร์	12:00-12:50	SC1-102
385	297	50	2568	1	ม.4	2	อังคาร	14:00-14:50	SC2-102
386	297	50	2568	1	ม.4	2	อังคาร	15:00-15:50	SC2-102
387	55	26	2568	1	ม.3	3	พฤหัสบดี	10:00-10:50	SC1-303
388	54	24	2568	1	ม.3	3	พฤหัสบดี	12:00-12:50	SC1-303
389	28	24	2568	1	ม.3	3	พฤหัสบดี	14:00-14:50	SC1-303
390	56	31	2568	1	ม.3	3	พฤหัสบดี	14:00-14:50	SC1-303
412	2	7	2568	1	ม.1	3	พุธ	09:00-09:50	SC1-103
397	5	8	2568	1	ม.1	3	จันทร์	08:00-08:50	SC1-103
398	84	31	2568	1	ม.3	3	พฤหัสบดี	15:00-15:50	SC1-303
396	9	3	2568	1	ม.1	3	จันทร์	09:00-09:50	SC1-103
395	1	2	2568	1	ม.1	3	จันทร์	10:00-10:50	SC1-103
393	7	5	2568	1	ม.1	3	จันทร์	12:00-12:50	SC1-103
391	7	5	2568	1	ม.1	3	จันทร์	13:00-13:50	SC1-103
399	53	25	2568	1	ม.3	3	ศุกร์	08:00-08:50	SC1-303
400	89	39	2568	1	ม.4	2	พุธ	10:00-10:50	SC2-102
401	57	28	2568	1	ม.3	3	ศุกร์	09:00-09:50	SC1-303
403	64	33	2568	1	ม.3	3	ศุกร์	10:00-10:50	SC1-303
409	41	14	2568	2	ม.2	1	อังคาร	14:00-14:50	SC1-201
410	3	1	2568	1	ม.1	3	อังคาร	08:00-08:50	SC1-103
408	9	3	2568	1	ม.1	3	อังคาร	09:00-09:50	SC1-103
406	10	3	2568	1	ม.1	3	อังคาร	10:00-10:50	SC1-103
405	5	8	2568	1	ม.1	3	อังคาร	12:00-12:50	SC1-103
404	12	12	2568	1	ม.1	3	อังคาร	13:00-13:50	SC1-103
413	41	14	2568	2	ม.2	1	อังคาร	15:00-15:50	SC1-201
414	2	7	2568	1	ม.1	3	พุธ	10:00-10:50	SC1-103
415	11	1	2568	1	ม.1	3	พุธ	12:00-12:50	SC1-103
416	11	1	2568	1	ม.1	3	พุธ	13:00-13:50	SC1-103
417	13	11	2568	1	ม.1	3	พุธ	14:00-14:50	SC1-103
418	5	8	2568	1	ม.1	3	พฤหัสบดี	09:00-09:50	SC1-103
419	4	10	2568	1	ม.1	3	พฤหัสบดี	10:00-10:50	SC1-103
420	9	3	2568	1	ม.1	3	พฤหัสบดี	12:00-12:50	SC1-103
421	2	7	2568	1	ม.1	3	พฤหัสบดี	13:00-13:50	SC1-103
422	11	1	2568	1	ม.1	3	พฤหัสบดี	14:00-14:50	SC1-103
423	78	5	2568	1	ม.1	3	พฤหัสบดี	15:00-15:50	Dorm
424	10	3	2568	1	ม.1	3	ศุกร์	09:00-09:50	SC1-103
425	40	13	2568	2	ม.2	1	พุธ	08:00-08:50	SC1-201
426	1	2	2568	1	ม.1	3	ศุกร์	10:00-10:50	SC1-103
427	8	9	2568	1	ม.1	3	ศุกร์	12:00-12:50	SC1-103
428	8	9	2568	1	ม.1	3	ศุกร์	13:00-13:50	SC1-103
429	103	53	2568	1	ม.4	2	พุธ	15:00-15:50	SC2-102
392	88	38	2568	1	ม.4	2	พุธ	08:00-08:50	SC2-102
431	298	37	2568	1	ม.4	2	พุธ	13:00-13:50	SC2-102
432	94	44	2568	1	ม.4	2	พฤหัสบดี	08:00-08:50	SC2-102
433	95	45	2568	1	ม.4	2	พฤหัสบดี	10:00-10:50	SC2-102
434	50	15	2568	2	ม.2	1	พุธ	09:00-09:50	SC1-201
435	50	15	2568	2	ม.2	1	พุธ	10:00-10:50	SC1-201
430	296	44	2568	1	ม.4	2	พฤหัสบดี	09:00-09:50	SC2-102
436	90	40	2568	1	ม.4	2	พฤหัสบดี	13:00-13:50	SC2-102
437	86	36	2568	1	ม.4	2	พฤหัสบดี	14:00-14:50	SC2-102
439	44	16	2568	2	ม.2	1	พุธ	12:00-12:50	SC1-201
440	93	43	2568	1	ม.4	2	ศุกร์	08:00-08:50	SC2-102
441	272	47	2568	1	ม.6	1	จันทร์	09:00-09:50	SC2-301
438	264	71	2568	1	ม.6	1	จันทร์	08:00-08:50	SC2-301
442	91	41	2568	1	ม.4	2	ศุกร์	09:00-09:50	SC2-102
443	62	56	2568	1	ม.1	1	จันทร์	08:00-08:50	SC2-201
444	102	49	2568	1	ม.4	2	ศุกร์	13:00-13:50	SC2-102
445	263	70	2568	1	ม.6	1	จันทร์	10:00-10:50	SC2-301
499	270	77	2568	1	ม.6	1	ศุกร์	10:00-10:50	SC2-301
447	271	46	2568	1	ม.6	1	จันทร์	13:00-13:50	SC2-301
448	271	46	2568	1	ม.6	1	จันทร์	14:00-14:50	SC2-301
449	90	40	2568	1	ม.4	3	จันทร์	09:00-09:50	SC2-103
446	87	37	2568	1	ม.4	3	จันทร์	08:00-08:50	SC2-103
450	277	73	2568	1	ม.6	1	จันทร์	15:00-15:50	SC2-301
451	328	52	2568	1	ม.4	3	จันทร์	10:00-10:50	SC2-103
452	262	69	2568	1	ม.6	1	อังคาร	08:00-08:50	SC2-301
453	266	73	2568	1	ม.6	1	อังคาร	09:00-09:50	SC2-301
454	152	56	2568	1	ม.5	1	จันทร์	08:00-08:50	SC2-201
455	160	46	2568	1	ม.5	1	จันทร์	09:00-09:50	SC2-201
456	270	77	2568	1	ม.6	1	อังคาร	10:00-10:50	SC2-301
458	270	71	2568	1	ม.6	1	อังคาร	11:00-11:50	SC2-301
459	332	40	2568	1	ม.4	3	จันทร์	11:00-11:50	SC2-103
460	268	74	2568	1	ม.6	1	อังคาร	13:00-13:50	SC2-301
461	86	36	2568	1	ม.4	3	จันทร์	13:00-13:50	SC2-103
462	88	38	2568	1	ม.4	3	จันทร์	14:00-14:50	SC2-103
463	272	47	2568	1	ม.6	1	อังคาร	14:00-14:50	SC2-301
464	154	58	2568	1	ม.5	1	จันทร์	10:00-10:50	SC2-101
465	272	47	2568	1	ม.6	1	อังคาร	15:00-15:50	SC2-301
466	159	63	2568	1	ม.5	1	จันทร์	11:00-11:50	SC2-101
467	331	50	2568	1	ม.4	3	จันทร์	15:00-15:50	SC2-103
468	271	46	2568	1	ม.6	1	พุธ	08:00-08:50	SC2-301
469	162	48	2568	1	ม.5	1	จันทร์	13:00-13:50	SC2-101
470	265	72	2568	1	ม.6	1	พุธ	09:00-09:50	SC2-301
471	162	48	2568	1	ม.5	1	จันทร์	14:00-14:50	SC2-101
472	274	76	2568	1	ม.6	1	พุธ	11:00-11:50	SC2-301
473	88	38	2568	1	ม.4	3	อังคาร	08:00-08:50	SC2-103
474	263	70	2568	1	ม.6	1	พุธ	13:00-13:50	SC2-301
476	158	48	2568	1	ม.5	1	จันทร์	15:00-15:50	SC2-101
477	273	48	2568	1	ม.6	1	พุธ	14:00-14:50	SC2-301
478	273	48	2568	1	ม.6	1	พุธ	15:00-15:50	SC2-301
479	93	43	2568	1	ม.4	3	อังคาร	10:00-10:50	SC2-103
480	264	48	2568	1	ม.6	1	พฤหัสบดี	08:00-08:50	SC2-301
481	91	41	2568	1	ม.4	3	อังคาร	11:00-11:50	SC2-103
475	94	44	2568	1	ม.4	3	อังคาร	09:00-09:50	SC2-103
482	275	65	2568	1	ม.6	1	พฤหัสบดี	09:00-09:50	SC2-301
483	101	57	2568	1	ม.4	3	อังคาร	14:00-14:50	SC2-103
484	328	52	2568	1	ม.4	3	พุธ	08:00-08:50	SC2-103
485	269	76	2568	1	ม.6	1	พฤหัสบดี	10:00-10:50	SC2-301
486	267	75	2568	1	ม.6	1	พฤหัสบดี	11:00-11:50	SC2-301
487	101	53	2568	1	ม.4	3	พุธ	10:00-10:50	SC2-103
488	266	73	2568	1	ม.6	1	พฤหัสบดี	13:00-13:50	SC2-301
489	86	37	2568	1	ม.4	3	พุธ	11:00-11:50	SC2-103
490	262	69	2568	1	ม.6	1	พฤหัสบดี	14:00-14:50	SC2-301
491	90	40	2568	1	ม.4	3	พุธ	13:00-13:50	SC2-103
492	329	53	2568	1	ม.4	3	พุธ	14:00-14:50	SC2-103
493	273	48	2568	1	ม.6	1	ศุกร์	08:00-08:50	SC2-301
494	103	53	2568	1	ม.4	3	พุธ	15:00-15:50	SC2-103
495	49	17	2568	2	ม.2	1	พุธ	13:00-13:50	SC1-201
496	89	39	2568	1	ม.4	3	พฤหัสบดี	08:00-08:50	SC2-103
497	269	76	2568	1	ม.6	1	ศุกร์	09:00-09:50	SC2-301
498	331	50	2568	1	ม.4	3	พฤหัสบดี	09:00-09:50	SC2-103
500	151	55	2568	1	ม.5	1	อังคาร	08:00-08:50	SC2-101
501	92	42	2568	1	ม.4	3	พฤหัสบดี	10:00-10:50	SC2-103
502	274	76	2568	1	ม.6	1	ศุกร์	11:00-11:50	SC2-301
503	87	37	2568	1	ม.4	3	พฤหัสบดี	11:00-11:50	SC2-103
504	34	9	2568	2	ม.2	2	จันทร์	08:00-08:50	SC1-201
505	34	9	2568	2	ม.2	2	จันทร์	08:00-08:50	SC1-201
506	330	43	2568	1	ม.4	3	พฤหัสบดี	13:00-13:50	SC2-103
507	161	47	2568	1	ม.5	1	อังคาร	09:00-09:50	SC2-101
508	34	9	2568	2	ม.2	2	จันทร์	08:00-08:50	SC1-202
509	94	44	2568	1	ม.4	3	ศุกร์	08:00-08:50	SC2-103
510	161	47	2568	1	ม.5	1	อังคาร	10:00-10:50	SC2-201
511	158	62	2568	1	ม.5	1	อังคาร	11:00-11:50	SC2-201
512	276	78	2568	1	ม.6	1	ศุกร์	13:00-13:50	SC2-301
513	329	53	2568	1	ม.4	3	ศุกร์	09:00-09:50	SC2-103
514	153	57	2568	1	ม.5	1	อังคาร	13:00-13:50	SC2-201
515	102	62	2568	1	ม.4	3	ศุกร์	13:00-13:50	SC2-103
516	152	56	2568	1	ม.5	1	อังคาร	14:00-14:50	SC2-201
519	34	9	2568	1	ม.2	2	จันทร์	09:00-09:50	SC1-202
517	266	73	2568	1	ม.6	2	จันทร์	08:00-08:50	SC2-302
521	158	62	2568	1	ม.5	3	จันทร์	08:00-08:50	SC2-203
522	35	17	2568	1	ม.2	2	จันทร์	12:00-12:50	SC1-202
585	161	47	2568	1	ม.5	1	ศุกร์	09:00-09:50	SC2-201
518	264	71	2568	1	ม.6	2	จันทร์	09:00-09:50	SC2-302
523	150	54	2568	1		3	จันทร์	09:00-09:50	SC2-203
524	31	16	2568	1	ม.2	2	จันทร์	13:00-13:50	SC1-202
525	30	18	2568	1	ม.2	2	จันทร์	14:00-14:50	SC1-202
526	150	54	2568	1	ม.5	3	จันทร์	09:00-09:50	SC2-203
527	165	65	2568	1	ม.5	1	พุธ	08:00-08:50	SC2-201
528	317	78	2568	1	ม.6	2	จันทร์	11:00-11:50	SC2-302
529	150	43	2568	1	ม.5	1	พุธ	09:00-09:50	SC2-201
530	154	58	2568	1	ม.5	3	จันทร์	11:00-11:50	SC2-203
531	318	78	2568	1	ม.6	2	จันทร์	13:00-13:50	SC2-302
532	160	46	2568	1	ม.5	1	พุธ	10:00-10:50	SC2-201
533	160	46	2568	1	ม.5	1	พุธ	11:00-11:50	SC2-201
534	82	2	2568	1	ม.2	2	จันทร์	15:00-15:50	SC1-202
535	151	55	2568	1	ม.5	3	จันทร์	13:00-13:50	SC2-203
536	277	75	2568	1	ม.6	2	จันทร์	15:00-15:50	SC2-301
537	159	63	2568	1	ม.5	1	พุธ	13:00-13:50	SC2-201
538	28	14	2568	1	ม.2	2	อังคาร	08:00-08:50	SC1-202
539	339	68	2568	1	ม.5	3	จันทร์	14:00-14:50	SC2-203
540	269	76	2568	1	ม.6	2	อังคาร	08:00-08:50	SC2-302
541	339	68	2568	1	ม.5	3	จันทร์	15:00-15:50	SC2-203
542	29	15	2568	1	ม.2	2	อังคาร	09:00-09:50	SC1-202
543	152	56	2568	1	ม.5	3	อังคาร	08:00-08:50	SC2-203
544	263	70	2568	1	ม.6	2	อังคาร	09:00-09:50	SC2-302
545	163	55	2568	1	ม.5	1	พุธ	14:00-14:50	SC2-201
546	163	55	2568	1	ม.5	1	พุธ	15:00-15:50	SC2-201
547	155	79	2568	1	ม.6	2	อังคาร	10:00-10:50	SC2-302
548	35	17	2568	1	ม.2	2	อังคาร	10:00-10:50	SC1-202
550	266	73	2568	1	ม.6	2	อังคาร	11:00-11:50	SC2-302
551	153	57	2568	1	ม.5	3	อังคาร	10:00-10:50	SC2-203
552	27	13	2568	1	ม.2	2	อังคาร	12:00-12:50	SC1-202
553	157	61	2568	1	ม.5	1	พฤหัสบดี	08:00-08:50	SC2-201
554	262	69	2568	1	ม.6	2	อังคาร	13:00-13:50	SC2-302
555	343	61	2568	1	ม.5	3	อังคาร	13:00-13:50	SC2-203
556	151	55	2568	1	ม.5	1	พฤหัสบดี	09:00-09:50	SC2-201
557	156	61	2568	1	ม.5	3	อังคาร	14:00-14:50	SC2-203
558	30	9	2568	1	ม.2	2	อังคาร	13:00-13:50	SC1-202
559	162	48	2568	1	ม.5	1	พฤหัสบดี	10:00-10:50	SC2-201
560	275	79	2568	1	ม.6	2	อังคาร	15:00-15:50	SC2-302
561	155	59	2568	1	ม.5	1	พฤหัสบดี	11:00-11:50	SC2-201
563	262	69	2568	1	ม.6	2	พุธ	08:00-08:50	SC2-302
564	151	55	2568	1	ม.5	3	พุธ	09:00-09:50	SC2-203
565	316	80	2568	1	ม.6	2	พุธ	09:00-09:50	SC2-302
566	31	16	2568	1	ม.2	2	พุธ	08:00-08:50	SC1-202
568	268	74	2568	1	ม.6	2	พุธ	10:00-10:50	SC2-302
569	341	64	2568	1	ม.5	3	พุธ	10:00-10:50	SC2-203
570	265	72	2568	1	ม.6	2	พุธ	13:00-13:50	SC2-302
571	158	62	2568	1	ม.5	1	พฤหัสบดี	14:00-14:50	SC2-201
572	341	58	2568	1	ม.5	3	พุธ	11:00-11:50	SC2-203
567	342	64	2568	1	ม.5	1	พฤหัสบดี	13:00-13:50	SC2-201
573	263	70	2568	1	ม.6	2	พุธ	14:00-14:50	SC2-302
574	28	14	2568	1	ม.2	2	พุธ	09:00-09:50	SC1-202
575	156	60	2568	1	ม.5	1	พฤหัสบดี	15:00-15:50	SC2-201
577	316	80	2568	1	ม.6	2	พุธ	15:00-15:50	SC2-302
578	154	58	2568	1	ม.5	1	ศุกร์	08:00-08:50	SC2-201
579	158	62	2568	1	ม.5	3	พุธ	13:00-13:50	SC2-203
580	28	14	2568	1	ม.2	2	พุธ	10:00-10:50	SC1-202
581	264	71	2568	1	ม.6	2	พฤหัสบดี	08:00-08:50	SC2-302
582	154	58	2568	1	ม.5	3	พฤหัสบดี	08:00-08:50	SC2-203
584	269	76	2568	1	ม.6	2	พฤหัสบดี	09:00-09:50	SC2-302
586	152	56	2568	1	ม.5	3	พฤหัสบดี	09:00-09:50	SC2-203
587	157	51	2568	1	ม.5	3	พฤหัสบดี	10:00-10:50	SC2-203
588	29	15	2568	1	ม.2	2	พุธ	13:00-13:50	SC1-202
589	320	73	2568	1	ม.6	2	พฤหัสบดี	11:00-11:50	SC2-302
590	340	67	2568	1	ม.5	3	พฤหัสบดี	13:00-13:50	SC2-203
591	321	70	2568	1	ม.6	2	พฤหัสบดี	14:00-14:50	SC2-302
592	159	63	2568	1	ม.5	1	ศุกร์	10:00-10:50	SC2-201
593	155	59	2568	1	ม.5	3	พฤหัสบดี	14:00-14:50	SC2-203
594	267	75	2568	1	ม.6	2	ศุกร์	10:00-10:50	SC2-302
595	150	54	2568	1	ม.5	1	ศุกร์	11:00-11:50	SC2-201
562	39	17	2568	1	ม.2	2	อังคาร	14:00-14:50	SC1-202
576	340	67	2568	1	ม.5	3	อังคาร	11:00-11:50	
596	341	64	2568	1	ม.5	3	ศุกร์	09:00-09:50	SC2-203
598	318	81	2568	1	ม.6	2	ศุกร์	11:00-11:50	SC2-302
600	150	54	2568	1	ม.5	3	ศุกร์	11:00-11:50	SC2-203
583	29	15	2568	1	ม.2	2	พุธ	12:00-12:50	SC1-202
601	277	77	2568	1	ม.6	2	ศุกร์	13:00-13:50	SC2-302
597	80	6	2568	1	ม.2	2	พุธ	14:00-14:50	SC1-202
669	151	55	2568	1	ม.5	2	จันทร์	10:00-10:50	SC2-202
604	262	69	2568	1	ม.6	3	จันทร์	08:00-08:50	SC2-303
605	266	73	2568	1	ม.6	3	จันทร์	09:00-09:50	SC2-303
606	94	76	2568	1	ม.6	3	จันทร์	10:00-10:50	SC2-303
607	264	71	2568	1	ม.6	3	จันทร์	11:00-11:50	SC2-303
609	275	80	2568	1		3	จันทร์	15:00-15:50	SC2-303
608	268	74	2568	1	ม.6	3	จันทร์	13:00-13:50	SC2-303
610	277	82	2568	1	ม.6	3	จันทร์	15:00-15:50	Dorm
611	275	65	2568	1	ม.6	3	อังคาร	08:00-08:50	SC2-303
612	262	69	2568	1	ม.6	3	อังคาร	09:00-09:50	SC2-303
661	30	18	2568	1	ม.2	3	พฤหัสบดี	13:00-13:50	SC1-203
613	354	70	2568	1	ม.6	3	อังคาร	10:00-10:50	SC2-303
614	267	75	2568	1	ม.6	3	อังคาร	11:00-11:50	SC2-303
615	265	72	2568	1	ม.6	3	พุธ	08:00-08:50	SC2-303
616	353	70	2568	1	ม.6	3	พุธ	09:00-09:50	SC2-303
617	353	70	2568	1	ม.6	3	พุธ	10:00-10:50	SC2-303
618	263	70	2568	1	ม.6	3	พุธ	11:00-11:50	SC2-303
619	269	76	2568	1	ม.6	3	พฤหัสบดี	08:00-08:50	SC2-303
620	264	71	2568	1	ม.6	3	พฤหัสบดี	09:00-09:50	SC2-303
621	357	73	2568	1	ม.6	3	พฤหัสบดี	11:00-11:50	SC2-303
622	263	70	2568	1	ม.6	3	ศุกร์	08:00-08:50	SC2-303
623	319	74	2568	1	ม.6	3	ศุกร์	09:00-09:50	SC2-303
624	266	73	2568	1	ม.6	3	ศุกร์	10:00-10:50	SC2-303
625	358	73	2568	1	ม.6	3	ศุกร์	11:00-11:50	SC2-303
626	276	79	2568	1	ม.6	3	ศุกร์	13:00-13:50	SC2-303
627	27	13	2568	1	ม.2	2	จันทร์	10:00-10:50	SC1-202
628	27	13	2568	1	ม.2	2	พฤหัสบดี	08:00-08:50	SC1-202
629	35	17	2568	1	ม.2	2	พฤหัสบดี	09:00-09:50	SC1-202
630	31	16	2568	1	ม.2	2	พฤหัสบดี	10:00-10:50	SC1-202
631	33	19	2568	1	ม.2	2	พฤหัสบดี	12:00-12:50	SC1-202
632	33	19	2568	1	ม.2	2	พฤหัสบดี	13:00-13:50	SC1-202
633	37	15	2568	1	ม.2	2	ศุกร์	08:00-08:50	SC1-202
634	29	15	2568	1	ม.2	2	ศุกร์	09:00-09:50	SC1-202
655	32	22	2568	1	ม.2	3	พุธ	14:00-14:50	
636	36	17	2568	1	ม.2	2	ศุกร์	12:00-12:50	SC1-202
637	36	17	2568	1	ม.2	2	อังคาร	15:00-15:50	SC1-202
638	31	16	2568	1	ม.2	3	จันทร์	08:00-08:50	SC1-203
639	37	15	2568	1	ม.2	3	จันทร์	09:00-09:50	SC1-203
640	28	14	2568	1	ม.2	3	จันทร์	10:00-10:50	SC1-203
641	35	17	2568	1	ม.2	3	จันทร์	12:00-12:50	SC1-203
642	30	18	2568	1	ม.2	3	จันทร์	13:00-13:50	SC1-203
643	29	15	2568	1	ม.2	3	จันทร์	14:00-14:50	SC1-203
644	82	6	2568	1	ม.2	3	จันทร์	15:00-15:50	SC1-203
645	35	17	2568	1	ม.2	3	อังคาร	08:00-08:50	SC1-203
646	34	9	2568	1	ม.2	3	อังคาร	09:00-09:50	SC1-203
647	34	9	2568	1	ม.2	3	อังคาร	10:00-10:50	SC1-203
648	33	19	2568	1	ม.2	3	อังคาร	12:00-12:50	SC1-203
649	33	19	2568	1	ม.2	3	อังคาร	13:00-13:50	SC1-203
650	27	13	2568	1	ม.2	3	พุธ	08:00-08:50	SC1-203
651	37	15	2568	1	ม.2	3	พุธ	09:00-09:50	SC1-203
652	37	15	2568	1	ม.2	3	พุธ	10:00-10:50	SC1-203
653	31	16	2568	1	ม.2	3	พุธ	12:00-12:50	SC1-203
654	36	17	2568	1	ม.2	3	พุธ	13:00-13:50	SC1-203
656	81	10	2568	1	ม.2	3	พุธ	15:00-15:50	Dorm
603	81	22	2568	1	ม.2	2	พุธ	15:00-15:50	Dorm
657	31	16	2568	1	ม.2	3	พฤหัสบดี	08:00-08:50	SC1-203
658	29	15	2568	1	ม.2	3	พฤหัสบดี	09:00-09:50	SC1-203
659	27	13	2568	1	ม.2	3	พฤหัสบดี	10:00-10:50	SC1-203
660	80	6	2568	1	ม.2	3	พฤหัสบดี	12:00-12:50	SC1-203
662	39	17	2568	1	ม.2	3	พฤหัสบดี	14:00-14:50	SC1-203
663	36	17	2568	1	ม.2	3	พฤหัสบดี	15:00-15:50	SC1-203
664	35	17	2568	1	ม.2	3	ศุกร์	08:00-08:50	SC1-203
665	28	14	2568	1	ม.2	3	ศุกร์	09:00-09:50	SC1-203
666	28	14	2568	1	ม.2	3	ศุกร์	10:00-10:50	SC1-203
667	37	15	2568	1	ม.2	3	ศุกร์	12:00-12:50	SC1-203
602	150	54	2568	1	ม.5	2	จันทร์	08:00-08:50	SC2-202
670	153	57	2568	1	ม.5	2	จันทร์	11:00-11:50	
668	158	62	2568	1	ม.5	2	จันทร์	09:00-09:50	SC2-202
671	159	63	2568	1	ม.5	2	จันทร์	13:00-13:50	SC2-202
672	159	63	2568	1	ม.5	2	จันทร์	14:00-14:50	SC2-202
673	155	59	2568	1	ม.5	2	อังคาร	08:00-08:50	SC2-202
674	152	56	2568	1	ม.5	2	อังคาร	09:00-09:50	SC2-202
675	305	54	2568	1	ม.5	2	อังคาร	10:00-10:50	SC2-202
677	158	62	2568	1	ม.5	2	อังคาร	13:00-13:50	SC2-202
635	32	22	2568	1	ม.2	2	ศุกร์	10:00-10:50	SC1-202
599	166	82	2568	1	ม.5	1	ศุกร์	13:00-13:50	
676	156	60	2568	1	ม.5	2	อังคาร	11:00-11:50	SC2-202
678	167	67	2568	1	ม.5	2	อังคาร	15:00-15:50	
679	151	55	2568	1	ม.5	2	พุธ	08:00-08:50	SC2-202
680	154	58	2568	1	ม.5	2	พุธ	09:00-09:50	SC2-202
681	157	61	2568	1	ม.5	2	พุธ	10:00-10:50	SC2-202
682	297	66	2568	1	ม.5	2	พุธ	11:00-11:50	SC2-202
684	310	34	2568	1	ม.5	2	พุธ	15:00-15:50	SC2-202
683	308	61	2568	1	ม.5	2	พุธ	14:00-14:50	SC2-202
685	152	56	2568	1	ม.5	2	พฤหัสบดี	08:00-08:50	SC2-202
686	306	64	2568	1	ม.5	2	พฤหัสบดี	09:00-09:50	SC2-202
687	154	58	2568	1	ม.5	2	พฤหัสบดี	10:00-10:50	SC2-202
688	150	54	2568	1	ม.5	2	พฤหัสบดี	11:00-11:50	SC2-202
689	165	65	2568	1	ม.5	2	พฤหัสบดี	13:00-13:50	ห้องแนะแนว
690	297	66	2568	1	ม.5	2	ศุกร์	08:00-08:50	SC2-202
691	159	63	2568	1	ม.5	2	ศุกร์	09:00-09:50	SC2-202
692	306	64	2568	1	ม.5	2	ศุกร์	11:00-11:50	SC2-202
694	2	7	2568	1	ม.1	1	อังคาร	08:00-08:50	SC1-101
255	8	9	2568	1	ม.1	1	พุธ	12:00-12:50	SC1-101
695	8	9	2568	1	ม.1	1	พุธ	13:00-13:50	SC1-101
696	28	14	2568	1	ม.2	1	จันทร์	09:00-09:50	SC1-201
698	395	27	2568	1	ม.3	1	พุธ	09:00-09:50	SC3-301
697	395	27	2568	1	ม.3	1	อังคาร	15:00-15:50	SC3-301
699	82	3	2568	1	ม.2	1	จันทร์	15:00-15:50	SC1-201
700	396	77	2568	1	ม.6	2	ศุกร์	08:00-08:50	SC3-302
701	396	77	2568	1	ม.6	2	ศุกร์	09:00-09:50	SC3-302
702	396	77	2568	1	ม.6	2	อังคาร	14:00-14:50	SC3-302
703	61	27	2568	1	ม.3	2	จันทร์	13:00-13:50	SC2-201
704	61	27	2568	1	ม.3	2	อังคาร	08:00-08:50	SC2-201
705	61	27	2568	1	ม.3	2	พฤหัสบดี	13:00-13:50	SC2-202
706	395	27	2568	1	ม.3	2	พุธ	08:00-08:50	SC2-201
707	395	27	2568	1	ม.3	2	ศุกร์	08:00-08:50	SC2-201
708	56	31	2568	1	ม.3	2	พฤหัสบดี	10:00-10:50	SC2-201
709	59	19	2568	1	ม.3	2	จันทร์	15:00-15:50	SC2-201
710	319	70	2568	1	ม.6	2	จันทร์	14:00-14:50	SC1-202
711	388	81	2568	1	ม.6	3	พุธ	13:00-13:50	SC1-202
712	388	81	2568	1	ม.6	3	พุธ	14:00-14:50	SC2-201
713	382	79	2568	1	ม.6	3	พฤหัสบดี	15:00-15:50	SC2-201
714	85	24	2568	1	ม.3	2	พุธ	15:00-15:50	SC2-201
715	395	27	2568	1	ม.3	3	จันทร์	09:00-09:50	SC3-301
716	395	27	2568	1	ม.3	3	อังคาร	12:00-12:50	SC3-301
717	375	40	2568	1	ม.4	2	พุธ	11:00-11:50	SC2-201
718	375	40	2568	1	ม.4	2	พฤหัสบดี	15:00-15:50	SC2-201
719	54	24	2568	1	ม.3	3	พฤหัสบดี	13:00-13:50	SC3-301
720	402	14	2568	1	ม.2	3	อังคาร	14:00-14:50	SC2-202
721	402	14	2568	1	ม.2	3	อังคาร	15:00-15:50	SC2-202
722	9	3	2568	1	ม.1	2	อังคาร	12:00-12:50	SC1-102
693	166	82	2568	1	ม.5	2	ศุกร์	13:00-13:50	
723	166	82	2568	1	ม.5	3	ศุกร์	13:00-13:50	
724	386	53	2568	1	ม.5	3	จันทร์	10:00-10:50	SC3-301
725	386	53	2568	1	ม.5	3	พุธ	08:00-08:50	SC3-301
726	344	16	2568	1	ม.5	3	พุธ	14:00-14:50	SC2-201
728	345	14	2568	1	ม.5	3	อังคาร	09:00-09:50	
729	345	14	2568	1	ม.5	3	พฤหัสบดี	11:00-11:50	
730	165	65	2568	1	ม.5	3	ศุกร์	08:00-08:50	
731	167	67	2568	1	ม.5	1	อังคาร	15:00-15:50	
732	167	67	2568	1	ม.5	3	อังคาร	15:00-15:50	
733	61	27	2568	1	ม.3	1	ศุกร์	08:00-08:50	SC1-101
\.


--
-- TOC entry 5330 (class 0 OID 28716)
-- Dependencies: 272
-- Data for Name: subjects; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.subjects (id, subject_code, name, credit, name_th, name_en, subject_type, subject_group, level, total_hours, description, year, semester) FROM stdin;
364	ก21104	Guidance subject 2	\N	แนะแนว 2	Guidance subject 2	กิจกรรม	กิจกรรมพัฒนาผู้เรียน	ม.1	1	\N	2568	2
365	ก21105	Senior Scout 2	\N	ลูกเสือ-เนตรนารี 2	Senior Scout 2	กิจกรรม	กิจกรรมพัฒนาผู้เรียน	ม.1	1	\N	2568	2
366	ก21106	Club Activity 2	\N	ชุมนุม 2	Club Activity 2	กิจกรรม	กิจกรรมพัฒนาผู้เรียน	ม.1	1	\N	2568	2
367	ก22104	Guidance subject 4	\N	แนะแนว 4	Guidance subject 4	กิจกรรม	กิจกรรมพัฒนาผู้เรียน	ม.2	1	\N	2568	2
368	ก22105	Senior Scout 4	\N	ลูกเสือ-เนตรนารี 4	Senior Scout 4	กิจกรรม	กิจกรรมพัฒนาผู้เรียน	ม.2	1	\N	2568	2
369	ก22106	Club Activity 4	\N	ชุมนุม 4	Club Activity 4	กิจกรรม	กิจกรรมพัฒนาผู้เรียน	ม.2	1	\N	2568	2
370	ก23104	Guidance subject 6	\N	แนะแนว 6	Guidance subject 6	กิจกรรม	กิจกรรมพัฒนาผู้เรียน	ม.3	1	\N	2568	2
371	ก23105	Senior Scout 6	\N	ลูกเสือ-เนตรนารี 6	Senior Scout 6	กิจกรรม	กิจกรรมพัฒนาผู้เรียน	ม.3	1	\N	2568	2
372	ก23106	Club Activity 6	\N	ชุมนุม 6	Club Activity 6	กิจกรรม	กิจกรรมพัฒนาผู้เรียน	ม.3	1	\N	2568	2
167	ก32103	Social Activity 4	\N	กิจกรรมเพื่อสังคม 4	Social Activity 4	กิจกรรม	กิจกรรมพัฒนาผู้เรียน	ม.5	1	\N	2569	1
13	จ21201	Chinese 1	1.0	ภาษาจีน 1	Chinese 1	เพิ่มเติม	ภาษาต่างประเทศ	ม.1	2	\N	2568	1
2	ว21101	Basic Science 1	1.5	วิทยาศาสตร์พื้นฐาน 1	Basic Science 1	พื้นฐาน	วิทยาศาสตร์	ม.1	3	\N	2568	1
3	ค21101	Basic Mathematics 1	1.5	คณิตศาสตร์พื้นฐาน 1	Basic Mathematics 1	พื้นฐาน	คณิตศาสตร์	ม.1	3	\N	2568	1
4	พ21101	Health Education 1	1.0	สุขศึกษา 1	Health Education 1	พื้นฐาน	สุขศึกษาและพลศึกษา	ม.1	2	\N	2568	1
5	ส21101	Social Studies 1	1.5	สังคมศึกษา 1	Social Studies 1	พื้นฐาน	สังคมศึกษา ศาสนาและวัฒนธรรม	ม.1	3	\N	2568	1
6	ส21102	History 1	0.5	ประวัติศาสตร์ 1	History 1	พื้นฐาน	สังคมศึกษา ศาสนาและวัฒนธรรม	ม.1	1	\N	2568	1
7	ศ21101	Art 1	1.0	ศิลปะ 1	Art 1	พื้นฐาน	ศิลปะ	ม.1	2	\N	2568	1
8	ง21101	Career & Technology 1	1.0	การงานอาชีพและเทคโนโลยี 1	Career & Technology 1	พื้นฐาน	การงานอาชีพและเทคโนโลยี	ม.1	2	\N	2568	1
9	อ21101	Basic English 1	1.5	ภาษาอังกฤษพื้นฐาน 1	Basic English 1	พื้นฐาน	ภาษาต่างประเทศ	ม.1	3	\N	2568	1
10	อ21201	English Listening-Speaking 1	1.0	ภาษาอังกฤษฟัง - พูด 1	English Listening-Speaking 1	เพิ่มเติม	ภาษาต่างประเทศ	ม.1	2	\N	2568	1
11	ค21201	Additional Mathematics 1	1.0	คณิตศาสตร์เพิ่มเติม 1	Additional Mathematics 1	เพิ่มเติม	คณิตศาสตร์	ม.1	2	\N	2568	1
1	ท21101	Thai Language 1	1.5	ภาษาไทย 1	Thai Language 1	พื้นฐาน	ภาษาไทย	ม.1	3	\N	2568	1
12	ง21201	Sculpture (Clay Modeling) 1	0.5	งานปั้น 1	Sculpture (Clay Modeling) 1	เพิ่มเติม	การงานอาชีพและเทคโนโลยี	ม.1	1	\N	2568	1
14	ท21102	Thai Language 2	1.5	ภาษาไทย 2	Thai Language 2	พื้นฐาน	ภาษาไทย	ม.1	3	\N	2568	2
347	ส32205	Historical Method	0.5	ประวัติศาสตร์ภาค	Historical Method	เพิ่มเติม	สังคมศึกษา	ม.5	1	\N	2569	2
373	ท31201	Short Story	\N	การเขียนเรื่องสั่น	Short Story	เพิ่มเติม	ภาษาไทย	ม.4	1	\N	2568	1
374	ท31202	Sarakadee	\N	การเขียนสาระคดี	Sarakadee	เพิ่มเติม	ภาษาไทย	ม.4	1	\N	2568	2
15	ว21102	Basic Science 2	1.5	วิทยาศาสตร์พื้นฐาน 2	Basic Science 2	พื้นฐาน	วิทยาศาสตร์	ม.1	3	\N	2568	2
16	ค21102	Basic Mathematics 2	1.5	คณิตศาสตร์พื้นฐาน 2	Basic Mathematics 2	พื้นฐาน	คณิตศาสตร์	ม.1	3	\N	2568	2
17	พ21102	Health Education 2	1.0	สุขศึกษา 2	Health Education 2	พื้นฐาน	สุขศึกษาและพลศึกษา	ม.1	2	\N	2568	2
18	ส21103	Social Studies 2	1.5	สังคมศึกษา 2	Social Studies 2	พื้นฐาน	สังคมศึกษา ศาสนาและวัฒนธรรม	ม.1	3	\N	2568	2
19	ส21104	History 2	0.5	ประวัติศาสตร์ 2	History 2	พื้นฐาน	สังคมศึกษา ศาสนาและวัฒนธรรม	ม.1	1	\N	2568	2
20	ศ21102	Art 2	1.0	ศิลปะ 2	Art 2	พื้นฐาน	ศิลปะ	ม.1	2	\N	2568	2
21	ง21102	Career & Technology 2	1.0	การงานอาชีพและเทคโนโลยี 2	Career & Technology 2	พื้นฐาน	การงานอาชีพและเทคโนโลยี	ม.1	2	\N	2568	2
22	อ21102	Basic English 2	1.5	ภาษาอังกฤษพื้นฐาน 2	Basic English 2	พื้นฐาน	ภาษาต่างประเทศ	ม.1	3	\N	2568	2
23	อ21202	English Listening-Speaking 2	1.0	ภาษาอังกฤษฟัง - พูด 2	English Listening-Speaking 2	เพิ่มเติม	ภาษาต่างประเทศ	ม.1	2	\N	2568	2
24	ค21202	Additional Mathematics 2	1.0	คณิตศาสตร์เพิ่มเติม 2	Additional Mathematics 2	เพิ่มเติม	คณิตศาสตร์	ม.1	2	\N	2568	2
25	ง21202	Cultivation 2	0.5	การเพาะปลูก 2	Cultivation 2	เพิ่มเติม	การงานอาชีพและเทคโนโลยี	ม.1	1	\N	2568	2
26	จ21202	Chinese 2	1.0	ภาษาจีน 2	Chinese 2	เพิ่มเติม	ภาษาต่างประเทศ	ม.1	2	\N	2568	2
27	ท22101	ภาษาไทย 3	1.5	ภาษาไทย 3	Thai Language 3	พื้นฐาน	ภาษาไทย	ม.2	3	\N	2568	1
28	ว22101	Basic Science 3	1.5	วิทยาศาสตร์พื้นฐาน 3	Basic Science 3	พื้นฐาน	วิทยาศาสตร์	ม.2	3	\N	2568	1
29	ค22101	Basic Mathematics 3	1.5	คณิตศาสตร์พื้นฐาน 3	Basic Mathematics 3	พื้นฐาน	คณิตศาสตร์	ม.2	3	\N	2568	1
30	พ22101	Health Education 3	1.0	สุขศึกษา 3	Health Education 3	พื้นฐาน	สุขศึกษาและพลศึกษา	ม.2	2	\N	2568	1
31	ส22101	Social Studies 3	1.5	สังคมศึกษา 3	Social Studies 3	พื้นฐาน	สังคมศึกษา ศาสนาและวัฒนธรรม	ม.2	3	\N	2568	1
32	ส22102	History 3	0.5	ประวัติศาสตร์ 3	History 3	พื้นฐาน	สังคมศึกษา ศาสนาและวัฒนธรรม	ม.2	1	\N	2568	1
33	ศ22101	Art 3	1.0	ศิลปะ 3	Art 3	พื้นฐาน	ศิลปะ	ม.2	2	\N	2568	1
34	ง22101	Career & Technology 3	1.0	การงานอาชีพและเทคโนโลยี 3	Career & Technology 3	พื้นฐาน	การงานอาชีพและเทคโนโลยี	ม.2	2	\N	2568	1
35	อ22101	Basic English 3	1.5	ภาษาอังกฤษพื้นฐาน 3	Basic English 3	พื้นฐาน	ภาษาต่างประเทศ	ม.2	3	\N	2568	1
36	อ22201	English Listening-Speaking 3	1.0	ภาษาอังกฤษฟัง - พูด 3	English Listening-Speaking 3	เพิ่มเติม	ภาษาต่างประเทศ	ม.2	2	\N	2568	1
37	ค22201	Additional Mathematics 3	1.0	คณิตศาสตร์เพิ่มเติม 3	Additional Mathematics 3	เพิ่มเติม	คณิตศาสตร์	ม.2	2	\N	2568	1
38	ว22201	Science Project	0.5	โครงงานวิทยาศาสตร์	Science Project	เพิ่มเติม	วิทยาศาสตร์	ม.2	1	\N	2568	1
39	ญ21201	Japanese 1	1.0	ภาษาญี่ปุ่น 1	Japanese 1	เพิ่มเติม	ภาษาต่างประเทศ	ม.2	2	\N	2568	1
40	ท22102	Thai Language 4	1.5	ภาษาไทย 4	Thai Language 4	พื้นฐาน	ภาษาไทย	ม.2	3	\N	2568	2
41	ว22102	Basic Science 4	1.5	วิทยาศาสตร์พื้นฐาน 4	Basic Science 4	พื้นฐาน	วิทยาศาสตร์	ม.2	3	\N	2568	2
42	ค22102	Basic Mathematics 4	1.5	คณิตศาสตร์พื้นฐาน 4	Basic Mathematics 4	พื้นฐาน	คณิตศาสตร์	ม.2	3	\N	2568	2
43	พ22102	Health Education 4	1.0	สุขศึกษา 4	Health Education 4	พื้นฐาน	สุขศึกษาและพลศึกษา	ม.2	2	\N	2568	2
44	ส22103	Social Studies 4	1.5	สังคมศึกษา 4	Social Studies 4	พื้นฐาน	สังคมศึกษา ศาสนาและวัฒนธรรม	ม.2	3	\N	2568	2
45	ส22104	History 4	0.5	ประวัติศาสตร์ 4	History 4	พื้นฐาน	สังคมศึกษา ศาสนาและวัฒนธรรม	ม.2	1	\N	2568	2
46	ศ22102	Art 4	1.0	ศิลปะ 4	Art 4	พื้นฐาน	ศิลปะ	ม.2	2	\N	2568	2
47	ง22102	Career & Technology 4	1.0	การงานอาชีพและเทคโนโลยี 4	Career & Technology 4	พื้นฐาน	การงานอาชีพและเทคโนโลยี	ม.2	2	\N	2568	2
48	อ22102	Basic English 4	1.5	ภาษาอังกฤษพื้นฐาน 4	Basic English 4	พื้นฐาน	ภาษาต่างประเทศ	ม.2	3	\N	2568	2
49	อ22202	English Listening-Speaking 4	1.0	ภาษาอังกฤษฟัง - พูด 4	English Listening-Speaking 4	เพิ่มเติม	ภาษาต่างประเทศ	ม.2	2	\N	2568	2
50	ค22202	Additional Mathematics 4	1.0	คณิตศาสตร์เพิ่มเติม 4	Additional Mathematics 4	เพิ่มเติม	คณิตศาสตร์	ม.2	2	\N	2568	2
52	ญ21202	Japanese 2	1.0	ภาษาญี่ปุ่น 2	Japanese 2	เพิ่มเติม	ภาษาต่างประเทศ	ม.2	2	\N	2568	2
53	ท23101	Thai Language 5	1.5	ภาษาไทย 5	Thai Language 5	พื้นฐาน	ภาษาไทย	ม.3	3	\N	2568	1
54	ว23101	Basic Science 5	1.5	วิทยาศาสตร์พื้นฐาน 5	Basic Science 5	พื้นฐาน	วิทยาศาสตร์	ม.3	3	\N	2568	1
55	ค23101	Basic Mathematics 5	1.5	คณิตศาสตร์พื้นฐาน 5	Basic Mathematics 5	พื้นฐาน	คณิตศาสตร์	ม.3	3	\N	2568	1
56	พ23101	Health Education 5	1.0	สุขศึกษา 5	Health Education 5	พื้นฐาน	สุขศึกษาและพลศึกษา	ม.3	2	\N	2568	1
57	ส23101	Social Studies 5	1.5	สังคมศึกษา 5	Social Studies 5	พื้นฐาน	สังคมศึกษา ศาสนาและวัฒนธรรม	ม.3	3	\N	2568	1
58	ส23102	History 5	0.5	ประวัติศาสตร์ 5	History 5	พื้นฐาน	สังคมศึกษา ศาสนาและวัฒนธรรม	ม.3	1	\N	2568	1
59	ศ23101	Art 5	1.0	ศิลปะ 5	Art 5	พื้นฐาน	ศิลปะ	ม.3	2	\N	2568	1
60	ง23101	Career & Technology 5	1.0	การงานอาชีพและเทคโนโลยี 5	Career & Technology 5	พื้นฐาน	การงานอาชีพและเทคโนโลยี	ม.3	2	\N	2568	1
61	อ23101	Basic English 5	1.5	ภาษาอังกฤษพื้นฐาน 5	Basic English 5	พื้นฐาน	ภาษาต่างประเทศ	ม.3	3	\N	2568	1
62	ค23201	Additional Mathematics 5	1.0	คณิตศาสตร์เพิ่มเติม 5	Additional Mathematics 5	เพิ่มเติม	คณิตศาสตร์	ม.3	2	\N	2568	1
63	IS1	Independent Study 1	0.5	การศึกษาค้นคว้าและสร้างองค์ความรู้	Independent Study 1	เพิ่มเติม	IS	ม.3	1	\N	2568	1
51	ท22202	Thai Skills Enhancement	0.5	เสริมทักษะภาษาไทย	Thai Skills Enhancement	เพิ่มเติม	ภาษาไทย	ม.2	1	\N	2568	2
65	ท23102	Thai Language 6	1.5	ภาษาไทย 6	Thai Language 6	พื้นฐาน	ภาษาไทย	ม.3	3	\N	2568	2
66	ว23102	Basic Science 6	1.5	วิทยาศาสตร์พื้นฐาน 6	Basic Science 6	พื้นฐาน	วิทยาศาสตร์	ม.3	3	\N	2568	2
67	ค23102	Basic Mathematics 6	1.5	คณิตศาสตร์พื้นฐาน 6	Basic Mathematics 6	พื้นฐาน	คณิตศาสตร์	ม.3	3	\N	2568	2
68	พ23102	Health Education 6	1.0	สุขศึกษา 6	Health Education 6	พื้นฐาน	สุขศึกษาและพลศึกษา	ม.3	2	\N	2568	2
69	ส23103	Social Studies 6	1.5	สังคมศึกษา 6	Social Studies 6	พื้นฐาน	สังคมศึกษา ศาสนาและวัฒนธรรม	ม.3	3	\N	2568	2
70	ส23104	History 6	0.5	ประวัติศาสตร์ 6	History 6	พื้นฐาน	สังคมศึกษา ศาสนาและวัฒนธรรม	ม.3	1	\N	2568	2
71	ศ23102	Art 6	1.0	ศิลปะ 6	Art 6	พื้นฐาน	ศิลปะ	ม.3	2	\N	2568	2
72	ง23102	Career & Technology 6	1.0	การงานอาชีพและเทคโนโลยี 6	Career & Technology 6	พื้นฐาน	การงานอาชีพและเทคโนโลยี	ม.3	2	\N	2568	2
73	อ23102	Basic English 6	1.5	ภาษาอังกฤษพื้นฐาน 6	Basic English 6	พื้นฐาน	ภาษาต่างประเทศ	ม.3	3	\N	2568	2
74	ค23202	Additional Mathematics 6	1.0	คณิตศาสตร์เพิ่มเติม 6	Additional Mathematics 6	เพิ่มเติม	คณิตศาสตร์	ม.3	2	\N	2568	2
75	IS2	Independent Study 2	0.5	การสื่อสารและการนำเสนอ	Independent Study 2	เพิ่มเติม	IS	ม.3	1	\N	2568	2
97	ว31221	Chemistry 1	1.5	เคมี 1	Chemistry 1	เพิ่มเติม	วิทยาศาสตร์	ม.4	3	\N	2569	1
98	ว31241	Biology 1	1.5	ชีววิทยา 1	Biology 1	เพิ่มเติม	วิทยาศาสตร์	ม.4	3	\N	2569	1
376	ว31242	Biology 2	1.5	ชีววิทยา 2	Biology 2	เพิ่มเติม	วิทยาศาสตร์	4	1	 	2568	2
378	อ30204	Language and Cultuer 2	1.0	ภาษาและวัฒนธรรม 2	Language and Cultuer 2	เพิ่มเติม	อังกฤษ	5	1	 	2568	2
379	ท31204	Creative Project	0.5	สร้างสรรค์โครงงาน	Creative Project	เพิ่มเติม	ภาษาไทย	4	2	 	2568	2
104	ท31102	Thai Language 2	1.0	ภาษาไทย 2	Thai Language 2	พื้นฐาน	ภาษาไทย	ม.4	2	\N	2569	2
380	ว31262	Design By Computer	0.5	การออกแบบโดยใช้คอมพิวเตอร์	Design By Compute	เพิ่มเติม	วิทยาศาสตร์	4	2	 	2568	2
383	ส33104	History 6	0.5	ประวัติศาสตร์ 6	History 6	พื้นฐาน	ประวัติศาสตร์	6	2	 	2568	2
77	ก21101	Guidance subject 1	\N	แนะแนว 1	Guidance subject 1	\N	กิจกรรมพัฒนาผู้เรียน 	ม.1	1	\N	2568	1
385	จ31262	Chinese for Communication 2	1.0	ภาษาจีนเพื่อการสื่อสาร 2	Chinese for Communication 2	เพิ่มเติม	ภาษาต่างประเทศ	4	3	 	2568	2
377	อ30203	Language and Cultuer 1	1.0	ภาษาและวัฒนธรรม 1	Language and Cultuer 1	เพิ่มเติม	อังกฤษ	ม.5	1	 	2568	1
381	ส32231	Finance	1.0	การเงินการคลัง	Finance	เพิ่มเติม	สังคมศึกษา	ม.5	2	 	2568	1
382	ส33102	History 5	0.5	ประวัติศาสตร์ 5	History 5	พื้นฐาน	ประวัติศาสตร์	ม.6	2	 	2568	1
86	ท31101	Thai Language 1	1.0	ภาษาไทย 1	Thai Language 1	พื้นฐาน	ภาษาไทย	ม.4	2	\N	2569	1
87	ว31101	Basic Science 1	1.0	วิทยาศาสตร์พื้นฐาน 1	Basic Science 1	พื้นฐาน	วิทยาศาสตร์	ม.4	2	\N	2569	1
88	ค31101	Basic Mathematics 1	1.0	คณิตศาสตร์พื้นฐาน 1	Basic Mathematics 1	พื้นฐาน	คณิตศาสตร์	ม.4	2	\N	2569	1
89	พ31101	Health Education 1	0.5	สุขศึกษา 1	Health Education 1	พื้นฐาน	สุขศึกษาและพลศึกษา	ม.4	1	\N	2569	1
90	ส31101	Social Studies 1	1.0	สังคมศึกษา 1	Social Studies 1	พื้นฐาน	สังคมศึกษา	ม.4	2	\N	2569	1
91	ส31102	History 1	0.5	ประวัติศาสตร์ 1	History 1	พื้นฐาน	สังคมศึกษา	ม.4	1	\N	2569	1
92	ศ31101	Art 1	0.5	ศิลปะ 1	Art 1	พื้นฐาน	ศิลปะ	ม.4	1	\N	2569	1
93	ง31101	Career & Technology 1	0.5	การงานอาชีพและเทคโนโลยี 1	Career & Technology 1	พื้นฐาน	การงานอาชีพและเทคโนโลยี	ม.4	1	\N	2569	1
94	อ31101	Basic English 1	1.0	ภาษาอังกฤษพื้นฐาน 1	Basic English 1	พื้นฐาน	ภาษาต่างประเทศ	ม.4	2	\N	2569	1
95	ค31201	Additional Mathematics 1	1.5	คณิตศาสตร์เพิ่มเติม 1	Additional Mathematics 1	เพิ่มเติม	คณิตศาสตร์	ม.4	3	\N	2569	1
96	ว31201	Physics 1	1.5	ฟิสิกส์ 1	Physics 1	เพิ่มเติม	วิทยาศาสตร์	ม.4	3	\N	2569	1
99	ว31204	Academic Writing	0.5	การเขียนเชิงวิชาการ	Academic Writing	เพิ่มเติม	ภาษาไทย	ม.4	1	\N	2569	1
100	อ31201	English Listening-Speaking 1	1.0	ภาษาอังกฤษฟัง-พูด 1	English Listening-Speaking 1	เพิ่มเติม	ภาษาต่างประเทศ	ม.4	2	\N	2569	1
252	อ32102	Basic English 4	1.0	ภาษาอังกฤษพื้นฐาน 4	Basic English 4	พื้นฐาน	ภาษาต่างประเทศ	ม.5	2	\N	2569	2
105	ว31102	Basic Science 2	1.0	วิทยาศาสตร์พื้นฐาน 2	Basic Science 2	พื้นฐาน	วิทยาศาสตร์	ม.4	2	\N	2569	2
106	ค31102	Basic Mathematics 2	1.0	คณิตศาสตร์พื้นฐาน 2	Basic Mathematics 2	พื้นฐาน	คณิตศาสตร์	ม.4	2	\N	2569	2
107	พ31102	Health Education 2	0.5	สุขศึกษา 2	Health Education 2	พื้นฐาน	สุขศึกษาและพลศึกษา	ม.4	1	\N	2569	2
108	ส31103	Social Studies 2	1.0	สังคมศึกษา 2	Social Studies 2	พื้นฐาน	สังคมศึกษา	ม.4	2	\N	2569	2
109	ส31104	History 2	0.5	ประวัติศาสตร์ 2	History 2	พื้นฐาน	สังคมศึกษา	ม.4	1	\N	2569	2
110	ศ31102	Art 2	0.5	ศิลปะ 2	Art 2	พื้นฐาน	ศิลปะ	ม.4	1	\N	2569	2
111	ง31102	Career & Technology 2	0.5	การงานอาชีพและเทคโนโลยี 2	Career & Technology 2	พื้นฐาน	การงานอาชีพและเทคโนโลยี	ม.4	1	\N	2569	2
112	อ31102	Basic English 2	1.0	ภาษาอังกฤษพื้นฐาน 2	Basic English 2	พื้นฐาน	ภาษาต่างประเทศ	ม.4	2	\N	2569	2
79	ก21103	Club Activity 1	\N	ชุมนุม 1	Club Activity 1	\N	กิจกรรมพัฒนาผู้เรียน 	ม.1	1	\N	2568	1
113	ค31202	Additional Mathematics 2	1.5	คณิตศาสตร์เพิ่มเติม 2	Additional Mathematics 2	เพิ่มเติม	คณิตศาสตร์	ม.4	3	\N	2569	2
116	ว31207	Biology 2	1.5	ชีววิทยา 2	Biology 2	เพิ่มเติม	วิทยาศาสตร์	ม.4	3	\N	2569	2
117	ว31208	Scientific Research	0.5	การศึกษาค้นคว้า	Scientific Research	เพิ่มเติม	วิทยาศาสตร์	ม.4	1	\N	2569	2
118	อ31202	English Listening-Speaking 2	1.0	ภาษาอังกฤษฟัง-พูด 2	English Listening-Speaking 2	เพิ่มเติม	ภาษาต่างประเทศ	ม.4	2	\N	2569	2
162	ว32243	Biology 3	1.5	ชีววิทยา 3	Biology 3	เพิ่มเติม	วิทยาศาสตร์	ม.5	3	\N	2569	1
114	ว31202	Physics 2	1.5	ฟิสิกส์ 2	Physics 2	เพิ่มเติม	วิทยาศาสตร์	ม.4	3	\N	2569	2
115	ว31222	Chemistry 2	1.5	เคมี 2	Chemistry 2	เพิ่มเติม	วิทยาศาสตร์	ม.4	3	\N	2569	2
161	ว32223	Chemistry 3	1.5	เคมี 3	Chemistry 3	เพิ่มเติม	วิทยาศาสตร์	ม.5	3	\N	2569	1
389	จ33266	Chinese for Communication 6	1.0	ภาษาจีนเพื่อการสื่อสาร 6	Chinese for Communication 6	เพิ่มเติม	ภาษาต่างประเทศ	6	3	 	2568	2
244	ท32102	Thai Language 4	1.0	ภาษาไทย 4	Thai Language 4	พื้นฐาน	ภาษาไทย	ม.5	2	\N	2569	2
245	ว32102	Basic Science 4	1.0	วิทยาศาสตร์พื้นฐาน 4	Basic Science 4	พื้นฐาน	วิทยาศาสตร์	ม.5	2	\N	2569	2
246	ค32102	Basic Mathematics 4	1.0	คณิตศาสตร์พื้นฐาน 4	Basic Mathematics 4	พื้นฐาน	คณิตศาสตร์	ม.5	2	\N	2569	2
247	พ32102	Health Education 4	0.5	สุขศึกษา 4	Health Education 4	พื้นฐาน	สุขศึกษาและพลศึกษา	ม.5	1	\N	2569	2
248	ส32103	Social Studies 4	1.0	สังคมศึกษา 4	Social Studies 4	พื้นฐาน	สังคมศึกษา	ม.5	2	\N	2569	2
249	ส32104	History 4	0.5	ประวัติศาสตร์ 4	History 4	พื้นฐาน	สังคมศึกษา	ม.5	1	\N	2569	2
250	ศ32102	Art 4	0.5	ศิลปะ 4	Art 4	พื้นฐาน	ศิลปะ	ม.5	1	\N	2569	2
251	ง32102	Career & Technology 4	0.5	การงานอาชีพและเทคโนโลยี 4	Career & Technology 4	พื้นฐาน	การงานอาชีพและเทคโนโลยี	ม.5	1	\N	2569	2
387	จ32264	Chinese for Communication 4	1.0	ภาษาจีนเพื่อการสื่อสาร 4	Chinese for Communication 4	เพิ่มเติม	ภาษาต่างประเทศ	5	3	 	2568	2
393	ท33295	creative speech	0.5	การพูดเชิงสร้างสรรค์	creative speech	เพิ่มเติม	ภาษาไทย	6	1	 	2568	2
150	ท32101	Thai Language 3	1.0	ภาษาไทย 3	Thai Language 3	พื้นฐาน	ภาษาไทย	ม.5	2	\N	2569	1
151	ว32101	Basic Science 3	1.0	วิทยาศาสตร์พื้นฐาน 3	Basic Science 3	พื้นฐาน	วิทยาศาสตร์	ม.5	2	\N	2569	1
152	ค32101	Basic Mathematics 3	1.0	คณิตศาสตร์พื้นฐาน 3	Basic Mathematics 3	พื้นฐาน	คณิตศาสตร์	ม.5	2	\N	2569	1
153	พ32101	Health Education 3	0.5	สุขศึกษา 3	Health Education 3	พื้นฐาน	สุขศึกษาและพลศึกษา	ม.5	1	\N	2569	1
154	ส32101	Social Studies 3	1.0	สังคมศึกษา 3	Social Studies 3	พื้นฐาน	สังคมศึกษา	ม.5	2	\N	2569	1
155	ส32102	History 3	0.5	ประวัติศาสตร์ 3	History 3	พื้นฐาน	สังคมศึกษา	ม.5	1	\N	2569	1
156	ศ32101	Art 3	0.5	ศิลปะ 3	Art 3	พื้นฐาน	ศิลปะ	ม.5	1	\N	2569	1
157	ง32101	Career & Technology 3	0.5	การงานอาชีพและเทคโนโลยี 3	Career & Technology 3	พื้นฐาน	การงานอาชีพและเทคโนโลยี	ม.5	1	\N	2569	1
158	อ32101	Basic English 3	1.0	ภาษาอังกฤษพื้นฐาน 3	Basic English 3	พื้นฐาน	ภาษาต่างประเทศ	ม.5	2	\N	2569	1
159	ค32203	Additional Mathematics 3	1.5	คณิตศาสตร์เพิ่มเติม 3	Additional Mathematics 3	เพิ่มเติม	คณิตศาสตร์	ม.5	3	\N	2569	1
160	ว32203	Physics 3	1.5	ฟิสิกส์ 3	Physics 3	เพิ่มเติม	วิทยาศาสตร์	ม.5	3	\N	2569	1
163	IS3	Independent Study 3	1.0	การศึกษาค้นคว้าและสร้างองค์ความรู้	Independent Study 1	เพิ่มเติม	IS	ม.5	2	\N	2569	1
164	อ32201	English Communication 1	1.0	ภาษาอังกฤษเพื่อการสื่อสาร 1	English Communication 1	เพิ่มเติม	ภาษาต่างประเทศ	ม.5	2	\N	2569	1
253	ค32204	Additional Mathematics 4	1.5	คณิตศาสตร์เพิ่มเติม 4	Additional Mathematics 4	เพิ่มเติม	คณิตศาสตร์	ม.5	3	\N	2569	2
257	IS4	Independent Study 4	1.0	การสื่อสารและการนำเสนอ	Independent Study 4	เพิ่มเติม	IS	ม.5	2	\N	2569	2
258	อ32202	English Communication 2	1.0	ภาษาอังกฤษเพื่อการสื่อสาร 2	English Communication 2	เพิ่มเติม	ภาษาต่างประเทศ	ม.5	2	\N	2569	2
254	ว32204	Physics 4	1.5	ฟิสิกส์ 4	Physics 4	เพิ่มเติม	วิทยาศาสตร์	ม.5	3	\N	2569	2
255	ว32224	Chemistry 4	1.5	เคมี 4	Chemistry 4	เพิ่มเติม	วิทยาศาสตร์	ม.5	3	\N	2569	2
256	ว32244	Biology 4	1.5	ชีววิทยา 4	Biology 4	เพิ่มเติม	วิทยาศาสตร์	ม.5	3	\N	2569	2
386	จ32263	ภาษาจีนเพื่อการสื่อสาร 3	1	ภาษาจีนเพื่อการสื่อสาร 3	Chinese for Communication 3	เพิ่มเติม	ภาษาต่างประเทศ	ม.5	3	\N	2568	1
262	ท33101	Thai Language 5	1.0	ภาษาไทย 5	Thai Language 5	พื้นฐาน	ภาษาไทย	ม.6	2	\N	2569	1
263	ว33101	Basic Science 5	1.0	วิทยาศาสตร์พื้นฐาน 5	Basic Science 5	พื้นฐาน	วิทยาศาสตร์	ม.6	2	\N	2569	1
264	ค33101	Basic Mathematics 5	1.0	คณิตศาสตร์พื้นฐาน 5	Basic Mathematics 5	พื้นฐาน	คณิตศาสตร์	ม.6	2	\N	2569	1
265	พ33101	Health Education 5	0.5	สุขศึกษา 5	Health Education 5	พื้นฐาน	สุขศึกษาและพลศึกษา	ม.6	1	\N	2569	1
266	ส33101	Social Studies 5	1.0	สังคมศึกษา 5	Social Studies 5	พื้นฐาน	สังคมศึกษา	ม.6	2	\N	2569	1
267	ศ33101	Art 5	0.5	ศิลปะ 5	Art 5	พื้นฐาน	ศิลปะ	ม.6	1	\N	2569	1
268	ง33101	Career & Technology 5	0.5	การงานอาชีพและเทคโนโลยี 5	Career & Technology 5	พื้นฐาน	การงานอาชีพและเทคโนโลยี	ม.6	1	\N	2569	1
269	อ33101	Basic English 5	1.0	ภาษาอังกฤษพื้นฐาน 5	Basic English 5	พื้นฐาน	ภาษาต่างประเทศ	ม.6	2	\N	2569	1
270	ค33205	Additional Mathematics 5	1.5	คณิตศาสตร์เพิ่มเติม 5	Additional Mathematics 5	เพิ่มเติม	คณิตศาสตร์	ม.6	3	\N	2569	1
271	ว33205	Physics 5	1.5	ฟิสิกส์ 5	Physics 5	เพิ่มเติม	วิทยาศาสตร์	ม.6	3	\N	2569	1
272	ว33225	Chemistry 5	1.5	เคมี 5	Chemistry 5	เพิ่มเติม	วิทยาศาสตร์	ม.6	3	\N	2569	1
273	ว33245	Biology 5	1.5	ชีววิทยา 5	Biology 5	เพิ่มเติม	วิทยาศาสตร์	ม.6	3	\N	2569	1
274	อ33201	English for Career 1	1.0	ภาษาเพื่ออาชีพ 1	English for Career 1	เพิ่มเติม	ภาษาต่างประเทศ	ม.6	2	\N	2569	1
402	ว20201	โครงงานวิทยาศาสตร์	1	โครงงานวิทยาศาสตร์	Science work structure	พื้นฐาน	วิทยาศาสตร์	ม.2	2	\N	2568	1
278	ท33102	Thai Language 6	1.0	ภาษาไทย 6	Thai Language 6	พื้นฐาน	ภาษาไทย	ม.6	2	\N	2569	2
279	ว33102	Basic Science 6	1.0	วิทยาศาสตร์พื้นฐาน 6	Basic Science 6	พื้นฐาน	วิทยาศาสตร์	ม.6	2	\N	2569	2
280	ค33102	Basic Mathematics 6	1.0	คณิตศาสตร์พื้นฐาน 6	Basic Mathematics 6	พื้นฐาน	คณิตศาสตร์	ม.6	2	\N	2569	2
281	พ33102	Health Education 6	0.5	สุขศึกษา 6	Health Education 6	พื้นฐาน	สุขศึกษาและพลศึกษา	ม.6	1	\N	2569	2
282	ส33103	Social Studies 6	1.0	สังคมศึกษา 6	Social Studies 6	พื้นฐาน	สังคมศึกษา	ม.6	2	\N	2569	2
283	ศ33102	Art 6	0.5	ศิลปะ 6	Art 6	พื้นฐาน	ศิลปะ	ม.6	1	\N	2569	2
284	ง33102	Career & Technology 6	0.5	การงานอาชีพและเทคโนโลยี 6	Career & Technology 6	พื้นฐาน	การงานอาชีพและเทคโนโลยี	ม.6	1	\N	2569	2
259	ก32104	Guidance 4	\N	แนะแนว 4	Guidance 4	กิจกรรม	กิจกรรมพัฒนาผู้เรียน	ม.5	1	\N	2569	2
260	ก32105	Club Activity 4	\N	ชุมนุม 2/สัปดาห์	Club Activity 4	กิจกรรม	กิจกรรมพัฒนาผู้เรียน	ม.5	1	\N	2569	2
261	ก32106	Social Activity 4	\N	กิจกรรมเพื่อสังคม 4	Social Activity 4	กิจกรรม	กิจกรรมพัฒนาผู้เรียน	ม.5	1	\N	2569	2
275	ก33101	Guidance 5	\N	แนะแนว 5	Guidance 5	กิจกรรม	กิจกรรมพัฒนาผู้เรียน	ม.6	1	\N	2569	1
276	ก33102	Club Activity 1	\N	ชุมนุม 1/นท.	Club Activity 1	กิจกรรม	กิจกรรมพัฒนาผู้เรียน	ม.6	1	\N	2569	1
277	ก33103	Social Activity 5	\N	กิจกรรมเพื่อสังคม 5	Social Activity 5	กิจกรรม	กิจกรรมพัฒนาผู้เรียน	ม.6	1	\N	2569	1
285	อ33102	Basic English 6	1.0	ภาษาอังกฤษพื้นฐาน 6	Basic English 6	พื้นฐาน	ภาษาต่างประเทศ	ม.6	2	\N	2569	2
286	ค33206	Additional Mathematics 6	1.5	คณิตศาสตร์เพิ่มเติม 6	Additional Mathematics 6	เพิ่มเติม	คณิตศาสตร์	ม.6	3	\N	2569	2
287	ว33206	Physics 6	1.5	ฟิสิกส์ 6	Physics 6	เพิ่มเติม	วิทยาศาสตร์	ม.6	3	\N	2569	2
288	ว33226	Chemistry 6	1.5	เคมี 6	Chemistry 6	เพิ่มเติม	วิทยาศาสตร์	ม.6	3	\N	2569	2
289	ว33246	Biology 6	1.5	ชีววิทยา 6	Biology 6	เพิ่มเติม	วิทยาศาสตร์	ม.6	3	\N	2569	2
290	อ33202	English for Career 2	1.0	ภาษาเพื่ออาชีพ 2	English for Career 2	เพิ่มเติม	ภาษาต่างประเทศ	ม.6	2	\N	2569	2
311	ว32205	Creative Thai Project	0.5	สร้างสรรค์โครงงาน 2	Creative Thai Project	เพิ่มเติม	ภาษาไทย	ม.5	1	\N	2569	2
298	ว31261	Basic Multimedia	0.5	เทคโนโลยีการคำนวณ	Technology Cal	เพิ่มเติม	การงานอาชีพและเทคโนโลยี	ม.4	1	\N	2569	1
295	ท31203	Environmental Education	0.5	การอ่านและพิจารณาวรรณคดี	Environmental Education	เพิ่มเติม	วิทยาศาสตร์	ม.4	1	\N	2569	1
308	ว32261	Basic Animation	0.5	งานโปรแกรมสร้างสื่อแอนิเมชัน	Basic Animation	เพิ่มเติม	การงานอาชีพและเทคโนโลยี	ม.5	1	\N	2569	1
314	ว32262	Arduino Programming	0.5	การศึกษาการใช้บอร์ด Arduino	Arduino Programming	เพิ่มเติม	การงานอาชีพและเทคโนโลยี	ม.5	1	\N	2569	2
64	ต23201	Korean Language 1	1.0	ภาษาเกาหลี	Korean Language 1	เพิ่มเติม	ภาษาต่างประเทศ	ม.3	2	\N	2568	1
76	ต23202	Korean Language 2	1.0	ภาษาเกาหลี	Korean Language 2	เพิ่มเติม	ภาษาต่างประเทศ	ม.3	2	\N	2568	2
312	อ32204	English Conversation	1.0	สนทนาภาษาอังกฤษ	English Conversation	เพิ่มเติม	ภาษาต่างประเทศ	ม.5	2	\N	2569	2
296	อ31203	English for Daily Life	1.0	อังกฤษในชีวิตประจำวัน	English for Daily Life	เพิ่มเติม	ภาษาต่างประเทศ	ม.4	2	\N	2569	1
297	จ31201	Chinese 1	1.0	ภาษาจีน 1	Chinese 1	เพิ่มเติม	ภาษาต่างประเทศ	ม.4	2	\N	2569	1
301	อ31204	English Conversation	1.0	สนทนาภาษาอังกฤษ	English Conversation	เพิ่มเติม	ภาษาต่างประเทศ	ม.4	2	\N	2569	2
302	จ31202	Chinese 2	1.0	ภาษาจีน 2	Chinese 2	เพิ่มเติม	ภาษาต่างประเทศ	ม.4	2	\N	2569	2
303	ง31262	Computer Graphics	0.5	การออกแบบกราฟิกคอมพิวเตอร์	Computer Graphics	เพิ่มเติม	การงานอาชีพและเทคโนโลยี	ม.4	1	\N	2569	2
304	ส31232	General Law	0.5	กฎหมายทั่วไป	General Law	เพิ่มเติม	สังคมศึกษา	ม.4	1	\N	2569	2
305	ท32204	Thai for Career	0.5	ภาษาไทยกับวรรณกรรมท้องถิ่น	Thai for Career	เพิ่มเติม	ภาษาไทย	ม.5	1	\N	2569	1
306	อ32203	English for Daily Life	1.0	อังกฤษในชีวิตประจำวัน	English for Daily Life	เพิ่มเติม	ภาษาต่างประเทศ	ม.5	2	\N	2569	1
307	จ32203	Chinese 3	1.0	ภาษาจีน 3	Chinese 3	เพิ่มเติม	ภาษาต่างประเทศ	ม.5	2	\N	2569	1
310	IS5	Independent Study 5	0.5	การสื่อสารและการนำเสนอ	Independent Study 5	เพิ่มเติม	IS	ม.5	1	\N	2569	1
313	จ32204	Chinese 4	1.0	ภาษาจีน 4	Chinese 4	เพิ่มเติม	ภาษาต่างประเทศ	ม.5	2	\N	2569	2
291	ก33104	Guidance 6	\N	แนะแนว 6	Guidance 6	กิจกรรม	กิจกรรมพัฒนาผู้เรียน	ม.6	1	\N	2569	2
292	ก33105	Club Activity 2	\N	ชุมนุม 2/นท.	Club Activity 2	กิจกรรม	กิจกรรมพัฒนาผู้เรียน	ม.6	1	\N	2569	2
293	ก33106	Social Activity 6	\N	กิจกรรมเพื่อสังคม 6	Social Activity 6	กิจกรรม	กิจกรรมพัฒนาผู้เรียน	ม.6	1	\N	2569	2
388	จ33265	Chinese for Communication 5	1.0	ภาษาจีนเพื่อการสื่อสาร 5	Chinese for Communication 5	เพิ่มเติม	ภาษาต่างประเทศ	ม.6	3	 	2568	1
391	ง33281	Sustainable agriculture	0.5	เกษตรยั่งยืนฯ	Sustainable agriculture	เพิ่มเติม	การงานอาชีพ	ม.6	3	 	2568	1
395	อ23201	ภาษาอังกฤษฟัง-พูด 5	1	ภาษาอังกฤษฟัง-พูด 5	English Listening-Speaking 5	เพิ่มเติม	ภาษาต่างประเทศ	ม.3	2	\N	2568	1
315	ส32232	General Law	0.5	กฎหมายทั่วไป	General Law	เพิ่มเติม	สังคมศึกษา	ม.5	2	\N	2569	2
316	ท33204	Thai Literature Study	0.5	วรรณคดีไทย	Thai Literature Study	เพิ่มเติม	ภาษาไทย	ม.6	2	\N	2569	1
317	อ33203	English for Academic 1	0.5	อังกฤษเพื่อการศึกษาต่อ 1	English for Academic 1	เพิ่มเติม	ภาษาต่างประเทศ	ม.6	1	\N	2569	1
318	จ33203	Chinese 5	1.0	ภาษาจีน 5	Chinese 5	เพิ่มเติม	ภาษาต่างประเทศ	ม.6	2	\N	2569	1
320	ส33231	General Business	0.5	ธุรกิจทั่วไป	General Business	เพิ่มเติม	สังคมศึกษา	ม.6	1	\N	2569	1
321	IS6	Independent Study 6	0.5	การสื่อสารและนำเสนอ	Independent Study 6	เพิ่มเติม	IS	ม.6	1	\N	2569	1
322	ท33205	Thai Language Principles	0.5	หลักภาษาไทย	Thai Language Principles	เพิ่มเติม	ภาษาไทย	ม.6	2	\N	2569	2
323	อ33204	English for Academic 2	0.5	อังกฤษเพื่อการศึกษาต่อ 2	English for Academic 2	เพิ่มเติม	ภาษาต่างประเทศ	ม.6	1	\N	2569	2
324	จ33204	Chinese 6	1.0	ภาษาจีน 6	Chinese 6	เพิ่มเติม	ภาษาต่างประเทศ	ม.6	2	\N	2569	2
326	ส33232	Financial Principles	0.5	หลักการทางการเงิน	Financial Principles	เพิ่มเติม	สังคมศึกษา	ม.6	1	\N	2569	2
327	IS7	Independent Study 7	0.5	การศึกษาและโครงงานอิสระ	Independent Study 7	เพิ่มเติม	IS	ม.6	1	\N	2569	2
328	ท31241	Contemporary Literature	1.0	วรรณกรรมปัจจุบัน	Contemporary Literature	เพิ่มเติม	ภาษาไทย	ม.4	2	\N	2569	1
329	ส31281	Local Geography	1.0	ภูมิศาสตร์ท้องถิ่น	Local Geography	เพิ่มเติม	สังคมศึกษา	ม.4	2	\N	2569	1
332	ส31264	Local History 1	1.0	ประวัติศาสตร์เมือง 1	Local History 1	เพิ่มเติม	สังคมศึกษา	ม.4	2	\N	2569	1
333	ท31242	Local Literature	1.0	วรรณกรรมท้องถิ่น	Local Literature	เพิ่มเติม	ภาษาไทย	ม.4	2	\N	2569	2
334	ส31283	Media and Local Development	1.0	สื่อกับการพัฒนาท้องถิ่น	Media and Local Development	เพิ่มเติม	สังคมศึกษา	ม.4	2	\N	2569	2
335	ส31286	Ecology	0.5	นิเวศวิทยา	Ecology	เพิ่มเติม	วิทยาศาสตร์	ม.4	1	\N	2569	2
337	ส31265	Local History 2	1.0	ประวัติศาสตร์เมือง 2	Local History 2	เพิ่มเติม	สังคมศึกษา	ม.4	2	\N	2569	2
338	ง31208	Home Gardening	0.5	การปลูกพืชผักสวนครัว	Home Gardening	เพิ่มเติม	การงานอาชีพและเทคโนโลยี	ม.4	1	\N	2569	2
339	ท32243	Thai Principles 1	1.0	หลักภาษาไทย 1	Thai Principles 1	เพิ่มเติม	ภาษาไทย	ม.5	2	\N	2569	1
340	ส32226	Critical Thinking Skills	0.5	ทักษะคิดและสังคม	Critical Thinking Skills	เพิ่มเติม	สังคมศึกษา	ม.5	1	\N	2569	1
341	อ32261	English Reading 1	1.0	อังกฤษอ่าน-เขียน 1	English Reading 1	เพิ่มเติม	ภาษาต่างประเทศ	ม.5	2	\N	2569	1
342	อ32263	English for Communication 3	1.0	ภาษาอังกฤษเพื่อการสื่อสาร 3	English for Communication 3	เพิ่มเติม	ภาษาต่างประเทศ	ม.5	2	\N	2569	1
343	ง32210	Local Food Preservation	0.5	ฝึกพื้นบ้านอาหารท้องถิ่น	Local Food Preservation	เพิ่มเติม	การงานอาชีพและเทคโนโลยี	ม.5	1	\N	2569	1
344	ส32284	ASEAN Studies	0.5	ประชาคมอาเซียนศึกษา	ASEAN Studies	เพิ่มเติม	สังคมศึกษา	ม.5	1	\N	2569	1
346	ท32244	Thai Principles 2	1.0	หลักภาษาไทย 2	Thai Principles 2	เพิ่มเติม	ภาษาไทย	ม.5	2	\N	2569	2
348	อ32262	English Reading 2	1.0	อังกฤษอ่าน-เขียน 2	English Reading 2	เพิ่มเติม	ภาษาต่างประเทศ	ม.5	2	\N	2569	2
330	ง31207	Community Career Project	0.5	โคกหนองนาโมเดล	Community Career Project	เพิ่มเติม	การงานอาชีพและเทคโนโลยี	ม.4	1	\N	2569	1
331	จ31261	English for Communication 1	1.0	จีนเพื่อการสื่อสาร 1	Chinese for Communication 1	เพิ่มเติม	ภาษาต่างประเทศ	ม.4	2	\N	2569	1
345	ว32294	Creative Career Project	1.0	การสร้างภาพเคลื่อนไหว	Creative Career Project	เพิ่มเติม	การงานอาชีพและเทคโนโลยี	ม.5	2	\N	2569	1
325	ว33282	Mobile Application Development	0.5	การพัฒนาโปรแกรมประยุกต์บนมือถือ	Mobile Application Development	เพิ่มเติม	การงานอาชีพและเทคโนโลยี	ม.6	1	\N	2569	2
319	ว33281	เทคโนโลยีวิทยาการคำนวณ	0.5	เทคโนโลยีวิทยาการคำนวณ	Website Development	เพิ่มเติม	วิทยาศาสตร์	ม.6	1	\N	2568	1
349	อ32264	English for Communication 4	1.0	ภาษาอังกฤษเพื่อการสื่อสาร 4	English for Communication 4	เพิ่มเติม	ภาษาต่างประเทศ	ม.5	2	\N	2569	2
350	ง32212	Integrated Agriculture	0.5	เกษตรผสมผสาน	Integrated Agriculture	เพิ่มเติม	การงานอาชีพและเทคโนโลยี	ม.5	1	\N	2569	2
351	ส32245	Digital Citizenship	0.5	วิถีดิจิทัล	Digital Citizenship	เพิ่มเติม	สังคมศึกษา	ม.5	1	\N	2569	2
353	ว33182	Statistics	1.0	วิทยาการคำนวณ	Statistics	เพิ่มเติม	วิทยาศาสตร์	ม.6	2	\N	2569	1
355	อ33265	English for Communication 5	1.0	ภาษาอังกฤษเพื่อการสื่อสาร 5	English for Communication 5	เพิ่มเติม	ภาษาต่างประเทศ	ม.6	2	\N	2569	1
356	ส33281	Local Philosophy	0.5	เศรษฐกิจชุมชน	Local Philosophy	เพิ่มเติม	สังคมศึกษา	ม.6	1	\N	2569	1
357	ส33239	Business Development	0.5	การพัฒนาธุรกิจ	Business Development	เพิ่มเติม	สังคมศึกษา	ม.6	1	\N	2569	1
358	ส33241	Independent Study Preparation	0.5	การพัฒนาเรียนรู้ด้วยตนเอง	Independent Study Preparation	เพิ่มเติม	IS	ม.6	1	\N	2569	1
359	ส33204	Current Global Events	0.5	เหตุการณ์โลกปัจจุบัน	Current Global Events	เพิ่มเติม	สังคมศึกษา	ม.6	1	\N	2569	2
360	ง33205	Product Creation	0.5	การผลิตผลิตภัณฑ์	Product Creation	เพิ่มเติม	การงานอาชีพและเทคโนโลยี	ม.6	2	\N	2569	2
361	อ33266	English for Communication 6	1.0	ภาษาอังกฤษเพื่อการสื่อสาร 6	English for Communication 6	เพิ่มเติม	ภาษาต่างประเทศ	ม.6	2	\N	2569	2
362	ง33295	Creative Innovation	0.5	การพัฒนาเชิงสร้างสรรค์	Creative Innovation	เพิ่มเติม	การงานอาชีพและเทคโนโลยี	ม.6	1	\N	2569	2
363	ส33238	Principles of Investment	0.5	หลักการลงทุน	Principles of Investment	เพิ่มเติม	สังคมศึกษา	ม.6	1	\N	2569	2
165	ก32101	Guidance 3	\N	แนะแนว 3	Guidance 3	กิจกรรม	กิจกรรมพัฒนาผู้เรียน	ม.5	1	\N	2569	1
354	ว33161	World Literature	0.5	โลก ดาราศาสตร์	World Literature	เพิ่มเติม	วิทยาศาสตร์	ม.6	1	\N	2569	1
166	ก32102	Club Activity 3	\N	ชุมนุม 1/นศท.	Club Activity 3	กิจกรรม	กิจกรรมพัฒนาผู้เรียน	ม.5	1	\N	2569	1
81	ก22102	Senior Scout 3	\N	ลูกเสือ – เนตรนารี 3	Senior Scout 3	\N	กิจกรรมพัฒนาผู้เรียน 	ม.2	1	\N	2568	1
78	ก21102	Senior Scout 1	\N	ลูกเสือ – เนตรนารี 1	Senior Scout 1	\N	กิจกรรมพัฒนาผู้เรียน 	ม.1	1	\N	2568	1
352	ว32292	Creative Problem Solving	1.0	คอมพิวเตอร์สร้างสรรค์	Creative Problem Solving	เพิ่มเติม	การงานอาชีพและเทคโนโลยี	ม.5	2	\N	2569	2
396	ค33203	คณิตศาสตร์เพิ่มเติม 5	1	คณิตศาสตร์เพิ่มเติม 5	Additional Mathematics 5	เพิ่มเติม	คณิตศาสตร์	ม.6	2	\N	2568	1
80	ก22101	Guidance subject 3	\N	แนะแนว 3	Guidance subject 3	\N	กิจกรรมพัฒนาผู้เรียน 	ม.2	1	\N	2568	1
82	ก22103	Club Activity 3	\N	ชุมนุม 3	Club Activity 3	\N	กิจกรรมพัฒนาผู้เรียน 	ม.2	1	\N	2568	1
85	ก23103	Club Activity 5	\N	ชุมนุม 5	Club Activity 5	\N	กิจกรรมพัฒนาผู้เรียน 	ม.3	1	\N	2568	1
83	ก23101	Guidance subject 5	\N	แนะแนว 5	Guidance subject 5	\N	กิจกรรมพัฒนาผู้เรียน 	ม.3	1	\N	2568	1
84	ก23102	Senior Scout 5	\N	ลูกเสือ – เนตรนารี 5	Senior Scout 5	\N	กิจกรรมพัฒนาผู้เรียน 	ม.3	1	\N	2568	1
101	ก31101	Guidance 1	\N	แนะแนว 1	Guidance 1	กิจกรรม	กิจกรรมพัฒนาผู้เรียน	ม.4	1	\N	2569	1
102	ก31102	Club Activity 1	\N	ชุมนุม 1	Club Activity 1	กิจกรรม	กิจกรรมพัฒนาผู้เรียน	ม.4	1	\N	2569	1
103	ก31103	Social Activity 1	\N	กิจกรรมเพื่อสังคม 1	Social Activity 1	กิจกรรม	กิจกรรมพัฒนาผู้เรียน	ม.4	1	\N	2569	1
119	ก31104	Guidance 2	\N	แนะแนว 2	Guidance 2	กิจกรรม	กิจกรรมพัฒนาผู้เรียน	ม.4	1	\N	2569	2
120	ก31105	Club Activity 2	\N	ชุมนุม 2	Club Activity 2	กิจกรรม	กิจกรรมพัฒนาผู้เรียน	ม.4	1	\N	2569	2
121	ก31106	Social Activity 2	\N	กิจกรรมเพื่อสังคม 2	Social Activity 2	กิจกรรม	กิจกรรมพัฒนาผู้เรียน	ม.4	1	\N	2569	2
375	ส31231	ภูมิศาสตร์สิ่งแวดล้อม	0.5	ภูมิศาสตร์สิ่งแวดล้อม	Environmental geography	เพิ่มเติม	สังคมศึกษา	ม.4	1	\N	2568	1
\.


--
-- TOC entry 5332 (class 0 OID 28726)
-- Dependencies: 274
-- Data for Name: teacher_advisors; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.teacher_advisors (id, teacher_id, class_level, year, semester, created_at, room) FROM stdin;
13	19	ม.4	2568	1	2026-02-13 23:36:22.845738	1
14	20	ม.4	2568	1	2026-02-13 23:36:29.155783	1
15	21	ม.4	2568	1	2026-02-13 23:36:44.111159	2
16	22	ม.4	2568	1	2026-02-13 23:36:53.449233	2
17	23	ม.4	2568	1	2026-02-13 23:37:04.055148	3
18	24	ม.4	2568	1	2026-02-13 23:37:09.595302	3
19	25	ม.5	2568	1	2026-02-13 23:37:20.291986	1
20	26	ม.5	2568	1	2026-02-13 23:37:26.823469	1
21	27	ม.5	2568	1	2026-02-13 23:37:35.565192	2
22	28	ม.5	2568	1	2026-02-13 23:37:40.876162	2
23	1	ม.1	2568	1	2026-02-13 23:37:41.377474	1
24	2	ม.1	2568	1	2026-02-13 23:37:48.539919	1
25	29	ม.5	2568	1	2026-02-13 23:37:51.472506	3
26	30	ม.5	2568	1	2026-02-13 23:37:56.420083	3
27	3	ม.1	2568	1	2026-02-13 23:38:02.739471	2
28	4	ม.1	2568	1	2026-02-13 23:38:07.900165	2
29	31	ม.6	2568	1	2026-02-13 23:38:10.728304	1
30	32	ม.6	2568	1	2026-02-13 23:38:14.844447	1
31	5	ม.1	2568	1	2026-02-13 23:38:16.865266	3
32	6	ม.1	2568	1	2026-02-13 23:38:20.850289	3
33	33	ม.6	2568	1	2026-02-13 23:38:21.300925	2
34	34	ม.6	2568	1	2026-02-13 23:38:26.111701	2
35	35	ม.6	2568	1	2026-02-13 23:38:33.460228	3
36	7	ม.2	2568	1	2026-02-13 23:38:33.73276	1
37	36	ม.6	2568	1	2026-02-13 23:38:39.512319	3
38	8	ม.2	2568	1	2026-02-13 23:38:45.947584	1
39	9	ม.2	2568	1	2026-02-13 23:38:57.450752	2
40	10	ม.2	2568	1	2026-02-13 23:39:04.690813	2
41	11	ม.2	2568	1	2026-02-13 23:39:24.287025	3
42	12	ม.2	2568	1	2026-02-13 23:39:30.754548	3
43	13	ม.3	2568	1	2026-02-13 23:39:43.867933	1
44	14	ม.3	2568	1	2026-02-13 23:39:53.004278	1
45	15	ม.3	2568	1	2026-02-13 23:40:05.385315	2
46	16	ม.3	2568	1	2026-02-13 23:40:25.386192	2
47	17	ม.3	2568	1	2026-02-13 23:40:41.156022	3
48	18	ม.3	2568	1	2026-02-13 23:40:45.179097	3
\.


--
-- TOC entry 5334 (class 0 OID 28736)
-- Dependencies: 276
-- Data for Name: teacher_attendance; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.teacher_attendance (id, teacher_id, student_id, subject_id, class_level, room, status, date, created_at) FROM stdin;
1	1	1	1	ม.1	1	present	2026-02-03	2026-02-03 02:08:33.264225
2	1	2	1	ม.1	1	absent	2026-02-03	2026-02-03 02:08:33.264225
3	1	3	1	ม.1	1	late	2026-02-03	2026-02-03 02:08:33.264225
4	5	2	1	ม.1	1	absent	2026-02-03	2026-02-03 02:35:39.860936
5	5	3	1	ม.1	1	late	2026-02-03	2026-02-03 02:35:39.862304
6	5	1	1	ม.1	1	leave	2026-02-03	2026-02-03 02:35:39.862617
7	5	5	1	ม.1	1	present	2026-02-03	2026-02-03 02:35:39.862918
8	5	6	1	ม.1	1	present	2026-02-03	2026-02-03 02:35:39.863173
9	5	7	1	ม.1	1	present	2026-02-03	2026-02-03 02:35:39.863407
10	5	2	2	ม.1	1	present	2026-02-03	2026-02-03 03:08:03.523746
11	5	3	2	ม.1	1	present	2026-02-03	2026-02-03 03:08:03.524936
12	5	1	2	ม.1	1	present	2026-02-03	2026-02-03 03:08:03.525184
13	5	5	2	ม.1	1	present	2026-02-03	2026-02-03 03:08:03.525396
14	5	6	2	ม.1	1	present	2026-02-03	2026-02-03 03:08:03.525606
15	5	7	2	ม.1	1	present	2026-02-03	2026-02-03 03:08:03.525825
16	5	2	1	ม.1	1	present	2026-02-03	2026-02-03 03:52:47.66043
17	5	3	1	ม.1	1	present	2026-02-03	2026-02-03 03:52:47.661834
18	5	1	1	ม.1	1	present	2026-02-03	2026-02-03 03:52:47.662097
19	5	5	1	ม.1	1	present	2026-02-03	2026-02-03 03:52:47.66233
20	5	6	1	ม.1	1	present	2026-02-03	2026-02-03 03:52:47.662541
21	5	7	1	ม.1	1	present	2026-02-03	2026-02-03 03:52:47.662789
22	5	2	1	ม.1	1	present	2026-02-03	2026-02-03 03:53:24.554622
23	5	3	1	ม.1	1	present	2026-02-03	2026-02-03 03:53:24.555972
24	5	1	1	ม.1	1	present	2026-02-03	2026-02-03 03:53:24.556264
25	5	5	1	ม.1	1	present	2026-02-03	2026-02-03 03:53:24.556533
26	5	6	1	ม.1	1	present	2026-02-03	2026-02-03 03:53:24.556778
27	5	7	1	ม.1	1	present	2026-02-03	2026-02-03 03:53:24.556993
28	5	2	1	ม.1	1	present	2026-02-03	2026-02-03 03:53:39.996404
29	5	3	1	ม.1	1	present	2026-02-03	2026-02-03 03:53:39.997576
30	5	1	1	ม.1	1	present	2026-02-03	2026-02-03 03:53:39.997793
31	5	5	1	ม.1	1	present	2026-02-03	2026-02-03 03:53:39.998072
32	5	6	1	ม.1	1	present	2026-02-03	2026-02-03 03:53:39.998317
33	5	7	1	ม.1	1	present	2026-02-03	2026-02-03 03:53:39.998596
34	1	151	1	ม.2	1	present	2026-02-07	2026-02-07 17:41:50.010376
35	1	156	1	ม.2	1	present	2026-02-07	2026-02-07 17:41:50.013802
36	1	166	1	ม.2	1	present	2026-02-07	2026-02-07 17:41:50.014076
37	1	183	1	ม.2	1	present	2026-02-07	2026-02-07 17:41:50.014327
\.


--
-- TOC entry 5336 (class 0 OID 28749)
-- Dependencies: 278
-- Data for Name: teacher_calendar; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.teacher_calendar (id, title, description, event_date, created_at) FROM stdin;
2	ประชุมครู	ประชุมประจำเดือน	2026-02-10	2026-02-03 02:08:29.811146
6	ประชุมครูประจำเดือน	ประชุมครูประจำเดือน เพื่อติดตามงานและวางแผนการสอน	2026-02-12	2026-02-10 23:38:33.236622
7	อบรมพัฒนาครู	อบรมพัฒนาทักษะการสอนและการใช้สื่อการเรียนรู้	2026-02-13	2026-02-10 23:38:33.236622
8	ประชุมหัวหน้ากลุ่มสาระ	ประชุมสรุปแผนการสอนและกิจกรรมของกลุ่มสาระ	2026-02-14	2026-02-10 23:38:33.236622
9	ส่งแผนการสอน	กำหนดส่งแผนการสอนประจำสัปดาห์/เดือน	2026-02-15	2026-02-10 23:38:33.236622
10	ตรวจข้อสอบกลางภาค	ตรวจข้อสอบและบันทึกคะแนนกลางภาค	2026-02-16	2026-02-10 23:38:33.236622
11	กิจกรรมหน้าเสาธง	ครูเวรดูแลกิจกรรมหน้าเสาธงและความเรียบร้อย	2026-02-17	2026-02-10 23:38:33.236622
12	ประชุมคณะกรรมการวัดผล	ประชุมวางแผนการวัดผลและประเมินผลการเรียน	2026-02-18	2026-02-10 23:38:33.236622
13	นิเทศการสอน	นิเทศติดตามการจัดการเรียนการสอนในชั้นเรียน	2026-02-19	2026-02-10 23:38:33.236622
1	วันหยุดชดเชย	วันหยุดชดเชยตามประกาศโรงเรียน	2026-02-22	2026-02-10 23:38:33.236622
3	ประชุมผู้ปกครอง	ประชุมผู้ปกครองแจ้งผลการเรียนและแนวทางพัฒนา	2026-02-20	2026-02-10 23:38:33.236622
4	ประชุมครู	ประชุมประจำสัปดาห์	2026-02-11	2026-02-04 19:50:05.44975
5	วันหยุด	วันโรงเรียนปิด	2026-02-21	2026-02-04 19:50:19.596538
\.


--
-- TOC entry 5338 (class 0 OID 28757)
-- Dependencies: 280
-- Data for Name: teacher_homeroom; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.teacher_homeroom (id, teacher_id, level, room) FROM stdin;
1	1	ม.1	1
2	2	ม.1	1
3	3	ม.1	2
4	4	ม.1	2
5	5	ม.1	3
6	6	ม.1	3
7	7	ม.2	1
8	8	ม.2	1
9	9	ม.2	2
10	10	ม.2	2
11	11	ม.2	3
12	12	ม.2	3
13	13	ม.3	1
14	14	ม.3	1
15	15	ม.3	2
16	16	ม.3	2
17	17	ม.3	3
18	18	ม.3	3
19	19	ม.4	1
20	20	ม.4	1
21	21	ม.4	2
22	22	ม.4	2
23	23	ม.4	3
24	24	ม.4	3
25	25	ม.5	1
26	26	ม.5	1
27	27	ม.5	2
28	28	ม.5	2
29	29	ม.5	3
30	30	ม.5	3
31	31	ม.6	1
32	32	ม.6	1
33	33	ม.6	2
34	34	ม.6	2
35	35	ม.6	3
36	36	ม.6	3
\.


--
-- TOC entry 5340 (class 0 OID 28763)
-- Dependencies: 282
-- Data for Name: teachers; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.teachers (id, teacher_code, first_name, last_name, password_hash, created_at, photo_url, prefix, national_id, birthday, gender, blood_group, employment_type, "position", academic_rank, department, start_date, end_date, license_no, salary, status, phone, email, line_id) FROM stdin;
17	T017	มณีรัตน์	มากมี	$2b$10$urfpGvl.GNYBoxDx9VWSnOeR.CHHkRqYd/6oDPcROw9C/fZMmV412	2026-02-03 08:42:57.409572	/uploads/teachers/default.png	นาง	4894184288943	1983-10-05	หญิง	O	ข้าราชการ	ครู	ครูชำนาญการ	ภาษาอังกฤษ2	2005-12-16	\N	T8022351	18000.00	ปกติ	0850789127	maneeratm@school.ac.th	maneerat167
18	T018	สมหญิง	ใจดี	$2b$10$defaultpasswordhash	2026-02-11 21:53:31.617522	/uploads/teachers/default.png	นาย	3556844169373	1970-04-22	ชาย	A	พนักงานราชการ	ครู	ครูชำนาญการ	สุขสึกษา2	1998-03-10	\N	T1000018	18000.00	ปกติ	0886179943	teacher18@school.ac.th	line18
2	T002	มาลี	สอนเก่ง	$2b$10$hTsRz3awmy40TfYm17Te4OcZ9L.AkKFqufkgxxA0x9oVjRynlPbPi	2026-02-02 21:22:53.275157	/uploads/teachers/default.png	นาง	1092211573466	1966-11-09	หญิง	A	ข้าราชการ	ครู	ครูชำนาญการพิเศษ	ภาษาไทย1	1997-08-05	\N	T3898077	18000.00	ปกติ	0913630210	malees@school.ac.th	malees59
3	T003	ประยุทธ์	ขยันสอน	$2b$10$YNUnGBfPR17.wvDqaHb/AOO2zvnh0q4SUwu4tMiNJw.NGK/FVhaqi	2026-02-02 21:22:53.275157	/uploads/teachers/default.png	นางสาว	1221123662904	1980-10-14	หญิง	A	ข้าราชการ	ครู	ครู	ภาษาอังกฤษ1	2003-11-02	\N	T8594829	18000.00	ปกติ	0897572498	Prayutk@school.ac.th	Prayut158
23	T023	ปกรณ์	แซ่ลิ้ม	$2b$10$defaultpasswordhash	2026-02-11 21:53:31.617522	/uploads/teachers/default.png	นาย	3654846464702	1980-10-17	ชาย	B	ครูอัตราจ้าง	ครู	ครูชำนาญการพิเศษ	คณิตศาสตร์6	2000-04-24	\N	T1000023	18000.00	ปกติ	0843873340	teacher23@school.ac.th	line23
73	T073	ชลธิชา	มณีวงศ์	$2b$10$BuIfyKJ1PibBGT744dmx7.mRE5wKD011QnKRY6URotaJw1UBDw2fu	2026-02-12 22:24:21.103312	\N	นางสาว	1103700123461	1993-04-29	หญิง	A	ครูอัตราจ้าง	ครู	ครูผู้ช่วย	สังคมศึกษา6	2020-05-31	\N	T100073	18000.00	ปกติ	0812345676	teacher73@school.ac.th	line73
71	T071	สุภาวดี	คำแก้ว	$2b$10$kt9HhdF91PSzqcWhOmwxPezeY1ToBRj38DafAym.9eubXskMme8qa	2026-02-12 22:24:21.103312	\N	นางสาว	1103700123459	1992-01-16	หญิง	AB	พนักงานราชการ	ครู	ครู	คณิตศาสตร์6	2019-05-18	\N	T100071	18000.00	ปกติ	0812345674	teacher71@school.ac.th	line71
68	T068	ธนภัทร	ศรีสวัสดิ์	$2b$10$examplehash1	2026-02-12 22:24:21.103312	\N	นาย	1103700123456	1988-03-12	ชาย	O	ข้าราชการ	ครู	ครู	ภาษาไทยเพิ่มเติม	2015-05-16	\N	T100068	18000.00	ปกติ	0812345671	teacher68@school.ac.th	line68
72	T072	ณัฐวุฒิ	บุญมา	$2b$10$examplehash5	2026-02-12 22:24:21.103312	\N	นาย	1103700123460	1987-09-09	ชาย	O	ข้าราชการ	ครู	ครูชำนาญการ	สุขศึกษา6	2013-11-01	\N	T100072	18000.00	ปกติ	0812345675	teacher72@school.ac.th	line72
74	T074	อานนท์	ไชยวงศ์	$2b$10$examplehash7	2026-02-12 22:24:21.103312	\N	นาย	1103700123462	1984-12-14	ชาย	B	ข้าราชการ	ครู	ครูชำนาญการพิเศษ	การงานอาชีพและเทคโนโลยี6	2010-08-12	\N	T100074	18000.00	ปกติ	0812345677	teacher74@school.ac.th	line74
75	T075	วรัญญา	ศักดิ์ชัย	$2b$10$examplehash8	2026-02-12 22:24:21.103312	\N	นาง	1103700123463	1982-05-05	หญิง	O	ข้าราชการ	ครู	ครูชำนาญการ	ศิลปะ6	2008-07-01	\N	T100075	18000.00	ปกติ	0812345678	teacher75@school.ac.th	line75
6	T006	สมพร	มีมาก	$2b$10$8nFN8QjHD0ATpstTv/PdDedh1V1uORDRkHmqiDwftgnY51ugJGWsS	2026-02-03 02:07:26.650833	/uploads/teachers/default.png	นาย	4421190823822	1980-05-18	ชาย	AB	ข้าราชการ	ครู	ครู	แนะแนว1	2010-09-14	\N	T4138905	18000.00	ปกติ	0938477478	sormpornm@school.ac.th	somporn196
7	T007	นารี	มุ่งมั่น	$2b$10$HmF3HoGOy4denO8JBLPG.OchrCaMH9ZhdQyjmgcqe5NG5N8NMO5vO	2026-02-03 08:38:15.673881	/uploads/teachers/default.png	นาง	0193652768361	1967-06-08	หญิง	A	ครูอัตราจ้าง	ครู	ครู	วิทยาศาสตร์1	1996-06-26	\N	T1112744	18000.00	ปกติ	0940699675	nareem@school.ac.th	nareem10
8	T008	วรรณภา	ขยันยิ่ง	$2b$10$zKY94Yg5xFhZuEatnTr3i.VEVMx7FRtWM97lqQhf3/fbKkPb99wfW	2026-02-03 08:38:15.673881	/uploads/teachers/default.png	นางสาว	4309737073157	1968-12-01	หญิง	O	ข้าราชการ	ครู	ครู	สังคมศึกษา1	2000-10-15	\N	T1947687	18000.00	ปกติ	0951122192	wannapak@school.ac.th	wannapa779
9	T009	มณีวรรณ	ขยันยิ่ง	$2b$10$X9zh5lJc.DrToLDqGkPTi.gQsr6Cup5u1jU.XXo6.gzSjQE8tBeiC	2026-02-03 08:38:15.673881	/uploads/teachers/default.png	นาง	8739795865670	1967-03-16	หญิง	A	พนักงานราชการ	ครู	ครูชำนาญการพิเศษ	การงานอาชีพและเทคโนโลยี1	1993-10-08	\N	T3044589	18000.00	ปกติ	0891087872	maneewan@school.ac.th	maneewan70
10	T010	สมพงษ์	ใจเย็น	$2b$10$q817cj5/y50Pulu1HtirueDYwgeXZ1mCQqM4zBzD/R9IasJoNA1pm	2026-02-03 08:38:15.673881	/uploads/teachers/default.png	นาย	8736938707596	1989-01-21	ชาย	AB	ข้าราชการ	ครู	ครูผู้ช่วย	สุขศึกษา1	2016-02-09	\N	T9246543	18000.00	ปกติ	0926404833	sompongj@school.ac.th	sompong987
11	T011	สายหยุด	สร้างสรรค์	$2b$10$c6kS//MNjdS76CZu9nMMu.TdOdXaDTX4uGcT.63Dccd0pP4JIUXKC	2026-02-03 08:38:15.673881	/uploads/teachers/default.png	นาง	7883641916346	1966-06-10	หญิง	O	ข้าราชการ	ครู	ครูชำนาญการพิเศษ	ภาษาจีน1	1994-12-08	\N	T9245367	18000.00	ปกติ	0902235355	saiyuds@school.ac.th	saiyud251
33	T033	ชยพล	มณีรัตน์	$2b$10$defaultpasswordhash	2026-02-11 21:53:31.617522	/uploads/teachers/default.png	นาย	4741746458314	1972-09-07	ชาย	A	ข้าราชการ	ครู	ครูชำนาญการ	ภาษาเกาหลี3	2004-09-25	\N	T1000033	18000.00	ปกติ	0899766932	teacher33@school.ac.th	line33
35	T035	เกรียงไกร	โชติช่วง	$2b$10$defaultpasswordhash	2026-02-11 21:53:31.617522	/uploads/teachers/default.png	นาย	5784005874391	1997-08-06	ชาย	AB	พนักงานราชการ	ครู	ครูชำนาญการพิเศษ	แนะแนว3	2008-02-25	\N	T1000035	18000.00	ปกติ	0883722278	teacher35@school.ac.th	line35
29	T029	ธนกฤต	พัฒนชัย	$2b$10$cWGnX1B76G7LUZHLG9jYLuqtFWYL11dVd84fuCEMFaS8RJMpJvRfK	2026-02-11 21:53:31.617522	/uploads/teachers/default.png	นาย	4760566268559	1984-12-24	ชาย	O	ข้าราชการ	ครู	ครูผู้ช่วย	การงานอาชีพและเทคโนโลยี3	2002-03-08	\N	T1000029	18000.00	ปกติ	0832218293	teacher29@school.ac.th	line29
34	T034	อดิศักดิ์	รุ่งเรือง	$2b$10$NiyCGp90NXjZBO250nbngep.ajEXJSZ4VR.4S/jstQM9oI.dJPsI.	2026-02-11 21:53:31.617522	/uploads/teachers/default.png	นาย	8972942369423	1994-07-19	ชาย	O	พนักงานราชการ	ครู	ครูผู้ช่วย	IS1	2018-01-11	\N	T1000034	18000.00	ปกติ	0861129377	teacher34@school.ac.th	line34
31	T031	ปฐมพล	แสงทอง	$2b$10$svXtVLPI2zZ6RYgFq.qV9O4/hjp/zRM5L7fLCN97rH2yue6UDIC62	2026-02-11 21:53:31.617522	/uploads/teachers/default.png	นาย	2188047480866	1970-07-29	ชาย	AB	ครูอัตราจ้าง	ครู	ครูผู้ช่วย	สุขศึกษา3	2015-09-09	\N	T1000031	18000.00	ปกติ	0849216584	teacher31@school.ac.th	line31
32	T032	ภาณุพงศ์	เจริญผล	$2b$10$mE4n4724Iy/uF2EExnIrJ.lcRPVLVJ9rRon4MYbeW2T5ELL4VOtIi	2026-02-11 21:53:31.617522	/uploads/teachers/default.png	นาย	1447647277602	1969-01-25	ชาย	O	ครูอัตราจ้าง	ครู	ครูชำนาญการพิเศษ	ประวัติศาสตร์3	2018-01-12	\N	T1000032	18000.00	ปกติ	0815902062	teacher32@school.ac.th	line32
69	T069	พิมพ์ชนก	วัฒนกุล	$2b$10$examplehash2	2026-02-12 22:24:21.103312	\N	นางสาว	1103700123457	1990-07-25	หญิง	A	พนักงานราชการ	ครู	ครูผู้ช่วย	ภาษาไทย6	2018-10-01	\N	T100069	18000.00	ปกติ	0812345672	teacher69@school.ac.th	line69
70	T070	กิตติศักดิ์	อินทร์ทอง	$2b$10$examplehash3	2026-02-12 22:24:21.103312	\N	นาย	1103700123458	1985-11-02	ชาย	B	ข้าราชการ	ครู	ครูชำนาญการ	วิทยาศาสตร์6	2012-06-15	\N	T100070	18000.00	ปกติ	0812345673	teacher70@school.ac.th	line70
13	T013	โกศล	นฤมิตร	$2b$10$G7vA1W.wcpzedyZsgNo3wOENNhl17W//4vOhfLcqthJuOItRLRUvC	2026-02-03 08:38:15.673881	/uploads/teachers/default.png	นางสาว	2687723595957	1978-10-18	หญิง	B	ข้าราชการ	ครู	ครูผู้ช่วย	ภาษาไทย2	2001-05-08	\N	T6723381	18000.00	ปกติ	0914635617	gosonn@school.ac.th	goson259
14	T014	ปรีชา	มุ่งมั่น	$2b$10$OgKUjlwjzH2vivxwVRIoKuzLQs9ztTi2iigYf094S2Ipu0DOXz1hO	2026-02-03 08:38:15.673881	/uploads/teachers/default.png	นาย	2144270651494	1979-12-23	ชาย	A	พนักงานราชการ	ครู	ครูชำนาญการ	วิทยาศาสตร์2	2002-06-11	\N	T3508656	18000.00	ปกติ	0834432818	preechamm@school.ac.th	preecham644
15	T015	ปรีชา	สร้างสรรค์	$2b$10$HiwVLDxaqucWwvEVx67fcOsVu5D0ohuKEOzux4almOJYsva9yPXJC	2026-02-03 08:38:15.673881	/uploads/teachers/default.png	นาย	6402891990232	1982-02-24	ชาย	B	พนักงานราชการ	ครู	ครูชำนาญการ	คณิตศาสตร์2	2009-09-21	\N	T2533761	18000.00	ปกติ	0884673186	prechass@school.ac.th	prechas382
46	T046	ปิยะดา	กาญจนศักดิ์	$2b$10$zymnCoixdhQrzk9LHLvC9eh9rGoGf4eQ4vpWfBT0JLYbqPC9IpgAW	2026-02-11 21:53:31.617522	/uploads/teachers/default.png	นางสาว	2341487474698	1981-11-09	หญิง	O	ครูอัตราจ้าง	ครู	ครูผู้ช่วย	ฟิสิกส์456	2008-06-03	\N	T1000046	18000.00	ปกติ	0836994715	teacher46@school.ac.th	line46
19	T019	วิทยา	ทองสุข	$2b$10$defaultpasswordhash	2026-02-11 21:53:31.617522	/uploads/teachers/default.png	นาย	3716062992242	1973-12-05	ชาย	AB	ครูอัตราจ้าง	ครู	ครูชำนาญการ	ศิลปะ2	2018-07-24	\N	T1000019	18000.00	ปกติ	0822105968	teacher19@school.ac.th	line19
1	T001	สมชาย	ใจดี	$2b$10$voFe4dI96UErqHUMDLGXjOEXK.zOyWwlAexHiijZn1Xz7THV5VLVa	2026-02-02 21:22:53.275157	/uploads/teachers/default.png	นาย	9837163493387	1982-10-17	ชาย	O	ข้าราชการ	ครู	ครูผู้ช่วย	คณิตศาสตร์1	2007-10-10	\N	T8024021	18000.00	ปกติ	0871849360	somchaijd@school.ac.th	somchaijd694
4	T004	ดวงกลม	ใจดี	$2b$10$Huna2dY0UmvpE6i82G/VtegTe5XIElsDGrx2B9fe99jVCVRXfRoTC	2026-02-02 21:55:19.556745	/uploads/teachers/default.png	นางสาว	2884909233119	1988-05-24	หญิง	O	ข้าราชการ	ครู	ครูชำนาญการ	ประวัติศาสตร์1	2015-01-07	\N	T0250115	18000.00	ปกติ	0910934792	duandglomjj@school.ac.th	duandglomj794
5	T005	ไชยพศ	โสดมาก	$2b$10$CT7zSp/pavLq6c7EduAJmOX0ruSSo.xUTDt6bbNmEV5BHDXKfpsou	2026-02-03 02:07:26.650833	/uploads/teacher_5_1770068425887.png	นาย	9324503627482	1979-02-18	ชาย	A	ครูอัตราจ้าง	ครู	ครูชำนาญการ	ศิลปะ1	2003-01-01	\N	T4585885	18000.00	ปกติ	0972019004	chaipods@school.ac.th	chaipods834
12	T012	ดรุณี	พากเพียร	$2b$10$NypUf6BO2pOkk7Lbob0/4.H0knxirnAbUqTJfLsYFSf0k0NwSMl92	2026-02-03 08:38:15.673881	/uploads/teachers/default.png	นาง	8446532503414	1987-06-08	หญิง	AB	ครูอัตราจ้าง	ครู	ครูผู้ช่วย	งานปั้น1	2018-10-17	\N	T1301572	18000.00	ปกติ	0872214700	daruneep@school.ac.th	darunee181
43	T043	ศิริพร	อ่อนละม้าย	$2b$10$defaultpasswordhash	2026-02-11 21:53:31.617522	/uploads/teachers/default.png	นางสาว	6350901918057	1977-03-15	หญิง	AB	ข้าราชการ	ครู	ครูชำนาญการพิเศษ	การงานอาชีพและเทคโนโลยี4	2021-05-26	\N	T1000043	18000.00	ปกติ	0888940663	teacher43@school.ac.th	line43
24	T024	ณัฐวุฒิ	ศรีสวัสดิ์	$2b$10$vqVPvaLnqSF5OXCSM36efOr7By2xCZ8c036Jgaia6H9U/bqtTjF4m	2026-02-11 21:53:31.617522	/uploads/teachers/default.png	นาย	4656059540325	1986-05-20	ชาย	B	ครูอัตราจ้าง	ครู	ครูผู้ช่วย	วิทยาศาสตร์3	2015-10-15	\N	T1000024	18000.00	ปกติ	0869691132	teacher24@school.ac.th	line24
16	T016	สมพงษ์	เรียนดี	$2b$10$xluTYbos19BqmcPtFNVQ8Ov3I9jGV7n6Yqkkcq9QMUBZXR4Gurl1a	2026-02-03 08:38:15.673881	/uploads/teachers/default.png	นาย	7789333397466	1984-05-28	ชาย	A	พนักงานราชการ	ครู	ครู	สังคมศึกษา2	2008-06-02	\N	T2330512	18000.00	ปกติ	0883008336	sompongr@school.ac.th	sompong459
47	T047	อัญชลี	ภักดีรักษ์	$2b$10$2xYtiHXpscjUQTUuO2C5leLFe/mLhrXxpZrmxeVOYgFwx1REiWAmq	2026-02-11 21:53:31.617522	/uploads/teachers/default.png	นางสาว	5103188973552	1976-09-19	หญิง	AB	พนักงานราชการ	ครู	ครูชำนาญการ	เคมี456	2015-09-05	\N	T1000047	18000.00	ปกติ	0883282916	teacher47@school.ac.th	line47
26	T026	พงศกร	แก้วมณี	$2b$10$defaultpasswordhash	2026-02-11 21:53:31.617522	/uploads/teachers/default.png	นาย	4414931061720	1988-07-28	ชาย	A	ข้าราชการ	ครู	ครู	คณิตศาสตร์3	2011-02-24	\N	T1000026	18000.00	ปกติ	0847634164	teacher26@school.ac.th	line26
27	T027	สิทธิชัย	จันทร์เพ็ญ	$2b$10$defaultpasswordhash	2026-02-11 21:53:31.617522	/uploads/teachers/default.png	นาย	2143836810600	1977-08-30	ชาย	B	ข้าราชการ	ครู	ครูผู้ช่วย	ภาษาอังกฤษ3	2010-11-12	\N	T1000027	18000.00	ปกติ	0851607675	teacher27@school.ac.th	line27
48	T048	กมลชนก	สุขเกษม	$2b$10$h4Yi2iOmzokN.NXrNyjLreaiuR414BRdI9kHZC9UeRXiQfcjg2WzO	2026-02-11 21:53:31.617522	/uploads/teachers/default.png	นางสาว	3482249180492	1970-06-15	หญิง	A	ข้าราชการ	ครู	ครูผู้ช่วย	ชีววิทยา456	2021-12-13	\N	T1000048	18000.00	ปกติ	0878750162	teacher48@school.ac.th	line48
28	T028	วรเมธ	สุขสันต์	$2b$10$defaultpasswordhash	2026-02-11 21:53:31.617522	/uploads/teachers/default.png	นาย	8826675178099	1977-07-30	ชาย	AB	ครูอัตราจ้าง	ครู	ครูผู้ช่วย	สังคมศึกษา3	2016-07-24	\N	T1000028	18000.00	ปกติ	0862478647	teacher28@school.ac.th	line28
44	T044	วาสนา	ศรีบุญเรือง	$2b$10$defaultpasswordhash	2026-02-11 21:53:31.617522	/uploads/teachers/default.png	นางสาว	1656298953116	1997-06-14	หญิง	AB	ข้าราชการ	ครู	ครู	ภาษาอังกฤษ4	2016-06-11	\N	T1000044	18000.00	ปกติ	0871213806	teacher44@school.ac.th	line44
42	T042	พิชญา	บุญมี	$2b$10$axvLO5tSa1acr2t9aN3JoOdd.k.s670BmJNTqiyNZkKCO7onJB2qO	2026-02-11 21:53:31.617522	/uploads/teachers/default.png	นางสาว	4834132844242	1974-07-28	หญิง	B	ครูอัตราจ้าง	ครู	ครูผู้ช่วย	ศิลปะ4	2009-03-19	\N	T1000042	18000.00	ปกติ	0860073157	teacher42@school.ac.th	line42
37	T037	ภัทรพล	ไชยภักดี	$2b$10$hSSNj2QLRFrcd/T.A4bRAemvURHM9fvtnPZdJGUAHPcbzUNEppC26	2026-02-11 21:53:31.617522	/uploads/teachers/default.png	นาย	6277389292484	1994-09-04	ชาย	O	ข้าราชการ	ครู	ครู	วิทยาศาสตร์4	1998-02-12	\N	T1000037	18000.00	ปกติ	0861351170	teacher37@school.ac.th	line37
39	T039	สุพัตรา	วัฒนกุล	$2b$10$VAJL/Hy5A.hI/qmOhdep0e1NdpfScBfB5RQyY.VpKwcfe0Z3RIzb2	2026-02-11 21:53:31.617522	/uploads/teachers/default.png	นางสาว	4847100422892	1982-02-15	หญิง	O	ข้าราชการ	ครู	ครู	สุขศึกษา4	2001-04-03	\N	T1000039	18000.00	ปกติ	0879761522	teacher39@school.ac.th	line39
41	T041	รัตนา	เกษมสุข	$2b$10$ArLOLfvDVVaB96PC9lY5HOJx/PBGW0TwaG0.fmWIHWsAaTmiMdaWG	2026-02-11 21:53:31.617522	/uploads/teachers/default.png	นางสาว	2660551822626	1982-03-06	หญิง	AB	ข้าราชการ	ครู	ครูผู้ช่วย	ประวัติศาสตร์4	2016-01-28	\N	T1000041	18000.00	ปกติ	0862900300	teacher41@school.ac.th	line41
36	T036	ชาคริต	ประเสริฐศรี	$2b$10$g0qPMMdhtaRIpgQwPLEMKeSC9LpzKbv2My0TCa4RY7T/69n71m8ZC	2026-02-11 21:53:31.617522	/uploads/teachers/default.png	นาย	7952360142328	1968-02-25	ชาย	AB	พนักงานราชการ	ครู	ครูผู้ช่วย	ภาษาไทย4	2012-03-02	\N	T1000036	18000.00	ปกติ	0896192963	teacher36@school.ac.th	line36
38	T038	อรวรรณ	สุนทร	$2b$10$defaultpasswordhash	2026-02-11 21:53:31.617522	/uploads/teachers/default.png	นางสาว	3195250232268	1980-06-25	หญิง	B	พนักงานราชการ	ครู	ครูชำนาญการ	คณิตศาสตร์4	2020-02-17	\N	T1000038	18000.00	ปกติ	0860519194	teacher38@school.ac.th	line38
40	T040	กนกวรรณ	พงศ์พิพัฒน์	$2b$10$defaultpasswordhash	2026-02-11 21:53:31.617522	/uploads/teachers/default.png	นางสาว	3078753357148	1966-08-08	หญิง	AB	ครูอัตราจ้าง	ครู	ครูชำนาญการ	สังคมศึกษา4	2006-11-25	\N	T1000040	18000.00	ปกติ	0839666731	teacher40@school.ac.th	line40
66	T066	จารุวรรณ	วัฒนชัย	$2b$10$aQEWp1JBCX54g8VLoaAMhOY.ZmtA.CTaepf1/PTV/86YQDoYLwVvu	2026-02-11 21:53:31.617522	/uploads/teachers/default.png	นางสาว	8865488538115	1984-08-06	หญิง	A	ครูอัตราจ้าง	ครู	ครูชำนาญการพิเศษ	ภาษาจีน5	2018-08-25	\N	T1000066	18000.00	ปกติ	0846811657	teacher66@school.ac.th	line66
64	T064	ดวงพร	สุขใจ	$2b$10$G0WjDFaJgeiWJnf.5Y2a8OWFqOj5WI5BjXXIyhDDFTLRjKM.kQDq.	2026-02-11 21:53:31.617522	/uploads/teachers/default.png	นางสาว	1875179624934	1983-02-04	หญิง	O	พนักงานราชการ	ครู	ครู	ภาษาเพิ่มเติม5	2001-11-28	\N	T1000064	18000.00	ปกติ	0850553055	teacher64@school.ac.th	line64
67	T067	พรทิพย์	ศรีสมบัติ	$2b$10$GMLmyTNumoRQPDMuZkfJZ.Foisn9cfQt3bNW/PM/4GD7cy3MEqMjy	2026-02-11 21:53:31.617522	/uploads/teachers/default.png	นางสาว	3797877548181	1977-08-29	หญิง	A	ข้าราชการ	ครู	ครูชำนาญการ	สังคมเพิ่มเติม5	2004-05-17	\N	T1000067	18000.00	ปกติ	0831651239	teacher67@school.ac.th	line67
30	T030	เอกชัย	รัตนากร	$2b$10$defaultpasswordhash	2026-02-11 21:53:31.617522	/uploads/teachers/default.png	นาย	6718630032146	1977-10-25	ชาย	B	ข้าราชการ	ครู	ครูผู้ช่วย	แนะแนว4	1996-06-08	\N	T1000030	18000.00	ปกติ	0891173566	teacher30@school.ac.th	line30
65	T065	นภัสสร	บุญศรี	$2b$10$defaultpasswordhash	2026-02-11 21:53:31.617522	/uploads/teachers/default.png	นางสาว	8900387296128	1979-09-12	หญิง	B	ข้าราชการ	ครู	ครูชำนาญการ	แนะแนว5	2004-01-08	\N	T1000065	18000.00	ปกติ	0843368632	teacher65@school.ac.th	line65
63	T063	อรทัย	ภานุวัฒน์	$2b$10$9j.UE.BelYQdxfMu7d.7ueW5SEg2cDWtXoo7ZHRvlj3uo0BSBKIyW	2026-02-11 21:53:31.617522	/uploads/teachers/default.png	นางสาว	8955257597801	1983-07-01	หญิง	A	ข้าราชการ	ครู	ครู	คณิตศาสตร์เพิ่มเติม5	2004-07-02	\N	T1000063	18000.00	ปกติ	0898841724	teacher63@school.ac.th	line63
49	T049	ธิดารัตน์	เพียรดี	$2b$10$V5FVJ3oT7ZeA2MtwQdcD5O8sojwUgK5pwiuZqkba/STBj0MXmXoMK	2026-02-11 21:53:31.617522	/uploads/teachers/default.png	นางสาว	7512313041662	1975-12-17	หญิง	A	พนักงานราชการ	ครู	ครูชำนาญการพิเศษ	ภาษาอังกฤษในชีวิตประจำวัน4	2008-07-19	\N	T1000049	18000.00	ปกติ	0899715267	teacher49@school.ac.th	line49
21	T021	กิตติ	บุญช่วย	$2b$10$defaultpasswordhash	2026-02-11 21:53:31.617522	/uploads/teachers/default.png	นาย	5809201304229	1965-07-29	ชาย	O	ครูอัตราจ้าง	ครู	ครูชำนาญการพิเศษ	ภาษาไทย6	2018-09-11	\N	T1000021	18000.00	ปกติ	0855590489	teacher21@school.ac.th	line21
52	T052	นันทิชา	วิเศษชัย	$2b$10$4SWkpYnBsCWNCs9qwt4HK.kEdkVzsCQQ63AS6NFjfheICtvUfBvTW	2026-02-11 21:53:31.617522	/uploads/teachers/default.png	นางสาว	6524055601501	1989-01-01	หญิง	A	พนักงานราชการ	ครู	ครูผู้ช่วย	ภาษาไทยเพิ่มเติม4	1997-01-18	\N	T1000052	18000.00	ปกติ	0875038219	teacher52@school.ac.th	line52
60	T060	กุลธิดา	พรมดี	$2b$10$oaLAowrmiInA3YwHm2a96udez4bED3pV8T/aLqw8dgfqYfHdOdexe	2026-02-11 21:53:31.617522	/uploads/teachers/default.png	นางสาว	3480621159833	1969-01-23	หญิง	A	ครูอัตราจ้าง	ครู	ครูชำนาญการพิเศษ	ศิลปะ5	2013-06-12	\N	T1000060	18000.00	ปกติ	0817852909	teacher60@school.ac.th	line60
55	T055	เบญจมาศ	ศรีทองดี	$2b$10$khcw9g9yL.Yw2ISv.RQSBu2dSaYkelIAAWm2DpDQ/MXH/i54t64gO	2026-02-11 21:53:31.617522	/uploads/teachers/default.png	นางสาว	9725247725663	1981-08-10	หญิง	O	พนักงานราชการ	ครู	ครูชำนาญการ	วิทยาศาสตร์5	2012-06-15	\N	T1000055	18000.00	ปกติ	0893054728	teacher55@school.ac.th	line55
50	T050	วราภรณ์	จันทร์งาม	$2b$10$defaultpasswordhash	2026-02-11 21:53:31.617522	/uploads/teachers/default.png	นางสาว	6783233600024	1971-10-24	หญิง	AB	ข้าราชการ	ครู	ครูผู้ช่วย	ภาษาจีน4	2004-01-16	\N	T1000050	18000.00	ปกติ	0883600657	teacher50@school.ac.th	line50
54	T054	ศศิธร	บุญรอด	$2b$10$defaultpasswordhash	2026-02-11 21:53:31.617522	/uploads/teachers/default.png	นางสาว	4389550104942	1989-04-01	หญิง	A	พนักงานราชการ	ครู	ครูผู้ช่วย	ภาษาไทย5	2018-12-05	\N	T1000054	18000.00	ปกติ	0844135250	teacher54@school.ac.th	line54
56	T056	พิมพ์ชนก	เกรียงไกร	$2b$10$defaultpasswordhash	2026-02-11 21:53:31.617522	/uploads/teachers/default.png	นางสาว	3051659979399	1983-06-25	หญิง	AB	พนักงานราชการ	ครู	ครูชำนาญการ	คณิตศาสตร์5	2006-09-01	\N	T1000056	18000.00	ปกติ	0895438398	teacher56@school.ac.th	line56
57	T057	สุชาดา	วงศ์วัฒนา	$2b$10$defaultpasswordhash	2026-02-11 21:53:31.617522	/uploads/teachers/default.png	นางสาว	1337899095547	1993-04-14	หญิง	AB	ครูอัตราจ้าง	ครู	ครูชำนาญการ	สุขศึกษา5	1999-04-16	\N	T1000057	18000.00	ปกติ	0826243461	teacher57@school.ac.th	line57
58	T058	ชลธิชา	ภักดีธรรม	$2b$10$defaultpasswordhash	2026-02-11 21:53:31.617522	/uploads/teachers/default.png	นางสาว	5723750234034	1968-04-28	หญิง	B	ข้าราชการ	ครู	ครูผู้ช่วย	สังคมศึกษา5	2020-01-08	\N	T1000058	18000.00	ปกติ	0857254426	teacher58@school.ac.th	line58
59	T059	ณัฐธิดา	ธนโชติ	$2b$10$defaultpasswordhash	2026-02-11 21:53:31.617522	/uploads/teachers/default.png	นางสาว	8382246885546	1994-11-17	หญิง	O	พนักงานราชการ	ครู	ครูชำนาญการ	ประวัติศาสตร์5	2002-07-12	\N	T1000059	18000.00	ปกติ	0873904171	teacher59@school.ac.th	line59
61	T061	ธัญชนก	รุ่งกิจ	$2b$10$defaultpasswordhash	2026-02-11 21:53:31.617522	/uploads/teachers/default.png	นางสาว	4081136296621	1997-03-26	หญิง	O	ข้าราชการ	ครู	ครู	การงานอาชีพและเทคโนโลยี5	2019-06-28	\N	T1000061	18000.00	ปกติ	0879849931	teacher61@school.ac.th	line61
62	T062	พัชรี	ชัยสิทธิ์	$2b$10$defaultpasswordhash	2026-02-11 21:53:31.617522	/uploads/teachers/default.png	นางสาว	4034775482373	1969-09-04	หญิง	A	ข้าราชการ	ครู	ครูชำนาญการพิเศษ	ภาษาอังกฤษ5	2001-12-28	\N	T1000062	18000.00	ปกติ	0875336562	teacher62@school.ac.th	line62
20	T020	อนุชา	วงศ์ศรี	$2b$10$defaultpasswordhash	2026-02-11 21:53:31.617522	/uploads/teachers/default.png	นาย	6713514294236	1995-10-06	ชาย	A	ครูอัตราจ้าง	ครู	ครูผู้ช่วย	ภาษาไทยเพิ่มเติม	1997-01-19	\N	T1000020	18000.00	ปกติ	0847743881	teacher20@school.ac.th	line20
22	T022	ธีรภัทร	แซ่ตั้ง	$2b$10$defaultpasswordhash	2026-02-11 21:53:31.617522	/uploads/teachers/default.png	นาย	9193926356178	1986-03-14	ชาย	AB	ครูอัตราจ้าง	ครู	ครู	วิทยาศาสตร์6	1998-04-29	\N	T1000022	18000.00	ปกติ	0822989502	teacher22@school.ac.th	line22
53	T053	ปรียานุช	ไชยมงคล	$2b$10$zy86.Op.IXuLsANpMPYviuWT7WooFpsCnAVGyHEG8k.CAv8wZi/J2	2026-02-11 21:53:31.617522	/uploads/teachers/default.png	นางสาว	3393985245549	1995-03-02	หญิง	A	ครูอัตราจ้าง	ครู	ครูชำนาญการพิเศษ	สังคมเพิ่มเติม4	2011-07-29	\N	T1000053	18000.00	ปกติ	0855613902	teacher53@school.ac.th	line53
51	T051	ชนิดา	ทวีทรัพย์	$2b$10$f1OoxwLZX0jLForHz8zk9eBNlNhjieR8hg1K6DLGreP.gMbbmmddm	2026-02-11 21:53:31.617522	/uploads/teachers/default.png	นางสาว	9434094294332	1975-04-13	หญิง	B	ข้าราชการ	ครู	ครูชำนาญการพิเศษ	กฎหมายทั่วไป456	2014-05-04	\N	T1000051	18000.00	ปกติ	0819442294	teacher51@school.ac.th	line51
76	T076	ธีรภัทร์	จันทร์ดี	$2b$10$Q3i10kviJPMPNAlmyv969.AIDf3RvDD9dttKHZPD9vtc.FAHW6IKG	2026-02-12 22:24:21.103312	\N	นาย	1103700123464	1991-02-21	ชาย	A	พนักงานราชการ	ครู	ครู	ภาษาอังกฤษ6	2017-09-14	\N	T100076	18000.00	ปกติ	0812345679	teacher76@school.ac.th	line76
77	T077	กมลวรรณ	แสงทอง	$2b$10$examplehash10	2026-02-12 22:24:21.103312	\N	นางสาว	1103700123465	1994-08-17	หญิง	B	ครูอัตราจ้าง	ครู	ครูผู้ช่วย	คณิตเพิ่มเติม6	2021-01-10	\N	T100077	18000.00	ปกติ	0812345680	teacher77@school.ac.th	line77
79	T079	ศิริพร	สุขเกษม	$2b$10$examplehash12	2026-02-12 22:24:21.103312	\N	นาง	1103700123467	1986-06-06	หญิง	O	ข้าราชการ	ครู	ครูชำนาญการ	ประวัติศาสตร์6	2011-12-12	\N	T100079	18000.00	ปกติ	0812345682	teacher79@school.ac.th	line79
82	T082	เอกชัย	บุญส่ง	$2b$10$examplehash15	2026-02-12 22:24:21.103312	\N	นาย	1103700123470	1983-07-07	ชาย	O	ข้าราชการ	ครู	ครูชำนาญการ	จิปาถะ	2009-11-01	\N	T100082	18000.00	ปกติ	0812345685	teacher82@school.ac.th	line82
25	T025	จักรกฤษณ์	อินทร์ทอง	$2b$10$ZrbmUGIbU0q6uNUxSqRu2OdM2dCY7M4b7CogBuUTRMrT8J1QdQco.	2026-02-11 21:53:31.617522	/uploads/teachers/default.png	นาย	4321038707822	1993-02-11	ชาย	AB	พนักงานราชการ	ครู	ครูชำนาญการพิเศษ	ภาษาไทย3	1995-08-10	\N	T1000025	18000.00	ปกติ	0867850963	teacher25@school.ac.th	line25
45	T045	จิราภรณ์	จิตรมั่น	$2b$10$ukSuW1N9mjysL6ppKl1Eo.jm03fTY4/zzBjFEmi1AIsbwsDhBmol6	2026-02-11 21:53:31.617522	/uploads/teachers/default.png	นางสาว	4130798728517	1991-08-19	หญิง	O	ข้าราชการ	ครู	ครูผู้ช่วย	คณิตศาสตร์เพิ่มเติม4	2020-05-08	\N	T1000045	18000.00	ปกติ	0854496713	teacher45@school.ac.th	line45
80	T080	ภาณุพงศ์	รัตนชัย	$2b$10$NCIBnqBbRtSVJ59bbD8Rt.Qodbrrg.fusRuS5ex1LnxNndMWQllUe	2026-02-12 22:24:21.103312	\N	นาย	1103700123468	1989-09-18	ชาย	A	พนักงานราชการ	ครู	ครู	ภาษาไทยเพิ่มเติม6	2016-03-31	\N	T100080	18000.00	ปกติ	0812345683	teacher80@school.ac.th	line80
81	T081	มธุรส	วงศ์คำ	$2b$10$sSreYnmYYV.5Koy8i/eIR.gKhEzWCIrkusyLf9be/MIUCLuJte13O	2026-02-12 22:24:21.103312	\N	นางสาว	1103700123469	1995-11-30	หญิง	B	ครูอัตราจ้าง	ครู	ครูผู้ช่วย	ภาษาจีน6	2022-04-30	\N	T100081	18000.00	ปกติ	0812345684	teacher81@school.ac.th	line81
78	T078	ประเสริฐ	ทองสุข	$2b$10$ctNQEtjVuMoREBRD.8huPOCEH9oz3MyvoByKWG9nLrpMS9XQtS7Gu	2026-02-12 22:24:21.103312	\N	นาย	1103700123466	1980-10-08	ชาย	AB	ข้าราชการ	ครู	ครูชำนาญการพิเศษ	ภาษาเพิ่มเติม6	2005-02-27	\N	T100078	18000.00	ปกติ	0812345681	teacher78@school.ac.th	line78
\.


--
-- TOC entry 5383 (class 0 OID 0)
-- Dependencies: 221
-- Name: advisor_evaluation_results_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.advisor_evaluation_results_id_seq', 30, true);


--
-- TOC entry 5384 (class 0 OID 0)
-- Dependencies: 223
-- Name: attendance_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.attendance_id_seq', 1, false);


--
-- TOC entry 5385 (class 0 OID 0)
-- Dependencies: 284
-- Name: classroom_master_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.classroom_master_id_seq', 4251, true);


--
-- TOC entry 5386 (class 0 OID 0)
-- Dependencies: 225
-- Name: competency_feedback_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.competency_feedback_id_seq', 3, true);


--
-- TOC entry 5387 (class 0 OID 0)
-- Dependencies: 227
-- Name: competency_results_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.competency_results_id_seq', 93, true);


--
-- TOC entry 5388 (class 0 OID 0)
-- Dependencies: 229
-- Name: competency_topics_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.competency_topics_id_seq', 9, true);


--
-- TOC entry 5389 (class 0 OID 0)
-- Dependencies: 231
-- Name: conduct_logs_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.conduct_logs_id_seq', 3, true);


--
-- TOC entry 5390 (class 0 OID 0)
-- Dependencies: 233
-- Name: directors_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.directors_id_seq', 1, true);


--
-- TOC entry 5391 (class 0 OID 0)
-- Dependencies: 235
-- Name: duty_teachers_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.duty_teachers_id_seq', 8, true);


--
-- TOC entry 5392 (class 0 OID 0)
-- Dependencies: 237
-- Name: exam_schedule_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.exam_schedule_id_seq', 13, true);


--
-- TOC entry 5393 (class 0 OID 0)
-- Dependencies: 239
-- Name: finance_records_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.finance_records_id_seq', 14, true);


--
-- TOC entry 5394 (class 0 OID 0)
-- Dependencies: 241
-- Name: grade_thresholds_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.grade_thresholds_id_seq', 461, true);


--
-- TOC entry 5395 (class 0 OID 0)
-- Dependencies: 243
-- Name: grades_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.grades_id_seq', 430, true);


--
-- TOC entry 5396 (class 0 OID 0)
-- Dependencies: 245
-- Name: health_records_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.health_records_id_seq', 1, false);


--
-- TOC entry 5397 (class 0 OID 0)
-- Dependencies: 247
-- Name: projects_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.projects_id_seq', 17, true);


--
-- TOC entry 5398 (class 0 OID 0)
-- Dependencies: 249
-- Name: registrations_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.registrations_id_seq', 2533, true);


--
-- TOC entry 5399 (class 0 OID 0)
-- Dependencies: 251
-- Name: school_activities_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.school_activities_id_seq', 15, true);


--
-- TOC entry 5400 (class 0 OID 0)
-- Dependencies: 253
-- Name: score_headers_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.score_headers_id_seq', 1, false);


--
-- TOC entry 5401 (class 0 OID 0)
-- Dependencies: 255
-- Name: score_items_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.score_items_id_seq', 796, true);


--
-- TOC entry 5402 (class 0 OID 0)
-- Dependencies: 257
-- Name: scores_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.scores_id_seq', 5383, true);


--
-- TOC entry 5403 (class 0 OID 0)
-- Dependencies: 259
-- Name: student_conduct_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.student_conduct_id_seq', 1, false);


--
-- TOC entry 5404 (class 0 OID 0)
-- Dependencies: 261
-- Name: student_fitness_tests_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.student_fitness_tests_id_seq', 1311, true);


--
-- TOC entry 5405 (class 0 OID 0)
-- Dependencies: 263
-- Name: student_health_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.student_health_id_seq', 208, true);


--
-- TOC entry 5406 (class 0 OID 0)
-- Dependencies: 265
-- Name: student_vaccinations_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.student_vaccinations_id_seq', 1, false);


--
-- TOC entry 5407 (class 0 OID 0)
-- Dependencies: 267
-- Name: students_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.students_id_seq', 208, true);


--
-- TOC entry 5408 (class 0 OID 0)
-- Dependencies: 269
-- Name: subject_evaluation_results_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.subject_evaluation_results_id_seq', 21, true);


--
-- TOC entry 5409 (class 0 OID 0)
-- Dependencies: 271
-- Name: subject_sections_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.subject_sections_id_seq', 733, true);


--
-- TOC entry 5410 (class 0 OID 0)
-- Dependencies: 273
-- Name: subjects_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.subjects_id_seq', 412, true);


--
-- TOC entry 5411 (class 0 OID 0)
-- Dependencies: 275
-- Name: teacher_advisors_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.teacher_advisors_id_seq', 48, true);


--
-- TOC entry 5412 (class 0 OID 0)
-- Dependencies: 277
-- Name: teacher_attendance_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.teacher_attendance_id_seq', 37, true);


--
-- TOC entry 5413 (class 0 OID 0)
-- Dependencies: 279
-- Name: teacher_calendar_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.teacher_calendar_id_seq', 15, true);


--
-- TOC entry 5414 (class 0 OID 0)
-- Dependencies: 281
-- Name: teacher_homeroom_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.teacher_homeroom_id_seq', 36, true);


--
-- TOC entry 5415 (class 0 OID 0)
-- Dependencies: 283
-- Name: teachers_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.teachers_id_seq', 82, true);


--
-- TOC entry 5025 (class 2606 OID 28806)
-- Name: advisor_evaluation_results advisor_evaluation_results_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.advisor_evaluation_results
    ADD CONSTRAINT advisor_evaluation_results_pkey PRIMARY KEY (id);


--
-- TOC entry 5027 (class 2606 OID 28808)
-- Name: attendance attendance_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.attendance
    ADD CONSTRAINT attendance_pkey PRIMARY KEY (id);


--
-- TOC entry 5103 (class 2606 OID 30592)
-- Name: classroom_master classroom_master_class_level_room_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.classroom_master
    ADD CONSTRAINT classroom_master_class_level_room_key UNIQUE (class_level, room);


--
-- TOC entry 5105 (class 2606 OID 30590)
-- Name: classroom_master classroom_master_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.classroom_master
    ADD CONSTRAINT classroom_master_pkey PRIMARY KEY (id);


--
-- TOC entry 5029 (class 2606 OID 28810)
-- Name: competency_feedback competency_feedback_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.competency_feedback
    ADD CONSTRAINT competency_feedback_pkey PRIMARY KEY (id);


--
-- TOC entry 5031 (class 2606 OID 28812)
-- Name: competency_results competency_results_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.competency_results
    ADD CONSTRAINT competency_results_pkey PRIMARY KEY (id);


--
-- TOC entry 5033 (class 2606 OID 28814)
-- Name: competency_topics competency_topics_name_year_semester_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.competency_topics
    ADD CONSTRAINT competency_topics_name_year_semester_key UNIQUE (name, year, semester);


--
-- TOC entry 5035 (class 2606 OID 28816)
-- Name: competency_topics competency_topics_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.competency_topics
    ADD CONSTRAINT competency_topics_pkey PRIMARY KEY (id);


--
-- TOC entry 5037 (class 2606 OID 28818)
-- Name: conduct_logs conduct_logs_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.conduct_logs
    ADD CONSTRAINT conduct_logs_pkey PRIMARY KEY (id);


--
-- TOC entry 5039 (class 2606 OID 28820)
-- Name: directors directors_director_code_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directors
    ADD CONSTRAINT directors_director_code_key UNIQUE (director_code);


--
-- TOC entry 5041 (class 2606 OID 28822)
-- Name: directors directors_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directors
    ADD CONSTRAINT directors_pkey PRIMARY KEY (id);


--
-- TOC entry 5043 (class 2606 OID 28824)
-- Name: duty_teachers duty_teachers_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.duty_teachers
    ADD CONSTRAINT duty_teachers_pkey PRIMARY KEY (id);


--
-- TOC entry 5045 (class 2606 OID 28826)
-- Name: duty_teachers duty_teachers_week_start_teacher_id_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.duty_teachers
    ADD CONSTRAINT duty_teachers_week_start_teacher_id_key UNIQUE (week_start, teacher_id);


--
-- TOC entry 5047 (class 2606 OID 28828)
-- Name: exam_schedule exam_schedule_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.exam_schedule
    ADD CONSTRAINT exam_schedule_pkey PRIMARY KEY (id);


--
-- TOC entry 5049 (class 2606 OID 28830)
-- Name: finance_records finance_records_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.finance_records
    ADD CONSTRAINT finance_records_pkey PRIMARY KEY (id);


--
-- TOC entry 5051 (class 2606 OID 28832)
-- Name: grade_thresholds grade_thresholds_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.grade_thresholds
    ADD CONSTRAINT grade_thresholds_pkey PRIMARY KEY (id);


--
-- TOC entry 5053 (class 2606 OID 28834)
-- Name: grade_thresholds grade_thresholds_section_id_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.grade_thresholds
    ADD CONSTRAINT grade_thresholds_section_id_key UNIQUE (section_id);


--
-- TOC entry 5055 (class 2606 OID 28836)
-- Name: grades grades_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.grades
    ADD CONSTRAINT grades_pkey PRIMARY KEY (id);


--
-- TOC entry 5057 (class 2606 OID 28838)
-- Name: health_records health_records_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.health_records
    ADD CONSTRAINT health_records_pkey PRIMARY KEY (id);


--
-- TOC entry 5059 (class 2606 OID 28840)
-- Name: projects projects_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.projects
    ADD CONSTRAINT projects_pkey PRIMARY KEY (id);


--
-- TOC entry 5061 (class 2606 OID 28842)
-- Name: registrations registrations_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.registrations
    ADD CONSTRAINT registrations_pkey PRIMARY KEY (id);


--
-- TOC entry 5063 (class 2606 OID 28844)
-- Name: school_activities school_activities_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.school_activities
    ADD CONSTRAINT school_activities_pkey PRIMARY KEY (id);


--
-- TOC entry 5065 (class 2606 OID 28846)
-- Name: score_headers score_headers_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.score_headers
    ADD CONSTRAINT score_headers_pkey PRIMARY KEY (id);


--
-- TOC entry 5067 (class 2606 OID 28848)
-- Name: score_items score_items_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.score_items
    ADD CONSTRAINT score_items_pkey PRIMARY KEY (id);


--
-- TOC entry 5069 (class 2606 OID 28850)
-- Name: scores scores_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.scores
    ADD CONSTRAINT scores_pkey PRIMARY KEY (id);


--
-- TOC entry 5071 (class 2606 OID 28852)
-- Name: student_conduct student_conduct_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.student_conduct
    ADD CONSTRAINT student_conduct_pkey PRIMARY KEY (id);


--
-- TOC entry 5073 (class 2606 OID 28854)
-- Name: student_fitness_tests student_fitness_tests_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.student_fitness_tests
    ADD CONSTRAINT student_fitness_tests_pkey PRIMARY KEY (id);


--
-- TOC entry 5075 (class 2606 OID 28856)
-- Name: student_health student_health_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.student_health
    ADD CONSTRAINT student_health_pkey PRIMARY KEY (id);


--
-- TOC entry 5077 (class 2606 OID 28858)
-- Name: student_vaccinations student_vaccinations_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.student_vaccinations
    ADD CONSTRAINT student_vaccinations_pkey PRIMARY KEY (id);


--
-- TOC entry 5079 (class 2606 OID 28860)
-- Name: students students_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.students
    ADD CONSTRAINT students_pkey PRIMARY KEY (id);


--
-- TOC entry 5081 (class 2606 OID 28862)
-- Name: students students_student_code_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.students
    ADD CONSTRAINT students_student_code_key UNIQUE (student_code);


--
-- TOC entry 5083 (class 2606 OID 28864)
-- Name: subject_evaluation_results subject_evaluation_results_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.subject_evaluation_results
    ADD CONSTRAINT subject_evaluation_results_pkey PRIMARY KEY (id);


--
-- TOC entry 5085 (class 2606 OID 28866)
-- Name: subject_sections subject_sections_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.subject_sections
    ADD CONSTRAINT subject_sections_pkey PRIMARY KEY (id);


--
-- TOC entry 5087 (class 2606 OID 28868)
-- Name: subjects subjects_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.subjects
    ADD CONSTRAINT subjects_pkey PRIMARY KEY (id);


--
-- TOC entry 5089 (class 2606 OID 28870)
-- Name: subjects subjects_subject_code_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.subjects
    ADD CONSTRAINT subjects_subject_code_key UNIQUE (subject_code);


--
-- TOC entry 5091 (class 2606 OID 28874)
-- Name: teacher_advisors teacher_advisors_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.teacher_advisors
    ADD CONSTRAINT teacher_advisors_pkey PRIMARY KEY (id);


--
-- TOC entry 5093 (class 2606 OID 28876)
-- Name: teacher_attendance teacher_attendance_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.teacher_attendance
    ADD CONSTRAINT teacher_attendance_pkey PRIMARY KEY (id);


--
-- TOC entry 5095 (class 2606 OID 28878)
-- Name: teacher_calendar teacher_calendar_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.teacher_calendar
    ADD CONSTRAINT teacher_calendar_pkey PRIMARY KEY (id);


--
-- TOC entry 5097 (class 2606 OID 28880)
-- Name: teacher_homeroom teacher_homeroom_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.teacher_homeroom
    ADD CONSTRAINT teacher_homeroom_pkey PRIMARY KEY (id);


--
-- TOC entry 5099 (class 2606 OID 28882)
-- Name: teachers teachers_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.teachers
    ADD CONSTRAINT teachers_pkey PRIMARY KEY (id);


--
-- TOC entry 5101 (class 2606 OID 28884)
-- Name: teachers teachers_teacher_code_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.teachers
    ADD CONSTRAINT teachers_teacher_code_key UNIQUE (teacher_code);


--
-- TOC entry 5106 (class 2606 OID 28885)
-- Name: advisor_evaluation_results advisor_evaluation_results_student_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.advisor_evaluation_results
    ADD CONSTRAINT advisor_evaluation_results_student_id_fkey FOREIGN KEY (student_id) REFERENCES public.students(id) ON DELETE CASCADE;


--
-- TOC entry 5107 (class 2606 OID 28890)
-- Name: advisor_evaluation_results advisor_evaluation_results_teacher_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.advisor_evaluation_results
    ADD CONSTRAINT advisor_evaluation_results_teacher_id_fkey FOREIGN KEY (teacher_id) REFERENCES public.teachers(id) ON DELETE CASCADE;


--
-- TOC entry 5108 (class 2606 OID 28895)
-- Name: attendance attendance_section_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.attendance
    ADD CONSTRAINT attendance_section_id_fkey FOREIGN KEY (section_id) REFERENCES public.subject_sections(id);


--
-- TOC entry 5109 (class 2606 OID 28900)
-- Name: attendance attendance_student_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.attendance
    ADD CONSTRAINT attendance_student_id_fkey FOREIGN KEY (student_id) REFERENCES public.students(id);


--
-- TOC entry 5110 (class 2606 OID 28905)
-- Name: duty_teachers duty_teachers_teacher_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.duty_teachers
    ADD CONSTRAINT duty_teachers_teacher_id_fkey FOREIGN KEY (teacher_id) REFERENCES public.teachers(id) ON DELETE CASCADE;


--
-- TOC entry 5111 (class 2606 OID 28910)
-- Name: grade_thresholds grade_thresholds_section_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.grade_thresholds
    ADD CONSTRAINT grade_thresholds_section_id_fkey FOREIGN KEY (section_id) REFERENCES public.subject_sections(id);


--
-- TOC entry 5112 (class 2606 OID 28915)
-- Name: grades grades_section_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.grades
    ADD CONSTRAINT grades_section_id_fkey FOREIGN KEY (section_id) REFERENCES public.subject_sections(id);


--
-- TOC entry 5113 (class 2606 OID 28920)
-- Name: grades grades_student_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.grades
    ADD CONSTRAINT grades_student_id_fkey FOREIGN KEY (student_id) REFERENCES public.students(id);


--
-- TOC entry 5114 (class 2606 OID 28925)
-- Name: registrations registrations_section_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.registrations
    ADD CONSTRAINT registrations_section_id_fkey FOREIGN KEY (section_id) REFERENCES public.subject_sections(id);


--
-- TOC entry 5115 (class 2606 OID 28930)
-- Name: registrations registrations_student_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.registrations
    ADD CONSTRAINT registrations_student_id_fkey FOREIGN KEY (student_id) REFERENCES public.students(id);


--
-- TOC entry 5116 (class 2606 OID 28935)
-- Name: score_items score_items_section_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.score_items
    ADD CONSTRAINT score_items_section_id_fkey FOREIGN KEY (section_id) REFERENCES public.subject_sections(id);


--
-- TOC entry 5117 (class 2606 OID 28940)
-- Name: scores scores_item_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.scores
    ADD CONSTRAINT scores_item_id_fkey FOREIGN KEY (item_id) REFERENCES public.score_items(id);


--
-- TOC entry 5118 (class 2606 OID 28945)
-- Name: scores scores_student_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.scores
    ADD CONSTRAINT scores_student_id_fkey FOREIGN KEY (student_id) REFERENCES public.students(id);


--
-- TOC entry 5119 (class 2606 OID 28950)
-- Name: student_conduct student_conduct_student_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.student_conduct
    ADD CONSTRAINT student_conduct_student_id_fkey FOREIGN KEY (student_id) REFERENCES public.students(id);


--
-- TOC entry 5120 (class 2606 OID 28955)
-- Name: student_fitness_tests student_fitness_tests_student_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.student_fitness_tests
    ADD CONSTRAINT student_fitness_tests_student_id_fkey FOREIGN KEY (student_id) REFERENCES public.students(id) ON DELETE CASCADE;


--
-- TOC entry 5121 (class 2606 OID 28960)
-- Name: student_fitness_tests student_fitness_tests_teacher_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.student_fitness_tests
    ADD CONSTRAINT student_fitness_tests_teacher_id_fkey FOREIGN KEY (teacher_id) REFERENCES public.teachers(id) ON DELETE CASCADE;


--
-- TOC entry 5122 (class 2606 OID 28965)
-- Name: student_health student_health_student_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.student_health
    ADD CONSTRAINT student_health_student_id_fkey FOREIGN KEY (student_id) REFERENCES public.students(id);


--
-- TOC entry 5123 (class 2606 OID 28970)
-- Name: student_vaccinations student_vaccinations_student_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.student_vaccinations
    ADD CONSTRAINT student_vaccinations_student_id_fkey FOREIGN KEY (student_id) REFERENCES public.students(id) ON DELETE CASCADE;


--
-- TOC entry 5124 (class 2606 OID 28975)
-- Name: subject_evaluation_results subject_evaluation_results_section_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.subject_evaluation_results
    ADD CONSTRAINT subject_evaluation_results_section_id_fkey FOREIGN KEY (section_id) REFERENCES public.subject_sections(id) ON DELETE CASCADE;


--
-- TOC entry 5125 (class 2606 OID 28980)
-- Name: subject_evaluation_results subject_evaluation_results_student_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.subject_evaluation_results
    ADD CONSTRAINT subject_evaluation_results_student_id_fkey FOREIGN KEY (student_id) REFERENCES public.students(id) ON DELETE CASCADE;


--
-- TOC entry 5126 (class 2606 OID 28985)
-- Name: subject_evaluation_results subject_evaluation_results_teacher_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.subject_evaluation_results
    ADD CONSTRAINT subject_evaluation_results_teacher_id_fkey FOREIGN KEY (teacher_id) REFERENCES public.teachers(id) ON DELETE CASCADE;


--
-- TOC entry 5127 (class 2606 OID 28990)
-- Name: subject_sections subject_sections_subject_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.subject_sections
    ADD CONSTRAINT subject_sections_subject_id_fkey FOREIGN KEY (subject_id) REFERENCES public.subjects(id);


--
-- TOC entry 5128 (class 2606 OID 28995)
-- Name: subject_sections subject_sections_teacher_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.subject_sections
    ADD CONSTRAINT subject_sections_teacher_id_fkey FOREIGN KEY (teacher_id) REFERENCES public.teachers(id);


--
-- TOC entry 5129 (class 2606 OID 29000)
-- Name: teacher_advisors teacher_advisors_teacher_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.teacher_advisors
    ADD CONSTRAINT teacher_advisors_teacher_id_fkey FOREIGN KEY (teacher_id) REFERENCES public.teachers(id) ON DELETE CASCADE;


--
-- TOC entry 5130 (class 2606 OID 29005)
-- Name: teacher_homeroom teacher_homeroom_teacher_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.teacher_homeroom
    ADD CONSTRAINT teacher_homeroom_teacher_id_fkey FOREIGN KEY (teacher_id) REFERENCES public.teachers(id);


-- Completed on 2026-02-21 16:30:03

--
-- PostgreSQL database dump complete
--

\unrestrict EhtmVOFQMWf5Pb1sAaOzgriL5h9tfdyH9Oh5EYtSqr0CCiIdgbdf4SSxowiyhsg

