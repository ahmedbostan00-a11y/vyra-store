# VYRA — Fashion in Motion

Starter e-commerce React + Vite + Supabase. Il database Supabase `vyra-store` è già stato creato e la migrazione iniziale è stata applicata.

## Avvio su Windows
1. Installa Node.js 20+ e VS Code.
2. Estrai lo ZIP e apri la cartella in VS Code.
3. Nel terminale esegui `npm install`.
4. Copia `.env.example` in `.env` (URL e publishable key sono già impostati per il progetto VYRA).
5. Eegui `npm run dev` e apri l'indirizzo locale indicato da Vite.

## Supabase già collegato
- Progetto: `vyra-store`
- Project ref: `yqlmliytffulvrybvexw`
- Regione: `eu-central-1` (Europa)
- URL: `https://yqlmliytffulvrybvexw.supabase.co`
- Tabelle create: `profiles`, `products`, `orders`; Row Level Security attiva.

La chiave `sb_publishable_...` è una chiave pubblica destinata al frontend; non inserire mai una secret/service-role key nel browser o nel repository.

## Creare l'account amministratore
1. Apri Supabase Dashboard: https://supabase.com/dashboard/project/yqlmliytffulvrybvexw
2. Vai in Authentication → Users → Add user e crea un utente con la tua email e una password robusta.
3. Dopo la creazione, apri SQL Editor ed esegui, sostituendo l'indirizzo con la stessa email:

```sql
update public.profiles
set role = 'admin'
where email = 'LA_TUA_EMAIL';
```

4. Apri il negozio e premi ADMIN per accedere con email e password.

Non esiste ancora un account admin preimpostato e non viene usata una password condivisa.

## Funzioni presenti
- Vetrina responsive, categorie, ricerca e schede prodotto.
- Carrello con scelta taglia e modulo dati spedizione.
- Area admin con login Supabase, dashboard e grafico.
- Gestione prodotti, ordini e stato ordine.
- Elenco clienti derivato dagli ordini.
- Esportazione ordini in CSV apribile con Excel.

## Prima di vendere davvero
Questa è una base di sviluppo con checkout dimostrativo, non ancora un negozio pronto per pagamenti reali.
- Integrare Stripe o un provider di pagamento: questa versione non incassa pagamenti.
- Spostare la creazione ordini su un backend/Edge Function con validazione e prezzi ricalcolati lato server; l'inserimento anonimo attuale è solo dimostrativo e non è adatto alla produzione.
- Implementare protezioni anti-spam, disponibilità e decremento stock atomico.
- Completare registrazione/login clienti e pagina privata “I miei ordini”.
- Configurare email di conferma, spedizioni, tracking, resi e upload immagini protetto per admin.
- Verificare tutte le policy RLS, privacy, cookie, termini, recesso, IVA e obblighi e-commerce italiani/UE.
- Pubblicare su hosting HTTPS con dominio e backup.

Non condividere esportazioni CSV contenenti dati personali se non necessario. Le immagini demo e i prodotti di esempio vanno sostituiti con contenuti propri o autorizzati.
