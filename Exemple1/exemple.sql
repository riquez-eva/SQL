-- Active: 1756996441102@@127.0.0.1@3306@exemple

DROP DATABASE IF EXISTS `exemple`;

CREATE DATABASE `exemple`;

USE `exemple`;

CREATE TABLE dept (
	nodept 		varchar(50) NOT NULL PRIMARY KEY,
	nom 		varchar(50) NOT NULL,
	noregion 	varchar(50) NOT NULL
);

CREATE TABLE employe(
	noemp 		int NOT NULL PRIMARY KEY,
	nom 		varchar(50) NOT NULL,
	prenom 		varchar(50) NOT NULL,
	dateemb 	datetime NOT NULL,
	nosup 		varchar(50) NULL,
	titre 		varchar(50) NOT NULL,
	nodep 		varchar(50) NOT NULL REFERENCES dept(nodept),
	salaire 	decimal(18, 0) NOT NULL,
	tauxcom 	decimal(18, 0) NULL
);



INSERT INTO  dept  ( nodept ,  nom ,  noregion ) VALUES ('10', 'finance', '1');
INSERT INTO  dept  ( nodept ,  nom ,  noregion ) VALUES ('20', 'atelier', '2');
INSERT INTO  dept  ( nodept ,  nom ,  noregion ) VALUES ('30', 'atelier', '3');
INSERT INTO  dept  ( nodept ,  nom ,  noregion ) VALUES ('31', 'vente', '1');
INSERT INTO  dept  ( nodept ,  nom ,  noregion ) VALUES ('32', 'vente', '2');
INSERT INTO  dept  ( nodept ,  nom ,  noregion ) VALUES ('33', 'vente', '3');
INSERT INTO  dept  ( nodept ,  nom ,  noregion ) VALUES ('34', 'vente', '4');
INSERT INTO  dept  ( nodept ,  nom ,  noregion ) VALUES ('35', 'vente', '5');
INSERT INTO  dept  ( nodept ,  nom ,  noregion ) VALUES ('41', 'distribution', '1');
INSERT INTO  dept  ( nodept ,  nom ,  noregion ) VALUES ('42', 'distribution', '2');
INSERT INTO  dept  ( nodept ,  nom ,  noregion ) VALUES ('43', 'distribution', '3');
INSERT INTO  dept  ( nodept ,  nom ,  noregion ) VALUES ('44', 'distribution', '4');
INSERT INTO  dept  ( nodept ,  nom ,  noregion ) VALUES ('45', 'distribution', '5');
INSERT INTO  dept  ( nodept ,  nom ,  noregion ) VALUES ('50', 'administration', '1');




