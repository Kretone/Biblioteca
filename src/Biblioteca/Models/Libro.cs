namespace Biblioteca.Models
{
    public class LibroRicerca
    {
        public int IdLibro { get; set; }
        public string ISBN { get; set; } = "";
        public string Titolo { get; set; } = "";
        public string Autore { get; set; } = "";
        public int CopieDisponibili { get; set; }
    }
}
