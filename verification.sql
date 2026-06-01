-- =============================================================================
-- PROJET : TIFOSI
-- SCRIPT : Vérification de la base de données (10 requêtes de test)
-- =============================================================================
-- -----------------------------------------------------------------------------
-- Requête 1 : Afficher la liste des noms des focaccias par ordre alphabétique croissant
-- But : Classer les focaccias de A à Z.
-- Résultat attendu : Américaine, Emmentalaccia, Gorgonzollaccia, Hawaienne, Mozaccia, Paysanne, Raclaccia, Tradizione.
-- -----------------------------------------------------------------------------
SELECT nom 
FROM focaccia 
ORDER BY nom ASC;


-- -----------------------------------------------------------------------------
-- Requête 2 : Afficher le nombre total d'ingrédients
-- But : Compter le nombre total de lignes dans la table ingredient.
-- Résultat attendu : 25
-- -----------------------------------------------------------------------------
SELECT COUNT(*) AS total_ingredients 
FROM ingredient;


-- -----------------------------------------------------------------------------
-- Requête 3 : Afficher le prix moyen des focaccias
-- But : Calculer la moyenne des prix avec un arrondi à 2 décimales.
-- Résultat attendu : 10.15
-- -----------------------------------------------------------------------------
SELECT ROUND(AVG(prix), 2) AS prix_moyen 
FROM focaccia;


-- -----------------------------------------------------------------------------
-- Requête 4 : Afficher la liste des boissons avec leur marque, triée par nom de boisson
-- But : Lier la table boisson et la table marque via une jointure (id_marque).
-- Résultat attendu : 12 lignes triées par nom de boisson (ex: Capri-sun [Coca-cola] ...).
-- -----------------------------------------------------------------------------
SELECT b.nom AS nom_boisson, m.nom AS nom_marque 
FROM boisson b
JOIN marque m ON b.id_marque = m.id_marque
ORDER BY b.nom ASC;


-- -----------------------------------------------------------------------------
-- Requête 5 : Afficher la liste des ingrédients pour une Raclaccia
-- But : Lister les ingrédients associés à la focaccia nommée 'Raclaccia'.
-- Résultat attendu : Base Tomate, Raclette, Cresson, Ail, Champignon, Parmesan, Poivre.
-- -----------------------------------------------------------------------------
SELECT i.nom AS ingredient_raclaccia
FROM ingredient i
JOIN comprend c ON i.id_ingredient = c.id_ingredient
JOIN focaccia f ON c.id_focaccia = f.id_focaccia
WHERE f.nom = 'Raclaccia';


-- -----------------------------------------------------------------------------
-- Requête 6 : Afficher le nom et le nombre d'ingrédients pour chaque focaccia
-- But : Grouper par focaccia et compter ses ingrédients liés.
-- Résultat attendu : Mozaccia (10), Gorgonzollaccia (8), Raclaccia (7), Emmentalaccia (7), Tradizione (9), Hawaienne (9), Américaine (8), Paysanne (11).
-- -----------------------------------------------------------------------------
SELECT f.nom, COUNT(c.id_ingredient) AS nombre_ingredients
FROM focaccia f
LEFT JOIN comprend c ON f.id_focaccia = c.id_focaccia
GROUP BY f.id_focaccia, f.nom;


-- -----------------------------------------------------------------------------
-- Requête 7 : Afficher le nom de la focaccia qui a le plus d'ingrédients
-- But : Trier par le décompte d'ingrédients décroissant et limiter à 1 ligne.
-- Résultat attendu : Paysanne
-- -----------------------------------------------------------------------------
SELECT f.nom
FROM focaccia f
JOIN comprend c ON f.id_focaccia = c.id_focaccia
GROUP BY f.id_focaccia, f.nom
ORDER BY COUNT(c.id_ingredient) DESC
LIMIT 1;


-- -----------------------------------------------------------------------------
-- Requête 8 : Afficher la liste des focaccia qui contiennent de l'ail
-- But : Filtrer les recettes comprenant l'ingrédient 'Ail'.
-- Résultat attendu : Mozaccia, Gorgonzollaccia, Raclaccia, Paysanne.
-- -----------------------------------------------------------------------------
SELECT f.nom 
FROM focaccia f
JOIN comprend c ON f.id_focaccia = c.id_focaccia
JOIN ingredient i ON c.id_ingredient = i.id_ingredient
WHERE i.nom = 'Ail';


-- -----------------------------------------------------------------------------
-- Requête 9 : Afficher la liste des ingrédients inutilisés
-- But : Trouver les ingrédients absents de la table de liaison 'comprend'.
-- Résultat attendu : Salami, Tomate cerise.
-- -----------------------------------------------------------------------------
SELECT nom 
FROM ingredient 
WHERE id_ingredient NOT IN (SELECT DISTINCT id_ingredient FROM comprend);


-- -----------------------------------------------------------------------------
-- Requête 10 : Afficher la liste des focaccia qui n'ont pas de champignons
-- But : Exclure les focaccias présentes dans la sous-requête des recettes contenant du 'Champignon'.
-- Résultat attendu : Hawaienne, Américaine.
-- -----------------------------------------------------------------------------
SELECT nom 
FROM focaccia 
WHERE id_focaccia NOT IN (
    SELECT id_focaccia 
    FROM comprend c
    JOIN ingredient i ON c.id_ingredient = i.id_ingredient
    WHERE i.nom = 'Champignon'
);
