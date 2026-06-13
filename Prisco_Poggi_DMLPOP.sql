--DML di popolamento

INSERT INTO Persona
(codice_fiscale, nome, cognome, data_nascita, sesso, telefono, email, indirizzo)
VALUES
('RSSMRA80A01H501U', 'Mario', 'Rossi', '1980-01-01', 'M', '+39 3331111111', 'mario.rossi@email.it', 'Via Roma 10, Torino'),
('VRDLGI85B12H501U', 'Luigi', 'Verdi', '1985-02-12', 'M', '+39 3332222222', 'luigi.verdi@email.it', 'Via Milano 22, Torino'),
('BNCLRA90C22H501U', 'Laura', 'Bianchi', '1990-03-22', 'F', '+39 3333333333', 'laura.bianchi@email.it', 'Corso Francia 15, Torino'),
('GLLFNC75D15H501U', 'Franco', 'Galli', '1975-04-15', 'M', '+39 3334444444', 'franco.galli@email.it', 'Via Po 4, Torino'),
('NROPLA88E10H501U', 'Paola', 'Neri', '1988-05-10', 'F', '+39 3335555555', 'paola.neri@email.it', 'Via Garibaldi 18, Torino'),
('MRTGPP70F20H501U', 'Giuseppe', 'Martini', '1970-06-20', 'M', '+39 3336661111', 'giuseppe.martini@email.it', 'Via Dante 5, Torino'),
('CRSLCU92G11H501U', 'Lucia', 'Caruso', '1992-07-11', 'F', '+39 3337771111', 'lucia.caruso@email.it', 'Via Verdi 8, Torino'),
('FRRGNN81H09H501U', 'Gianna', 'Ferri', '1981-08-09', 'F', '+39 3338881111', 'gianna.ferri@email.it', 'Corso Vittorio 12, Torino'),
('LMBMRC76I14H501U', 'Marco', 'Lombardi', '1976-09-14', 'M', '+39 3339991111', 'marco.lombardi@email.it', 'Via Cavour 30, Torino'),
('STFCHR89L30H501U', 'Chiara', 'Stefani', '1989-10-30', 'F', '+39 3330001111', 'chiara.stefani@email.it', 'Via Madama 7, Torino'),
('BRNMRA95A01H501U', 'Martina', 'Bruno', '1995-01-01', 'F', '+39 3331212121', 'martina.bruno@email.it', 'Via Po 21, Torino'),
('VLCLGU82B02H501U', 'Edoardo', 'Valli', '1982-02-02', 'M', '+39 3332323232', 'edoardo.valli@email.it', 'Corso Unione 44, Torino');

INSERT INTO Paziente (note_cliniche, codice_fiscale)
VALUES
('Ipertensione arteriosa in terapia farmacologica', 'RSSMRA80A01H501U'),
('Diabete mellito tipo II', 'VRDLGI85B12H501U'),
('Asma lieve stagionale', 'BNCLRA90C22H501U'),
('Nessuna patologia rilevante', 'GLLFNC75D15H501U'),
('Allergia a penicillina', 'NROPLA88E10H501U'),
('Obesità lieve in monitoraggio', 'BRNMRA95A01H501U'),
('Stato di salute generale buono', 'VLCLGU82B02H501U');

INSERT INTO Contatto_Emergenza (nome, cognome, note, telefono)
VALUES
('Anna', 'Rossi', 'Madre del paziente', '+39 3336666666'),
('Marco', 'Verdi', 'Fratello', '+39 3337777777'),
('Giulia', 'Bianchi', 'Sorella', '+39 3338888888'),
('Paolo', 'Galli', 'Padre', '+39 3339999999'),
('Sara', 'Neri', 'Moglie', '+39 3330000000'),
('Elena', 'Bruno', 'Sorella paziente', '+39 3334545454');

INSERT INTO Paziente_Contatto_Emergenza (id_paziente, id_contatto)
VALUES
(1,1), (2,2), (3,3), (4,4), (5,5), (6,6);

