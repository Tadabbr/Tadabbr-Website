\restrict dbmate

-- Dumped from database version 18.4
-- Dumped by pg_dump version 18.4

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
-- Name: update_updated_at(); Type: FUNCTION; Schema: public; Owner: -
--

CREATE FUNCTION public.update_updated_at() RETURNS trigger
    LANGUAGE plpgsql
    AS $$
BEGIN
    NEW.updated_at = CURRENT_TIMESTAMP;
    RETURN NEW;
END;
$$;


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: ayat; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.ayat (
    global_ayah_number smallint NOT NULL,
    ayah text NOT NULL,
    verse_key text NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- Name: mufassirs; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.mufassirs (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    name text NOT NULL,
    biography_url text
);


--
-- Name: poems; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.poems (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    poem text NOT NULL,
    poet_id uuid NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- Name: poets; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.poets (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    name text NOT NULL,
    aldiwan_url text,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- Name: schema_migrations; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.schema_migrations (
    version character varying NOT NULL
);


--
-- Name: tafasirs; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.tafasirs (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    name text NOT NULL,
    tafsir_url text NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- Name: tafsir_mufassirs; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.tafsir_mufassirs (
    tafsir_id uuid NOT NULL,
    mufassir_id uuid NOT NULL
);


--
-- Name: tafsir_poems; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.tafsir_poems (
    tafsir_id uuid NOT NULL,
    poem_id uuid NOT NULL,
    context_before text,
    context_after text
);


--
-- Name: user_profiles; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.user_profiles (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    user_id uuid NOT NULL,
    avatar_url text,
    bio text,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- Name: user_reports; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.user_reports (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    poem_id uuid,
    reporter_id uuid,
    report text NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- Name: users; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.users (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    clerk_user_id text NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- Name: ayat ayat_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ayat
    ADD CONSTRAINT ayat_pkey PRIMARY KEY (global_ayah_number);


--
-- Name: ayat ayat_verse_key_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ayat
    ADD CONSTRAINT ayat_verse_key_key UNIQUE (verse_key);


--
-- Name: mufassirs mufassirs_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.mufassirs
    ADD CONSTRAINT mufassirs_pkey PRIMARY KEY (id);


--
-- Name: poems poems_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.poems
    ADD CONSTRAINT poems_pkey PRIMARY KEY (id);


--
-- Name: poets poets_aldiwan_url_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.poets
    ADD CONSTRAINT poets_aldiwan_url_key UNIQUE (aldiwan_url);


--
-- Name: poets poets_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.poets
    ADD CONSTRAINT poets_pkey PRIMARY KEY (id);


--
-- Name: schema_migrations schema_migrations_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.schema_migrations
    ADD CONSTRAINT schema_migrations_pkey PRIMARY KEY (version);


--
-- Name: tafasirs tafasirs_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.tafasirs
    ADD CONSTRAINT tafasirs_pkey PRIMARY KEY (id);


--
-- Name: tafasirs tafasirs_tafsir_url_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.tafasirs
    ADD CONSTRAINT tafasirs_tafsir_url_key UNIQUE (tafsir_url);


--
-- Name: tafsir_mufassirs tafsir_mufassirs_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.tafsir_mufassirs
    ADD CONSTRAINT tafsir_mufassirs_pkey PRIMARY KEY (tafsir_id, mufassir_id);


--
-- Name: tafsir_poems tafsir_poems_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.tafsir_poems
    ADD CONSTRAINT tafsir_poems_pkey PRIMARY KEY (tafsir_id, poem_id);


--
-- Name: user_profiles user_profiles_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.user_profiles
    ADD CONSTRAINT user_profiles_pkey PRIMARY KEY (id);


--
-- Name: user_profiles user_profiles_user_id_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.user_profiles
    ADD CONSTRAINT user_profiles_user_id_key UNIQUE (user_id);


--
-- Name: user_reports user_reports_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.user_reports
    ADD CONSTRAINT user_reports_pkey PRIMARY KEY (id);


--
-- Name: users users_clerk_user_id_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_clerk_user_id_key UNIQUE (clerk_user_id);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- Name: ayat ayat_updated_at; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER ayat_updated_at BEFORE UPDATE ON public.ayat FOR EACH ROW EXECUTE FUNCTION public.update_updated_at();


--
-- Name: poems poems_updated_at; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER poems_updated_at BEFORE UPDATE ON public.poems FOR EACH ROW EXECUTE FUNCTION public.update_updated_at();


--
-- Name: poets poets_updated_at; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER poets_updated_at BEFORE UPDATE ON public.poets FOR EACH ROW EXECUTE FUNCTION public.update_updated_at();


--
-- Name: tafasirs tafasirs_updated_at; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER tafasirs_updated_at BEFORE UPDATE ON public.tafasirs FOR EACH ROW EXECUTE FUNCTION public.update_updated_at();


--
-- Name: user_profiles user_profiles_updated_at; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER user_profiles_updated_at BEFORE UPDATE ON public.user_profiles FOR EACH ROW EXECUTE FUNCTION public.update_updated_at();


--
-- Name: user_reports user_reports_updated_at; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER user_reports_updated_at BEFORE UPDATE ON public.user_reports FOR EACH ROW EXECUTE FUNCTION public.update_updated_at();


--
-- Name: users users_updated_at; Type: TRIGGER; Schema: public; Owner: -
--

CREATE TRIGGER users_updated_at BEFORE UPDATE ON public.users FOR EACH ROW EXECUTE FUNCTION public.update_updated_at();


--
-- Name: poems poems_poet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.poems
    ADD CONSTRAINT poems_poet_id_fkey FOREIGN KEY (poet_id) REFERENCES public.poets(id) ON DELETE RESTRICT;


--
-- Name: tafsir_mufassirs tafsir_mufassirs_mufassir_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.tafsir_mufassirs
    ADD CONSTRAINT tafsir_mufassirs_mufassir_id_fkey FOREIGN KEY (mufassir_id) REFERENCES public.mufassirs(id) ON DELETE CASCADE;


--
-- Name: tafsir_mufassirs tafsir_mufassirs_tafsir_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.tafsir_mufassirs
    ADD CONSTRAINT tafsir_mufassirs_tafsir_id_fkey FOREIGN KEY (tafsir_id) REFERENCES public.tafasirs(id) ON DELETE CASCADE;


--
-- Name: tafsir_poems tafsir_poems_poem_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.tafsir_poems
    ADD CONSTRAINT tafsir_poems_poem_id_fkey FOREIGN KEY (poem_id) REFERENCES public.poems(id) ON DELETE CASCADE;


--
-- Name: tafsir_poems tafsir_poems_tafsir_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.tafsir_poems
    ADD CONSTRAINT tafsir_poems_tafsir_id_fkey FOREIGN KEY (tafsir_id) REFERENCES public.tafasirs(id) ON DELETE CASCADE;


--
-- Name: user_profiles user_profiles_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.user_profiles
    ADD CONSTRAINT user_profiles_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: user_reports user_reports_poem_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.user_reports
    ADD CONSTRAINT user_reports_poem_id_fkey FOREIGN KEY (poem_id) REFERENCES public.poems(id) ON DELETE CASCADE;


--
-- Name: user_reports user_reports_reporter_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.user_reports
    ADD CONSTRAINT user_reports_reporter_id_fkey FOREIGN KEY (reporter_id) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- PostgreSQL database dump complete
--

\unrestrict dbmate


--
-- Dbmate schema migrations
--

INSERT INTO public.schema_migrations (version) VALUES
    ('20260824063131'),
    ('20260824063504'),
    ('20260824064706');
