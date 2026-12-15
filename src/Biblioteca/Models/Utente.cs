namespace Biblioteca.Models
{
    public class Utente
    {
        public int IdUtente { get; set; }
        public string CodiceTessera { get; set; } = "";
        public string Nome { get; set; } = "";
        public string Cognome { get; set; } = "";
        public bool Attivo { get; set; }
    }

}