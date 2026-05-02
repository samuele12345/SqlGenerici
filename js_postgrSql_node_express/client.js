// Nota rapida su cross-origin:
// una chiamata e cross-origin se tra pagina e API cambia almeno uno tra
// protocollo (http/https), host (localhost/127.0.0.1/dominio) o porta (3000/5000).
// Se sono identici, NON e cross-origin.

const form = document.querySelector("form");
const idInput = document.querySelector("#inp-id");
const nameInput = document.querySelector("#inp-ut");
const ageInput = document.querySelector("#inp-eta");

// Base URL delle API.
// - Se apri la pagina da http://localhost:3000, puoi usare anche endpoint relativi.
// - Se apri da Live Server (es. http://127.0.0.1:5500), questa URL evita che il browser
//   mandi la richiesta alla porta sbagliata.
const API_BASE_URL = "http://localhost:3000";

form.addEventListener("submit", async (event) => {
  // Evita il comportamento di default del form (refresh pagina)
  // cosi gestiamo l'invio in JavaScript via fetch.
  event.preventDefault();

  // Legge i valori correnti al momento del submit.
  // Number(...) converte le stringhe in numeri.
  const id = Number(idInput.value.trim());
  const name = nameInput.value.trim();
  const age = Number(ageInput.value.trim());

  // Validazione minima lato client: utile per bloccare subito input palesemente invalidi.
  // La validazione server resta comunque obbligatoria per sicurezza.
  if (!Number.isInteger(id) || !name || !Number.isInteger(age)) {
    alert("Inserisci id ed eta come numeri interi e il nome obbligatorio.");
    return;
  }

  try {
    // Chiamata API verso Express.
    // Concetto di cross-origin:
    // origin = protocollo + host + porta.
    // Esempi:
    // - http://localhost:3000  -> origin A
    // - http://127.0.0.1:5500  -> origin B
    // Anche se sembrano "lo stesso PC", per il browser sono origin diverse.
    // Quando frontend e backend sono su origin diverse, serve CORS lato backend.
    const response = await fetch(`${API_BASE_URL}/postData`, {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify({ id, name, age }),
    });

    // Non usiamo direttamente response.json() perche potrebbe fallire:
    // - se il server risponde con body vuoto
    // - se il server risponde HTML/testo (es. pagina di errore 405)
    // Strategia robusta:
    // 1) leggiamo sempre il body come testo
    // 2) proviamo il parse JSON solo se dichiarato dal Content-Type
    // 3) se il parse fallisce, non blocchiamo il flusso e manteniamo data = null
    const rawBody = await response.text();
    const contentType = response.headers.get("content-type") || "";
    let data = null;

    if (rawBody && contentType.includes("application/json")) {
      try {
        // Converte il testo JSON in oggetto JavaScript (es. per leggere data.message).
        data = JSON.parse(rawBody);
      } catch {
        data = null;
      }
    }

    if (response.ok) {
      alert((data && data.message) || "Registrazione completata.");
      form.reset();
      return;
    }

    // Se il server non ritorna JSON, evitiamo errori tecnici e mostriamo
    // un messaggio leggibile con lo status HTTP.
    alert(
      (data && data.message) ||
        `Errore HTTP ${response.status}: endpoint non disponibile su questa origin.`
    );
  } catch (error) {
    console.error(error);
    alert("Errore di rete o server non raggiungibile.");
  }
});





