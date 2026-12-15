CREATE TABLE EmuLair (
emu_name VARCHAR(100) NOT NULL,
console_name VARCHAR(50) NOT NULL,
emu_version VARCHAR(20) NOT NULL,
release_date VARCHAR(50) NOT NULL,
download VARCHAR(50) NOT NULL,

PRIMARY KEY(emu_name)
);

CREATE INDEX idx_emulair_console ON EmuLair (console_name);

CREATE TABLE Vault (
console_name1 VARCHAR(50) NOT NULL,
manufacuturer VARCHAR(50) NOT NULL,
release_year INT NOT NULL,

PRIMARY KEY(console_name1)
);

CREATE INDEX idx_vault_manufacturer ON Vault (manufacuturer);
CREATE INDEX idx_vault_release_year ON Vault (release_year);
CREATE INDEX idx_console_name1 ON Vault (console_name1);

CREATE TABLE FAQ (
message_board VARCHAR(50) NOT NULL,
request_board VARCHAR(50) NOT NULL,
misc_board VARCHAR(50) NOT NULL,
project_board VARCHAR(50) NOT NULL,

PRIMARY KEY(message_board)
);

CREATE TABLE Site_News (
publish_year INT NOT NULL,
publish_date VARCHAR(20) NOT NULL,

PRIMARY KEY(publish_year)
);

CREATE TABLE Video_Game_Manuals (
manual_number INT NOT NULL,
contributor VARCHAR(100) NOT NULL,
console_name1 VARCHAR(50) NOT NULL,

PRIMARY KEY(manual_number),

FOREIGN KEY(console_name1)
    REFERENCES Vault(console_name1)
);

CREATE INDEX idx_manuals_console ON Video_Game_Manuals (console_name1);
