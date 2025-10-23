CREATE TABLE Yazar (
    YazarID INTEGER PRIMARY KEY,
    YazarAd TEXT,
    YazarSoyad TEXT);

CREATE TABLE Kitap (
    KitapID INTEGER PRIMARY KEY ,
    KitapAdi TEXT,
    SayfaSayisi INTEGER,
    YazarID INTEGER,
    FOREIGN KEY (YazarID) REFERENCES Yazar(YazarID)
);
INSERT INTO Yazar (YazarAd, YazarSoyad) VALUES ('Oğuz', 'Atay');
INSERT INTO Kitap (KitapAdi, SayfaSayisi, YazarID) 
VALUES ('Tutunamayanlar', 724, 
        (SELECT YazarID FROM Yazar WHERE YazarAd='Oğuz' AND YazarSoyad='Atay'));
SELECT * FROM Kitap;