INSERT INTO  employe  ( noemp ,  nom ,  prenom ,  dateemb ,  nosup ,  titre ,  nodep ,  salaire ,  tauxcom ) VALUES (1, 'patamob', 'adhémar', '20000326', NULL, 'président', '50', 50000, NULL);
INSERT INTO  employe  ( noemp ,  nom ,  prenom ,  dateemb ,  nosup ,  titre ,  nodep ,  salaire ,  tauxcom ) VALUES (2, 'zeublouse', 'agathe', '20000415', '1', 'dir.distrib', '41', 35000, NULL);
INSERT INTO  employe  ( noemp ,  nom ,  prenom ,  dateemb ,  nosup ,  titre ,  nodep ,  salaire ,  tauxcom ) VALUES (3, 'kuzbidon', 'alex', '20000505', '1', 'dir.vente', '31', 34000, NULL);
INSERT INTO  employe  ( noemp ,  nom ,  prenom ,  dateemb ,  nosup ,  titre ,  nodep ,  salaire ,  tauxcom ) VALUES (4, 'locale', 'anasthasie', '20000525', '1', 'dir.finance', '10', 36000, NULL);
INSERT INTO  employe  ( noemp ,  nom ,  prenom ,  dateemb ,  nosup ,  titre ,  nodep ,  salaire ,  tauxcom ) VALUES (5, 'teutmaronne', 'armand', '20000614', '1', 'dir.administratif', '50', 36000, NULL);
INSERT INTO  employe  ( noemp ,  nom ,  prenom ,  dateemb ,  nosup ,  titre ,  nodep ,  salaire ,  tauxcom ) VALUES (6, 'zoudanlkou', 'debbie', '20000704', '2', 'chef entrepot', '41', 25000, NULL);
INSERT INTO  employe  ( noemp ,  nom ,  prenom ,  dateemb ,  nosup ,  titre ,  nodep ,  salaire ,  tauxcom ) VALUES (7, 'rivenbusse', 'elsa', '20000724', '2', 'chef entrepot', '42', 24000, NULL);
INSERT INTO  employe  ( noemp ,  nom ,  prenom ,  dateemb ,  nosup ,  titre ,  nodep ,  salaire ,  tauxcom ) VALUES (8, 'ardelpic', 'helmut', '20000813', '2', 'chef entrepot', '43', 23000, NULL);
INSERT INTO  employe  ( noemp ,  nom ,  prenom ,  dateemb ,  nosup ,  titre ,  nodep ,  salaire ,  tauxcom ) VALUES (9, 'peursconla', 'humphrey', '20000902', '2', 'chef entrepot', '44', 22000, NULL);
INSERT INTO  employe  ( noemp ,  nom ,  prenom ,  dateemb ,  nosup ,  titre ,  nodep ,  salaire ,  tauxcom ) VALUES (10, 'vrante', 'helena', '20000922', '2', 'chef entrepot', '45', 21000, NULL);
INSERT INTO  employe  ( noemp ,  nom ,  prenom ,  dateemb ,  nosup ,  titre ,  nodep ,  salaire ,  tauxcom ) VALUES (11, 'melusine', 'enfaillite', '20001012', '3', 'représentant', '31', 25000, 10);
INSERT INTO  employe  ( noemp ,  nom ,  prenom ,  dateemb ,  nosup ,  titre ,  nodep ,  salaire ,  tauxcom ) VALUES (12, 'eurktumeme', 'odile', '20001101', '3', 'représentant', '32', 26000, 12);
INSERT INTO  employe  ( noemp ,  nom ,  prenom ,  dateemb ,  nosup ,  titre ,  nodep ,  salaire ,  tauxcom ) VALUES (13, 'hotdeugou', 'olaf', '20001121', '3', 'représentant', '33', 27000, 10);
INSERT INTO  employe  ( noemp ,  nom ,  prenom ,  dateemb ,  nosup ,  titre ,  nodep ,  salaire ,  tauxcom ) VALUES (14, 'odlavieille', 'pacome', '20001211', '3', 'représentant', '34', 25000, 15);
INSERT INTO  employe  ( noemp ,  nom ,  prenom ,  dateemb ,  nosup ,  titre ,  nodep ,  salaire ,  tauxcom ) VALUES (15, 'amartakaldire', 'quentin', '20001221', '3', 'représentant', '35', 23000, 17);
INSERT INTO  employe  ( noemp ,  nom ,  prenom ,  dateemb ,  nosup ,  titre ,  nodep ,  salaire ,  tauxcom ) VALUES (16, 'traibien', 'samira', '20001231', '6', 'secrétaire', '41', 15000, NULL);
INSERT INTO  employe  ( noemp ,  nom ,  prenom ,  dateemb ,  nosup ,  titre ,  nodep ,  salaire ,  tauxcom ) VALUES (17, 'fonfec', 'sophie', '20010110', '6', 'secrétaire', '41', 14000, NULL);
INSERT INTO  employe  ( noemp ,  nom ,  prenom ,  dateemb ,  nosup ,  titre ,  nodep ,  salaire ,  tauxcom ) VALUES (18, 'fairent', 'teddy', '20010120', '7', 'secrétaire', '42', 13000, NULL);
INSERT INTO  employe  ( noemp ,  nom ,  prenom ,  dateemb ,  nosup ,  titre ,  nodep ,  salaire ,  tauxcom ) VALUES (19, 'blaireur', 'terry', '20010209', '7', 'secrétaire', '42', 13000, NULL);
INSERT INTO  employe  ( noemp ,  nom ,  prenom ,  dateemb ,  nosup ,  titre ,  nodep ,  salaire ,  tauxcom ) VALUES (20, 'ajerre', 'tex', '20010209', '8', 'secrétaire', '43', 13000, NULL);
INSERT INTO  employe  ( noemp ,  nom ,  prenom ,  dateemb ,  nosup ,  titre ,  nodep ,  salaire ,  tauxcom ) VALUES (21, 'chmonfisse', 'thierry', '20010219', '8', 'secrétaire', '43', 12000, NULL);
INSERT INTO  employe  ( noemp ,  nom ,  prenom ,  dateemb ,  nosup ,  titre ,  nodep ,  salaire ,  tauxcom ) VALUES (22, 'phototetedemort', 'thomas', '20010219', '9', 'secrétaire', '44', 22500, NULL);
INSERT INTO  employe  ( noemp ,  nom ,  prenom ,  dateemb ,  nosup ,  titre ,  nodep ,  salaire ,  tauxcom ) VALUES (23, 'kaecoute', 'xavier', '20010301', '9', 'secrétaire', '34', 11500, NULL);
INSERT INTO  employe  ( noemp ,  nom ,  prenom ,  dateemb ,  nosup ,  titre ,  nodep ,  salaire ,  tauxcom ) VALUES (24, 'adrouille-toutltan', 'yves', '20010311', '10', 'secrétaire', '45', 11000, NULL);
INSERT INTO  employe  ( noemp ,  nom ,  prenom ,  dateemb ,  nosup ,  titre ,  nodep ,  salaire ,  tauxcom ) VALUES (25, 'anchier', 'yvon', '20010321', '10', 'secrétaire', '45', 10000, NULL);



