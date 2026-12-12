-- =====================================================================
-- StreamingBD : script de création de la base de données
-- Ordre : drop (ordre inverse), tables indépendantes, tables dépendantes,
--         puis tables d'association.
-- =====================================================================

drop table if exists realisation;
drop table if exists distribution;
drop table if exists ma_liste;
drop table if exists film_genre;
drop table if exists visionnement;
drop table if exists evaluation;
drop table if exists profil;
drop table if exists utilisateur;
drop table if exists personne;
drop table if exists genre;
drop table if exists film;
drop table if exists forfait;

-- ---------------------------------------------------------------------
-- Tables indépendantes
-- ---------------------------------------------------------------------

create table forfait
(
    id_forfait   integer generated always as identity,
    nom          varchar(50)  not null,
    prix_mensuel numeric(6, 2) not null,
    nb_ecrans    integer      not null,
    qualite_max  varchar(10)  not null,
    constraint pk_forfait primary key (id_forfait),
    constraint uq_forfait_nom unique (nom),
    constraint ck_forfait_prix check (prix_mensuel >= 0),
    constraint ck_forfait_ecrans check (nb_ecrans between 1 and 10),
    constraint ck_forfait_qualite check (qualite_max in ('SD', 'HD', 'FHD', '4K'))
);

create table film
(
    id_film        integer generated always as identity,
    titre          varchar(200) not null,
    annee_sortie   integer      not null,
    duree_minutes  integer      not null,
    synopsis       text,
    classification varchar(10),
    constraint pk_film primary key (id_film),
    constraint ck_film_annee check (annee_sortie between 1888 and 2100),
    constraint ck_film_duree check (duree_minutes > 0),
    constraint ck_film_classification check (classification in ('G', '13+', '16+', '18+'))
);

create table genre
(
    id_genre integer generated always as identity,
    nom      varchar(50) not null,
    constraint pk_genre primary key (id_genre),
    constraint uq_genre_nom unique (nom)
);

create table personne
(
    id_personne    integer generated always as identity,
    nom            varchar(100) not null,
    prenom         varchar(100) not null,
    date_naissance date,
    constraint pk_personne primary key (id_personne)
);

-- ---------------------------------------------------------------------
-- Tables dépendantes
-- ---------------------------------------------------------------------

create table utilisateur
(
    id_utilisateur    integer generated always as identity,
    id_forfait        integer      not null,
    courriel          varchar(255) not null,
    mot_de_passe_hash varchar(255) not null,
    date_inscription  date         not null default current_date,
    constraint pk_utilisateur primary key (id_utilisateur),
    constraint uq_utilisateur_courriel unique (courriel),
    constraint ck_utilisateur_courriel check (courriel like '%_@_%._%'),
    constraint fk_utilisateur_forfait foreign key (id_forfait)
        references forfait (id_forfait)
);

create table profil
(
    id_profil      integer generated always as identity,
    id_utilisateur integer     not null,
    nom            varchar(50) not null,
    est_enfant     boolean     not null default false,
    constraint pk_profil primary key (id_profil),
    constraint uq_profil_utilisateur_nom unique (id_utilisateur, nom),
    constraint fk_profil_utilisateur foreign key (id_utilisateur)
        references utilisateur (id_utilisateur) on delete cascade
);

create table evaluation
(
    id_evaluation   integer generated always as identity,
    id_profil       integer not null,
    id_film         integer not null,
    note            integer not null,
    commentaire     text,
    date_evaluation date    not null default current_date,
    constraint pk_evaluation primary key (id_evaluation),
    constraint uq_evaluation_profil_film unique (id_profil, id_film),
    constraint ck_evaluation_note check (note between 1 and 5),
    constraint fk_evaluation_profil foreign key (id_profil)
        references profil (id_profil) on delete cascade,
    constraint fk_evaluation_film foreign key (id_film)
        references film (id_film) on delete cascade
);

create table visionnement
(
    id_visionnement integer generated always as identity,
    id_profil       integer   not null,
    id_film         integer   not null,
    date_debut      timestamp not null default current_timestamp,
    minutes_vues    integer   not null,
    constraint pk_visionnement primary key (id_visionnement),
    constraint ck_visionnement_minutes check (minutes_vues >= 0),
    constraint fk_visionnement_profil foreign key (id_profil)
        references profil (id_profil) on delete cascade,
    constraint fk_visionnement_film foreign key (id_film)
        references film (id_film) on delete cascade
);

-- ---------------------------------------------------------------------
-- Tables d'association (N:M)
-- ---------------------------------------------------------------------

create table film_genre
(
    id_film  integer not null,
    id_genre integer not null,
    constraint pk_film_genre primary key (id_film, id_genre),
    constraint fk_film_genre_film foreign key (id_film)
        references film (id_film) on delete cascade,
    constraint fk_film_genre_genre foreign key (id_genre)
        references genre (id_genre) on delete cascade
);

create table ma_liste
(
    id_profil integer not null,
    id_film   integer not null,
    constraint pk_ma_liste primary key (id_profil, id_film),
    constraint fk_ma_liste_profil foreign key (id_profil)
        references profil (id_profil) on delete cascade,
    constraint fk_ma_liste_film foreign key (id_film)
        references film (id_film) on delete cascade
);

create table distribution
(
    id_personne integer not null,
    id_film     integer not null,
    constraint pk_distribution primary key (id_personne, id_film),
    constraint fk_distribution_personne foreign key (id_personne)
        references personne (id_personne) on delete cascade,
    constraint fk_distribution_film foreign key (id_film)
        references film (id_film) on delete cascade
);

create table realisation
(
    id_personne integer not null,
    id_film     integer not null,
    constraint pk_realisation primary key (id_personne, id_film),
    constraint fk_realisation_personne foreign key (id_personne)
        references personne (id_personne) on delete cascade,
    constraint fk_realisation_film foreign key (id_film)
        references film (id_film) on delete cascade
);

-- ---------------------------------------------------------------------
-- Index sur les clés étrangères (accélèrent les jointures)
-- ---------------------------------------------------------------------

create index idx_utilisateur_forfait on utilisateur (id_forfait);
create index idx_evaluation_film on evaluation (id_film);
create index idx_visionnement_profil on visionnement (id_profil);
create index idx_visionnement_film on visionnement (id_film);
create index idx_film_genre_genre on film_genre (id_genre);
create index idx_ma_liste_film on ma_liste (id_film);
create index idx_distribution_film on distribution (id_film);
create index idx_realisation_film on realisation (id_film);
