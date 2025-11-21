USE MASTER
CREATE DATABASE PoliziaMunicipale_;
USE PoliziaMunicipale_;
CREATE TABLE ANAGRAFICA (
    IdAnagrafica INT IDENTITY PRIMARY KEY,
    Cognome VARCHAR(50) NOT NULL,
    Nome VARCHAR(50) NOT NULL,
    Indirizzo VARCHAR(100) NOT NULL,
    Citta VARCHAR(50) NOT NULL,
    CAP VARCHAR(5) NOT NULL,
    Cod_Fisc VARCHAR(16) NOT NULL UNIQUE
);

CREATE TABLE TIPO_VIOLAZIONE (
    IdViolazione INT IDENTITY  PRIMARY KEY,
    descrizione VARCHAR(100) NOT NULL
);

CREATE TABLE VERBALE (
    IdVerbale INT IDENTITY  PRIMARY KEY,
   IdAnagrafica INT NOT NULL,
    IdViolazione INT NOT NULL,
    DataViolazione DATETIME NOT NULL,
    IndirizzoViolazione VARCHAR(100) NOT NULL,
    Nominativo_Agente VARCHAR(50) NOT NULL,
    DataTrascrizioneVerbale DATETIME NOT NULL,
    Importo DECIMAL  NOT NULL,
    DecurtamentoPunti INT ,
	CONSTRAINT FK_VERBALE_ANAGRAFICA
    FOREIGN KEY (IdAnagrafica) REFERENCES ANAGRAFICA(IdAnagrafica),
	CONSTRAINT FK_VERBALE_VIOLAZIONE
    FOREIGN KEY (IdViolazione) REFERENCES TIPO_VIOLAZIONE(IdViolazione)
);

INSERT INTO ANAGRAFICA (Cognome, Nome, Indirizzo, Citta, CAP, Cod_Fisc)
VALUES
('Rossi', 'Mario', 'Via Roma 10', 'Milano', '20100', 'RSSMRA80A01F205X'),
('Bianchi', 'Laura', 'Via Milano 22', 'Roma', '00100', 'BNCLRA85B41H501X'),
('Verdi', 'Luca', 'Via Torino 5', 'Torino', '10100', 'VRDLUC90C12L219X'),
('Ferrari', 'Giulia', 'Corso Venezia 12', 'Milano', '20121', 'FRRGLL92C55H501Y'),
('Esposito', 'Antonio', 'Via Napoli 7', 'Napoli', '80100', 'SPSNTN85D12F839Z'),
('Romano', 'Francesca', 'Piazza Dante 3', 'Napoli', '80100', 'RMNFNC88E41F839T'),
('Gallo', 'Stefano', 'Via Palermo 44', 'Palermo', '90100', 'GLLSTF75H12I567X'),
('Conti', 'Martina', 'Via Firenze 21', 'Firenze', '50100', 'CNTMRT80A65H501F'),
('De Luca', 'Simone', 'Viale Roma 99', 'Torino', '10121', 'DLCSMN91B12L219K'),
('Moretti', 'Valentina', 'Via Bologna 33', 'Bologna', '40100', 'MRTVLN85C41A944Y');

INSERT INTO TIPO_VIOLAZIONE ( descrizione)
VALUES

('Eccesso di velocità'),
('Parcheggio in zona vietata'),
('Mancato utilizzo cintura di sicurezza'),
('Uso del cellulare durante la guida'),
('Mancato rispetto del semaforo rosso');

INSERT INTO VERBALE (IdAnagrafica, IdViolazione, DataViolazione, IndirizzoViolazione, Nominativo_Agente, DataTrascrizioneVerbale, Importo, DecurtamentoPunti)
VALUES
(1, 1, '2025-11-01 08:30:00', 'Via Torino 12', 'Rossi M.', '2025-11-01 10:00:00', 120.00, 3),
(2, 2, '2025-11-03 14:15:00', 'Piazza Navona 5', 'Bianchi L.', '2025-11-03 16:00:00', 60.00, NULL),
(3, 3, '2025-11-05 09:45:00', 'Via Milano 30', 'Verdi L.', '2025-11-05 11:30:00', 80.00, 2),
(4, 1, '2025-11-06 12:20:00', 'Corso Venezia 15', 'Ferrari G.', '2025-11-06 13:50:00', 130.00, 3),
(5, 4, '2025-11-07 18:10:00', 'Via Napoli 10', 'Esposito A.', '2025-11-07 19:30:00', 50.00, NULL),
(6, 3, '2025-11-08 07:55:00', 'Piazza Dante 7', 'Romano F.', '2025-11-08 09:10:00', 90.00, 2),
(7, 5, '2025-11-09 15:40:00', 'Via Palermo 50', 'Gallo S.', '2025-11-09 17:00:00', 140.00, 3),
(8, 2, '2025-11-10 11:25:00', 'Via Firenze 25', 'Conti M.', '2025-11-10 12:50:00', 55.00, NULL),
(9, 5, '2025-11-11 16:05:00', 'Viale Roma 101', 'De Luca S.', '2025-11-11 17:30:00', 100.00, 2),
(10, 4, '2025-11-12 10:50:00', 'Via Bologna 40', 'Moretti V.', '2025-11-12 12:15:00', 125.00, 3);

