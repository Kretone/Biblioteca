namespace Biblioteca.Models
{
    public class Noleggio
    {
        public int IdNoleggio { get; set; }
        public string Cognome { get; set; } = "";
        public string Nome { get; set; } = "";
        public string Titolo { get; set; } = "";
        public DateTime DataNoleggio { get; set; }
        public DateTime DataScadenza { get; set; }
        public DateTime? DataRestituzione { get; set; }

        // Calcolata: in ritardo se non restituito e la scadenza è passata
        public bool InRitardo => DataRestituzione == null && DataScadenza < DateTime.Today;
    }
}
