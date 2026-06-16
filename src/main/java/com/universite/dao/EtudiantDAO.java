package com.universite.dao;

import com.universite.model.Etudiant;
import com.universite.util.DBConnection;
import java.sql.*;
import java.util.*;

public class EtudiantDAO {

    private static final String SELECT_BASE =
        "SELECT e.*, u.nom, u.prenom, u.email, f.nom_filiere, n.libelle " +
        "FROM etudiant e " +
        "JOIN utilisateur u ON e.id_user = u.id_user " +
        "JOIN filiere f ON e.id_filiere = f.id_filiere " +
        "JOIN niveau n ON e.id_niveau = n.id_niveau ";

    public List<Etudiant> findAll() {
        List<Etudiant> list = new ArrayList<>();
        try (Connection conn = DBConnection.getConnection();
             Statement st = conn.createStatement();
             ResultSet rs = st.executeQuery(SELECT_BASE + "ORDER BY u.nom, u.prenom")) {
            while (rs.next()) list.add(mapRow(rs));
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    public List<Etudiant> search(String keyword) {
        List<Etudiant> list = new ArrayList<>();
        String sql = SELECT_BASE +
            "WHERE u.nom LIKE ? OR u.prenom LIKE ? OR e.matricule LIKE ? OR f.nom_filiere LIKE ? " +
            "ORDER BY u.nom";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            String kw = "%" + keyword + "%";
            ps.setString(1,kw); ps.setString(2,kw);
            ps.setString(3,kw); ps.setString(4,kw);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) list.add(mapRow(rs));
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    public Etudiant findById(int id) {
        String sql = SELECT_BASE + "WHERE e.id_etudiant = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return mapRow(rs);
        } catch (SQLException e) { e.printStackTrace(); }
        return null;
    }

    public boolean insert(Etudiant etudiant, String motDePasse) {
        String sqlUser = "INSERT INTO utilisateur (nom,prenom,email,mot_de_passe,role) VALUES (?,?,?,MD5(?),'ETUDIANT')";
        String sqlEtu  = "INSERT INTO etudiant (id_user,matricule,date_naissance,sexe,telephone,adresse,id_filiere,id_niveau,annee_inscription) VALUES (?,?,?,?,?,?,?,?,?)";
        Connection conn = null;
        try {
            conn = DBConnection.getConnection();
            conn.setAutoCommit(false);

            PreparedStatement psU = conn.prepareStatement(sqlUser, Statement.RETURN_GENERATED_KEYS);
            psU.setString(1, etudiant.getNom());
            psU.setString(2, etudiant.getPrenom());
            psU.setString(3, etudiant.getEmail());
            psU.setString(4, motDePasse);
            psU.executeUpdate();
            ResultSet keys = psU.getGeneratedKeys();
            int idUser = 0;
            if (keys.next()) idUser = keys.getInt(1);

            PreparedStatement psE = conn.prepareStatement(sqlEtu);
            psE.setInt(1, idUser);
            psE.setString(2, etudiant.getMatricule());
            psE.setDate(3, etudiant.getDateNaissance());
            psE.setString(4, etudiant.getSexe());
            psE.setString(5, etudiant.getTelephone());
            psE.setString(6, etudiant.getAdresse());
            psE.setInt(7, etudiant.getIdFiliere());
            psE.setInt(8, etudiant.getIdNiveau());
            psE.setInt(9, etudiant.getAnneeInscription());
            psE.executeUpdate();

            conn.commit();
            return true;
        } catch (SQLException e) {
            e.printStackTrace();
            try { if (conn != null) conn.rollback(); } catch (SQLException ex) { ex.printStackTrace(); }
        } finally {
            try { if (conn != null) { conn.setAutoCommit(true); conn.close(); } } catch (SQLException ex) { ex.printStackTrace(); }
        }
        return false;
    }

    public boolean update(Etudiant etudiant) {
        String sqlU = "UPDATE utilisateur SET nom=?,prenom=?,email=? WHERE id_user=?";
        String sqlE = "UPDATE etudiant SET matricule=?,date_naissance=?,sexe=?,telephone=?,adresse=?,id_filiere=?,id_niveau=? WHERE id_etudiant=?";
        Connection conn = null;
        try {
            conn = DBConnection.getConnection();
            conn.setAutoCommit(false);

            PreparedStatement psU = conn.prepareStatement(sqlU);
            psU.setString(1, etudiant.getNom());
            psU.setString(2, etudiant.getPrenom());
            psU.setString(3, etudiant.getEmail());
            psU.setInt(4, etudiant.getIdUser());
            psU.executeUpdate();

            PreparedStatement psE = conn.prepareStatement(sqlE);
            psE.setString(1, etudiant.getMatricule());
            psE.setDate(2, etudiant.getDateNaissance());
            psE.setString(3, etudiant.getSexe());
            psE.setString(4, etudiant.getTelephone());
            psE.setString(5, etudiant.getAdresse());
            psE.setInt(6, etudiant.getIdFiliere());
            psE.setInt(7, etudiant.getIdNiveau());
            psE.setInt(8, etudiant.getId());
            psE.executeUpdate();

            conn.commit();
            return true;
        } catch (SQLException e) {
            e.printStackTrace();
            try { if (conn != null) conn.rollback(); } catch (SQLException ex) { ex.printStackTrace(); }
        } finally {
            try { if (conn != null) { conn.setAutoCommit(true); conn.close(); } } catch (SQLException ex) { ex.printStackTrace(); }
        }
        return false;
    }

    public boolean delete(int id) {
        String sql = "DELETE FROM utilisateur WHERE id_user = (SELECT id_user FROM etudiant WHERE id_etudiant = ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    public int count() {
        String sql = "SELECT COUNT(*) FROM etudiant";
        try (Connection conn = DBConnection.getConnection();
             Statement st = conn.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            if (rs.next()) return rs.getInt(1);
        } catch (SQLException e) { e.printStackTrace(); }
        return 0;
    }

    private Etudiant mapRow(ResultSet rs) throws SQLException {
        Etudiant e = new Etudiant();
        e.setId(rs.getInt("id_etudiant"));
        e.setIdUser(rs.getInt("id_user"));
        e.setMatricule(rs.getString("matricule"));
        e.setNom(rs.getString("nom"));
        e.setPrenom(rs.getString("prenom"));
        e.setEmail(rs.getString("email"));
        e.setDateNaissance(rs.getDate("date_naissance"));
        e.setSexe(rs.getString("sexe"));
        e.setTelephone(rs.getString("telephone"));
        e.setAdresse(rs.getString("adresse"));
        e.setIdFiliere(rs.getInt("id_filiere"));
        e.setNomFiliere(rs.getString("nom_filiere"));
        e.setIdNiveau(rs.getInt("id_niveau"));
        e.setLibelleNiveau(rs.getString("libelle"));
        e.setAnneeInscription(rs.getInt("annee_inscription"));
        return e;
    }
}