INSERT INTO Utente_Sistema (username, ruolo, stato, codice_fiscale)
VALUES
('admin01', 'admin', 'Y', 'RSSMRA80A01H501U'),
('medico01', 'medico', 'Y', 'MRTGPP70F20H501U'),
('medico02', 'medico', 'Y', 'CRSLCU92G11H501U'),
('tecnico01', 'tecnico', 'Y', 'FRRGNN81H09H501U'),
('auditor01', 'auditor', 'Y', 'LMBMRC76I14H501U');

INSERT INTO Reparto (nome, ubicazione, telefono)
VALUES
('Cardiologia', 'Edificio A - Piano 2', '0111111111'),
('Pneumologia', 'Edificio B - Piano 1', '0112222222'),
('Neurologia', 'Edificio C - Piano 3', '0113333333'),
('Radiologia', 'Edificio D - Piano 1', '0114444444'),
('Medicina Generale', 'Edificio A - Piano 1', '0115555555'),
('Ortopedia', 'Edificio E - Piano 2', '0116666666');

INSERT INTO Medico
(matricola, albo, specializzazione, id_reparto, email_aziendale, attivo, codice_fiscale)
VALUES
('MED001', 'TO12345', 'Cardiologia',1, 'g.martini@ospedale.it', TRUE, 'MRTGPP70F20H501U'),
('MED002', 'TO54321', 'Pneumologia',2, 'l.caruso@ospedale.it', TRUE, 'CRSLCU92G11H501U'),
('MED003', 'TO99999', 'Neurologia',3, 'g.ferri@ospedale.it',TRUE, 'FRRGNN81H09H501U'),
('MED004', 'TO88888', 'Radiologia',4, 'm.lombardi@ospedale.it', TRUE, 'LMBMRC76I14H501U'),
('MED005', 'TO77777', 'Medicina Generale',5, 'c.stefani@ospedale.it', TRUE, 'STFCHR89L30H501U');

UPDATE Reparto SET responsabile = 1 WHERE id_reparto = 1;
UPDATE Reparto SET responsabile = 2 WHERE id_reparto = 2;
UPDATE Reparto SET responsabile = 3 WHERE id_reparto = 3;
UPDATE Reparto SET responsabile = 4 WHERE id_reparto = 4;
UPDATE Reparto SET responsabile = 5 WHERE id_reparto = 5;

INSERT INTO Ambulatorio (nome, sede, specialita, id_reparto)
VALUES
('Ambulatorio Cardiologico 1', 'Piano 2', 'Cardiologia',1),
('Ambulatorio Pneumologico', 'Piano 1', 'Pneumologia',2),
('Ambulatorio Neurologico', 'Piano 3', 'Neurologia',3),
('Sala RX', 'Piano 1', 'Radiologia',4),
('Ambulatorio Medicina Generale', 'Piano 1', 'Medicina Generale',5);

INSERT INTO Medico_Opera_Ambulatorio (id_medico, id_ambulatorio)
VALUES
(1,1), (2,2), (3,3), (4,4), (5,5), (1,5), (2,5);

INSERT INTO Tipo_Visita (codice_prestazione, descrizione, specialita, durata)
VALUES
('TV001', 'Visita cardiologica', 'Cardiologia',30),
('TV002', 'Visita pneumologica', 'Pneumologia',30),
('TV003', 'Visita neurologica', 'Neurologia',45),
('TV004', 'Radiografia torace', 'Radiologia',20),
('TV005', 'Visita medicina generale', 'Medicina Generale',25),
('TV006', 'Visita ortopedica', 'Ortopedia',30);

