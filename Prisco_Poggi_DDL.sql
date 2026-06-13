--FILE CREAZIONE TABELLE

CREATE TYPE ruolo_enum AS ENUM ('admin', 'medico', 'tecnico', 'auditor');

CREATE TYPE stato_si_no AS ENUM ('Y', 'N');

CREATE TYPE stato_slot_enum AS ENUM ('disponibile', 'prenotato', 'chiuso');

CREATE TYPE stato_prenotazione_enum AS ENUM ('prenotata', 'confermata', 'annullata');

CREATE TYPE stato_visita_enum AS ENUM ('aperta', 'chiusa');

CREATE TYPE stato_esame_enum AS ENUM ('prescritto', 'programmato', 'eseguito', 'refertato');

CREATE TYPE azione_ai_enum AS ENUM ('accettato', 'modificato', 'rigettato');

CREATE TYPE priorita_enum AS ENUM ('bassa','media','alta');

CREATE TYPE tipo_esame_enum AS ENUM ('obiettivo', 'strumentale', 'laboratorio', 'diagnostico');


CREATE TABLE Persona (
    codice_fiscale VARCHAR(16) PRIMARY KEY,
    nome VARCHAR(50) NOT NULL,
    cognome VARCHAR(50) NOT NULL,
    data_nascita DATE,
    sesso CHAR(1) CHECK (sesso IN ('M','F','X')),
    telefono VARCHAR(20) NOT NULL CHECK (telefono ~ '^[0-9+ ]+$'),
    email VARCHAR(100) UNIQUE,
    indirizzo VARCHAR(100)
);


CREATE TABLE Paziente (
    id_paziente INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    note_cliniche TEXT,
    codice_fiscale VARCHAR(16) UNIQUE NOT NULL,
    FOREIGN KEY (codice_fiscale)
        REFERENCES Persona(codice_fiscale)
        ON DELETE RESTRICT
);


CREATE TABLE Contatto_Emergenza (
    id_contatto INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nome VARCHAR(50) NOT NULL,
    cognome VARCHAR(50) NOT NULL,
    note TEXT,
    telefono VARCHAR(20) NOT NULL CHECK (telefono ~ '^[0-9+ ]+$')
);


CREATE TABLE Paziente_Contatto_Emergenza (
    id_paziente INTEGER NOT NULL,
    id_contatto INTEGER NOT NULL,
    PRIMARY KEY(id_paziente, id_contatto),
    FOREIGN KEY (id_paziente) REFERENCES Paziente(id_paziente) ON DELETE CASCADE,
    FOREIGN KEY (id_contatto) REFERENCES Contatto_Emergenza(id_contatto) ON DELETE CASCADE
);


CREATE TABLE Utente_Sistema (
    id_utente INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    ruolo ruolo_enum NOT NULL,
    stato stato_si_no DEFAULT 'Y',
    codice_fiscale VARCHAR(16) UNIQUE NOT NULL,
    FOREIGN KEY (codice_fiscale)
        REFERENCES Persona(codice_fiscale)
        ON DELETE RESTRICT
);


CREATE TABLE Reparto (
    id_reparto INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    ubicazione VARCHAR(100),
    telefono VARCHAR(20) NOT NULL,
    responsabile INTEGER,
	
    UNIQUE (nome, ubicazione)
);


CREATE TABLE Medico (
    id_medico INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    matricola VARCHAR(20) NOT NULL,
    albo VARCHAR(50) NOT NULL,
    specializzazione VARCHAR(100),
    id_reparto INTEGER NOT NULL,
    email_aziendale VARCHAR(100) UNIQUE,
    attivo BOOLEAN DEFAULT TRUE,
    codice_fiscale VARCHAR(16) UNIQUE NOT NULL,

    UNIQUE (matricola, albo),

    FOREIGN KEY (codice_fiscale) REFERENCES Persona(codice_fiscale) ON DELETE RESTRICT,
    FOREIGN KEY (id_reparto) REFERENCES Reparto(id_reparto) ON DELETE RESTRICT
);


ALTER TABLE Reparto
ADD CONSTRAINT fk_reparto_responsabile
FOREIGN KEY (responsabile)
REFERENCES Medico(id_medico)
ON DELETE SET NULL;


CREATE TABLE Ambulatorio (
    id_ambulatorio INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    sede VARCHAR(60),
    specialita VARCHAR(100),
    id_reparto INTEGER NOT NULL,
	
    UNIQUE (nome, id_reparto),

    FOREIGN KEY (id_reparto) REFERENCES Reparto(id_reparto) ON DELETE RESTRICT
);


