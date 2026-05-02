// Importa il costruttore Client dal pacchetto pg.
// Questo oggetto serve per aprire una connessione diretta a PostgreSQL.
const {Client} = require(`pg`);

// Crea la configurazione della connessione al database PostgreSQL.
// Questi valori devono corrispondere ai dati del tuo server locale.
const connection = new Client({
    host: "localhost",
    user: "postgres",
    port: 5432,
    password: "TomSawier2015",
    database: "DBProva"
})

// Funzione asincrona che prova ad aprire la connessione verso PostgreSQL.
// Usiamo try/catch per intercettare eventuali errori di connessione.
async function getConnected(){
    try{
        // connect() risolve se la connessione va a buon fine, altrimenti lancia errore.
        await connection.connect();
        console.log("Connection succeeded...")
    }catch(error){
        // Stampa l'errore in console per capire cosa non ha funzionato:
        // password errata, database inesistente, server PostgreSQL spento, ecc.
        console.log(error);

        // Rilancia l'errore al chiamante (main.js), cosi puo decidere
        // di non avviare il server se il database non e disponibile.
        throw error;
    }
}

// Esporta sia la connessione sia la funzione di inizializzazione:
// main.js importa questi elementi e coordina l'ordine di avvio.
module.exports = {
    connection,
    getConnected
};

