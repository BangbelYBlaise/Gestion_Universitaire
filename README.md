# Gestion Universite - Projet 7 - L2 DAWM

## Technologies
- Java 11, JSP, Servlet, JSTL, JDBC
- MySQL 8.x
- Apache Tomcat 9.x
- Maven 3.x
- Eclipse IDE Enterprise

## Installation

### 1. Base de donnees MySQL
Executer le fichier : sql/universite.sql

### 2. Configurer JDBC
Ouvrir : src/main/java/com/universite/util/DBConnection.java
Modifier : DB_PASS = "votre_mot_de_passe_mysql"

### 3. Importer dans Eclipse
File -> Import -> Maven -> Existing Maven Projects
Pointer vers ce dossier -> Finish

### 4. Lancer sur Tomcat 9
Clic droit projet -> Run As -> Run on Server -> Tomcat v9.0

### 5. Acceder a l'application
http://localhost:8080/gestion-universite/

## Comptes de test
- admin@universite.td / admin123
- b.hassaballah@universite.td / enseignant123
- o.moussa@etudiant.td / etudiant123

## Modules
- Tableau de bord avec statistiques
- CRUD Etudiants avec recherche
- CRUD Enseignants avec recherche
- CRUD Filieres
- CRUD Unites d enseignement
- Saisie des notes (CC + Examen = Finale auto)
- Releve de notes imprimable
- Authentification et gestion de session
