Create Procedure add_Manual(
    p_manual_number INT, 
    p_contributor VARCHAR, 
    p_console_name1 VARCHAR
    )
LANGUAGE plpgsql
AS $$
BEGIN
    INSERT INTO Video_Game_Manuals (manual_number, contributor, console_name1)
    VALUES (p_manual_number, p_contributor, p_console_name1);
END;
$$;