CREATE TABLE Medico_Opera_Ambulatorio (
    id_medico INTEGER NOT NULL,
    id_ambulatorio INTEGER NOT NULL,
    PRIMARY KEY(id_medico, id_ambulatorio),

    FOREIGN KEY (id_medico) REFERENCES Medico(id_medico) ON DELETE CASCADE,
    FOREIGN KEY (id_ambulatorio) REFERENCES Ambulatorio(id_ambulatorio) ON DELETE CASCADE
);


CREATE TABLE Tipo_Visita (
    codice_prestazione VARCHAR(20) PRIMARY KEY,
    descrizione VARCHAR(300),
    specialita VARCHAR(120),
    durata INTEGER CHECK (durata > 0)
);


CREATE TABLE Slot_Temporale (
    id_slot INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    inizio TIMESTAMP NOT NULL,
    fine TIMESTAMP NOT NULL,
    stato stato_slot_enum DEFAULT 'disponibile',
    note TEXT,
    id_medico INTEGER,
    id_ambulatorio INTEGER NOT NULL,

    CHECK (fine > inizio),

    FOREIGN KEY (id_medico) REFERENCES Medico(id_medico) ON DELETE SET NULL,
    FOREIGN KEY (id_ambulatorio) REFERENCES Ambulatorio(id_ambulatorio) ON DELETE RESTRICT
);


CREATE TABLE Prenotazione (
    id_prenotazione INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    priorita priorita_enum,
    motivo TEXT,
    stato stato_prenotazione_enum DEFAULT 'prenotata',
    note TEXT,

    id_paziente INTEGER NOT NULL,
    id_slot INTEGER UNIQUE NOT NULL,
    codice_prestazione VARCHAR(20),

    FOREIGN KEY (id_paziente) REFERENCES Paziente(id_paziente) ON DELETE RESTRICT,
    FOREIGN KEY (id_slot) REFERENCES Slot_Temporale(id_slot) ON DELETE RESTRICT,
    FOREIGN KEY (codice_prestazione) REFERENCES Tipo_Visita(codice_prestazione)
);


CREATE TABLE Visita (
    id_visita INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    anamnesi TEXT,
    sintomi TEXT,
    parametri_vitali TEXT,
    stato stato_visita_enum DEFAULT 'aperta',

    inizio_effettivo TIMESTAMP,
    fine_effettiva TIMESTAMP,

    id_prenotazione INTEGER UNIQUE NOT NULL,
    id_medico INTEGER NOT NULL,

    CHECK (
        fine_effettiva IS NULL
        OR inizio_effettivo IS NULL
        OR fine_effettiva > inizio_effettivo
    ),

    FOREIGN KEY (id_prenotazione) REFERENCES Prenotazione(id_prenotazione) ON DELETE RESTRICT,
    FOREIGN KEY (id_medico) REFERENCES Medico(id_medico) ON DELETE RESTRICT
);


CREATE TABLE Esame (
    id_esame INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    tipo tipo_esame_enum,
    codice_loinc VARCHAR(20),
    stato stato_esame_enum DEFAULT 'prescritto',
    data_es DATE, --data in cui è programmato/eseguito
    data_risultati DATE,

    note TEXT,
    id_visita INTEGER NOT NULL,

    CHECK (
        data_risultati IS NULL
        OR data_es IS NULL
        OR data_risultati >= data_es
    ),

    FOREIGN KEY (id_visita) REFERENCES Visita(id_visita) ON DELETE RESTRICT
);


CREATE TABLE Referto (
    id_referto INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    risultati TEXT,
    versione INTEGER DEFAULT 1,
    data_ref DATE,

    id_medico INTEGER,
    id_esame INTEGER NOT NULL,

    FOREIGN KEY (id_medico) REFERENCES Medico(id_medico) ON DELETE SET NULL,
    FOREIGN KEY (id_esame) REFERENCES Esame(id_esame) ON DELETE RESTRICT
);


CREATE TABLE Dizionario_Diagnosi (
    codice VARCHAR(20) PRIMARY KEY,
    descrizione TEXT NOT NULL,
    sistema VARCHAR(50),
    attivo BOOLEAN DEFAULT TRUE,
    tipo_visita VARCHAR(20),

    FOREIGN KEY (tipo_visita) REFERENCES Tipo_Visita(codice_prestazione)
);


