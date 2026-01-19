package com.expensetracker.dao;

import java.sql.*;
import com.expensetracker.model.Category;
import com.expensetracker.util.DBConnection;

public class CategoryDAO {

    public void addCategory(Category c) {
        String sql = "INSERT INTO categories(name,user_id) VALUES(?,?)";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, c.getName());
            ps.setInt(2, c.getUserId());
            ps.executeUpdate();
        } catch (Exception e) { e.printStackTrace(); }
    }
}
