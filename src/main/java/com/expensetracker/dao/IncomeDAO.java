package com.expensetracker.dao;

import java.sql.*;
import com.expensetracker.model.Income;
import com.expensetracker.util.DBConnection;

public class IncomeDAO {

    public void addIncome(Income income) {
        String sql = "INSERT INTO income(user_id,amount,source,income_date) VALUES(?,?,?,?)";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, income.getUserId());
            ps.setDouble(2, income.getAmount());
            ps.setString(3, income.getSource());
            ps.setString(4, income.getDate());
            ps.executeUpdate();
        } catch (Exception e) { e.printStackTrace(); }
    }
}