--1. Conteggio dei verbali trascritti
SELECT COUNT (*) AS TotaleVerbali FROM VERBALE;
-- 2. Conteggio dei verbali trascritti raggruppati per anagrafe
SELECT 
    A.IdAnagrafica,
    A.Cognome,
    A.Nome,
    COUNT(V.idverbale) AS NumeroVerbali
FROM ANAGRAFICA A
LEFT JOIN VERBALE V ON A.idanagrafica = V.idanagrafica
GROUP BY A.idanagrafica, A.Cognome, A.Nome;
--3. Conteggio dei verbali trascritti raggruppati per tipo di violazione
SELECT 
T.IdViolazione,
T.descrizione,
COUNT (V.IdVerbale) AS NumeroVerbaliDescrizione
FROM TIPO_VIOLAZIONE T 
LEFT JOIN VERBALE V ON T.IdViolazione = V.IdViolazione
GROUP BY T.IdViolazione, T.descrizione;
--4. Totale dei punti decurtati per ogni anagrafe
SELECT
A.IdAnagrafica,
A.Cognome, 
A.Nome,
SUM (V.DecurtamentoPunti) AS TotalePuntiDecurtati
FROM ANAGRAFICA A
JOIN VERBALE V ON A.IdAnagrafica = V.IdAnagrafica 
GROUP BY A.IdAnagrafica, A.Cognome,A.Nome;
--5. Cognome, Nome, Data violazione, Indirizzo violazione, importo e punti decurtati per tutti gli anagrafici residenti a Palermo
SELECT 
A.Cognome,
A.Nome,
V.DataViolazione,
V.IndirizzoViolazione,
V.Importo,
V.DecurtamentoPunti
FROM ANAGRAFICA A
JOIN VERBALE V ON A.IdAnagrafica = V.IdAnagrafica
WHERE A.Citta = 'Palermo';
--6. Cognome, Nome, Indirizzo, Data violazione, importo e punti decurtati per le violazioni fatte tra il febbraio 2009 e luglio 2009, 
SELECT 
A.Cognome,
A.Nome,
A.Indirizzo,
V.DataViolazione,
V.Importo,
V.DecurtamentoPunti
FROM ANAGRAFICA A
JOIN VERBALE V ON A.IdAnagrafica = V.IdAnagrafica
WHERE V.DataViolazione BETWEEN '20090201 08:30:00' AND '20090731 10:30:00';
--7. Totale degli importi per ogni anagrafico
SELECT 
A.IdAnagrafica,
A.Cognome,
A.Nome,
SUM(V.Importo) AS TotaleImporti
FROM ANAGRAFICA A 
JOIN VERBALE V ON A.IdAnagrafica = V.IdAnagrafica
GROUP BY A.IdAnagrafica, A.Cognome,A.Nome;
--8. Visualizzazione di tutti gli anagrafici residenti a Palermo, 
SELECT * FROM ANAGRAFICA WHERE Citta ='Palermo';
--9. Query che visualizzi Data violazione, Importo e decurtamento punti relativi ad una certa data 
SELECT 
DataViolazione,Importo,DecurtamentoPunti FROM VERBALE WHERE DataViolazione ='2025-11-06 12:20:00';
--10. Conteggio delle violazioni contestate raggruppate per Nominativo dell’agente di Polizia
SELECT Nominativo_Agente, COUNT (*) AS NumeroVerbaliAgente FROM VERBALE GROUP BY Nominativo_Agente;
-- Cognome, Nome, Indirizzo, Data violazione, Importo e punti decurtati per tutte le violazioni che superino il decurtamento di 5 punti
SELECT 
A.Cognome,
A.Nome,
A.Indirizzo,
V.DataViolazione,
V.IndirizzoViolazione,
V.Importo,
V.DecurtamentoPunti
FROM ANAGRAFICA A 
JOIN VERBALE V ON A.IdAnagrafica = V.IdAnagrafica
WHERE V.DecurtamentoPunti >5;
--12. Cognome, Nome, Indirizzo, Data violazione, Importo e punti decurtati per tutte le violazioni che superino l’importo di 400 euro. 
SELECT
A.Cognome,
A.Nome,
A.Indirizzo,
V.DataViolazione,
V.IndirizzoViolazione,
V.Importo,
V.DecurtamentoPunti
FROM ANAGRAFICA A 
JOIN VERBALE V ON A.IdAnagrafica = V.IdAnagrafica
WHERE V.Importo >400;
