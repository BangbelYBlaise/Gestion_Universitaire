package com.universite.dao;

import com.universite.model.Enseignant;
import com.universite.util.DBConnection;
import java.sql.*;
import java.util.*;

public class EnseignantDAO {

    private static final String SELECT_BASE =
        "SELECT ens.*, u.nom, u.prenom, u.email FROM enseignant ens " +
        "JOIN utilisateur u ON ens.id_user = u.id_user ";

    public List<Enseignant> findAll() {
        List<Enseignant> list = new ArrayList<>();
        try (Connection conn = DBConnection.getConnection();
             Statement st = conn.createStatement();
             ResultSet rs = st.executeQuery(SELECT_BASE + "ORDER BY u.nom")) {
            while (rs.next()) list.add(mapRow(rs));
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    public List<Enseignant> search(String keyword) {
        List<Enseignant> list = new ArrayList<>();
        String sql = SELECT_BASE +
            "WHERE u.nom LIKE ? OR u.prenom LIKE ? OR ens.matricule_ens LIKE ? OR ens.specialite LIKE ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            String kw = "%" + keyword + "%";
            ps.setString(1,kw); ps.setString(2,kw); ps.setString(3,kw); ps.setString(4,kw);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) list.add(mapRow(rs));
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    public Enseignant findById(int id) {
        String sql = SELECT_BASE + "WHERE ens.id_enseignant = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return mapRow(rs);
        } catch (SQLException e) { e.printStackTrace(); }
        return null;
    }

    public boolean insert(Enseignant ens, String motDePasse) {
        String sqlU = "INSERT INTO utilisateur (nom,prenom,email,mot_de_passe,role) VALUES (?,?,?,MD5(?),'ENSEIGNANT')";
        String sqlE = "INSERT INTO enseignant (id_user,matricule_ens,specialite,grade,telephone) VALUES (?,?,?,?,?)";
        Connection conn = null;
        try {
            conn = DBConnection.getConnection();
            conn.setAutoCommit(false);
            PreparedStatement psU = conn.prepareStatement(sqlU, Statement.RETURN_GENERATED_KEYS);
            psU.setString(1,ens.getNom()); psU.setString(2,ens.getPrenom());
            psU.setString(3,ens.getEmail()); psU.setString(4,motDePasse);
            psU.executeUpdate();
            ResultSet keys = psU.getGeneratedKeys();
            int idUser = 0;
            if (keys.next()) idUser = keys.getInt(1);
            PreparedStatement psE = conn.prepareStatement(sqlE);
            psE.setInt(1,idUser); psE.setString(2,ens.getMatricule());
            psE.setString(3,ens.getSpecialite()); psE.setString(4,ens.getGrade());
            psE.setString(5,ens.getTelephone());
            psE.executeUpdate();
            conn.commit();
            return true;
        } catch (SQLException e) {
            e.printStackTrace();
            try { if (conn!=null) conn.rollback(); } catch (SQLException ex) { ex.printStackTrace(); }
        } finally {
            try { if (conn!=null) { conn.setAutoCommit(true); conn.close(); } } catch (SQLException ex) { ex.printStackTrace(); }
        }
        return false;
    }

    public boolean update(Enseignant ens) {
        String sqlU = "UPDATE utilisateur SET nom=?,prenom=?,email=? WHERE id_user=?";
        String sqlE = "UPDATE enseignant SET matricule_ens=?,specialite=?,grade=?,telephone=? WHERE id_enseignant=?";
        Connection conn = null;
        try {
            conn = DBConnection.getConnection();
            conn.setAutoCommit(false);
            PreparedStatement psU = conn.prepareStatement(sqlU);
            psU.setString(1,ens.getNom()); psU.setString(2,ens.getPrenom());
            psU.setString(3,ens.getEmail()); psU.setInt(4,ens.getIdUser());
            psU.executeUpdate();
            PreparedStatement psE = conn.prepareStatement(sqlE);
            psE.setString(1,ens.getMatricule()); psE.setString(2,ens.getSpecialite());
            psE.setString(3,ens.getGrade()); psE.setString(4,ens.getTelephone());
            psE.setInt(5,ens.getId());
            psE.executeUpdate();
            conn.commit();
            return true;
        } catch (SQLException e) {
            e.printStackTrace();
            try { if (conn!=null) conn.rollback(); } catch (SQLException ex) { ex.printStackTrace(); }
        } finally {
            try { if (conn!=null) { conn.setAutoCommit(true); conn.close(); } } catch (SQLException ex) { ex.printStackTrace(); }
        }
        return false;
    }

    public boolean delete(int id) {
        String sql = "DELETE FROM utilisateur WHERE id_user = (SELECT id_user FROM enseignant WHERE id_enseignant = ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    public int count() {
        String sql = "SELECT COUNT(*) FROM enseignant";
        try (Connection conn = DBConnection.getConnection();
             Statement st = conn.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            if (rs.next()) return rs.getInt(1);
        } catch (SQLException e) { e.printStackTrace(); }
        return 0;
    }

    private Enseignant mapRow(ResultSet rs) throws SQLException {
        Enseignant e = new Enseignant();
        e.setId(rs.getInt("id_enseignant"));
        e.setIdUser(rs.getInt("id_user"));
        e.setMatricule(rs.getString("matricule_ens"));
        e.setNom(rs.getString("nom"));
        e.setPrenom(rs.getString("prenom"));
        e.setEmail(rs.getString("email"));
        e.setSpecialite(rs.getString("specialite"));
        e.setGrade(rs.getString("grade"));
        e.setTelephone(rs.getString("telephone"));
        return e;
    }
}