INSERT INTO Slot_Temporale (inizio, fine, stato, note, id_medico, id_ambulatorio)
VALUES
('2026-06-10 09:00:00', '2026-06-10 09:30:00', 'prenotato', 'Prima visita cardiologica',1,1),
('2026-06-10 10:00:00', '2026-06-10 10:30:00', 'prenotato', 'Controllo respiratorio',2,2),
('2026-06-10 11:00:00', '2026-06-10 11:45:00', 'prenotato', 'Valutazione neurologica',3,3),
('2026-06-10 12:00:00', '2026-06-10 12:20:00', 'prenotato', 'Radiografia torace',4,4),
('2026-06-10 14:00:00', '2026-06-10 14:25:00', 'disponibile', 'Slot liberato dopo annullamento',5,5),
('2026-06-11 09:00:00', '2026-06-11 09:30:00', 'chiuso', 'Medico assente',1,1),
('2026-06-11 10:00:00', '2026-06-11 10:25:00', 'prenotato', 'Controllo medicina generale',5,5),
('2026-06-12 09:00:00', '2026-06-12 09:30:00', 'disponibile', 'Slot di test',1,1);

INSERT INTO Prenotazione
(priorita, motivo, stato, note, id_paziente, id_slot, codice_prestazione)
VALUES
('alta', 'Dolore toracico', 'confermata', 'Paziente monitorato',1,1, 'TV001'),
('media', 'Dispnea persistente', 'confermata', 'Portare esami precedenti',2,2, 'TV002'),
('alta', 'Cefalea ricorrente', 'prenotata', 'Valutazione urgente',3,3, 'TV003'),
('bassa', 'Controllo RX', 'confermata', 'Esame annuale',4,4, 'TV004'),
('media', 'Controllo generale', 'annullata', 'Paziente indisponibile',5,5, 'TV005'),
('media', 'Affaticamento persistente', 'confermata', 'Richiesto controllo clinico',5,7, 'TV005'),
('alta', 'Dolore articolare', 'prenotata', 'Sospetta patologia ortopedica',6,8, 'TV006');

INSERT INTO Visita (anamnesi, sintomi, parametri_vitali, stato, inizio_effettivo, fine_effettiva, id_prenotazione, id_medico)
VALUES
('Pregressa ipertensione', 'Dolore toracico', 'PA 150/90', 'chiusa', '2026-06-10 09:05:00', '2026-06-10 09:28:00',1,1),
('Asma dall infanzia', 'Dispnea e tosse', 'SpO2 94%', 'chiusa', '2026-06-10 10:00:00', '2026-06-10 10:26:00',2,2),
('Emicrania frequente', 'Cefalea intensa', 'PA 130/80', 'aperta', '2026-06-10 11:02:00',NULL,3,3),
('Controllo di routine', 'Nessun sintomo', 'PA 120/75', 'chiusa', '2026-06-10 12:00:00', '2026-06-10 12:15:00',4,4),
('Stanchezza nelle ultime settimane', 'Affaticamento e debolezza', 'PA 118/75', 'chiusa', '2026-06-11 10:02:00', '2026-06-11 10:20:00',6,5),
('Dolore articolare ginocchio', 'Dolore e rigidità', 'PA 125/80', 'aperta', '2026-06-12 09:05:00',NULL,7,1);

INSERT INTO Esame (tipo, codice_loinc, stato, data_es, data_risultati, note, id_visita)
VALUES
('laboratorio', '718-7', 'refertato', '2026-06-10', '2026-06-11', 'Esami ematici completi',1),
('strumentale', '24627-2', 'eseguito', '2026-06-10', '2026-06-10', 'Spirometria',2),
('diagnostico', '30745-4', 'programmato', '2026-06-15',NULL, 'RM encefalo programmata',3),
('strumentale', '25047-0', 'refertato', '2026-06-10', '2026-06-10', 'RX torace',4),
('laboratorio', '2093-3', 'prescritto',NULL,NULL, 'Esame glicemia',1),
('laboratorio', '718-7', 'refertato', '2026-06-11', '2026-06-11', 'Controllo emocromo',5),
('strumentale', '735-1', 'prescritto',NULL,NULL, 'RX ginocchio',6);

