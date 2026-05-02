// ============================================================
// File: prove.js
// Descrizione: Versione sperimentale/bozza del client frontend.
//              NON è il file attivo nell'app (quello attivo è client.js).
//              Contiene diversi errori intenzionali/non corretti utili
//              come esercizio di debug:
//              - selector senza '#' (querySelector senza hash)
//              - URL con 'https' invece di 'http' per localhost
//              - variabile 'data' dichiarata come const ma riassegnata
//              - uso di result.parse() invece di JSON.parse(rawBody)
//              - body JSON che usa { id, name, age } ma le variabili
//                locali si chiamano ut/eta (incongruenza di naming)
// Scopo: confrontare con client.js per capire cosa è stato corretto
//        nella versione finale.
// ============================================================

const form = document.querySelector("form");
const idInp = document.querySelector("inp-id");
const utInp = document.querySelector("inp-ut");
const etaInp = document.querySelector("inp-eta");

const BASE_API_KEY = "https://localhost:3000"

form.addEventListener("submit", async (e) =>{

    e.preventDefault();

    const id = Number(idInp.value.trim())
    const ut = utInp.value.trim()
    const eta = Number(etaInp.value.trim())

    if(!Number.isInteger(id) || !ut || !Number.isInteger(eta)){
        alert("bla bla")
        return
    }

    try{
        const result = await fetch(`${BASE_API_KEY}/postData`, {
            method: "POST",
            headers: {"Content-Type": "application/json"},
            body: JSON.stringify({id, name, age})
        });

        const rowBody = await result.text();
        const contentType = result.headers.get("content-type") || "";
        const data = null;

        if(rowBody || contentType.includes("application/json")){
            try{
                data = result.parse();
            }catch{
                data = null;
            }
        }
        
        if(result.ok){
            alert((data && data.message) || "Reistrazione completata");
            form.reset();
            return 
        }

        alert((data && data.message) || `Errore: ${result.status}`)

    }catch(error){
        console.log("Errore di rete o server")
        alert("Errore nel server o di connessione");
    }
})