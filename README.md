# StreamingBD

## Description générale
TODO

## Modèle logique

![Modèle logique](streamingbd_logique.png)

```plantuml
@startuml
skinparam classIconStyle true
hide empty methods
hide empty fields

entity Forfait {
    *id_forfait : INT
    --
    *nom : VARCHAR
    *prix_mensuel : DECIMAL
    *nb_ecrans : INT
    *qualite_max : VARCHAR
}

entity Utilisateur {
    *id_utilisateur : INT
    --
    *courriel : VARCHAR
    *mot_de_passe_hash : VARCHAR
    *date_inscription : DATE
}

entity Profil {
    *id_profil : INT
    --
    *nom : VARCHAR
    *est_enfant : BOOLEAN
}

entity Film {
    *id_film : INT
    --
    *titre : VARCHAR
    *annee_sortie : INT
    *duree_minutes : INT
    synopsis : TEXT
    classification : VARCHAR
}

entity Genre {
    *id_genre : INT
    --
    *nom : VARCHAR
}

entity Personne {
    *id_personne : INT
    --
    *nom : VARCHAR
    *prenom : VARCHAR
    date_naissance : DATE
}

entity Evaluation {
    *id_evaluation : INT
    --
    *note : INT
    commentaire : TEXT
    *date_evaluation : DATE
}

entity Visionnement {
    *id_visionnement : INT
    --
    *date_debut : TIMESTAMP
    *minutes_vues : INT
}

Forfait "1" -- "0..*" Utilisateur : souscrit >
Utilisateur "1" -- "1..*" Profil : possède >
Profil "1" -- "0..*" Evaluation : rédige >
Film "1" -- "0..*" Evaluation : reçoit >
Profil "1" -- "0..*" Visionnement : regarde >
Film "1" -- "0..*" Visionnement : est regardé dans >
Film "0..*" -- "1..*" Genre : appartient à >
Profil "0..*" -- "0..*" Film : ma liste >
Personne "0..*" -- "0..*" Film : joue dans >
Personne "0..*" -- "0..*" Film : réalise >
@enduml
```

## Modèle physique

![Modèle physique](streamingbd_physique.png)

```plantuml
@startuml
skinparam classIconStyle false
hide empty methods
hide empty fields

!define TABLE(name,desc) class name as "desc" << (T,#FFAAAA) >>
!define PK(x) <u>x</u>
!define FK(x) <i>x</i>

TABLE(forfait, "forfait") {
    *PK(id_forfait) : INTEGER
    --
    *nom : VARCHAR(50)
    *prix_mensuel : NUMERIC(6,2)
    *nb_ecrans : INTEGER
    *qualite_max : VARCHAR(10)
}

TABLE(utilisateur, "utilisateur") {
    *PK(id_utilisateur) : INTEGER
    --
    *FK(id_forfait) : INTEGER
    *courriel : VARCHAR(255)
    *mot_de_passe_hash : VARCHAR(255)
    *date_inscription : DATE
}

TABLE(profil, "profil") {
    *PK(id_profil) : INTEGER
    --
    *FK(id_utilisateur) : INTEGER
    *nom : VARCHAR(50)
    *est_enfant : BOOLEAN
}

TABLE(film, "film") {
    *PK(id_film) : INTEGER
    --
    *titre : VARCHAR(200)
    *annee_sortie : INTEGER
    *duree_minutes : INTEGER
    synopsis : TEXT
    classification : VARCHAR(10)
}

TABLE(genre, "genre") {
    *PK(id_genre) : INTEGER
    --
    *nom : VARCHAR(50)
}

TABLE(personne, "personne") {
    *PK(id_personne) : INTEGER
    --
    *nom : VARCHAR(100)
    *prenom : VARCHAR(100)
    date_naissance : DATE
}

TABLE(evaluation, "evaluation") {
    *PK(id_evaluation) : INTEGER
    --
    *FK(id_profil) : INTEGER
    *FK(id_film) : INTEGER
    *note : INTEGER
    commentaire : TEXT
    *date_evaluation : DATE
}

TABLE(visionnement, "visionnement") {
    *PK(id_visionnement) : INTEGER
    --
    *FK(id_profil) : INTEGER
    *FK(id_film) : INTEGER
    *date_debut : TIMESTAMP
    *minutes_vues : INTEGER
}

TABLE(film_genre, "film_genre") {
    *PK(FK(id_film)) : INTEGER
    *PK(FK(id_genre)) : INTEGER
}

TABLE(ma_liste, "ma_liste") {
    *PK(FK(id_profil)) : INTEGER
    *PK(FK(id_film)) : INTEGER
}

TABLE(distribution, "distribution") {
    *PK(FK(id_personne)) : INTEGER
    *PK(FK(id_film)) : INTEGER
}

TABLE(realisation, "realisation") {
    *PK(FK(id_personne)) : INTEGER
    *PK(FK(id_film)) : INTEGER
}

forfait "1" -- "0..*" utilisateur : id_forfait >
utilisateur "1" -- "1..*" profil : id_utilisateur >
profil "1" -- "0..*" evaluation : id_profil >
film "1" -- "0..*" evaluation : id_film >
profil "1" -- "0..*" visionnement : id_profil >
film "1" -- "0..*" visionnement : id_film >
film "1" -- "1..*" film_genre : id_film >
genre "1" -- "0..*" film_genre : id_genre >
profil "1" -- "0..*" ma_liste : id_profil >
film "1" -- "0..*" ma_liste : id_film >
personne "1" -- "0..*" distribution : id_personne >
film "1" -- "0..*" distribution : id_film >
personne "1" -- "0..*" realisation : id_personne >
film "1" -- "0..*" realisation : id_film >
@enduml
```

## Description des entités et associations
TODO

## Installation et utilisation
TODO

## Exemples de requêtes
TODO