CREATE TABLE Diagnosi (
    id_diagnosi INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    descrizione TEXT,
    stato VARCHAR(20),
    validata BOOLEAN DEFAULT FALSE,
    versione INTEGER DEFAULT 1,
	data_validazione TIMESTAMP, 

    codice_diagnosi VARCHAR(20),
    id_visita INTEGER NOT NULL,

    FOREIGN KEY (codice_diagnosi) REFERENCES Dizionario_Diagnosi(codice),
    FOREIGN KEY (id_visita) REFERENCES Visita(id_visita) ON DELETE RESTRICT,
	
	CHECK (
        (validata = FALSE AND data_validazione IS NULL)
        OR
        (validata = TRUE AND data_validazione IS NOT NULL)
    )
);


CREATE UNIQUE INDEX una_diagnosi_finale
ON Diagnosi(id_visita)
WHERE validata = TRUE;


CREATE TABLE Suggerimento_AI (
    id_suggerimento INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    modello_versione VARCHAR(50),
    descrizione TEXT,
    confidenza NUMERIC(4,2) CHECK (confidenza BETWEEN 0 AND 1),
    data_ora TIMESTAMP,
    spiegazione TEXT,

    id_visita INTEGER NOT NULL,
    diagnosi_suggerita VARCHAR(20),

    FOREIGN KEY (id_visita) REFERENCES Visita(id_visita) ON DELETE RESTRICT,
    FOREIGN KEY (diagnosi_suggerita) REFERENCES Dizionario_Diagnosi(codice)
);


CREATE TABLE Azione_AI (
	id_azione INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    id_suggerimento INTEGER NOT NULL,
    id_medico INTEGER NOT NULL,
    azione azione_ai_enum NOT NULL,
    note TEXT,
	data_azione TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (id_suggerimento) REFERENCES Suggerimento_AI(id_suggerimento) ON DELETE CASCADE,
    FOREIGN KEY (id_medico) REFERENCES Medico(id_medico) ON DELETE CASCADE
);


CREATE TABLE Consenso (
    id_consenso INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    tipo VARCHAR(50),
    stato stato_si_no DEFAULT 'N',
    inizio DATE,
    fine DATE,
    note TEXT,

    id_paziente INTEGER NOT NULL,

    CHECK (fine IS NULL OR fine >= inizio),

    FOREIGN KEY (id_paziente) REFERENCES Paziente(id_paziente) ON DELETE RESTRICT
);


CREATE TABLE Log (
    id_log INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    entita VARCHAR(50),
    entita_id INTEGER,
    azione VARCHAR(50),
    time_log TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    diff_testo TEXT,
    ip VARCHAR(45),

    id_utente INTEGER,

    FOREIGN KEY (id_utente) REFERENCES Utente_Sistema(id_utente) ON DELETE SET NULL
);


CREATE TABLE Allegato (
    id_allegato INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    tipo VARCHAR(50),
    url TEXT NOT NULL,
    descrizione TEXT,
    id_visita INTEGER,
    id_referto INTEGER,

    CHECK (
        (id_visita IS NOT NULL AND id_referto IS NULL)
        OR
        (id_visita IS NULL AND id_referto IS NOT NULL)
    ),

    FOREIGN KEY (id_visita) REFERENCES Visita(id_visita) ON DELETE CASCADE,
    FOREIGN KEY (id_referto) REFERENCES Referto(id_referto) ON DELETE CASCADE
);


CREATE FUNCTION consenso_ai_attivo(p_id_paziente INT)
RETURNS BOOLEAN
AS $$
    SELECT EXISTS (
        SELECT 1
        FROM Consenso
        WHERE id_paziente = p_id_paziente
        AND tipo = 'uso_ai'
        AND stato = 'Y'
        AND (fine IS NULL OR fine >= CURRENT_DATE)
    );
$$ LANGUAGE SQL;


CREATE FUNCTION visita_chiusa(p_id_visita INT)
RETURNS BOOLEAN
AS $$
    SELECT EXISTS (
        SELECT 1
        FROM Visita
        WHERE id_visita = p_id_visita
        AND stato = 'chiusa'
    );
$$ LANGUAGE SQL;


CREATE VIEW Vista_Clinica AS
SELECT
    v.id_visita,
    p.nome,
    p.cognome,
    tv.descrizione AS tipo_visita,
    d.descrizione AS diagnosi,
    e.tipo AS esame,
    r.risultati
FROM Visita v
JOIN Prenotazione pr ON v.id_prenotazione = pr.id_prenotazione
JOIN Paziente pa ON pr.id_paziente = pa.id_paziente
JOIN Persona p ON pa.codice_fiscale = p.codice_fiscale
LEFT JOIN Tipo_Visita tv ON pr.codice_prestazione = tv.codice_prestazione
LEFT JOIN Diagnosi d ON d.id_visita = v.id_visita
LEFT JOIN Esame e ON e.id_visita = v.id_visita
LEFT JOIN Referto r ON r.id_esame = e.id_esame;







