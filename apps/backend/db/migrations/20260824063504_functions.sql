-- migrate:up
CREATE OR REPLACE FUNCTION update_updated_at()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = CURRENT_TIMESTAMP;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER users_updated_at
BEFORE UPDATE ON users
FOR EACH ROW
EXECUTE FUNCTION update_updated_at();

CREATE TRIGGER user_profiles_updated_at
BEFORE UPDATE ON user_profiles
FOR EACH ROW
EXECUTE FUNCTION update_updated_at();

CREATE TRIGGER user_reports_updated_at
BEFORE UPDATE ON user_reports
FOR EACH ROW
EXECUTE FUNCTION update_updated_at();

CREATE TRIGGER ayat_updated_at
BEFORE UPDATE ON ayat
FOR EACH ROW
EXECUTE FUNCTION update_updated_at();

CREATE TRIGGER poets_updated_at
BEFORE UPDATE ON poets
FOR EACH ROW
EXECUTE FUNCTION update_updated_at();

CREATE TRIGGER poems_updated_at
BEFORE UPDATE ON poems
FOR EACH ROW
EXECUTE FUNCTION update_updated_at();

CREATE TRIGGER tafasirs_updated_at
BEFORE UPDATE ON tafasirs
FOR EACH ROW
EXECUTE FUNCTION update_updated_at();

-- migrate:down
DROP TRIGGER IF EXISTS users_updated_at ON users;
DROP TRIGGER IF EXISTS user_profiles_updated_at ON user_profiles;
DROP TRIGGER IF EXISTS user_reports_updated_at ON user_reports;
DROP TRIGGER IF EXISTS ayat_updated_at ON ayat;
DROP TRIGGER IF EXISTS poets_updated_at ON poets;
DROP TRIGGER IF EXISTS poems_updated_at ON poems;
DROP TRIGGER IF EXISTS tafasirs_updated_at ON tafasirs;

DROP FUNCTION IF EXISTS update_updated_at();


