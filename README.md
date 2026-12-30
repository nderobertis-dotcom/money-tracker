# Money Tracker

PWA personale per tracciare entrate e uscite. Supabase + GitHub Pages.

## Setup

Installato sul progetto Supabase `nico-personale` (ref `ctmqvddvepybqnwpbszl`).
Schema già applicato e `index.html` già configurato con URL e chiave pubblica.

1. Accesso con l'utente già presente nel progetto. Se non ricordi la password:
   **Authentication → Users → … → Send password recovery**.
2. **Authentication → Sign In / Providers**: disattiva *Allow new users to sign up*.
3. Pubblica la cartella su **GitHub Pages** (repository privato o pubblico: la chiave nel codice è pubblica per design, i dati sono protetti dalla RLS).
4. Sul telefono apri il sito e aggiungilo alla schermata Home (Safari: Condividi → Aggiungi alla schermata Home).

`schema.sql` resta come riferimento per reinstallare da zero su un altro progetto.

Al primo accesso vengono creati 3 conti (Contanti, Conto corrente, Carta) e un set di categorie. Imposta subito il **saldo iniziale** di ogni conto nella scheda Conti.

## Uso quotidiano

Scrivi l'importo, tocca la voce, poi scegli il conto ("Come hai pagato?" / "Come hai incassato?").
"Annulla" nel messaggio in basso per correggere subito. Data e nota sono sotto "Data e nota" solo quando servono.
Tocca un movimento per cambiarne importo, voce, conto, data o nota.

## Riepilogo

Tre periodi: **Mese**, **Anno**, **Totale**. Entrate, uscite, risparmio; patrimonio a inizio e fine periodo per conto;
totali per voce di uscita e di entrata; andamento.

## Carburante e consumi

Toccando una voce di carburante (Carburante, Benzina, Gasolio, GPL, Metano…) l'app chiede **prezzo al litro** e **chilometri** sul contachilometri, prima del conto.
"Salta" registra solo l'importo; i dati si completano dopo toccando il movimento.
Nel **Riepilogo** la scheda **Consumi auto** mostra km/l, litri ogni 100 km, costo al km, litri, prezzo medio e le ultime tratte.
Ogni tratta va dal rifornimento precedente a quello attuale e usa i litri di quest'ultimo: esatto facendo sempre il pieno.

## Conti aperti

In **Conti → Conti aperti**: registri dare/avere con altre persone, separati dai conti e fuori dal patrimonio.
Ogni voce ha descrizione, importo (+ aumenta quello che ti devono, − lo riduce) e data facoltativa; il saldo si aggiorna da solo,
e accanto a ogni voce c'è il saldo progressivo. Le tabelle sono in fondo a `schema.sql`; i dati non stanno nel repository.

## Bollette

Scheda **Bollette**: descrizione, importo, scadenza, voce di spesa e allegato (foto o PDF, max 10 MB).
Gli allegati stanno nell'archivio privato `bollette` di Supabase: ognuno vede solo i propri, e si aprono con un link valido 5 minuti.
**Salva e paga** chiede il conto e registra l'uscita in automatico.
A ogni bolletta si può allegare anche la **ricevuta di pagamento**: dopo il pagamento il messaggio propone "Allega ricevuta", e tra le pagate quelle senza ricevuta sono indicate.
Modificando una bolletta già pagata, il movimento collegato si aggiorna (importo, voce, descrizione). Il numero rosso sulla scheda indica le bollette scadute o in scadenza entro 7 giorni.

## Conti e voci

Si aggiungono e modificano da **Conti** e da **Impostazioni**, o con "＋ Nuova voce" nella schermata Aggiungi.
Si eliminano solo se mai usati (movimenti, ricorrenti, bollette): il blocco è anche nel database. Quelli usati si archiviano.
Di una voce già usata non si possono cambiare nome e tipo.

## Limiti noti (v1)

- Serve la connessione per salvare (niente coda offline).
- Nessun collegamento alla banca: tutto manuale, per scelta.
- Piano gratuito Supabase: i progetti inattivi per 7 giorni vengono messi in pausa. Se lo usi ogni giorno non succede.
