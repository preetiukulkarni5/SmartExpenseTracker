package com.expensetracker.dao;

import java.sql.*;
import java.util.*;
import com.expensetracker.model.Expense;
import com.expensetracker.util.DBConnection;

public class ExpenseDAO {

    public void addExpense(Expense e) {
        String sql = "INSERT INTO expenses(user_id,category,amount,expense_date,description) VALUES(?,?,?,?,?)";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, e.getUserId());
            ps.setString(2, e.getCategory());
            ps.setDouble(3, e.getAmount());
            ps.setString(4, e.getDate());
            ps.setString(5, e.getDescription());
            ps.executeUpdate();
        } catch (Exception ex) { ex.printStackTrace(); }
    }

    public List<Expense> getExpenses(int userId) {
        List<Expense> list = new ArrayList<>();
        String sql = "SELECT * FROM expenses WHERE user_id=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Expense e = new Expense();
                e.setCategory(rs.getString("category"));
                e.setAmount(rs.getDouble("amount"));
                e.setDate(rs.getString("expense_date"));
                e.setDescription(rs.getString("description"));
                list.add(e);
            }
        } catch (Exception e) { e.printStackTrace(); }
        return list;
    }
}