-- 1. Afficher toutes les informations concernant les employés :
SELECT *
FROM employe;

-- 2. Afficher toutes les informations concernant les départements.
SELECT * FROM dept;

--3. Afficher le nom, la date d'embauche, le numéro du supérieur, le numéro de département et le salaire de tous les employés.

SELECT nom, dateemb, nosup, nodep, salaire
FROM employe;

-- 4. Afficher le titre de tous les employés.

select titre 
FROM employe;

-- 5. Afficher les différentes valeurs des titres des employés.

SELECT DISTINCT titre
from employe;

--6. Afficher le nom, le numéro d'employé et le numéro du département des employés dont le titre est « Secrétaire ».

select nom, noemp, nodep
from employe
WHERE titre = 'secretaire';

--7. Afficher le nom et le numéro de département dont le numéro de département est supérieur à 40.

select nom, nodep
FROM employe
where nodep>40;

--8. Afficher le nom et le prénom des employés dont le nom est alphabétiquement antérieur au prénom.

SELECT nom, prenom
from employe
where nom < prenom;

--9. Afficher le nom, le salaire et le numéro du département des employés dont le titre est « Représentant », le numéro de département est 35 et le salaire est supérieur à 20000.

select nom, salaire, nodep
from employe
WHERE titre = 'representant' AND nodep = 35 AND salaire > 2000;

--10. Afficher le nom, le titre et le salaire des employés dont le titre est « Représentant » ou dont le titre est « Président ».

SELECT nom, titre, salaire
from employe
where titre = 'representant' OR titre = 'president';

--11. Afficher le nom, le titre, le numéro de département, le salaire des employés du département 34, dont le titre est « Représentant » ou « Secrétaire ».

SELECT nom, titre, nodep, salaire
from employe
WHERE nodep = 34 AND (titre = 'representant' OR titre = 'secretaire');

--12.
SELECT nom, titre, nodep, salaire
from employe
where titre = 'representant' OR (titre = 'secretaire' AND nodep = 34);

--13. Afficher le nom, et le salaire des employés dont le salaire est compris entre 20000 et 30000.

SELECT nom, salaire
from employe
where salaire BETWEEN 20000 AND 30000;

--15. Afficher le nom des employés commençant par la lettre « H ».

select nom
FROM employe
WHERE nom LIKE 'H%';

--16. Afficher le nom des employés se terminant par la lettre « n ».

SELECT nom
from employe
WHERE nom LIKE '%e';

--17. Afficher le nom des employés contenant la lettre « u » en 3ème position.

SELECT nom
FROM employe
where nom LIKE '__u%';

--18. Afficher le salaire et le nom des employés du service 41 classés par salaire croissant.

SELECT salaire, nom
FROM employe
where nodep = 41 ORDER BY salaire ASC;

