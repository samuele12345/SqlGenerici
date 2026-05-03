# SQL Workspace - Guida Completa / Complete Guide

## Italiano

### Panoramica
Questa workspace contiene tre aree principali:
1. esercizi SQL didattici
2. un mini progetto Node.js + Express + PostgreSQL con frontend HTML/JS
3. file di appunti/supporto (`.txt`)

La documentazione qui sotto copre tutte le componenti presenti nella cartella principale.

### Struttura del progetto
- `Appunti.txt`
- `BASI DI DATI 1.docx`
- `postman.txt`
- `js_postgrSql_node_express/`
- `SQL esercizi/`

### 1) File di supporto nella root

#### `Appunti.txt`
- Contiene note operative rapide per installare dipendenze (`pg`, `express`).
- Uso: promemoria setup ambiente Node.

#### `postman.txt`
- Contiene note/credenziali usate durante test API con Postman.
- Nota: trattare questo file come sensibile (evitare commit pubblici con dati reali).

#### `BASI DI DATI 1.docx`
- Documento didattico esterno al codice (materiale teorico/appunti di database).
- Non viene usato in esecuzione, ma completa il contesto formativo del workspace.

### 2) Progetto `js_postgrSql_node_express/`

#### Scopo
Mini applicazione full-stack per inviare dati di un form HTML a un endpoint Express e salvarli in PostgreSQL.

#### File principali

#### `js_postgrSql_node_express/main.js`
- Avvia server Express su porta `3000` (o `process.env.PORT`).
- Configura middleware JSON e CORS locale.
- Espone endpoint `POST /postData` per inserire righe in `tableprova`.
- Serve asset statici (`index.html`, `client.js`, `styles.css`) dalla stessa cartella.
- Si connette al DB prima di avviare il server.
- Nota tecnica: in fondo al file è presente un blocco di codice duplicato/incompleto non usato (probabile appunto/test).

#### `js_postgrSql_node_express/db.js`
- Configura il client PostgreSQL (`pg`).
- Esporta:
  - `connection` (istanza client)
  - `getConnected()` (connessione iniziale con gestione errori)

#### `js_postgrSql_node_express/client.js`
- Script frontend attivo (caricato in `index.html`).
- Legge i campi del form (`id`, `nome`, `eta`).
- Valida input base lato client.
- Esegue `fetch` `POST` verso `http://localhost:3000/postData`.
- Gestisce risposta robustamente (anche se body non è JSON valido).

#### `js_postgrSql_node_express/index.html`
- UI base del form con 3 input (`id`, `Nome`, `Età`) + bottone submit.
- Carica `client.js` con `defer`.
- Servita direttamente da Express tramite `express.static()`.

#### `js_postgrSql_node_express/styles.css`
- File presente ma attualmente vuoto.

#### `js_postgrSql_node_express/postgre.sql`
- Script SQL (tutto commentato) con:
  - creazione tabella `tableprova` (id PK, nome VARCHAR, eta INT)
  - inserimento record di test
- Da eseguire su PostgreSQL prima di avviare `main.js`.

#### `js_postgrSql_node_express/prove.js`
- File di prova/sperimentazione frontend.
- Contiene diversi errori documentati nel commento intestazione:
  - selector senza `#`, URL `https` invece di `http`, variabile `data` riassegnata come `const`, `result.parse()` inesistente, mismatch naming variabili.
- Utile come esercizio di debug a confronto con `client.js` (versione corretta).
- Non risulta il file attivo nell'app.

### Esecuzione rapida (progetto JS)
1. Installare dipendenze:
   - `npm i express pg`
2. Preparare tabella `tableprova` su PostgreSQL (vedi `postgre.sql`).
3. Avviare server:
   - `node js_postgrSql_node_express/main.js`
4. Aprire nel browser:
   - `http://localhost:3000`

### 3) Cartella `SQL esercizi/`

#### Scopo
Raccolta esercizi SQL su più domini: università, libri/autori, film, vendite, integratori e query generiche.

