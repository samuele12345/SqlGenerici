// Comando di avvio (da eseguire nella cartella principale del workspace):
// node js_postgrSql_node_express\main.js
// Nota importante:
// - questo comando resta quello corretto anche dopo le modifiche
// - va avviata una sola istanza del server alla volta
// - se il server e gia attivo e rilanci il comando, ottieni EADDRINUSE (porta occupata)
// - per fermare l'istanza attiva usa Ctrl + C nel terminale dove e in esecuzione

// Importa Express, che useremo per creare il server HTTP e definire le route.
const express = require(`express`);

// Importa dal file db.js:
// - connection: il client PostgreSQL gia configurato
// - getConnected: funzione che apre la connessione una sola volta all'avvio
const {connection, getConnected} = require(`./db`);

// Crea l'applicazione Express.
const app = express();

// Porta su cui il server HTTP rimane in ascolto.
// Se vuoi puoi renderla dinamica con process.env.PORT.
const PORT = Number(process.env.PORT) || 3000;

// Middleware che converte automaticamente il body JSON delle richieste
// in un oggetto JavaScript disponibile in req.body.
app.use(express.json());

// Definizione rapida di middleware (Express):
// un middleware e una funzione con firma (req, res, next) eseguita durante
// il ciclo richiesta-risposta.
// Puo:
// - leggere/modificare req o res
// - rispondere subito (chiude il flusso)
// - chiamare next() per passare al middleware/handler successivo.
//
// Come viene "smistata" una richiesta del client:
// 1) il client invia HTTP (es. POST /postData)
// 2) Express valuta middleware e route nell'ordine in cui sono dichiarati nel file
// 3) ogni middleware decide: rispondo io oppure next()
// 4) quando trova una route compatibile (metodo + path), esegue quell'handler
// 5) se nessuno risponde, la richiesta termina in 404.

// CORS minimale per sviluppo locale.
// CORS (Cross-Origin Resource Sharing) è una regola di sicurezza del browser che 
// decide se una pagina web può chiamare un server con origin diversa.
// Origin = protocollo (http) + host + porta, Se anche solo uno cambia, è cross-origin.
// Serve quando frontend e backend sono su origin diverse (porta/host/protocollo diversi),
// ad esempio frontend su 127.0.0.1:5500 e backend su localhost:3000.
// In produzione NON basta cambiare solo "*":
// - imposta origin esplicite consentite (whitelist)
// - limita metodi/header a quelli realmente usati
// - abilita credentials solo se necessario (cookie/sessioni)
// - valuta proxy/reverse proxy (Nginx/Cloudflare) per centralizzare policy CORS.
app.use((req, res, next) => {
    // Questo middleware CORS viene eseguito per ogni richiesta in ingresso.
    // "*" Dice al browser: accetto richieste da qualunque origin.
    // In sviluppo è comodo, in produzione di solito si mette una whitelist precisa.
    res.header("Access-Control-Allow-Origin", "*");
    // Dice quali header il client è autorizzato a inviare nella richiesta cross-origin.
    // Qui permetti Content-Type (utile per JSON).
    res.header("Access-Control-Allow-Headers", "Content-Type");
    // Dice quali metodi HTTP sono consentiti cross-origin.
    res.header("Access-Control-Allow-Methods", "GET,POST,PUT,PATCH,DELETE,OPTIONS");

    if (req.method === "OPTIONS") {
        // Preflight CORS: rispondiamo subito e NON andiamo alle route applicative.
        return res.sendStatus(204);
    }

    // Per tutte le altre richieste, passiamo al prossimo middleware/route.
    next();
});

// Serve file statici dalla cartella corrente (__dirname = directory di main.js).
// Questa scelta e comune in sviluppo: frontend e API sulla stessa origin/porta,
// quindi meno problemi di CORS e setup piu semplice.
// In pratica Express puo restituire direttamente al browser file come:
// - index.html
// - client.js
// - styles.css
// Effetto pratico in questo progetto:
// - aprendo http://localhost:3000 viene servito index.html
// - se index.html include <script src="client.js">, Express consegna client.js
// In produzione e applicabile per siti semplici/monolitici o small app.
// Se frontend e separato (es. build React/Vue su CDN/S3), di solito static e deploy
// sono gestiti da un servizio dedicato e Express resta principalmente API.
app.use(express.static(__dirname));



