# FloraDesk – Base de données

## Description du projet

FloraDesk est une application de gestion d'un inventaire de plantes. Elle permet de gérer les catégories, les plantes, les fournisseurs, les clients et les commandes.

## Modèle des tables

La base de données `floraDesk` est composée de 7 tables :

| Table | Clé primaire (PK) | Clés étrangères (FK) |
|---|---|---|
| `categorie` | `id_categorie` | Aucune |
| `plante` | `id_plante` | `id_categorie` |
| `fournisseur` | `id_fournisseur` | Aucune |
| `fournir` | `id_fournisseur`, `id_plante` | `id_fournisseur`, `id_plante` |
| `client` | `id_client` | Aucune |
| `commande` | `id_commande` | `id_client` |
| `detail_commande` | `id_commande`, `id_plante` | `id_commande`, `id_plante` |

### Description des tables

- **categorie** : contient les catégories des plantes (Intérieur, Extérieur, Aromatique, etc.).
- **plante** : contient les informations des plantes : nom, prix de vente, stock, seuil d'alerte et catégorie.
- **fournisseur** : contient les informations des fournisseurs : nom, ville et téléphone.
- **fournir** : représente la relation plusieurs-à-plusieurs entre les plantes et les fournisseurs. Elle contient également le prix d'achat.
- **client** : contient les informations des clients : nom, ville, téléphone et email.
- **commande** : contient les commandes effectuées par les clients : date, statut et client concerné.
- **detail_commande** : contient les plantes présentes dans chaque commande, leur quantité et leur prix unitaire au moment de la commande.

### Relations entre les tables

- Une catégorie peut contenir plusieurs plantes (1:N).
- Une plante appartient à une seule catégorie (N:1).
- Un fournisseur peut fournir plusieurs plantes et une plante peut avoir plusieurs fournisseurs (N:N), via `fournir`.
- Un client peut effectuer plusieurs commandes (1:N).
- Une commande appartient à un seul client (N:1).
- Une commande peut contenir plusieurs plantes et une plante peut apparaître dans plusieurs commandes (N:N), via `detail_commande`.

## ERD – Diagramme de la base de données

```mermaid
erDiagram
    CATEGORIE ||--o{ PLANTE : contient
    PLANTE ||--o{ FOURNIR : concerne
    FOURNISSEUR ||--|{ FOURNIR : fournit
    CLIENT ||--o{ COMMANDE : effectue
    COMMANDE ||--|{ DETAIL_COMMANDE : contient
    PLANTE ||--o{ DETAIL_COMMANDE : apparait_dans

    CATEGORIE {
        int id_categorie PK
        varchar nom
    }

    PLANTE {
        int id_plante PK
        varchar nom
        decimal prix_vente
        int stock
        int seuil_alerte
        int id_categorie FK
    }

    FOURNISSEUR {
        int id_fournisseur PK
        varchar nom
        varchar ville
        varchar telephone
    }

    FOURNIR {
        int id_fournisseur PK, FK
        int id_plante PK, FK
        decimal prix_achat
    }

    CLIENT {
        int id_client PK
        varchar nom
        varchar ville
        varchar telephone
        varchar email
    }

    COMMANDE {
        int id_commande PK
        date date_commande
        varchar statut
        int id_client FK
    }

    DETAIL_COMMANDE {
        int id_commande PK, FK
        int id_plante PK, FK
        int quantite
        decimal prix_unitaire
    }
```

## Contraintes principales

- Le nom d'une catégorie est unique.
- L'email d'un client est unique.
- Le prix de vente et le prix d'achat doivent être supérieurs à zéro.
- Le stock et le seuil d'alerte doivent être positifs ou égaux à zéro.
- La quantité commandée doit être supérieure ou égale à 1.
- Le statut d'une commande peut être : `en attente`, `livrée` ou `annulée`.
- Une catégorie ne peut pas être supprimée si elle contient encore des plantes.

## Technologies utilisées

- MySQL
- Docker
- Docker Compose
- phpMyAdmin
