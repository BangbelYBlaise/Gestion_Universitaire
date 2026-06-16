package com.universite.model;

public class Niveau {
    private int    id;
    private String libelle;
    private int    annee;

    public Niveau() {}

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public String getLibelle() { return libelle; }
    public void setLibelle(String libelle) { this.libelle = libelle; }
    public int getAnnee() { return annee; }
    public void setAnnee(int annee) { this.annee = annee; }
}
