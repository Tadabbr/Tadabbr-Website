-- migrate:up

-- Users
INSERT INTO users (id, clerk_user_id)
VALUES
    (
        '00000000-0000-0000-0000-000000000001',
        'seed_clerk_user_1'
    ),
    (
        '00000000-0000-0000-0000-000000000002',
        'seed_clerk_user_2'
    );

-- User profiles
INSERT INTO user_profiles (user_id, avatar_url, bio)
VALUES
    (
        '00000000-0000-0000-0000-000000000001',
        'https://example.com/avatars/user1.png',
        'Seed user one'
    ),
    (
        '00000000-0000-0000-0000-000000000002',
        'https://example.com/avatars/user2.png',
        'Seed user two'
    );


-- Poets
INSERT INTO poets (id, name, aldiwan_url)
VALUES
    (
        '10000000-0000-0000-0000-000000000001',
        'المتنبي',
        'https://www.aldiwan.net/poet1.html'
    ),
    (
        '10000000-0000-0000-0000-000000000002',
        'أبو تمام',
        'https://www.aldiwan.net/poet2.html'
    );


-- Mufassirs
INSERT INTO mufassirs (id, name, biography_url)
VALUES
    (
        '20000000-0000-0000-0000-000000000001',
        'الطبري',
        'https://example.com/biography/al-tabari'
    ),
    (
        '20000000-0000-0000-0000-000000000002',
        'ابن كثير',
        'https://example.com/biography/ibn-kathir'
    );


-- Tafasirs
INSERT INTO tafasirs (id, name, tafsir_url)
VALUES
    (
        '30000000-0000-0000-0000-000000000001',
        'تفسير الطبري',
        'https://example.com/tafsir/al-tabari'
    ),
    (
        '30000000-0000-0000-0000-000000000002',
        'تفسير ابن كثير',
        'https://example.com/tafsir/ibn-kathir'
    );


-- Tafsir <-> Mufassir
INSERT INTO tafsir_mufassirs (tafsir_id, mufassir_id)
VALUES
    (
        '30000000-0000-0000-0000-000000000001',
        '20000000-0000-0000-0000-000000000001'
    ),
    (
        '30000000-0000-0000-0000-000000000002',
        '20000000-0000-0000-0000-000000000002'
    );


-- Poems
INSERT INTO poems (id, poem, poet_id)
VALUES
    (
        '40000000-0000-0000-0000-000000000001',
        'على قدر أهل العزم تأتي العزائم',
        '10000000-0000-0000-0000-000000000001'
    ),
    (
        '40000000-0000-0000-0000-000000000002',
        'السيف أصدق أنباءً من الكتب',
        '10000000-0000-0000-0000-000000000001'
    ),
    (
        '40000000-0000-0000-0000-000000000003',
        'السيف أصدق أنباءً من الكتب',
        '10000000-0000-0000-0000-000000000002'
    );


-- Ayat
INSERT INTO ayat (
    global_ayah_number,
    ayah,
    verse_key
)
VALUES
    (
        1,
        'بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ',
        '1:1'
    ),
    (
        2,
        'الْحَمْدُ لِلَّهِ رَبِّ الْعَالَمِينَ',
        '1:2'
    ),
    (
        3,
        'الرَّحْمَٰنِ الرَّحِيمِ',
        '1:3'
    );


-- Tafsir <-> Poems
INSERT INTO tafsir_poems (
    tafsir_id,
    poem_id,
    context_before,
    context_after
)
VALUES
    (
        '30000000-0000-0000-0000-000000000001',
        '40000000-0000-0000-0000-000000000001',
        'ذكر الطبري سياقًا متعلقًا بالشعر.',
        'ثم أورد البيت للاستشهاد.'
    ),
    (
        '30000000-0000-0000-0000-000000000001',
        '40000000-0000-0000-0000-000000000002',
        'ورد ذكر الشعر في سياق التفسير.',
        'ثم تابع تفسير الآية.'
    ),
    (
        '30000000-0000-0000-0000-000000000002',
        '40000000-0000-0000-0000-000000000001',
        'ذكر ابن كثير البيت في سياق شرحه.',
        'ثم انتقل إلى بيان المعنى.'
    );


-- Reports
INSERT INTO user_reports (
    id,
    poem_id,
    reporter_id,
    report
)
VALUES
    (
        '50000000-0000-0000-0000-000000000001',
        '40000000-0000-0000-0000-000000000001',
        '00000000-0000-0000-0000-000000000001',
        'Seed report for testing.'
    );


-- migrate:down

DELETE FROM user_reports;

DELETE FROM tafsir_poems;

DELETE FROM ayat;

DELETE FROM poems;

DELETE FROM tafsir_mufassirs;

DELETE FROM tafasirs;

DELETE FROM mufassirs;

DELETE FROM poets;

DELETE FROM user_profiles;

DELETE FROM users;


