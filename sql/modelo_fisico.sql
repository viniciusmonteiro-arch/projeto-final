--
-- PostgreSQL database dump
--

\restrict Sa61ofhXMdcm8OO08hvAXo8VP2OK0UULs8J2ak6R2pbVrJ1ff9MufFNjydrKndh

-- Dumped from database version 18.4 (Debian 18.4-1.pgdg13+1)
-- Dumped by pg_dump version 18.4

-- Started on 2026-12-16 11:38:00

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

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 226 (class 1259 OID 28138)
-- Name: atende; Type: TABLE; Schema: public; Owner: vinicius
--

CREATE TABLE public.atende (
    cod integer,
    idpaciente integer NOT NULL,
    codmedico integer NOT NULL
);


ALTER TABLE public.atende OWNER TO vinicius;

--
-- TOC entry 223 (class 1259 OID 28114)
-- Name: convenio; Type: TABLE; Schema: public; Owner: vinicius
--

CREATE TABLE public.convenio (
    codigo integer NOT NULL,
    nome_convenio character varying(40),
    registro_ans character varying(40)
);


ALTER TABLE public.convenio OWNER TO vinicius;

--
-- TOC entry 225 (class 1259 OID 28132)
-- Name: medicos; Type: TABLE; Schema: public; Owner: vinicius
--

CREATE TABLE public.medicos (
    cod_identificador integer NOT NULL,
    nome character varying(40),
    crm character varying(40),
    especialidade character varying(40)
);


ALTER TABLE public.medicos OWNER TO vinicius;

--
-- TOC entry 224 (class 1259 OID 28120)
-- Name: pacientes; Type: TABLE; Schema: public; Owner: vinicius
--

CREATE TABLE public.pacientes (
    cpf integer NOT NULL,
    nome character varying(40),
    email character varying(40),
    telefone integer,
    idconvenio integer NOT NULL
);


ALTER TABLE public.pacientes OWNER TO vinicius;

--
-- TOC entry 3315 (class 2606 OID 28146)
-- Name: atende atende_cod_key; Type: CONSTRAINT; Schema: public; Owner: vinicius
--

ALTER TABLE ONLY public.atende
    ADD CONSTRAINT atende_cod_key UNIQUE (cod);


--
-- TOC entry 3317 (class 2606 OID 28144)
-- Name: atende atende_pkey; Type: CONSTRAINT; Schema: public; Owner: vinicius
--

ALTER TABLE ONLY public.atende
    ADD CONSTRAINT atende_pkey PRIMARY KEY (idpaciente, codmedico);


--
-- TOC entry 3309 (class 2606 OID 28119)
-- Name: convenio convenio_pkey; Type: CONSTRAINT; Schema: public; Owner: vinicius
--

ALTER TABLE ONLY public.convenio
    ADD CONSTRAINT convenio_pkey PRIMARY KEY (codigo);


--
-- TOC entry 3313 (class 2606 OID 28137)
-- Name: medicos medicos_pkey; Type: CONSTRAINT; Schema: public; Owner: vinicius
--

ALTER TABLE ONLY public.medicos
    ADD CONSTRAINT medicos_pkey PRIMARY KEY (cod_identificador);


--
-- TOC entry 3311 (class 2606 OID 28126)
-- Name: pacientes pacientes_pkey; Type: CONSTRAINT; Schema: public; Owner: vinicius
--

ALTER TABLE ONLY public.pacientes
    ADD CONSTRAINT pacientes_pkey PRIMARY KEY (cpf);


--
-- TOC entry 3319 (class 2606 OID 28152)
-- Name: atende cod_medico; Type: FK CONSTRAINT; Schema: public; Owner: vinicius
--

ALTER TABLE ONLY public.atende
    ADD CONSTRAINT cod_medico FOREIGN KEY (codmedico) REFERENCES public.medicos(cod_identificador);


--
-- TOC entry 3320 (class 2606 OID 28147)
-- Name: atende cod_paciente; Type: FK CONSTRAINT; Schema: public; Owner: vinicius
--

ALTER TABLE ONLY public.atende
    ADD CONSTRAINT cod_paciente FOREIGN KEY (idpaciente) REFERENCES public.pacientes(cpf);


--
-- TOC entry 3318 (class 2606 OID 28127)
-- Name: pacientes fk_codigo_convenio; Type: FK CONSTRAINT; Schema: public; Owner: vinicius
--

ALTER TABLE ONLY public.pacientes
    ADD CONSTRAINT fk_codigo_convenio FOREIGN KEY (idconvenio) REFERENCES public.convenio(codigo);


-- Completed on 2026-12-16 11:38:02

--
-- PostgreSQL database dump complete
--

\unrestrict Sa61ofhXMdcm8OO08hvAXo8VP2OK0UULs8J2ak6R2pbVrJ1ff9MufFNjydrKndh

