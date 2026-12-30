

-- LAB 3 : SELECTION ET FILTRAGE DE DONNEES
-- Base de donnees : bibliotheque

USE bibliotheque;

-- 1. Afficher toutes les tables
SHOW TABLES;

-- 2. Afficher toutes les données des auteurs
SELECT * FROM auteur;

-- 3. Afficher toutes les données des ouvrages
SELECT * FROM ouvrage;

-- 4. Afficher toutes les données des abonnés
SELECT * FROM abonne;

-- 5. Afficher tous les emprunts
SELECT * FROM emprunt;

-- 6. Afficher uniquement les titres des ouvrages
SELECT titre FROM ouvrage;

-- 7. Afficher le nom et le prénom des auteurs
SELECT nom, prenom FROM auteur;

-- 8. Utiliser un alias
SELECT titre AS Nom_Ouvrage FROM ouvrage;

-- 9. Les ouvrages disponibles
SELECT * FROM ouvrage
WHERE disponible = TRUE;

-- 10. Les ouvrages non disponibles
SELECT * FROM ouvrage
WHERE disponible = FALSE;

-- 11. Les ouvrages de l'auteur numéro 1
SELECT * FROM ouvrage
WHERE auteur_id = 1;

-- 12. Les auteurs dont le nom contient la lettre 'u'
SELECT * FROM auteur
WHERE nom LIKE '%u%';

-- 13. Les abonnés avec un email example.com
SELECT * FROM abonne
WHERE email LIKE '%@example.com';

-- 14. Les abonnés avec un email Gmail ou Yahoo
SELECT * FROM abonne
WHERE email LIKE '%@gmail.com'
OR email LIKE '%@yahoo.fr';

-- 15. Les ouvrages disponibles de l'auteur numéro 1
SELECT * FROM ouvrage
WHERE disponible = TRUE
AND auteur_id = 1;

-- 16. Les ouvrages dont l'identifiant est 1 ou 2
SELECT * FROM ouvrage
WHERE id IN (1, 2);

-- 17. Les ouvrages dont l'identifiant est entre 1 et 5
SELECT * FROM ouvrage
WHERE id BETWEEN 1 AND 5;

-- 18. Les emprunts qui ne sont pas encore retournés
SELECT * FROM emprunt
WHERE date_fin IS NULL;

-- 19. Les emprunts déjà retournés
SELECT * FROM emprunt
WHERE date_fin IS NOT NULL;

-- 20. Trier les ouvrages par identifiant croissant
SELECT * FROM ouvrage
ORDER BY id ASC;

-- 21. Trier les ouvrages par identifiant décroissant
SELECT * FROM ouvrage
ORDER BY id DESC;

-- 22. Afficher les trois derniers ouvrages
SELECT * FROM ouvrage
ORDER BY id DESC
LIMIT 3;

-- 23. Compter le nombre total d'ouvrages
SELECT COUNT(*) AS total_ouvrages
FROM ouvrage;

-- 24. Compter les ouvrages disponibles
SELECT COUNT(*) AS ouvrages_disponibles
FROM ouvrage
WHERE disponible = TRUE;

-- 25. Compter les ouvrages non disponibles
SELECT COUNT(*) AS ouvrages_non_disponibles
FROM ouvrage
WHERE disponible = FALSE;

-- 26. Afficher les statistiques par auteur
SELECT
    auteur.id,
    auteur.nom,
    auteur.prenom,
    COUNT(ouvrage.id) AS total_ouvrages,
    SUM(CASE WHEN ouvrage.disponible = TRUE THEN 1 ELSE 0 END) AS ouvrages_disponibles
FROM auteur
LEFT JOIN ouvrage ON auteur.id = ouvrage.auteur_id
GROUP BY auteur.id, auteur.nom, auteur.prenom;