package com.universite.model;

public class Note {
    private int    id;
    private int    idEtudiant;
    private String nomEtudiant;
    private String matriculeEtudiant;
    private int    idUE;
    private String codeUE;
    private String nomUE;
    private double coefficient;
    private double noteCC;
    private double noteExam;
    private double noteFinale;
    private String anneeAcad;

    public Note() {}

    public String getMention() {
        if (noteFinale >= 16) return "Tres Bien";
        if (noteFinale >= 14) return "Bien";
        if (noteFinale >= 12) return "Assez Bien";
        if (noteFinale >= 10) return "Passable";
        return "Insuffisant";
    }

    public boolean isValide() { return noteFinale >= 10; }

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public int getIdEtudiant() { return idEtudiant; }
    public void setIdEtudiant(int idEtudiant) { this.idEtudiant = idEtudiant; }
    public String getNomEtudiant() { return nomEtudiant; }
    public void setNomEtudiant(String nomEtudiant) { this.nomEtudiant = nomEtudiant; }
    public String getMatriculeEtudiant() { return matriculeEtudiant; }
    public void setMatriculeEtudiant(String matriculeEtudiant) { this.matriculeEtudiant = matriculeEtudiant; }
    public int getIdUE() { return idUE; }
    public void setIdUE(int idUE) { this.idUE = idUE; }
    public String getCodeUE() { return codeUE; }
    public void setCodeUE(String codeUE) { this.codeUE = codeUE; }
    public String getNomUE() { return nomUE; }
    public void setNomUE(String nomUE) { this.nomUE = nomUE; }
    public double getCoefficient() { return coefficient; }
    public void setCoefficient(double coefficient) { this.coefficient = coefficient; }
    public double getNoteCC() { return noteCC; }
    public void setNoteCC(double noteCC) { this.noteCC = noteCC; }
    public double getNoteExam() { return noteExam; }
    public void setNoteExam(double noteExam) { this.noteExam = noteExam; }
    public double getNoteFinale() { return noteFinale; }
    public void setNoteFinale(double noteFinale) { this.noteFinale = noteFinale; }
    public String getAnneeAcad() { return anneeAcad; }
    public void setAnneeAcad(String anneeAcad) { this.anneeAcad = anneeAcad; }
}
