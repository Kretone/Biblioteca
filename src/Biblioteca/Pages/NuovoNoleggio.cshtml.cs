using Biblioteca.Models;
using Biblioteca.Services;
using Microsoft.AspNetCore.Mvc;
using Microsoft.AspNetCore.Mvc.RazorPages;

namespace Biblioteca.Pages
{
    public class NuovoNoleggioModel : PageModel
    {
        private readonly NoleggiService _noleggi;

        public NuovoNoleggioModel(NoleggiService noleggi)
        {
            _noleggi = noleggi;
        }

        // I testi di ricerca arrivano dal form GET (?CercaUtente=...&CercaLibro=...)
        [BindProperty(SupportsGet = true)]
        public string? CercaUtente { get; set; }

        [BindProperty(SupportsGet = true)]
        public string? CercaLibro { get; set; }

        public List<Utente> Utenti { get; set; } = new();
        public List<Libro> Libri { get; set; } = new();

        public async Task OnGet()
        {
            // Cerca solo se è stato scritto qualcosa
            if (!string.IsNullOrWhiteSpace(CercaUtente))
                Utenti = await _noleggi.CercaUtenti(CercaUtente.Trim());

            if (!string.IsNullOrWhiteSpace(CercaLibro))
                Libri = await _noleggi.CercaLibri(CercaLibro.Trim());
        }

        // idUtente e idLibro arrivano dai radio button. int? perché se non ne scegli uno arriva null
        public async Task<IActionResult> OnPostNoleggia(int? idUtente, int? idLibro)
        {
            if (idUtente == null || idLibro == null)
            {
                TempData["Errore"] = "Seleziona un utente e un libro.";
                // Torno alla pagina con le stesse ricerche (vanno in query string: il @page non ha segnaposti)
                return RedirectToPage(new { CercaUtente, CercaLibro });
            }

            // Le regole di business le controlla il servizio: null = tutto ok, altrimenti il messaggio
            string? errore = await _noleggi.Noleggia(idUtente.Value, idLibro.Value);
            if (errore != null)
            {
                TempData["Errore"] = errore;      // il noleggio NON è stato salvato
                return RedirectToPage(new { CercaUtente, CercaLibro });
            }

            TempData["Messaggio"] = "Noleggio registrato. Scadenza tra 30 giorni.";
            return RedirectToPage();              // pagina pulita per il prossimo noleggio
        }
    }
}