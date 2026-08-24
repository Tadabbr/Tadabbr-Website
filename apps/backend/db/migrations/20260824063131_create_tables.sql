-- migrate:up

CREATE TABLE users (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    clerk_user_id TEXT UNIQUE NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID NOT NULL UNIQUE
        REFERENCES users(id)
        ON DELETE CASCADE,
    avatar_url TEXT,
    bio TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE poets (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    name TEXT NOT NULL,
    aldiwan_url TEXT UNIQUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE tafasirs (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    name TEXT NOT NULL,
    tafsir_url TEXT UNIQUE NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE mufassirs (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    name TEXT NOT NULL,
    biography_url TEXT
);

CREATE TABLE poems (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    poem TEXT NOT NULL,
    poet_id UUID NOT NULL
        REFERENCES poets(id)
        ON DELETE RESTRICT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE ayat (
    global_ayah_number SMALLINT PRIMARY KEY,
    ayah TEXT NOT NULL,
    verse_key TEXT NOT NULL UNIQUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_reports (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    poem_id UUID
        REFERENCES poems(id)
        ON DELETE CASCADE,
    reporter_id UUID
        REFERENCES users(id)
        ON DELETE SET NULL,
    report TEXT NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE tafsir_poems (
    tafsir_id UUID NOT NULL
        REFERENCES tafasirs(id)
        ON DELETE CASCADE,

    poem_id UUID NOT NULL
        REFERENCES poems(id)
        ON DELETE CASCADE,

    context_before TEXT,
    context_after TEXT,

    PRIMARY KEY (tafsir_id, poem_id)
);

CREATE TABLE tafsir_mufassirs (
    tafsir_id UUID NOT NULL
        REFERENCES tafasirs(id)
        ON DELETE CASCADE,

    mufassir_id UUID NOT NULL
        REFERENCES mufassirs(id)
        ON DELETE CASCADE,

    PRIMARY KEY (tafsir_id, mufassir_id)
);


-- migrate:down

DROP TABLE IF EXISTS tafsir_mufassirs;
DROP TABLE IF EXISTS tafsir_poems;
DROP TABLE IF EXISTS user_reports;
DROP TABLE IF EXISTS ayat;
DROP TABLE IF EXISTS poems;
DROP TABLE IF EXISTS mufassirs;
DROP TABLE IF EXISTS tafasirs;
DROP TABLE IF EXISTS poets;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