--19. Afficher le salaire et le nom des employés du service 41 classés par salaire décroissant.

SELECT salaire, nom
FROM employe
where nodep = 41 ORDER BY salaire DESC;

--20. Afficher le titre, le salaire et le nom des employés classés par titre croissant et par salaire décroissant.

SELECT salaire, nom
FROM employe
ORDER BY nom ASC, salaire DESC;

--21. Afficher le taux de commission, le salaire et le nom des employés classés par taux de commission croissante.

SELECT tauxcom, salaire, nom
FROM employe
WHERE tauxcom IS NOT NULL
ORDER BY tauxcom ASC;

--22. Afficher le nom, le salaire, le taux de commission et le titre des employés dont le taux de commission n'est pas renseigné.

SELECT nom, salaire, tauxcom, titre
from employe
where tauxcom IS NULL;

--23. Afficher le nom, le salaire, le taux de commission et le titre des employés dont le taux de commission est renseigné.

SELECT nom, salaire, tauxcom, titre
FROM employe
where tauxcom IS NOT NULL;

--24. Afficher le nom, le salaire, le taux de commission, le titre des employés dont le taux de commission est inférieur à 15.

SELECT nom, salaire, tauxcom, titre
from employe
where tauxcom < 15;

--25. Afficher le nom, le salaire, le taux de commission, le titre des employés dont le taux de commission est supérieur à 15.

SELECT nom, salaire, tauxcom, titre
from employe
where tauxcom > 15;

--26. Afficher le nom, le salaire, le taux de commission et la commission des employés dont le taux de commission n'est pas nul. (la commission est calculée en multipliant le salaire par le taux de commission)

select nom, salaire, tauxcom, tauxcom*salaire as 'commission'
from employe
where tauxcom AND salaire IS NOT NULL;

--27. Afficher le nom, le salaire, le taux de commission, la commission des employés dont le taux de commission n'est pas nul, classé par taux de commission croissant.

SELECT nom, salaire, tauxcom, tauxcom*salaire as 'commission'
from employe
where tauxcom AND salaire IS NOT NULL
ORDER BY commission ASC;

--28. Afficher le nom et le prénom (concaténés) des employés. Renommer les colonnes

SELECT CONCAT(nom, prenom) as chaineconcat
from employe;

--29. Afficher les 5 premières lettres du nom des employés.

select SUBSTRING(nom, 1, 5)
from employe;

--30. Afficher le nom et le rang de la lettre « r » dans le nom des employés.

select nom, POSITION('r' IN nom) AS norang_r
from employe;

--31. Afficher le nom, le nom en majuscule et le nom en minuscule de l'employé dont le nom est Vrante.

SELECT
CASE 
	WHEN nom = 'Vrante' THEN nom  
	ELSE  UPPER(nom)
END AS nom_maj
FROM employe;

--32. Afficher le nom et le nombre de caractères du nom des employés.

select nom, length(nom) as length_nom
from employe;

--33. Rechercher le prénom des employés et le numéro de la région de leur département. 

select e.prenom, d.noregion
from employe e
join dept d on e.nodep=d.nodept;

--34. Rechercher le numéro du département, le nom du département, le nom des employés classés par numéro de département (renommer les tables utilisées). 

SELECT e.nodep, d.nom, e.nom 
FROM employe e
join dept d on d.nom = e.nom
ORDER BY d.nodept ASC;

--35. Rechercher le nom des employés du département Distribution.

SELECT e.nom
from employe e
join dept d ON e.nodep=d.nodept
where d.nom = 'distribution';

--36. Rechercher le nom et le salaire des employés qui gagnent plus que leur patron, et le nom et le salaire de leur patron. 

SELECT moinsun.prenom, patron.prenom as 'chef', patron.salaire as 'salaireChef', moinsun.salaire as 'salaireMoinsUn'
from employe patron
JOIN employe moinsun ON patron.noemp = moinsun.nosup
where moinsun.salaire > patron.salaire;


--37. Rechercher le nom et le titre des employés qui ont le même titre que Amartakaldire.

SELECT nom, titre
from employe
WHERE titre IN (SELECT titre
from employe 
where nom = 'Amartakaldire');

