-- =====================================================================
-- StreamingBD : requêtes de démonstration
-- À exécuter après streamingbd_create.sql et streamingbd_insert.sql.
-- =====================================================================

-- ---------------------------------------------------------------------
-- 1. Tri et filtrage (WHERE, ORDER BY)
-- Films tous publics (G) de plus de 85 minutes, du plus récent au plus ancien.
-- ---------------------------------------------------------------------
select titre,
       annee_sortie,
       duree_minutes
from film
where classification = 'G'
  and duree_minutes > 85
order by annee_sortie desc;

-- ---------------------------------------------------------------------
-- 2. Jointure interne (INNER JOIN)
-- Chaque utilisateur avec son forfait et son prix mensuel.
-- ---------------------------------------------------------------------
select u.courriel,
       f.nom          as forfait,
       f.prix_mensuel,
       f.qualite_max
from utilisateur u
         inner join forfait f on f.id_forfait = u.id_forfait
order by f.prix_mensuel desc, u.courriel;

-- ---------------------------------------------------------------------
-- 3. Jointure externe gauche (LEFT JOIN) avec agrégat
-- Nombre d'abonnés par forfait, y compris les forfaits sans abonné.
-- ---------------------------------------------------------------------
select f.nom,
       count(u.id_utilisateur) as nb_abonnes
from forfait f
         left join utilisateur u on u.id_forfait = f.id_forfait
group by f.id_forfait, f.nom
order by nb_abonnes desc, f.nom;

-- ---------------------------------------------------------------------
-- 4. Jointure externe droite (RIGHT JOIN)
-- Tous les genres avec leurs films; les genres sans film apparaissent avec NULL.
-- ---------------------------------------------------------------------
select g.nom   as genre,
       fi.titre
from film fi
         inner join film_genre fg on fg.id_film = fi.id_film
         right join genre g on g.id_genre = fg.id_genre
order by g.nom, fi.titre;

-- ---------------------------------------------------------------------
-- 5. Agrégation avec HAVING
-- Films dont la note moyenne est d'au moins 4, avec le nombre d'évaluations.
-- ---------------------------------------------------------------------
select fi.titre,
       count(e.id_evaluation)  as nb_evaluations,
       round(avg(e.note), 2)   as note_moyenne
from film fi
         inner join evaluation e on e.id_film = fi.id_film
group by fi.id_film, fi.titre
having avg(e.note) >= 4
order by note_moyenne desc, fi.titre;

-- ---------------------------------------------------------------------
-- 6. Sous-requête (NOT EXISTS)
-- Films qui n'ont jamais été visionnés par aucun profil.
-- ---------------------------------------------------------------------
select fi.titre,
       fi.annee_sortie
from film fi
where not exists (select 1
                  from visionnement v
                  where v.id_film = fi.id_film);

-- ---------------------------------------------------------------------
-- 7. Sous-requête scalaire dans le WHERE
-- Films plus longs que la durée moyenne du catalogue.
-- ---------------------------------------------------------------------
select titre,
       duree_minutes
from film
where duree_minutes > (select avg(duree_minutes)
                       from film)
order by duree_minutes desc;

-- ---------------------------------------------------------------------
-- 8. Fonction de fenêtrage (RANK)
-- Classement des films selon le nombre total de minutes visionnées.
-- ---------------------------------------------------------------------
select fi.titre,
       coalesce(sum(v.minutes_vues), 0)                            as minutes_totales,
       rank() over (order by coalesce(sum(v.minutes_vues), 0) desc) as rang
from film fi
         left join visionnement v on v.id_film = fi.id_film
group by fi.id_film, fi.titre
order by rang, fi.titre;

-- ---------------------------------------------------------------------
-- 9. Logique conditionnelle (CASE WHEN) et dates
-- Chaque visionnement indique s'il a été terminé ou abandonné.
-- ---------------------------------------------------------------------
select p.nom                                       as profil,
       fi.titre,
       to_char(v.date_debut, 'YYYY-MM-DD HH24:MI') as debut,
       v.minutes_vues,
       fi.duree_minutes,
       case
           when v.minutes_vues >= fi.duree_minutes then 'Terminé'
           when v.minutes_vues >= fi.duree_minutes / 2 then 'Plus de la moitié'
           else 'Abandonné'
           end                                     as statut
from visionnement v
         inner join profil p on p.id_profil = v.id_profil
         inner join film fi on fi.id_film = v.id_film
order by v.date_debut;

-- ---------------------------------------------------------------------
-- 10. Requête complexe : jointures multiples + agrégation + HAVING
-- Utilisateurs dont les profils ont regardé au moins 200 minutes au total,
-- avec leur forfait et le nombre de films différents visionnés.
-- ---------------------------------------------------------------------
select u.courriel,
       f.nom                       as forfait,
       count(distinct v.id_film)   as nb_films_differents,
       sum(v.minutes_vues)         as minutes_totales
from utilisateur u
         inner join forfait f on f.id_forfait = u.id_forfait
         inner join profil p on p.id_utilisateur = u.id_utilisateur
         inner join visionnement v on v.id_profil = p.id_profil
group by u.id_utilisateur, u.courriel, f.nom
having sum(v.minutes_vues) >= 200
order by minutes_totales desc;

-- ---------------------------------------------------------------------
-- 11. Requête complexe : fenêtrage par groupe + sous-requête externe
-- Le film le mieux noté de chaque genre (ex aequo inclus).
-- ---------------------------------------------------------------------
select t.genre,
       t.titre,
       t.note_moyenne
from (select g.nom                                                   as genre,
             fi.titre,
             round(avg(e.note), 2)                                   as note_moyenne,
             rank() over (partition by g.id_genre order by avg(e.note) desc) as rang
      from genre g
               inner join film_genre fg on fg.id_genre = g.id_genre
               inner join film fi on fi.id_film = fg.id_film
               inner join evaluation e on e.id_film = fi.id_film
      group by g.id_genre, g.nom, fi.id_film, fi.titre) t
where t.rang = 1
order by t.genre, t.titre;

-- ---------------------------------------------------------------------
-- 12. Requête complexe : jointures N:M + agrégation + sous-requête
-- Réalisateurs dont les films ont une note moyenne supérieure
-- à la moyenne de toutes les évaluations.
-- ---------------------------------------------------------------------
select pe.prenom || ' ' || pe.nom      as realisateur,
       count(distinct r.id_film)      as nb_films,
       round(avg(e.note), 2)          as note_moyenne
from personne pe
         inner join realisation r on r.id_personne = pe.id_personne
         inner join evaluation e on e.id_film = r.id_film
group by pe.id_personne, pe.prenom, pe.nom
having avg(e.note) > (select avg(note)
                      from evaluation)
order by note_moyenne desc;

-- ---------------------------------------------------------------------
-- 13. Sous-requête avec IN + LEFT JOIN
-- Films de la liste « à regarder » de chaque profil, en indiquant
-- si le profil les a déjà commencés.
-- ---------------------------------------------------------------------
select p.nom    as profil,
       fi.titre,
       case
           when fi.id_film in (select v.id_film
                               from visionnement v
                               where v.id_profil = p.id_profil) then 'Déjà commencé'
           else 'Pas encore vu'
           end  as etat
from ma_liste ml
         inner join profil p on p.id_profil = ml.id_profil
         inner join film fi on fi.id_film = ml.id_film
order by p.nom, fi.titre;
