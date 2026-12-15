using Biblioteca.Models;
using Biblioteca.Services;
using Microsoft.AspNetCore.Mvc;
using Microsoft.AspNetCore.Mvc.RazorPages;

namespace Biblioteca.Pages
{
    public class DisponibiliModel : PageModel
    {
        private readonly NoleggiService _noleggi;

        public DisponibiliModel(NoleggiService noleggi)
        {
            _noleggi = noleggi;
        }

        [BindProperty(SupportsGet = true)]
        public string? Filtro { get; set; }

        public List<Libro> Libri { get; set; } = new();

        public async Task OnGet()
        {
            Libri = await _noleggi.GetDisponibilita();

            if (Filtro == "disponibili")
                Libri = Libri.Where(l => l.CopieDisponibili > 0).ToList();
            else if (Filtro == "prestito")
                Libri = Libri.Where(l => l.CopieInPrestito > 0).ToList();
        }
    }
}