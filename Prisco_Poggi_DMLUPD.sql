-- FILE DMLUPD.sql
-- Il file contiene alcune operazioni rappresentative dell'utilizzo reale
-- del sistema ospedaliero:
-- - inserimento di nuovi pazienti e medici
-- - creazione di prenotazioni e visite
-- - aggiornamento di consensi e stati
-- - registrazione di diagnosi e suggerimenti AI
-- - cancellazioni logiche e pulizia dei log


-- =====================================================
-- 1. Registrazione di un nuovo paziente
-- =====================================================
INSERT INTO Persona(codice_fiscale, nome, cognome, data_nascita, sesso, telefono, email, indirizzo)
VALUES
('RMNGNN93D12H501U', 'Giovanni', 'Romano', '1993-04-12', 'M','+39 3335656565', 'giovanni.romano@email.it','Via Nizza 44, Torino');

INSERT INTO Paziente(note_cliniche, codice_fiscale)
VALUES
('Nessuna patologia rilevante', 'RMNGNN93D12H501U');

INSERT INTO Consenso
(tipo, stato, inizio, fine, note, id_paziente)
VALUES
('privacy','Y','2026-01-01','2027-01-01','Consenso registrato in fase di accettazione',
(SELECT id_paziente FROM Paziente WHERE codice_fiscale = 'RMNGNN93D12H501U'));


INSERT INTO Consenso
(tipo, stato, inizio, fine, note, id_paziente)
VALUES
('uso_ai','Y','2026-01-01','2027-01-01','Autorizzato utilizzo supporto AI',
(SELECT id_paziente FROM Paziente WHERE codice_fiscale = 'RMNGNN93D12H501U'));


-- =====================================================
-- 2. Inserimento di un nuovo medico
-- =====================================================

INSERT INTO Persona(codice_fiscale, nome, cognome, data_nascita, sesso, telefono, email, indirizzo)
VALUES
('CNTLRA78M14H501U', 'Lorenza', 'Conti', '1978-08-14', 'F','+39 3336767676', 'lorenza.conti@email.it','Corso Regina 11, Torino');

INSERT INTO Medico(matricola, albo, specializzazione, id_reparto,email_aziendale, attivo, codice_fiscale)
VALUES
('MED006', 'TO66666', 'Ortopedia', 6,'l.conti@ospedale.it', TRUE, 'CNTLRA78M14H501U');


-- =====================================================
-- 3. Creazione di un nuovo reparto
-- =====================================================

INSERT INTO Reparto
(nome, ubicazione, telefono)
VALUES
('Ortopedia 2', 'Edificio F - Piano 1', '0117777777');


-- =====================================================
-- 4. Assegnazione responsabile reparto
-- =====================================================

UPDATE Reparto
SET responsabile = 6
WHERE id_reparto = 7;


-- =====================================================
-- 5. Creazione di un nuovo ambulatorio
-- =====================================================

INSERT INTO Ambulatorio
(nome, sede, specialita, id_reparto)
VALUES
('Ambulatorio Ortopedico 2','Piano 1', 'Ortopedia', 7);


-- =====================================================
-- 6. Associazione medico-ambulatorio
-- =====================================================

INSERT INTO Medico_Opera_Ambulatorio
(id_medico, id_ambulatorio)
VALUES
(6, 6);


-- =====================================================
-- 7. Creazione di uno slot temporale
-- =====================================================

-- Lo slot creato genera id_slot = 9

INSERT INTO Slot_Temporale
(inizio, fine, stato, note, id_medico, id_ambulatorio)
VALUES
('2026-06-15 09:00:00','2026-06-15 09:30:00','disponibile','Nuovo slot ortopedico',6,6);


-- =====================================================
-- 8. Inserimento di una prenotazione
-- =====================================================

-- La prenotazione utilizza il nuovo slot creato (id_slot = 9)
-- e il paziente inserito precedentemente (id_paziente = 8)

UPDATE Slot_Temporale
SET stato = 'prenotato'
WHERE id_slot = 9;

INSERT INTO Prenotazione
(priorita, motivo, stato, note, id_paziente, id_slot, codice_prestazione)
VALUES
('media','Dolore al ginocchio dopo attività sportiva','prenotata','Prima valutazione ortopedica',8,9,'TV006');


