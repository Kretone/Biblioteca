using Biblioteca.Models;
using Bilioteca.Services;
using Dapper;
using Microsoft.Data.SqlClient;

namespace Biblioteca.Services
{
    public class NoleggiService
    {
        private readonly DbService _db;

        public NoleggiService(DbService db)
        {
            _db = db;
        }
        //// Catalogo con le copie libere calcolate: CopieDisponibili = CopieTotali - COUNT(n.IdNoleggio) con LEFT JOIN
        //public async Task<List<Libro>> GetCatalogo()
        //{
        //    var conn = await _db.GetConnection();
        //    var libri = await conn.QueryAsync<Libro>(@"
        //        SELECT l.IdLibro, l.Titolo, l.Autore, l.CopieTotali,
        //               l.CopieTotali - COUNT(n.IdNoleggio) AS CopieDisponibili
        //        FROM dbo.Libri l
        //        LEFT JOIN dbo.Noleggi n
        //               ON n.IdLibro = l.IdLibro AND n.DataRestituzione IS NULL
        //        GROUP BY l.IdLibro, l.Titolo, l.Autore, l.CopieTotali
        //        ORDER BY l.Titolo");
        //    return libri.ToList();
        //}

        // Noleggia un libro. Restituisce null se è andato tutto bene, altrimenti il messaggio di errore
        public async Task<string?> Noleggia(int idUtente, int idLibro)
        {
            var conn = await _db.GetConnection();

            bool? attivo = await conn.QueryFirstOrDefaultAsync<bool?>(
                "SELECT Attivo FROM dbo.Utenti WHERE IdUtente = @idUtente",
                new { idUtente });
            if (attivo == null) return "Utente inesistente.";
            if (attivo == false) return "Utente non attivo.";

            // Da qui in poi: tutto in una transazione
            using var tx = conn.BeginTransaction();

            // WITH (UPDLOCK): blocca la riga di questo libro fino alla fine della transazione.
            int? copieTotali = await conn.QueryFirstOrDefaultAsync<int?>(
                "SELECT CopieTotali FROM dbo.Libri WITH (UPDLOCK) WHERE IdLibro = @idLibro",
                new { idLibro }, transaction: tx);
            if (copieTotali == null) return "Libro inesistente.";

            int fuori = await conn.QuerySingleAsync<int>(@"
            SELECT COUNT(*) FROM dbo.Noleggi
            WHERE IdLibro = @idLibro AND DataRestituzione IS NULL",
                new { idLibro }, transaction: tx);
            if (fuori >= copieTotali) return "Nessuna copia disponibile.";

            try
            {
                await conn.ExecuteAsync(@"
            INSERT INTO dbo.Noleggi (IdUtente, IdLibro)
            VALUES (@idUtente, @idLibro)",
                    new { idUtente, idLibro }, transaction: tx);
            }
            catch (SqlException ex) when (ex.Number == 2601)
            {
                return "Hai già questo libro in prestito.";
            }

            tx.Commit();
            return null;
        }
        // Cerca per nome, cognome o codice tessera
        public async Task<List<Utente>> CercaUtenti(string testo)
        {
            var conn = await _db.GetConnection();
            var utenti = await conn.QueryAsync<Utente>(@"
        SELECT IdUtente, CodiceTessera, Nome, Cognome, Attivo
        FROM dbo.Utenti
        WHERE Nome LIKE @testo OR Cognome LIKE @testo OR CodiceTessera LIKE @testo
        ORDER BY Cognome, Nome",
                new { testo = "%" + testo + "%" }); 
            return utenti.ToList();
        }

        // Cerca per titolo, autore o ISBN, con le copie libere
        public async Task<List<Libro>> CercaLibri(string testo)
        {
            var conn = await _db.GetConnection();
            var libri = await conn.QueryAsync<Libro>(@"
        SELECT l.IdLibro, l.ISBN, l.Titolo, l.Autore,
               l.CopieTotali - COUNT(n.IdNoleggio) AS CopieDisponibili
        FROM dbo.Libri l
        LEFT JOIN dbo.Noleggi n
               ON n.IdLibro = l.IdLibro AND n.DataRestituzione IS NULL
        WHERE l.Titolo LIKE @testo OR l.Autore LIKE @testo OR l.ISBN LIKE @testo
        GROUP BY l.IdLibro, l.ISBN, l.Titolo, l.Autore, l.CopieTotali
        ORDER BY l.Titolo",
                new { testo = "%" + testo + "%" });
            return libri.ToList();
        }
        // Tutti i libri con copie totali, in prestito e disponibili
        public async Task<List<Libro>> GetDisponibilita()
        {
            var conn = await _db.GetConnection();
            var libri = await conn.QueryAsync<Libro>(@"
        SELECT l.IdLibro, l.ISBN, l.Titolo, l.Autore, l.CopieTotali,
               COUNT(n.IdNoleggio) AS CopieInPrestito,
               l.CopieTotali - COUNT(n.IdNoleggio) AS CopieDisponibili
        FROM dbo.Libri l
        LEFT JOIN dbo.Noleggi n
               ON n.IdLibro = l.IdLibro
              AND n.DataRestituzione IS NULL
        GROUP BY l.IdLibro, l.ISBN, l.Titolo, l.Autore, l.CopieTotali
        ORDER BY l.Titolo");
            return libri.ToList();
        }
        // Noleggi non ancora restituiti
        public async Task<List<Noleggio>> GetInCorso()
        {
            var conn = await _db.GetConnection();
            var noleggi = await conn.QueryAsync<Noleggio>(@"
            SELECT n.IdNoleggio, u.Cognome, u.Nome, l.Titolo,
                n.DataNoleggio, n.DataScadenza, n.DataRestituzione
            FROM dbo.Noleggi n
            JOIN dbo.Utenti u ON u.IdUtente = n.IdUtente
            JOIN dbo.Libri  l ON l.IdLibro  = n.IdLibro
            WHERE n.DataRestituzione IS NULL
            ORDER BY n.DataScadenza");
            return noleggi.ToList();
        }

        // Restituzione: salva la data di oggi. true se fatta, false se il noleggio non esiste o era già chiuso
        public async Task<bool> Restituisci(int idNoleggio)
        {
            var conn = await _db.GetConnection();
            int righe = await conn.ExecuteAsync(@"
        UPDATE dbo.Noleggi
        SET DataRestituzione = CAST(GETDATE() AS DATE)
        WHERE IdNoleggio = @idNoleggio
        AND DataRestituzione IS NULL",
                new { idNoleggio });
            return righe > 0;
        }
    }
}
