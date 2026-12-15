using Biblioteca.Models;
using Biblioteca.Services;
using Microsoft.AspNetCore.Mvc;
using Microsoft.AspNetCore.Mvc.RazorPages;

namespace Biblioteca.Pages
{
    public class InCorsoModel : PageModel
    {
        private readonly NoleggiService _noleggi;

        public InCorsoModel(NoleggiService noleggi)
        {
            _noleggi = noleggi;
        }

        public List<Noleggio> Noleggi { get; set; } = new();

        public async Task OnGet()
        {
            Noleggi = await _noleggi.GetInCorso();
        }

        // idNoleggio arriva dal campo hidden del form di ogni riga
        public async Task<IActionResult> OnPostRestituisci(int idNoleggio)
        {
            if (await _noleggi.Restituisci(idNoleggio))
                TempData["Messaggio"] = "Libro restituito.";
            else
                TempData["Errore"] = "Noleggio già restituito o inesistente.";

            // PRG: dopo il POST ricarico la pagina con un GET
            return RedirectToPage();
        }
    }
}
