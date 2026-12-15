CREATE OR REPLACE PROCEDURE add_manual(
    p_manual_number INT,
    p_contributor VARCHAR,
    p_console_name1 VARCHAR
)
LANGUAGE plpgsql
AS $$
DECLARE
    v_console_exists INT;
    v_manual_exists INT;
    v_clean_console VARCHAR := TRIM(p_console_name1);
    v_clean_contributor VARCHAR := TRIM(p_contributor);
BEGIN
    -- Make sure manuals that are updated by positives
    IF p_manual_number IS NULL OR p_manual_number <= 0 THEN
        RAISE EXCEPTION 'Invalid manual number: %. Must be greater than 0.', p_manual_number;
    END IF;

    -- Make sure that contributer isn't empty
    IF COALESCE(v_clean_contributor, '') = '' THEN
        RAISE EXCEPTION 'Contributor name cannot be empty.';
    END IF;

    -- Check if the console exists and keep FK's in check
    SELECT COUNT(*) INTO v_console_exists
    FROM Vault
    WHERE console_name1 = v_clean_console;

    IF v_console_exists = 0 THEN
        RAISE EXCEPTION 'Console "%" does not exist in the Vault table. Add the console to Vault first.', v_clean_console;
    END IF;

    -- Check if the manual already exists in the table
    SELECT COUNT(*) INTO v_manual_exists
    FROM Video_Game_Manuals
    WHERE manual_number = p_manual_number;

    -- Update if it does exist and create a new one if not. 
    IF v_manual_exists > 0 THEN
        UPDATE Video_Game_Manuals
        SET contributor = v_clean_contributor,
            console_name1 = v_clean_console
        WHERE manual_number = p_manual_number;

        RAISE NOTICE 'Manual #% updated for % by %.', p_manual_number, v_clean_console, v_clean_contributor;
    ELSE
        INSERT INTO Video_Game_Manuals (manual_number, contributor, console_name1)
        VALUES (p_manual_number, v_clean_contributor, v_clean_console);

        RAISE NOTICE 'Manual #% added for % by %.', p_manual_number, v_clean_console, v_clean_contributor;
    END IF;
END;
$$;
