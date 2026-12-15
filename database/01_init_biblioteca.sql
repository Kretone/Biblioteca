/* =====================================================================
   Esame - Sviluppo backend in C#
   Gestione noleggi biblioteca: script di inizializzazione del database

   Crea il database [Biblioteca], le tabelle dbo.Utenti e dbo.Libri e le
   popola con i dati forniti. Lo script si puo' rieseguire: ricrea le
   tabelle da zero.

   ATTENZIONE: se esiste gia' una tabella dbo.Noleggi (creata dal candidato)
   viene eliminata, perche' referenzia Utenti e Libri.

   Esecuzione: SSMS, Azure Data Studio oppure
     sqlcmd -S <server> -E -i init_biblioteca.sql
   Lo script usa il separatore di batch GO: gli strumenti che non lo
   riconoscono danno l'errore "Could not find stored procedure 'GO'".
   ===================================================================== */

SET NOCOUNT ON;
GO

IF DB_ID(N'Biblioteca') IS NULL
    CREATE DATABASE Biblioteca;
GO

USE Biblioteca;
GO

DROP TABLE IF EXISTS dbo.Noleggi;
DROP TABLE IF EXISTS dbo.Utenti;
DROP TABLE IF EXISTS dbo.Libri;
GO

CREATE TABLE dbo.Utenti (
    IdUtente        INT           NOT NULL,
    CodiceTessera   CHAR(10)      NOT NULL,
    Nome            NVARCHAR(50)  NOT NULL,
    Cognome         NVARCHAR(50)  NOT NULL,
    Email           NVARCHAR(100) NULL,
    Telefono        VARCHAR(20)   NULL,
    DataIscrizione  DATE          NOT NULL,
    Attivo          BIT           NOT NULL CONSTRAINT DF_Utenti_Attivo DEFAULT (1),
    CONSTRAINT PK_Utenti PRIMARY KEY (IdUtente),
    CONSTRAINT UQ_Utenti_CodiceTessera UNIQUE (CodiceTessera)
);

CREATE INDEX IX_Utenti_Cognome_Nome ON dbo.Utenti (Cognome, Nome);
GO

CREATE TABLE dbo.Libri (
    IdLibro            INT            NOT NULL,
    ISBN               CHAR(13)       NOT NULL,
    Titolo             NVARCHAR(200)  NOT NULL,
    Autore             NVARCHAR(150)  NOT NULL,
    Editore            NVARCHAR(100)  NOT NULL,
    AnnoPubblicazione  SMALLINT       NOT NULL,
    Genere             NVARCHAR(50)   NOT NULL,
    CopieTotali        INT            NOT NULL,
    CONSTRAINT PK_Libri PRIMARY KEY (IdLibro),
    CONSTRAINT UQ_Libri_ISBN UNIQUE (ISBN),
    CONSTRAINT CK_Libri_CopieTotali CHECK (CopieTotali >= 1)
);

CREATE INDEX IX_Libri_Titolo ON dbo.Libri (Titolo);
CREATE INDEX IX_Libri_Autore ON dbo.Libri (Autore);
GO

BEGIN TRANSACTION;


