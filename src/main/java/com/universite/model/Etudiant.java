package com.universite.model;

import java.sql.Date;

public class Etudiant {
    private int    id;
    private int    idUser;
    private String matricule;
    private String nom;
    private String prenom;
    private String email;
    private Date   dateNaissance;
    private String sexe;
    private String telephone;
    private String adresse;
    private int    idFiliere;
    private String nomFiliere;
    private int    idNiveau;
    private String libelleNiveau;
    private int    anneeInscription;

    public Etudiant() {}

    public String getNomComplet() { return prenom + " " + nom; }

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public int getIdUser() { return idUser; }
    public void setIdUser(int idUser) { this.idUser = idUser; }
    public String getMatricule() { return matricule; }
    public void setMatricule(String matricule) { this.matricule = matricule; }
    public String getNom() { return nom; }
    public void setNom(String nom) { this.nom = nom; }
    public String getPrenom() { return prenom; }
    public void setPrenom(String prenom) { this.prenom = prenom; }
    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }
    public Date getDateNaissance() { return dateNaissance; }
    public void setDateNaissance(Date dateNaissance) { this.dateNaissance = dateNaissance; }
    public String getSexe() { return sexe; }
    public void setSexe(String sexe) { this.sexe = sexe; }
    public String getTelephone() { return telephone; }
    public void setTelephone(String telephone) { this.telephone = telephone; }
    public String getAdresse() { return adresse; }
    public void setAdresse(String adresse) { this.adresse = adresse; }
    public int getIdFiliere() { return idFiliere; }
    public void setIdFiliere(int idFiliere) { this.idFiliere = idFiliere; }
    public String getNomFiliere() { return nomFiliere; }
    public void setNomFiliere(String nomFiliere) { this.nomFiliere = nomFiliere; }
    public int getIdNiveau() { return idNiveau; }
    public void setIdNiveau(int idNiveau) { this.idNiveau = idNiveau; }
    public String getLibelleNiveau() { return libelleNiveau; }
    public void setLibelleNiveau(String libelleNiveau) { this.libelleNiveau = libelleNiveau; }
    public int getAnneeInscription() { return anneeInscription; }
    public void setAnneeInscription(int anneeInscription) { this.anneeInscription = anneeInscription; }
}