-- =====================================================
-- 9. Apertura della visita
-- =====================================================

-- La prenotazione inserita genera id_prenotazione = 8
-- La visita inserita genera id_visita = 7

INSERT INTO Visita
(anamnesi, sintomi, parametri_vitali, stato,inizio_effettivo, id_prenotazione, id_medico)
VALUES
('Nessuna anamnesi patologica rilevante','Dolore articolare ginocchio destro','PA 120/80','aperta','2026-06-15 09:05:00',8,6);


-- =====================================================
-- 10. Prescrizione di un esame
-- =====================================================

-- L'esame viene associato alla visita appena creata (id_visita = 7)

INSERT INTO Esame
(tipo, codice_loinc, stato, data_es, note, id_visita)
VALUES
('strumentale','735-1','programmato','2026-06-16','Radiografia ginocchio destro',7);


-- =====================================================
-- 11. Inserimento referto
-- =====================================================

-- L'esame inserito genera id_esame = 8

UPDATE Esame
SET stato = 'refertato',
    data_risultati = '2026-06-16'
WHERE id_esame = 8;

INSERT INTO Referto
(risultati, versione, data_ref, id_medico, id_esame)
VALUES
('Non si evidenziano fratture. Lieve infiammazione articolare.',1,'2026-06-16',6,8);


-- =====================================================
-- 12. Registrazione diagnosi finale
-- =====================================================

INSERT INTO Diagnosi
(descrizione, stato, validata, versione,data_validazione, codice_diagnosi, id_visita)
VALUES
('Dolore articolare post traumatico lieve','finale',TRUE,1,'2026-06-16 11:00:00','719.46',7);


-- =====================================================
-- 13. Registrazione suggerimento AI
-- =====================================================

-- Il suggerimento AI viene associato alla visita id_visita = 7

INSERT INTO Suggerimento_AI(modello_versione, descrizione, confidenza,data_ora, spiegazione, id_visita, diagnosi_suggerita)
VALUES
('GPT-MED-2.1','Possibile infiammazione articolare',0.81,'2026-06-15 09:20:00','Compatibilità tra sintomi e referto radiologico',7,'719.46');


-- =====================================================
-- 14. Azione del medico sul suggerimento AI
-- =====================================================

-- Il suggerimento AI inserito genera id_suggerimento = 6

INSERT INTO Azione_AI
(id_suggerimento, id_medico, azione, note)
VALUES
(6,6,'accettato','Suggerimento coerente con il quadro clinico');


-- =====================================================
-- 15. Aggiornamento stato prenotazione
-- =====================================================

UPDATE Prenotazione
SET stato = 'confermata',
    note = 'Prenotazione confermata telefonicamente'
WHERE id_prenotazione = 8;


-- =====================================================
-- 16. Chiusura visita
-- =====================================================

UPDATE Visita
SET stato = 'chiusa',
    fine_effettiva = '2026-06-15 09:28:00'
WHERE id_visita = 7;


-- =====================================================
-- 17. Aggiornamento consenso AI
-- =====================================================

UPDATE Consenso
SET fine = '2026-06-20',
    note = 'Consenso terminato su richiesta del paziente'
WHERE id_consenso = 11;

INSERT INTO Consenso
(tipo, stato, inizio, fine, note, id_paziente)
VALUES
('uso_ai','N','2026-06-21',NULL,'Revoca consenso utilizzo AI',8);


-- =====================================================
-- 18. Annullamento prenotazione
-- =====================================================

UPDATE Prenotazione
SET stato = 'annullata',
    note = 'Prenotazione annullata dal paziente'
WHERE id_prenotazione = 5;

UPDATE Slot_Temporale
SET stato = 'disponibile'
WHERE id_slot = 5;


-- =====================================================
-- 19. Verifica diagnosi non validate
-- =====================================================

UPDATE Diagnosi
SET descrizione = 'Diagnosi in revisione clinica'
WHERE validata = FALSE
AND stato = 'provvisoria';


-- =====================================================
-- 20. Disattivazione logica utente sistema
-- =====================================================

UPDATE Utente_Sistema
SET stato = 'N'
WHERE id_utente = 4;


-- =====================================================
-- 21. Pulizia log di audit obsoleti
-- =====================================================

DELETE FROM Log
WHERE time_log < '2026-01-01 00:00:00';