-- Utenti (60 righe)
INSERT INTO dbo.Utenti (IdUtente, CodiceTessera, Nome, Cognome, Email, Telefono, DataIscrizione, Attivo) VALUES
    (1, N'TES0000001', N'Mario', N'Rossi', N'mario.rossi@example.com', N'3331234567', '2023-02-14', 1),
    (2, N'TES0000002', N'Giulia', N'Bianchi', N'giulia.bianchi@example.com', N'0432112233', '2024-09-01', 1),
    (3, N'TES0000003', N'Luca', N'Verdi', N'luca.verdi@example.com', N'3663923321', '2021-05-20', 0),
    (4, N'TES0000004', N'Chiara', N'Moretti', N'chiara.moretti@example.com', N'3399869879', '2022-12-12', 1),
    (5, N'TES0000005', N'Noemi', N'Esposito', N'noemi.esposito@example.com', N'3075364556', '2026-05-14', 1),
    (6, N'TES0000006', N'Marco', N'Barbieri', N'marco.barbieri@example.com', N'3729405576', '2019-01-07', 1),
    (7, N'TES0000007', N'Monica', N'Lombardo', N'monica.lombardo@example.com', N'3468819736', '2023-09-06', 1),
    (8, N'TES0000008', N'Pietro', N'Longo', N'pietro.longo@example.com', N'3978809320', '2025-11-26', 1),
    (9, N'TES0000009', N'Andrea', N'D''Angelo', N'andrea.dangelo@example.com', N'3993563272', '2020-07-26', 1),
    (10, N'TES0000010', N'Chiara', N'Martini', N'chiara.martini@example.com', N'0486488766', '2020-04-09', 1),
    (11, N'TES0000011', N'Laura', N'Rossi', N'laura.rossi@example.com', N'0787534778', '2026-08-07', 1),
    (12, N'TES0000012', N'Ilaria', N'Lombardo', N'ilaria.lombardo@example.com', N'3951817560', '2021-04-03', 1),
    (13, N'TES0000013', N'Andrea', N'Galli', N'andrea.galli@example.com', N'0472671475', '2019-01-31', 1),
    (14, N'TES0000014', N'Fabio', N'Marino', N'fabio.marino@example.com', N'3480635817', '2018-01-01', 1),
    (15, N'TES0000015', N'Daniele', N'Esposito', N'daniele.esposito@example.com', N'3908452059', '2024-06-10', 1),
    (16, N'TES0000016', N'Beatrice', N'Ricci', N'beatrice.ricci@example.com', N'3984162294', '2023-09-11', 1),
    (17, N'TES0000017', N'Elena', N'Martinelli', N'elena.martinelli@example.com', N'3610550087', '2021-09-04', 1),
    (18, N'TES0000018', N'Enrico', N'Moretti', N'enrico.moretti@example.com', N'3992298369', '2021-10-09', 1),
    (19, N'TES0000019', N'Simone', N'Ferrari', N'simone.ferrari@example.com', N'3839705232', '2025-04-05', 1),
    (20, N'TES0000020', N'Luca', N'Vitale', N'luca.vitale@example.com', N'3792820102', '2026-06-19', 1),
    (21, N'TES0000021', N'Tommaso', N'Bianchi', N'tommaso.bianchi@example.com', N'0222646861', '2022-04-19', 1),
    (22, N'TES0000022', N'Giorgio', N'Bruno', N'giorgio.bruno@example.com', N'3472587718', '2023-11-20', 1),
    (23, N'TES0000023', N'Andrea', N'Conti', N'andrea.conti@example.com', N'3568205258', '2025-09-15', 1),
    (24, N'TES0000024', N'Daniele', N'Conti', N'daniele.conti@example.com', N'0939494821', '2026-10-07', 1),
    (25, N'TES0000025', N'Ilaria', N'Greco', N'ilaria.greco@example.com', N'3761612490', '2021-12-30', 1),
    (26, N'TES0000026', N'Valentina', N'Romano', N'valentina.romano@example.com', N'3452441064', '2022-08-25', 1),
    (27, N'TES0000027', N'Francesca', N'Romano', N'francesca.romano@example.com', N'3895579906', '2021-07-18', 1),
    (28, N'TES0000028', N'Pietro', N'Martini', N'pietro.martini@example.com', N'3584645060', '2021-02-26', 1),
    (29, N'TES0000029', N'Paolo', N'Colombo', N'paolo.colombo@example.com', N'0085380129', '2019-05-18', 1),
    (30, N'TES0000030', N'Alessandro', N'Martinelli', N'alessandro.martinelli@example.com', N'0406925666', '2020-09-07', 1),
    (31, N'TES0000031', N'Simone', N'Ricci', N'simone.ricci@example.com', N'3652863037', '2026-01-16', 1),
    (32, N'TES0000032', N'Serena', N'Rinaldi', N'serena.rinaldi@example.com', N'3004876452', '2025-01-11', 1),
    (33, N'TES0000033', N'Valentina', N'Lombardo', N'valentina.lombardo@example.com', N'0458500370', '2020-06-27', 1),
    (34, N'TES0000034', N'Elena', N'Rinaldi', N'elena.rinaldi@example.com', N'3845355778', '2023-04-26', 1),
    (35, N'TES0000035', N'Monica', N'Lombardi', N'monica.lombardi@example.com', N'3705860214', '2022-03-07', 1),
    (36, N'TES0000036', N'Stefano', N'Ricci', N'stefano.ricci@example.com', N'3486257029', '2018-03-17', 1),
    (37, N'TES0000037', N'Gabriele', N'Verdi', N'gabriele.verdi@example.com', N'0281126584', '2021-06-25', 0),
    (38, N'TES0000038', N'Monica', N'Gallo', N'monica.gallo@example.com', N'0452630976', '2021-12-27', 1),
    (39, N'TES0000039', N'Daniele', N'Greco', N'daniele.greco@example.com', N'3296111242', '2021-07-12', 1),
    (40, N'TES0000040', N'Matteo', N'Bianchi', N'matteo.bianchi@example.com', N'0051543829', '2024-11-03', 1),
    (41, N'TES0000041', N'Andrea', N'Moretti', N'andrea.moretti@example.com', N'0164941577', '2019-05-11', 1),
    (42, N'TES0000042', N'Federica', N'Fontana', N'federica.fontana@example.com', N'0511174432', '2021-08-24', 1),
    (43, N'TES0000043', N'Serena', N'Barbieri', N'serena.barbieri@example.com', N'0765237355', '2022-08-06', 1),
    (44, N'TES0000044', N'Monica', N'Mariani', N'monica.mariani@example.com', N'0264515474', '2019-08-19', 1),
    (45, N'TES0000045', N'Laura', N'De Luca', N'laura.deluca@example.com', N'3262385734', '2026-08-30', 1),
    (46, N'TES0000046', N'Paolo', N'Serra', N'paolo.serra@example.com', N'3856517883', '2022-10-05', 1),
    (47, N'TES0000047', N'Silvia', N'Russo', N'silvia.russo@example.com', N'3484259967', '2023-06-02', 1),
    (48, N'TES0000048', N'Luca', N'De Luca', N'luca.deluca@example.com', N'3503784951', '2024-03-26', 1),
    (49, N'TES0000049', N'Daniele', N'Rossi', N'daniele.rossi@example.com', N'3739241968', '2025-08-21', 1),
    (50, N'TES0000050', N'Alessandro', N'Romano', N'alessandro.romano@example.com', N'3288375555', '2024-10-20', 1),
    (51, N'TES0000051', N'Beatrice', N'Moretti', N'beatrice.moretti@example.com', N'3152184090', '2023-07-01', 1),
    (52, N'TES0000052', N'Tommaso', N'Santoro', N'tommaso.santoro@example.com', N'3548643906', '2018-09-22', 1),
    (53, N'TES0000053', N'Lorenzo', N'Vitale', N'lorenzo.vitale@example.com', N'3918895755', '2022-01-14', 1),
    (54, N'TES0000054', N'Serena', N'Bruno', N'serena.bruno@example.com', N'0861930733', '2022-10-24', 1),
    (55, N'TES0000055', N'Camilla', N'Ricci', N'camilla.ricci@example.com', N'3728556898', '2020-02-14', 1),
    (56, N'TES0000056', N'Serena', N'Marino', N'serena.marino@example.com', N'3536656665', '2025-05-14', 1),
    (57, N'TES0000057', N'Luca', N'Giordano', N'luca.giordano@example.com', N'3248527220', '2026-06-05', 1),
    (58, N'TES0000058', N'Elena', N'Caruso', N'elena.caruso@example.com', N'0043858176', '2019-09-27', 1),
    (59, N'TES0000059', N'Elena', N'Gentile', N'elena.gentile@example.com', N'3812056734', '2019-01-23', 1),
    (60, N'TES0000060', N'Stefano', N'Barbieri', N'stefano.barbieri@example.com', N'3166323373', '2022-03-06', 1);

