-- =====================================================================
-- StreamingBD : données de test
-- À exécuter après streamingbd_create.sql.
-- Les tables sont remplies dans l'ordre des clés étrangères.
-- Les identifiants sont générés automatiquement (1, 2, 3, ...).
-- =====================================================================

-- ---------------------------------------------------------------------
-- Forfaits (Mobile et Famille n'ont encore aucun abonné)
-- ---------------------------------------------------------------------
insert into forfait (nom, prix_mensuel, nb_ecrans, qualite_max)
values ('Essentiel', 9.99, 1, 'HD'),
       ('Standard', 16.49, 2, 'FHD'),
       ('Premium', 22.99, 4, '4K'),
       ('Mobile', 5.99, 1, 'SD'),
       ('Famille', 27.99, 6, '4K');

-- ---------------------------------------------------------------------
-- Films (le film 8 n'a jamais été visionné ni évalué)
-- ---------------------------------------------------------------------
insert into film (titre, annee_sortie, duree_minutes, synopsis, classification)
values ('Les Nuits de Rimouski', 2019, 112, 'Un pêcheur découvre un secret enfoui sous les glaces du fleuve.', '13+'),
       ('Orbite Zéro', 2022, 134, 'Une équipe de techniciens tente de sauver une station spatiale en perdition.', '13+'),
       ('Le Petit Castor', 2021, 84, 'Un jeune castor part à la recherche de sa famille.', 'G'),
       ('Boulevard Saint-Laurent', 2017, 98, 'Trois amis ouvrent un restaurant dans le quartier de leur enfance.', 'G'),
       ('Code Rouge', 2023, 121, 'Une hackeuse est piégée dans une affaire d''espionnage industriel.', '16+'),
       ('L''Hiver de Marguerite', 2020, 105, 'Une infirmière à la retraite revoit les choix de sa vie.', 'G'),
       ('Robots en folie', 2024, 91, 'Deux robots domestiques se rebellent contre leur famille.', 'G'),
       ('Le Dernier Phare', 2025, 127, null, null);

-- ---------------------------------------------------------------------
-- Genres (Documentaire n'est associé à aucun film)
-- ---------------------------------------------------------------------
insert into genre (nom)
values ('Action'),
       ('Comédie'),
       ('Drame'),
       ('Science-fiction'),
       ('Animation'),
       ('Documentaire');

-- ---------------------------------------------------------------------
-- Personnes (acteurs et réalisateurs)
-- ---------------------------------------------------------------------
insert into personne (nom, prenom, date_naissance)
values ('Gagnon', 'Isabelle', '1978-03-14'),
       ('Tremblay', 'Marc', '1985-11-02'),
       ('Roy', 'Sophie', '1990-06-25'),
       ('Côté', 'Julien', '1972-01-09'),
       ('Bouchard', 'Amélie', '1995-09-30'),
       ('Lavoie', 'Patrick', '1968-12-17'),
       ('Morin', 'Chloé', null),
       ('Pelletier', 'Hugo', '1982-04-05');

-- ---------------------------------------------------------------------
-- Utilisateurs
-- ---------------------------------------------------------------------
insert into utilisateur (id_forfait, courriel, mot_de_passe_hash, date_inscription)
values (1, 'alice.martin@courriel.ca', '$2b$12$k8Yh1aZ3LqP0sQ1v9mE6NuX7wT2rB4cD5fG6hJ7kL8mN9oP0qR1sS', '2024-01-15'),
       (2, 'benoit.lefebvre@courriel.ca', '$2b$12$a1B2c3D4e5F6g7H8i9J0kuL1mN2oP3qR4sT5uV6wX7yZ8aB9cD0eF', '2024-03-02'),
       (3, 'camille.girard@courriel.ca', '$2b$12$Z9y8X7w6V5u4T3s2R1q0PoN9mL8kJ7iH6gF5eD4cB3aZ2yX1wV0uT', '2023-11-20'),
       (3, 'david.ouellet@courriel.ca', '$2b$12$Q1w2E3r4T5y6U7i8O9p0AsD1fG2hJ3kL4zX5cV6bN7mQ8wE9rT0yU', '2025-02-10'),
       (2, 'emma.fortin@courriel.ca', '$2b$12$M1n2B3v4C5x6Z7l8K9j0HgF1dS2aP3oI4uY5tR6eW7qM8nB9vC0xZ', '2025-06-01'),
       (1, 'felix.caron@courriel.ca', '$2b$12$P0o9I8u7Y6t5R4e3W2q1LkJ9hG8fD7sA6zX5cV4bN3mP2oI1uY0tR', '2026-09-18');

-- ---------------------------------------------------------------------
-- Profils (chaque utilisateur en a au moins un)
-- ---------------------------------------------------------------------
insert into profil (id_utilisateur, nom, est_enfant)
values (1, 'Alice', false),
       (1, 'Léo', true),
       (2, 'Benoît', false),
       (3, 'Camille', false),
       (3, 'Zoé', true),
       (4, 'David', false),
       (5, 'Emma', false),
       (6, 'Félix', false);

-- ---------------------------------------------------------------------
-- Film - Genre (chaque film a au moins un genre)
-- ---------------------------------------------------------------------
insert into film_genre (id_film, id_genre)
values (1, 3),
       (2, 1),
       (2, 4),
       (3, 5),
       (3, 2),
       (4, 2),
       (4, 3),
       (5, 1),
       (6, 3),
       (7, 5),
       (7, 4),
       (7, 2),
       (8, 3);

-- ---------------------------------------------------------------------
-- Distribution (acteurs)
-- ---------------------------------------------------------------------
insert into distribution (id_personne, id_film)
values (1, 1),
       (2, 1),
       (3, 2),
       (2, 2),
       (5, 3),
       (3, 4),
       (2, 4),
       (5, 5),
       (1, 6),
       (7, 7),
       (3, 8);

-- ---------------------------------------------------------------------
-- Réalisation (chaque film a un réalisateur)
-- ---------------------------------------------------------------------
insert into realisation (id_personne, id_film)
values (4, 1),
       (6, 2),
       (8, 3),
       (4, 4),
       (6, 5),
       (4, 6),
       (8, 7),
       (6, 8);

-- ---------------------------------------------------------------------
-- Ma liste (films que chaque profil veut regarder plus tard)
-- ---------------------------------------------------------------------
insert into ma_liste (id_profil, id_film)
values (1, 8),
       (1, 6),
       (2, 7),
       (3, 5),
       (4, 2),
       (6, 8),
       (7, 4);

-- ---------------------------------------------------------------------
-- Évaluations (note de 1 à 5, une seule par profil et par film)
-- ---------------------------------------------------------------------
insert into evaluation (id_profil, id_film, note, commentaire, date_evaluation)
values (1, 1, 5, 'Magnifique, l''atmosphère est saisissante.', '2024-02-03'),
       (3, 1, 4, null, '2024-04-11'),
       (3, 2, 5, 'Effets spéciaux impressionnants.', '2024-05-20'),
       (4, 2, 2, 'Un peu long au milieu.', '2024-01-08'),
       (2, 3, 5, 'Mon film préféré!', '2024-03-15'),
       (5, 3, 4, null, '2025-01-02'),
       (7, 4, 2, 'Pas mon genre d''humour.', '2025-07-14'),
       (6, 5, 4, 'Très bon suspense.', '2025-03-22'),
       (4, 6, 5, 'Touchant du début à la fin.', '2025-12-01'),
       (5, 7, 3, null, '2026-02-10');

-- ---------------------------------------------------------------------
-- Visionnements
-- ---------------------------------------------------------------------
insert into visionnement (id_profil, id_film, date_debut, minutes_vues)
values (1, 1, '2024-02-02 20:15', 112),
       (3, 1, '2024-04-10 21:00', 112),
       (3, 2, '2024-05-19 19:30', 134),
       (4, 2, '2024-01-07 20:45', 134),
       (2, 3, '2024-03-14 16:00', 84),
       (2, 3, '2024-03-21 16:10', 84),
       (5, 3, '2025-01-01 10:30', 60),
       (7, 4, '2025-07-13 22:00', 45),
       (6, 5, '2025-03-21 23:10', 121),
       (8, 5, '2026-10-02 20:00', 30),
       (4, 6, '2025-11-30 19:00', 105),
       (5, 7, '2026-02-09 09:15', 91);
