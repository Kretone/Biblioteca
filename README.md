# README

## Versioni
Visual Studio versione 18.8.0, versione .NET SDK 10.0.302, versione SQL Server 17.0.4025
## Creazione database
Eseguire prima 01_init_biblioteca.sql e poi 02_noleggi.sql su SQL Server Management Studio.
## Configurazione della stringa di connessione
La stringa di connessione va aggiunta in appsettings.json, deve essere quella per il LocalDB con il nome del Database equivalente a quello usato su SSMS (In questo caso Biblioteca)"Server=(localdb)\\MSSQLLocalDB;Database=Biblioteca;Trusted_Connection=True;TrustServerCertificate=True"
## Comandi per avviare l'applicazione
Per avviare l'applicazione basta premere il tasto esegui su Visual Studio o F5
## Breve guida di prova
Per verificare le regole funzionali si può iniziare un nuovo noleggio cercando un utente valido come Mario Rossi e un libro come La Solitudine dei Numeri Primi (che per comodità delle altre RF ha una sola copia). Se il noleggio va a buon fine, si può premere il tasto Home e poi selezionare la pagina Noleggi in Corso per poter restituire il libro appena noleggiato, da qui si possono anche vedere i noleggi in corso. Infine si può tornare sulla Home e cliccare su Libri Disponibili per vedere un elenco dei libri disponibili, filtrabili per copie totali, in prestito e disponibili.
## Test
Nessun test fatto.
## Dettagli
Altri dettagli sul funzionamento possono essere trovati nel file analisi.pdf.