#### File principali (root di `SQL esercizi`)
- `attori.sql`: schema cinema (attori/film/sale/proiezioni) con dataset.
- `Autore (con libro).sql`: tabella autori con PK composta.
- `Libro.sql`: libri con FK su autore.
- `Corso(con studente e esami).sql`, `Studente.sql`, `esami.sql`: schema corsi/studenti/esami.
- `studenti 2.sql`, `esami2.sql`: variante del modello studenti/esami.
- `Film.sql`: catalogo film con query filtro/ordinamento.
- `Gara.sql`: update e filtri su gare.
- `Produttori.sql`, `PrincipioAttivo.sql`, `Integratori.sql`: schema integratori.
- `Prodotti.sql`, `Vendite.sql`: schema prodotti/vendite con query aggregate.
- `dipenenti1.sql`: tabella dipendenti corretta.
- `dipendenti.sql`: esempio con errore sintattico (didattico).
- `dipendenti_esecuzione.sql`: query di test su dipendenti.
- `queryInsert.sql`: insert su `products` e `users`.
- `prova.sql`: esempio `DROP TABLE`.

#### Sottocartella `SQL esercizi/query_generiche/`
Contiene query isolate per esercitarsi su:
- `SELECT` / `WHERE`
- `JOIN` / `LEFT JOIN` / join multipli
- `GROUP BY`, `HAVING`, `SUM`, `MAX`, `AVG`
- `NOT EXISTS`, `NOT IN`, subquery con alias
- `UPDATE`, `DELETE`, `CASE WHEN THEN`
- `UNION`, `EXCEPT`, `ORDER BY`, `ALTER TABLE`

#### Aggiornamenti recenti (`query_generiche`)
Nuovi file aggiunti e annotati con commenti didattici:
- `createTableConstraint.sql`: DDL con vincoli (PK/FK/CHECK) e note su ordine di esecuzione.
- `es4_createTable.sql`: variante DDL per esercizio 4.
- `es4_insert.sql`: popolamento dati di test (users, orders, products, order_items).
- `in-ExistsOrdini2024.sql`: confronto pratico tra filtro con `IN` e versione correlata con `EXISTS`.
- `notExistsProdottiMaiAcquistati.sql`: anti-join con `NOT EXISTS` per prodotti mai acquistati.
- `prodottiPiuVendutiPerOgniCategoria.sql`: CTE + massimo per categoria (gestisce ex aequo).
- `tuttiProdottiConNUtenteNprodCatecoriaProdId.sql`: join multiplo utente-ordine-prodotto.
- `updateOrder_date.sql`: update mirati su date ordine con select di verifica.
- `utConTuttiCostOrdSopraLaMediaCostiOrd.sql`: query avanzata su medie e confronto con media globale.
- `utConTuttiIProdTech.sql`: doppio `NOT EXISTS` per utenti che hanno acquistato tutti i prodotti tech.

### Note importanti
- Alcuni file sono volutamente didattici e includono query commentate o esempi con errori da correggere.
- Alcuni contenuti (es. `postman.txt`, password in `db.js`) andrebbero esternalizzati in variabili ambiente in un progetto reale.
- Il file `~$SI DI DATI 1.docx` e un file temporaneo/lock creato da Office durante la modifica di documenti `.docx`.

---

## English

### Overview
This workspace includes three main areas:
1. SQL learning exercises
2. a small Node.js + Express + PostgreSQL project with an HTML/JS frontend
3. support/notes files (`.txt`)

This README now documents all components in the root folder, not only the SQL exercises.

### Project structure
- `Appunti.txt`
- `BASI DI DATI 1.docx`
- `postman.txt`
- `js_postgrSql_node_express/`
- `SQL esercizi/`

### 1) Root support files

#### `Appunti.txt`
- Quick setup notes for installing dependencies (`pg`, `express`).
- Purpose: environment setup reminder.

#### `postman.txt`
- Notes/credentials used during API testing in Postman.
- Note: treat as sensitive data (avoid public commits with real credentials).

#### `BASI DI DATI 1.docx`
- External learning document (database theory/notes).
- Not used at runtime, but part of the overall workspace study material.

### 2) `js_postgrSql_node_express/` project

#### Purpose
Small full-stack app that sends HTML form data to an Express endpoint and stores it in PostgreSQL.

#### Main files

#### `js_postgrSql_node_express/main.js`
- Starts Express server on port `3000` (or `process.env.PORT`).
- Configures JSON middleware and local CORS.
- Exposes `POST /postData` endpoint to insert records into `tableprova`.
- Serves static files (`index.html`, `client.js`, `styles.css`) from the same folder.
- Connects to DB before starting server.
- Technical note: there is an extra duplicated/incomplete code block at the end (likely draft/test code).

#### `js_postgrSql_node_express/db.js`
- Configures PostgreSQL client (`pg`).
- Exports:
  - `connection` (client instance)
  - `getConnected()` (initial connection with error handling)