INSERT INTO Referto (risultati, versione, data_ref, id_medico, id_esame)
VALUES
('Valori ematici nella norma',1, '2026-06-11',1,1),
('Lieve riduzione capacita respiratoria',1, '2026-06-10',2,2),
('Nessuna anomalia significativa',1, '2026-06-10',4,4),
('Lieve anemia da approfondire',1, '2026-06-11',5,6),
('Segni compatibili con artrosi iniziale',1, '2026-06-12',1,7);

INSERT INTO Dizionario_Diagnosi (codice, descrizione, sistema, attivo, tipo_visita)
VALUES
('401.9', 'Ipertensione essenziale, non specificata', 'ICD-9',TRUE, 'TV001'),
('250.00', 'Diabete mellito tipo II senza complicanze', 'ICD-9',TRUE, 'TV005'),
('414.01', 'Aterosclerosi coronarica del vaso nativo', 'ICD-9',TRUE, 'TV001'),
('428.0', 'Scompenso cardiaco congestizio', 'ICD-9',TRUE, 'TV001'),
('427.31', 'Fibrillazione atriale', 'ICD-9',TRUE, 'TV001'),
('272.4', 'Iperlipidemia non specificata', 'ICD-9',TRUE, 'TV005'),
('493.90', 'Asma non specificata', 'ICD-9',TRUE, 'TV002'),
('486', 'Polmonite agente non specificato', 'ICD-9',TRUE, 'TV002'),
('599.0', 'Infezione vie urinarie', 'ICD-9',TRUE, 'TV005'),
('530.81', 'Reflusso gastroesofageo', 'ICD-9',TRUE, 'TV005'),
('784.0', 'Cefalea', 'ICD-9',TRUE, 'TV003'),
('724.2', 'Lombalgia', 'ICD-9',TRUE, 'TV005'),
('715.90', 'Osteoartrosi sede non specificata', 'ICD-9',TRUE, 'TV005'),
('311', 'Disturbo depressivo non altrimenti specificato', 'ICD-9',TRUE, 'TV003'),
('278.00', 'Obesita non specificata', 'ICD-9',TRUE, 'TV005'),
('244.9', 'Ipotiroidismo non specificato', 'ICD-9',TRUE, 'TV005'),
('285.9', 'Anemia non specificata', 'ICD-9',TRUE, 'TV005'),
('780.2', 'Sincope e collasso', 'ICD-9',TRUE, 'TV003'),
('780.79', 'Altra astenia e affaticamento', 'ICD-9',TRUE, 'TV005'),
('789.00', 'Dolore addominale sede non specificata', 'ICD-9',TRUE, 'TV005'),
('719.46', 'Dolore articolare ginocchio', 'ICD-9',TRUE, 'TV006');


INSERT INTO Diagnosi
(descrizione, stato, validata, versione, data_validazione, codice_diagnosi, id_visita)
VALUES
('Ipertensione arteriosa controllata', 'finale', TRUE, 1, '2026-06-10 09:30:00', '401.9', 1),
('Asma lieve persistente', 'finale', TRUE, 1, '2026-06-10 10:30:00', '493.90', 2),
('Cefalea in fase diagnostica', 'provvisoria', FALSE, 1, NULL, '784.0', 3),
('Iperlipidemia lieve', 'finale', TRUE, 1, '2026-06-10 12:20:00', '272.4', 4),
('Anemia lieve', 'provvisoria', FALSE, 1, NULL, '285.9', 5),
('Artrosi ginocchio iniziale', 'provvisoria', FALSE, 1, NULL, '719.46', 6);

