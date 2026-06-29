# Sistema Database Ospedaliero con Supporto AI

Progetto sviluppato nell’ambito universitario di Basi di Dati, con focus su modellazione concettuale, progettazione relazionale e gestione di un database
complesso per un sistema ospedaliero.

Il sistema simula la gestione digitale di una struttura sanitaria, includendo pazienti, medici, reparti, prenotazioni, visite ed esami. 
È stato progettato per garantire integrità dei dati, tracciabilità delle operazioni e supporto a funzionalità avanzate come suggerimenti AI e audit delle attività.


Obiettivi del progetto
- Progettazione di un database relazionale per un sistema ospedaliero
- Gestione strutturata di entità complesse (pazienti, medici, reparti, visite)
- Modellazione di relazioni tra entità e vincoli di integrità
- Supporto a funzionalità avanzate (consensi, audit, suggerimenti AI)


Tecnologie
- SQL (progettazione e interrogazione del database)
- Modello relazionale
- Normalizzazione dei dati
- Diagrammi ER (Entità-Relazioni)


Entità principali
- Pazienti
- Medici
- Reparti
- Ambulatori
- Prenotazioni
- Visite
- Esami
- Referti
- Diagnosi
- Consensi
- Utenti e ruoli
- Log di audit
- Suggerimenti AI

Struttura del database
Il database è progettato con tabelle relazionali tra cui:

- pazienti
- medici
- reparti
- ambulatori
- prenotazioni
- visite
- esami
- referti
- diagnosi
- consensi
- utenti
- ruoli
- audit_log
- suggerimenti_ai

Le relazioni garantiscono coerenza e integrità referenziale tra le entità.


File inclusi nel progetto
- ddl.sql: creazione delle tabelle
- dmlpop.sql: popolamento iniziale del database
- dmlupd.sql: azioni più comuni sul db
- er.draw: schema concettuale

Funzionalità
Il sistema supporta operazioni come:
- gestione prenotazioni visite ed esami
- associazione medico–paziente
- tracciamento storico visite e diagnosi
- gestione consensi dei pazienti
- audit delle operazioni
- interrogazioni complesse su dati clinici


Progetto universitario sviluppato nell’ambito del corso di Basi di Dati UNIUPO (a.a. 2025/2026).
