USE bibliotheque;

-- Exercice 1 : Afficher les trois ouvrages les plus récents
SELECT *
FROM ouvrage
ORDER BY id DESC
LIMIT 3;

-- Exercice 2 : Afficher les auteurs dont le nom contient au moins 5 caractères
SELECT *
FROM auteur
WHERE CHAR_LENGTH(nom) >= 5;

-- Exercice 3 : Afficher les abonnés dont l'email n'est ni example.com ni test.org
SELECT nom, email
FROM abonne
WHERE email NOT LIKE '%@example.com'
AND email NOT LIKE '%@test.org';

-- Exercice 4 : Afficher les emprunts qui ne sont pas encore retournés
SELECT *
FROM emprunt
WHERE date_fin IS NULL;

-- Exercice 5 : Afficher les statistiques des ouvrages par auteur
SELECT
    auteur.id,
    auteur.nom,
    auteur.prenom,
    COUNT(ouvrage.id) AS total_ouvrages,
    SUM(CASE WHEN ouvrage.disponible = TRUE THEN 1 ELSE 0 END) AS ouvrages_disponibles
FROM auteur
LEFT JOIN ouvrage ON auteur.id = ouvrage.auteur_id
GROUP BY auteur.id, auteur.nom, auteur.prenom;