INSERT INTO Suggerimento_AI (modello_versione, descrizione, confidenza, data_ora, spiegazione, id_visita, diagnosi_suggerita)
VALUES
('GPT-MED-2.1', 'Possibile ipertensione',0.92, '2026-06-10 09:20:00', 'Pressione elevata e anamnesi compatibile',1, '401.9'),
('GPT-MED-2.1', 'Possibile asma lieve',0.88, '2026-06-10 10:20:00', 'Spirometria alterata e dispnea',2, '493.90'),
('GPT-MED-2.1', 'Possibile affaticamento cronico',0.44, '2026-06-10 12:05:00', 'Sintomatologia lieve e aspecifica',4, '780.79'),
('GPT-MED-2.1', 'Possibile anemia lieve',0.79, '2026-06-11 10:18:00', 'Valori emocromo inferiori alla norma',5, '285.9'),
('GPT-MED-2.1', 'Possibile artrosi ginocchio',0.85, '2026-06-12 09:20:00', 'Dolore articolare e rigidità',6, '719.46');

INSERT INTO Azione_AI (id_suggerimento, id_medico, azione, note)
VALUES
(1,1, 'accettato', 'Diagnosi coerente con quadro clinico'),
(2,2, 'accettato', 'Confermata da spirometria'),
(3,3, 'modificato', 'Richiesti ulteriori esami neurologici'),
(4,4, 'rigettato', 'Sintomi insufficienti'),
(4,5, 'modificato', 'Necessario approfondimento laboratoristico'),
(5,1, 'accettato', 'Confermata sospetta artrosi');

INSERT INTO Consenso (tipo, stato, inizio, fine, note, id_paziente)
VALUES
('privacy', 'Y', '2026-01-01', '2027-01-01', 'Consenso completo',1),
('uso_ai', 'Y', '2026-01-01', '2027-01-01', 'AI autorizzata',1),
('privacy', 'Y', '2026-01-01', '2027-01-01', 'Consenso standard',2),
('uso_ai', 'Y', '2026-01-01', '2027-01-01', 'Consenso dato',2),
('uso_ai', 'N', '2026-01-01', '2027-01-01', 'AI non autorizzata',3),
('privacy', 'Y', '2026-01-01', '2027-01-01', 'Consenso aggiornato',5),
('uso_ai', 'Y', '2026-01-01', '2027-01-01', 'AI autorizzata',5),
('uso_ai', 'Y', '2025-01-01', '2025-12-31', 'Consenso scaduto',2),
('privacy', 'N', '2026-02-01', '2026-12-31', 'Consenso revocato per test',4);

INSERT INTO Log (entita, entita_id, azione, time_log, diff_testo, ip, id_utente)
VALUES
('Prenotazione',1, 'INSERT', '2026-06-10 08:00:00', 'Creazione prenotazione', '192.168.1.10',1),
('Visita',1, 'UPDATE', '2026-06-10 09:30:00', 'Chiusura visita', '192.168.1.11',2),
('Esame',2, 'INSERT', '2026-06-10 10:10:00', 'Inserimento esame', '192.168.1.12',4),
('Diagnosi',1, 'INSERT', '2026-06-10 09:40:00', 'Diagnosi validata', '192.168.1.13',2),
('Suggerimento_AI',3, 'UPDATE', '2026-06-10 11:45:00', 'Suggerimento modificato', '192.168.1.14',3),
('Prenotazione',5, 'UPDATE', '2026-06-10 12:00:00', 'Stato modificato ad annullata', '192.168.1.10',1),
('Visita',6, 'INSERT', '2026-06-12 09:10:00', 'Creazione visita ortopedica', '192.168.1.15',1);

INSERT INTO Allegato (tipo, url, descrizione, id_visita, id_referto)
VALUES
('pdf', 'https://ospedale.it/allegati/visita1.pdf', 'Documento visita cardiologica',1,NULL),
('img', 'https://ospedale.it/allegati/rx_torace.jpg', 'Radiografia torace',NULL,3),
('pdf', 'https://ospedale.it/allegati/referto1.pdf', 'Referto esame ematico',NULL,1),
('img', 'https://ospedale.it/allegati/spirometria.png', 'Risultato spirometria',NULL,2),
('pdf', 'https://ospedale.it/allegati/visita_neuro.pdf', 'Documento neurologico',3,NULL),
('img', 'https://ospedale.it/allegati/rx_ginocchio.jpg', 'Radiografia ginocchio',6,NULL);





