
-- CREATE IF NOT EXISTS DATABASE floraDesk;
-- USE floradesk;

-- CATEGORIE
CREATE TABLE categorie(
    id_categorie INT PRIMARY KEY AUTO_INCREMENT,
    nom VARCHAR(100) NOT NULL 
);

-- PLANTE
CREATE TABLE plante (
    id_plante INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    prix_vente DECIMAL(10,2) NOT NULL CHECK (prix_vente > 0),
    stock INT NOT NULL DEFAULT 0 CHECK (stock >= 0),
    seuil_alerte INT NOT NULL CHECK (seuil_alerte >= 0),
    id_categorie INT NOT NULL,

    FOREIGN KEY (id_categorie)
        REFERENCES categorie(id_categorie)
        ON DELETE RESTRICT
);

-- FOURNISSEUR
CREATE TABLE fournisseur (
    id_fournisseur INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    ville VARCHAR(100) NOT NULL,
    telephone VARCHAR(20) NOT NULL
);

-- FOURNIR
CREATE TABLE fournir (
    id_fournisseur INT NOT NULL,
    id_plante INT NOT NULL,
    prix_achat DECIMAL(10,2) NOT NULL CHECK (prix_achat > 0),

    PRIMARY KEY (id_fournisseur, id_plante),

    FOREIGN KEY (id_fournisseur)
        REFERENCES fournisseur(id_fournisseur)
        ON DELETE CASCADE,

    FOREIGN KEY (id_plante)
        REFERENCES plante(id_plante)
        ON DELETE CASCADE
);

-- CLIENT
CREATE TABLE client (
    id_client INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    ville VARCHAR(100) NOT NULL,
    telephone VARCHAR(20) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE
);

-- COMMANDE
CREATE TABLE commande (
    id_commande INT AUTO_INCREMENT PRIMARY KEY,
    date_commande DATE NOT NULL,
    statut ENUM('en attente', 'livrée', 'annulée')
        NOT NULL DEFAULT 'en attente',
    id_client INT NOT NULL,

    FOREIGN KEY (id_client)
        REFERENCES client(id_client)
        ON DELETE RESTRICT
);

-- DETAIL_COMMANDE
CREATE TABLE detail_commande (
    id_commande INT NOT NULL,
    id_plante INT NOT NULL,
    quantite INT NOT NULL CHECK (quantite >= 1),
    prix_unitaire DECIMAL(10,2) NOT NULL CHECK (prix_unitaire > 0),

    PRIMARY KEY (id_commande, id_plante),

    FOREIGN KEY (id_commande)
        REFERENCES commande(id_commande)
        ON DELETE CASCADE,

    FOREIGN KEY (id_plante)
        REFERENCES plante(id_plante)
        ON DELETE RESTRICT
);
