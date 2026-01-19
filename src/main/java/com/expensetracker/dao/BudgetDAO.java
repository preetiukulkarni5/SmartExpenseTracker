package com.expensetracker.dao;

import java.sql.*;
import com.expensetracker.model.Budget;
import com.expensetracker.util.DBConnection;

public class BudgetDAO {

    public void saveBudget(Budget b) {
        String sql = "INSERT INTO budget(user_id,monthly_budget) VALUES(?,?)";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, b.getUserId());
            ps.setDouble(2, b.getMonthlyBudget());
            ps.executeUpdate();
        } catch (Exception e) { e.printStackTrace(); }
    }
}