-- Libri (80 righe)
INSERT INTO dbo.Libri (IdLibro, ISBN, Titolo, Autore, Editore, AnnoPubblicazione, Genere, CopieTotali) VALUES
    (1, N'9788804668237', N'Il nome della rosa', N'Umberto Eco', N'Mondadori', 1980, N'Romanzo storico', 3),
    (2, N'9788806219352', N'Se questo è un uomo', N'Primo Levi', N'Einaudi', 1947, N'Memorialistica', 2),
    (3, N'9788845292613', N'Il signore degli anelli; edizione integrale', N'J.R.R. Tolkien', N'Bompiani', 1954, N'Fantasy', 1),
    (4, N'9788866753476', N'I promessi sposi', N'Alessandro Manzoni', N'Garzanti', 1840, N'Classico', 4),
    (5, N'9788889713310', N'Il Gattopardo', N'Giuseppe Tomasi di Lampedusa', N'Feltrinelli', 1958, N'Romanzo storico', 3),
    (6, N'9788859212362', N'La coscienza di Zeno', N'Italo Svevo', N'Mondadori', 1923, N'Classico', 1),
    (7, N'9788860824455', N'Il barone rampante', N'Italo Calvino', N'Mondadori', 1957, N'Narrativa', 2),
    (8, N'9788878745728', N'Le città invisibili', N'Italo Calvino', N'Mondadori', 1972, N'Narrativa', 1),
    (9, N'9788828357698', N'Se una notte d''inverno un viaggiatore', N'Italo Calvino', N'Mondadori', 1979, N'Narrativa', 2),
    (10, N'9788808541772', N'Il fu Mattia Pascal', N'Luigi Pirandello', N'Feltrinelli', 1904, N'Classico', 1),
    (11, N'9788888144016', N'Uno, nessuno e centomila', N'Luigi Pirandello', N'Feltrinelli', 1926, N'Classico', 2),
    (12, N'9788818791693', N'La luna e i falò', N'Cesare Pavese', N'Einaudi', 1950, N'Narrativa', 5),
    (13, N'9788897802525', N'Il giorno della civetta', N'Leonardo Sciascia', N'Adelphi', 1961, N'Giallo', 1),
    (14, N'9788861284005', N'Il deserto dei Tartari', N'Dino Buzzati', N'Mondadori', 1940, N'Narrativa', 3),
    (15, N'9788819815244', N'Lessico famigliare', N'Natalia Ginzburg', N'Einaudi', 1963, N'Memorialistica', 5),
    (16, N'9788835736387', N'L''amica geniale', N'Elena Ferrante', N'E/O', 2011, N'Narrativa', 4),
    (17, N'9788856073928', N'La storia', N'Elsa Morante', N'Einaudi', 1974, N'Romanzo storico', 2),
    (18, N'9788819796789', N'Il sistema periodico', N'Primo Levi', N'Einaudi', 1975, N'Racconti', 1),
    (19, N'9788836087242', N'Cristo si è fermato a Eboli', N'Carlo Levi', N'Einaudi', 1945, N'Memorialistica', 1),
    (20, N'9788885469051', N'Il visconte dimezzato', N'Italo Calvino', N'Mondadori', 1952, N'Narrativa', 2),
    (21, N'9788882819538', N'Va'' dove ti porta il cuore', N'Susanna Tamaro', N'Baldini & Castoldi', 1994, N'Narrativa', 2),
    (22, N'9788882761165', N'Io non ho paura', N'Niccolò Ammaniti', N'Einaudi', 2001, N'Narrativa', 2),
    (23, N'9788803304280', N'La solitudine dei numeri primi', N'Paolo Giordano', N'Mondadori', 2008, N'Narrativa', 1),
    (24, N'9788851420383', N'Gomorra', N'Roberto Saviano', N'Mondadori', 2006, N'Saggistica', 1),
    (25, N'9788878057807', N'Il cane di terracotta', N'Andrea Camilleri', N'Sellerio', 1996, N'Giallo', 5),
    (26, N'9788837041212', N'La forma dell''acqua', N'Andrea Camilleri', N'Sellerio', 1994, N'Giallo', 1),
    (27, N'9788804907411', N'Seta', N'Alessandro Baricco', N'Feltrinelli', 1996, N'Narrativa', 4),
    (28, N'9788882889838', N'Novecento', N'Alessandro Baricco', N'Feltrinelli', 1994, N'Teatro', 2),
    (29, N'9788808538673', N'Sostiene Pereira', N'Antonio Tabucchi', N'Feltrinelli', 1994, N'Narrativa', 1),
    (30, N'9788800668170', N'Il partigiano Johnny', N'Beppe Fenoglio', N'Einaudi', 1968, N'Romanzo storico', 3),
    (31, N'9788822328380', N'1984', N'George Orwell', N'Mondadori', 1949, N'Distopico', 3),
    (32, N'9788864271057', N'La fattoria degli animali', N'George Orwell', N'Mondadori', 1945, N'Narrativa', 1),
    (33, N'9788829837250', N'Il buio oltre la siepe', N'Harper Lee', N'Feltrinelli', 1960, N'Narrativa', 1),
    (34, N'9788881206179', N'Orgoglio e pregiudizio', N'Jane Austen', N'Einaudi', 1813, N'Classico', 2),
    (35, N'9788895851907', N'Delitto e castigo', N'Fëdor Dostoevskij', N'Einaudi', 1866, N'Classico', 3),
    (36, N'9788831634991', N'Guerra e pace', N'Lev Tolstoj', N'Mondadori', 1869, N'Classico', 3),
    (37, N'9788892480056', N'Anna Karenina', N'Lev Tolstoj', N'Einaudi', 1877, N'Classico', 4),
    (38, N'9788827913727', N'Madame Bovary', N'Gustave Flaubert', N'Garzanti', 1857, N'Classico', 2),
    (39, N'9788887112092', N'Il grande Gatsby', N'F. Scott Fitzgerald', N'Feltrinelli', 1925, N'Narrativa', 2),
    (40, N'9788826407944', N'Cent''anni di solitudine', N'Gabriel García Márquez', N'Mondadori', 1967, N'Narrativa', 4),
    (41, N'9788860791139', N'Il piccolo principe', N'Antoine de Saint-Exupéry', N'Bompiani', 1943, N'Ragazzi', 3),
    (42, N'9788871647746', N'Harry Potter e la pietra filosofale', N'J.K. Rowling', N'Salani', 1997, N'Fantasy', 1),
    (43, N'9788896745212', N'Lo Hobbit', N'J.R.R. Tolkien', N'Bompiani', 1937, N'Fantasy', 2),
    (44, N'9788803346358', N'Dune', N'Frank Herbert', N'Fanucci', 1965, N'Fantascienza', 1),
    (45, N'9788813629588', N'Fahrenheit 451', N'Ray Bradbury', N'Mondadori', 1953, N'Distopico', 2),
    (46, N'9788898488643', N'Il mondo nuovo', N'Aldous Huxley', N'Mondadori', 1932, N'Distopico', 1),
    (47, N'9788873284093', N'Assassinio sull''Orient Express', N'Agatha Christie', N'Mondadori', 1934, N'Giallo', 3),
    (48, N'9788842692768', N'Dieci piccoli indiani', N'Agatha Christie', N'Mondadori', 1939, N'Giallo', 2),
    (49, N'9788809409859', N'Il codice da Vinci', N'Dan Brown', N'Mondadori', 2003, N'Thriller', 2),
    (50, N'9788863884982', N'Sapiens. Da animali a dèi', N'Yuval Noah Harari', N'Bompiani', 2011, N'Saggistica', 2),
    (51, N'9788856830682', N'Breve storia del tempo', N'Stephen Hawking', N'Rizzoli', 1988, N'Divulgazione', 2),
    (52, N'9788895389653', N'Sette brevi lezioni di fisica', N'Carlo Rovelli', N'Adelphi', 2014, N'Divulgazione', 4),
    (53, N'9788801332797', N'Clean Code', N'Robert C. Martin', N'Apogeo', 2008, N'Informatica', 2),
    (54, N'9788826835082', N'Design Patterns', N'Gamma, Helm, Johnson, Vlissides', N'Pearson', 1994, N'Informatica', 1),
    (55, N'9788811361794', N'Il Codice. Linguaggi e programmazione', N'Charles Petzold', N'Mondadori', 1999, N'Informatica', 1),
    (56, N'9788881635405', N'Pinocchio', N'Carlo Collodi', N'Giunti', 1883, N'Ragazzi', 1),
    (57, N'9788815276117', N'Cuore', N'Edmondo De Amicis', N'Giunti', 1886, N'Ragazzi', 3),
    (58, N'9788838759215', N'Il richiamo della foresta', N'Jack London', N'Mondadori', 1903, N'Avventura', 1),
    (59, N'9788832771862', N'L''isola del tesoro', N'Robert Louis Stevenson', N'Mondadori', 1883, N'Avventura', 3),
    (60, N'9788821076176', N'Ventimila leghe sotto i mari', N'Jules Verne', N'Mondadori', 1870, N'Avventura', 2),
    (61, N'9788877510624', N'Moby Dick', N'Herman Melville', N'Einaudi', 1851, N'Classico', 2),
    (62, N'9788814883613', N'Il vecchio e il mare', N'Ernest Hemingway', N'Mondadori', 1952, N'Narrativa', 2),
    (63, N'9788820299446', N'Siddharta', N'Hermann Hesse', N'Adelphi', 1922, N'Narrativa', 3),
    (64, N'9788861351615', N'Il processo', N'Franz Kafka', N'Einaudi', 1925, N'Classico', 2),
    (65, N'9788894569940', N'Le avventure di Sherlock Holmes', N'Arthur Conan Doyle', N'Mondadori', 1892, N'Giallo', 1),
    (66, N'9788898286409', N'Il ritratto di Dorian Gray', N'Oscar Wilde', N'Feltrinelli', 1890, N'Classico', 2),
    (67, N'9788848746434', N'Frankenstein', N'Mary Shelley', N'Mondadori', 1818, N'Classico', 3),
    (68, N'9788897258445', N'Dracula', N'Bram Stoker', N'Mondadori', 1897, N'Horror', 1),
    (69, N'9788893039956', N'It', N'Stephen King', N'Sperling & Kupfer', 1986, N'Horror', 3),
    (70, N'9788815669797', N'La ragazza del treno', N'Paula Hawkins', N'Piemme', 2015, N'Thriller', 2),
    (71, N'9788815679598', N'Educazione siberiana', N'Nicolai Lilin', N'Einaudi', 2009, N'Narrativa', 2),
    (72, N'9788805654703', N'Il nome del vento', N'Patrick Rothfuss', N'Fanucci', 2007, N'Fantasy', 2),
    (73, N'9788870904888', N'Fondazione', N'Isaac Asimov', N'Mondadori', 1951, N'Fantascienza', 3),
    (74, N'9788815646446', N'Io, robot', N'Isaac Asimov', N'Mondadori', 1950, N'Fantascienza', 1),
    (75, N'9788830132054', N'Neuromante', N'William Gibson', N'Mondadori', 1984, N'Fantascienza', 4),
    (76, N'9788898719884', N'La strada', N'Cormac McCarthy', N'Einaudi', 2006, N'Narrativa', 2),
    (77, N'9788804216315', N'Norwegian Wood', N'Haruki Murakami', N'Einaudi', 1987, N'Narrativa', 3),
    (78, N'9788811196020', N'Il cacciatore di aquiloni', N'Khaled Hosseini', N'Piemme', 2003, N'Narrativa', 2),
    (79, N'9788880465874', N'Il diario di Anna Frank', N'Anna Frank', N'Einaudi', 1947, N'Memorialistica', 1),
    (80, N'9788806424824', N'Storia di chi fugge e di chi resta', N'Elena Ferrante', N'E/O', 2013, N'Narrativa', 2);

COMMIT TRANSACTION;
GO

-- Verifica: attesi 60 utenti e 80 libri
SELECT (SELECT COUNT(*) FROM dbo.Utenti) AS Utenti,
       (SELECT COUNT(*) FROM dbo.Libri)  AS Libri,
       (SELECT SUM(CopieTotali) FROM dbo.Libri) AS CopieTotali;
GO