// Route POST che riceve dati dal client e li inserisce nella tabella tableprova.
// L'endpoint e /postData, quindi lo richiami per esempio con POST http://localhost:porta/postData
app.post('/postData', async (req, res) =>{
    // Estrae i campi id, name e age dal body JSON della richiesta.
    // Esempio di body:
    // {
    //   "id": 1,
    //   "name": "Mario",
    //   "age": 28
    // }
    const {id, name, age} = req.body;

    try{
        // Esegue una query SQL parametrizzata.
        // $1, $2 e $3 sono placeholder sicuri: i valori reali vengono passati
        // nel secondo argomento come array, evitando problemi di SQL injection
        // e separando la query dai dati.
        const result = await connection.query("INSERT INTO tableprova (id, nome, eta) VALUES ($1, $2, $3)", 
            [id, name, age]
        )
        
        // rowCount indica quante righe sono state effettivamente inserite.
        // Se e maggiore di 0, allora l'INSERT e andato a buon fine.
        if(result.rowCount > 0){
            // Messaggio lato server utile per vedere nel terminale che l'utente e stato registrato.
            console.log(`Utente ${name} registrato`)

            // Invia al client una risposta HTTP 201 Created.
            // return serve a chiudere subito la funzione dopo aver inviato la risposta.
            return res.status(201).json({message: `Utente ${name} registrato`})
        }else{
            // Caso anomalo: la query non ha generato errore, ma non ha inserito righe.
            // Restituiamo un 400 per segnalare che l'operazione non e andata come previsto.
            console.log("Errore nell'inserimento")
            return res.status(400).json({message: "Errore nell'inserimento"})
        }

    }catch(error){
        // Se la query fallisce davvero, entriamo qui.
        // Alcuni esempi: tabella inesistente, colonna errata, connessione chiusa,
        // tipo di dato non valido, chiave primaria duplicata.
        console.log(error);

        // Invia al client un errore generico del server.
        // Qui puoi anche usare return per coerenza, ma non e strettamente obbligatorio
        // visto che dopo non c'e altro codice nella funzione.
        res.status(500).json({message: "Errore del server"});
    }
        
})

// Avvia il server solo dopo aver stabilito la connessione al database.
async function startServer(){
    try{
        // Tenta la connessione al DB: se fallisce salta direttamente nel catch.
        await getConnected();

        // Avvia il server Express solo quando il DB e pronto.
        const server = app.listen(PORT, () => {
            console.log(`Server in ascolto su http://localhost:${PORT}`);
        });

        // Gestione esplicita dell'errore di bind porta.
        // Senza questo handler, Node emette "Unhandled 'error' event".
        server.on("error", (error) => {
            if (error.code === "EADDRINUSE") {
                console.error(
                    `Porta ${PORT} gia in uso. Chiudi il processo che la sta usando oppure avvia con una porta diversa (es. PORT=3001).`
                );
                process.exit(1);
            }

            console.error("Errore durante l'avvio del server:", error.message);
            process.exit(1);
        });
    }catch(error){
        // Evita di avviare il server in stato "mezzo rotto"
        // quando il database non e raggiungibile.
        console.error("Avvio server annullato per errore di connessione al DB.", error.message);
    }
}

// Punto di ingresso dell'applicazione.
// Tenerlo alla fine del file è consigliato: prima leggi configurazione/route,
// poi in ultima riga avvii davvero il processo (bootstrap esplicito).
// route = endpoint HTTP dell'app (es. app.post('/postData', ...)).
// bootstrap = fase iniziale di avvio, dove colleghi il DB e fai partire il server.
startServer();







const express = require(`express`)

const {connection, getConnection} = require(`./db`);

const app = express();

const PORT = Number(preocess.env.PORT) || 3000;

app.use(epress.json());