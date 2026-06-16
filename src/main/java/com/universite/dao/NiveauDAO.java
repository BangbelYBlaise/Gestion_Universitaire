package com.universite.dao;

import com.universite.model.Niveau;
import com.universite.util.DBConnection;
import java.sql.*;
import java.util.*;

public class NiveauDAO {

    public List<Niveau> findAll() {
        List<Niveau> list = new ArrayList<>();
        String sql = "SELECT * FROM niveau ORDER BY annee";
        try (Connection conn = DBConnection.getConnection();
             Statement st = conn.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            while (rs.next()) {
                Niveau n = new Niveau();
                n.setId(rs.getInt("id_niveau"));
                n.setLibelle(rs.getString("libelle"));
                n.setAnnee(rs.getInt("annee"));
                list.add(n);
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }
}
