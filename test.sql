DROP DATABASE IF EXISTS `test`;

CREATE DATABASE `test`;

USE `test`;


CREATE TABLE clients(
    cli_num INT NOT NULL PRIMARY KEY AUTO_INCREMENT, 
    cli_nom VARCHAR(50) NOT NULL,
    cli_adresse VARCHAR(50),
    cli_tel VARCHAR(50)
);

CREATE TABLE commande(
    com_num INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
    cli_num INT NOT NULL,
    com_date DATE NOT NULL,
    com_obs VARCHAR(100) NOT NULL,
    FOREIGN KEY (cli_num) REFERENCES clients (cli_num)
);

CREATE TABLE detail(
    com_num INT NOT NULL,
    pro_num INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
    det_qte INT NOT NULL,
    FOREIGN KEY (com_num) REFERENCES commande (com_num)
);

CREATE TABLE produit(
    pro_num INT NOT NULL, 
    pro_libelle VARCHAR(50) NOT NULL,
    pro_description VARCHAR(50),
    FOREIGN KEY (pro_num) REFERENCES detail (pro_num)
);