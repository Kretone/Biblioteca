USE Biblioteca;
GO

DROP TABLE IF EXISTS dbo.Noleggi;
GO

CREATE TABLE dbo.Noleggi (
    IdNoleggio        INT IDENTITY(1,1) NOT NULL,
    IdUtente          INT   NOT NULL,
    IdLibro           INT   NOT NULL,
    DataNoleggio      DATE  NOT NULL CONSTRAINT DF_Noleggi_DataNoleggio DEFAULT (CAST(GETDATE() AS DATE)),
    DataScadenza      DATE  NOT NULL CONSTRAINT DF_Noleggi_DataScadenza DEFAULT (DATEADD(DAY, 30, CAST(GETDATE() AS DATE))),
    DataRestituzione  DATE  NULL,
    CONSTRAINT PK_Noleggi PRIMARY KEY (IdNoleggio),
    CONSTRAINT FK_Noleggi_Utenti FOREIGN KEY (IdUtente) REFERENCES dbo.Utenti (IdUtente),
    CONSTRAINT FK_Noleggi_Libri  FOREIGN KEY (IdLibro)  REFERENCES dbo.Libri  (IdLibro),
    CONSTRAINT CK_Noleggi_DataScadenza     CHECK (DataScadenza > DataNoleggio),
    CONSTRAINT CK_Noleggi_DataRestituzione CHECK (DataRestituzione IS NULL OR DataRestituzione >= DataNoleggio)
);