#### `js_postgrSql_node_express/client.js`
- Active frontend script (loaded by `index.html`).
- Reads form inputs (`id`, `name`, `age`).
- Performs basic client-side validation.
- Sends `POST` request to `http://localhost:3000/postData`.
- Handles response safely even when body is not valid JSON.

#### `js_postgrSql_node_express/index.html`
- Basic form UI with 3 inputs (`id`, `Name`, `Age`) and submit button.
- Loads `client.js` with `defer`.
- Served directly by Express via `express.static()`.

#### `js_postgrSql_node_express/styles.css`
- Existing file, currently empty.

#### `js_postgrSql_node_express/postgre.sql`
- SQL script (entirely commented out) with:
  - `tableprova` creation (id PK, nome VARCHAR, eta INT)
  - sample test inserts
- Must be run against PostgreSQL before starting `main.js`.

#### `js_postgrSql_node_express/prove.js`
- Experimental frontend file.
- Contains multiple documented errors in the file header comment:
  - selector without `#`, `https` instead of `http`, `const data` reassignment, non-existent `result.parse()`, variable naming mismatch.
- Useful as a debugging exercise compared to `client.js` (the corrected version).
- Not the active file in the app.

### Quick run (JS project)
1. Install dependencies:
   - `npm i express pg`
2. Prepare `tableprova` in PostgreSQL (see `postgre.sql`).
3. Start server:
   - `node js_postgrSql_node_express/main.js`
4. Open in browser:
   - `http://localhost:3000`

### 3) `SQL esercizi/` folder

#### Purpose
Collection of SQL exercises across multiple domains: university, books/authors, films, sales, supplements, and generic query patterns.

#### Main files (`SQL esercizi` root)
- `attori.sql`: cinema schema (actors/films/theaters/projections) with sample data.
- `Autore (con libro).sql`: authors table with composite PK.
- `Libro.sql`: books with FK to authors.
- `Corso(con studente e esami).sql`, `Studente.sql`, `esami.sql`: courses/students/exams schema.
- `studenti 2.sql`, `esami2.sql`: alternative students/exams schema.
- `Film.sql`: standalone film catalog with filtering/sorting query.
- `Gara.sql`: updates and filters on race data.
- `Produttori.sql`, `PrincipioAttivo.sql`, `Integratori.sql`: supplements schema.
- `Prodotti.sql`, `Vendite.sql`: products/sales schema with aggregate queries.
- `dipenenti1.sql`: correct employees table definition.
- `dipendenti.sql`: intentional syntax-error example (learning purpose).
- `dipendenti_esecuzione.sql`: simple employees test query.
- `queryInsert.sql`: inserts into `products` and `users`.
- `prova.sql`: `DROP TABLE` example.

#### Subfolder `SQL esercizi/query_generiche/`
Contains standalone queries to practice:
- `SELECT` / `WHERE`
- `JOIN` / `LEFT JOIN` / multi-join patterns
- `GROUP BY`, `HAVING`, `SUM`, `MAX`, `AVG`
- `NOT EXISTS`, `NOT IN`, alias-based subqueries
- `UPDATE`, `DELETE`, `CASE WHEN THEN`
- `UNION`, `EXCEPT`, `ORDER BY`, `ALTER TABLE`

#### Recent updates (`query_generiche`)
New files added and documented with educational comments:
- `createTableConstraint.sql`: DDL with constraints (PK/FK/CHECK) and execution-order notes.
- `es4_createTable.sql`: DDL variant for exercise 4.
- `es4_insert.sql`: seed data for users, orders, products, and order_items.
- `in-ExistsOrdini2024.sql`: practical comparison between `IN` filtering and correlated `EXISTS`.
- `notExistsProdottiMaiAcquistati.sql`: anti-join pattern using `NOT EXISTS`.
- `prodottiPiuVendutiPerOgniCategoria.sql`: CTE + max-per-category logic (including ties).
- `tuttiProdottiConNUtenteNprodCatecoriaProdId.sql`: multi-join user-order-product listing.
- `updateOrder_date.sql`: targeted order-date updates with verification query.
- `utConTuttiCostOrdSopraLaMediaCostiOrd.sql`: advanced averages query vs global average.
- `utConTuttiIProdTech.sql`: double `NOT EXISTS` for users who bought all tech products.

### Important notes
- Some files are intentionally educational and include commented queries or examples to fix.
- Some content (e.g., `postman.txt`, password in `db.js`) should be moved to environment variables in real projects.
- The file `~$SI DI DATI 1.docx` is a temporary Office lock file generated while editing `.docx` documents.
