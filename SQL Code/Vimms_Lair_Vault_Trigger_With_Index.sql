--Creates a new table called Vault Audit--
CREATE TABLE IF NOT EXISTS Vault_audit (
	audit_id SERIAL PRIMARY KEY,
	console_name1 VARCHAR(50) NOT NULL,
	manufacturer VARCHAR(50) NOT NULL,
	release_year INTEGER NOT NULL,
	inserted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_audit_inserted_at ON Vault_audit (inserted_at);

--Creates the Vault insert function--
CREATE OR REPLACE FUNCTION fn_Vault_insert()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN
	INSERT INTO Vault_audit (console_name1, manufacturer, release_year)
	VALUES (NEW.console_name1, NEW.manufacuturer, NEW.release_year);
	RETURN NEW;
END;
$$;

--Drops Vault trigger if it already exists--
DROP TRIGGER IF EXISTS trg_Vault_insert ON Vault;

--Creates the Vault insert trigger--
CREATE TRIGGER trg_Vault_insert
AFTER INSERT ON Vault
FOR EACH ROW
EXECUTE FUNCTION fn_Vault_insert();
