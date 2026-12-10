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
TODO

## Description des entités et associations
TODO

## Installation et utilisation
TODO

## Exemples de requêtes
TODO