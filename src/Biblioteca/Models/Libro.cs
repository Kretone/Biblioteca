namespace Biblioteca.Models
{
    public class Libro
    {
        public int IdLibro { get; set; }
        public string ISBN { get; set; } = "";
        public string Titolo { get; set; } = "";
        public string Autore { get; set; } = "";
        public int CopieDisponibili { get; set; }
        public int CopieTotali { get; set; }
        public int CopieInPrestito { get; set; }
    }
}