package com.universite.dao;

import com.universite.model.Filiere;
import com.universite.util.DBConnection;
import java.sql.*;
import java.util.*;

public class FiliereDAO {

    public List<Filiere> findAll() {
        List<Filiere> list = new ArrayList<>();
        String sql = "SELECT * FROM filiere ORDER BY nom_filiere";
        try (Connection conn = DBConnection.getConnection();
             Statement st = conn.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            while (rs.next()) list.add(mapRow(rs));
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    public Filiere findById(int id) {
        String sql = "SELECT * FROM filiere WHERE id_filiere = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return mapRow(rs);
        } catch (SQLException e) { e.printStackTrace(); }
        return null;
    }

    public boolean insert(Filiere f) {
        String sql = "INSERT INTO filiere (nom_filiere, code_filiere, description) VALUES (?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, f.getNom());
            ps.setString(2, f.getCode());
            ps.setString(3, f.getDescription());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    public boolean update(Filiere f) {
        String sql = "UPDATE filiere SET nom_filiere=?, code_filiere=?, description=? WHERE id_filiere=?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, f.getNom());
            ps.setString(2, f.getCode());
            ps.setString(3, f.getDescription());
            ps.setInt(4, f.getId());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    public boolean delete(int id) {
        String sql = "DELETE FROM filiere WHERE id_filiere = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    public int count() {
        String sql = "SELECT COUNT(*) FROM filiere";
        try (Connection conn = DBConnection.getConnection();
             Statement st = conn.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            if (rs.next()) return rs.getInt(1);
        } catch (SQLException e) { e.printStackTrace(); }
        return 0;
    }

    private Filiere mapRow(ResultSet rs) throws SQLException {
        Filiere f = new Filiere();
        f.setId(rs.getInt("id_filiere"));
        f.setNom(rs.getString("nom_filiere"));
        f.setCode(rs.getString("code_filiere"));
        f.setDescription(rs.getString("description"));
        return f;
    }
}