--38. Rechercher le nom, le salaire et le numéro de département des employés qui gagnent plus qu'un seul employé du département 31, classés par numéro de département et salaire. 


SELECT nom, salaire, nodep
FROM employe 
WHERE salaire > ANY (SELECT salaire
from employe
where nodep = 31)
ORDER BY nodep, salaire ;

--la sousrequete toute seule
SELECT salaire, nodep, nom
from employe
where nodep = '31';


--39. Rechercher le nom, le salaire et le numéro de département des employés qui gagnent plus que tous les employés du département 31, classés par numéro de département et salaire. 

SELECT nom, salaire, nodep
FROM employe 
WHERE salaire > ALL (SELECT salaire
from employe
where nodep = 31)
ORDER BY nodep, salaire ;


-- 40. Rechercher le nom et le titre des employés du service 31 qui ont un titre que l'on trouve dans le département 32. 

SELECT titre, nodep
FROM employe
WHERE nodep = 31 AND titre IN (SELECT titre
FROM employe
WHERE  nodep = 32);

--41. Rechercher le nom et le titre des employés du service 31 qui ont un titre l'on ne trouve pas dans le département 32. 

SELECT titre, nodep
FROM employe
WHERE nodep = 31 AND titre NOT IN (SELECT titre
FROM employe
WHERE  nodep = 32);

--42. Rechercher le nom, le titre et le salaire des employés qui ont le même titre et le même salaire que Fairant. 

SELECT nom, titre, salaire
FROM employe
WHERE (titre, salaire) = (SELECT titre, salaire
from employe
WHERE nom = 'Fairent');

--43. Rechercher le numéro de département, le nom du département, le nom des employés, en affichant aussi les départements dans lesquels il n'y a personne, classés par numéro de département. 

SELECT e.nodep, d.nom, e.nom
FROM dept d
LEFT JOIN employe e ON e.nodep = d.nodept;

SELECT AVG(salaire), nodep
FROM employe
group by nodep;

--44. Calculer le nombre d'employés de chaque titre.

Select COUNT(noemp)
FROM employe ;

--45. Calculer la moyenne des salaires et leur somme, par région.

SELECT AVG(salaire), SUM(salaire), nodep
FROM employe
GROUP BY nodep ;


SELECT *
FROM employe
WHERE salaire > 30000;

SELECT nodep, AVG(salaire) AS moyenne
FROM employe
GROUP BY nodep
HAVING AVG(salaire) > 30000;


--46. Afficher les numéros des départements ayant au moins 3 employés. 

SELECT COUNT(noemp) as 'nbreEmployes', nodep
from employe
GROUP BY nodep
HAVING count(noemp) >= 3;

--47. Afficher les lettres qui sont l'initiale d'au moins trois employés. 

SELECT SUBSTRING(nom, 1, 1) as initale, COUNT(nom) as nb_employes
from employe
GROUP BY SUBSTRING(nom, 1, 1)
HAVING COUNT(nom)  >= 3;

--48. Rechercher le salaire maximum et le salaire minimum parmi tous les salariés et l'écart entre les deux. 

SELECT MAX(salaire), MIN(salaire), MAX(salaire) - MIN(salaire) as ecart
FROM employe
HAVING MAX(salaire) - MIN(salaire);

--49. Rechercher le nombre de titres différents. 

SELECT COUNT(DISTINCT titre) as titre
from employe;

--50. Pour chaque titre, compter le nombre d'employés possédant ce titre. 

SELECT COUNT(nom) as nbr_employe, titre
from employe
GROUP BY titre
ORDER BY COUNT(nom) DESC;

--51. Pour chaque nom de département, afficher le nom du département et le nombre d'employés.

SELECT nodep, COUNT(noemp)
FROM employe
GROUP BY nodep;

--52. Rechercher les titres et la moyenne des salaires par titre dont la moyenne est supérieure à la moyenne des salaires des Représentants.

SELECT AVG(salaire) as moyenne, titre
from employe
group by titre
HAVING AVG(salaire) > (SELECT AVG(salaire)
from employe WHERE titre  ='representant');

--53. Rechercher le nombre de salaires renseignés et le nombre de taux de commission renseignés. 

SELECT COUNT(salaire) as salaire, COUNT(tauxcom) as tauxcom
from employe;