USE bibliotheque;
INSERT INTO Auteur (nom) VALUES
('Ahmed Benali'),
('Fatima Zahra'),
('Mohamed El Idrissi'),
('Khadija Amrani'),
('Youssef El Fassi');
INSERT INTO ouvrage (titre, disponible, auteur_id) VALUES
('Introduction à la lecture', TRUE, 1),
('Mathématiques pour débutants', TRUE, 2),
('Histoire du Maroc', TRUE, 3),
('Sciences naturelles', TRUE, 4),
('Programmation en Python', TRUE, 5);
INSERT INTO abonne (nom, email) VALUES
('Amina Bennis', 'amina.bennis@gmail.com'),
('Omar Lahlou', 'omar.lahlou@gmail.com'),
('Sara El Mansouri', 'sara.elm@gmail.com'),
('Hicham Rami', 'hicham.rami@gmail.com'),
('Nadia Chafik', 'nadia.chafik@gmail.com');
INSERT INTO emprunt (ouvrage_id, abonne_id, date_debut, date_fin) VALUES
(1, 1, '2025-01-05', '2025-01-12'),
(2, 2, '2025-01-10', NULL),
(3, 3, '2025-01-15', '2025-01-22'),
(4, 4, '2025-01-18', NULL),
(5, 5, '2025-01-20', '2025-01-27');




SELECT * FROM auteur;
SELECT id, nom FROM abonne;
SELECT titre, disponible
FROM ouvrage
WHERE disponible = TRUE;
SELECT * 
FROM emprunt
WHERE date_debut > '2025-06-01';
SELECT titre
FROM ouvrage
WHERE disponible = FALSE
  AND auteur_id = 3;
  SELECT nom
FROM abonne
WHERE email LIKE '%@gmail.com'
   OR email LIKE '%@yahoo.fr';
SELECT *
FROM abonne
WHERE NOT (email LIKE '%@example.com');
SELECT email
FROM abonne
WHERE email LIKE '%@%';    
SELECT nom
FROM abonne
WHERE id IN (1, 3, 5);
SELECT *
FROM emprunt
WHERE date_debut BETWEEN '2025-05-01' AND '2025-05-31';
SELECT *
FROM emprunt
WHERE date_fin IS NULL;
SELECT *
FROM emprunt
WHERE date_fin IS NOT NULL;
SELECT titre, disponible
FROM ouvrage
ORDER BY titre ASC;
SELECT * 
FROM abonne
ORDER BY id
LIMIT 10;
SELECT *
FROM abonne
ORDER BY id
LIMIT 5 OFFSET 5;