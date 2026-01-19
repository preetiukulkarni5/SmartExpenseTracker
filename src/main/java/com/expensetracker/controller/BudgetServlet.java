package com.expensetracker.controller;

import java.io.IOException;

import com.expensetracker.dao.BudgetDAO;
import com.expensetracker.model.Budget;
import com.expensetracker.model.User;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/addBudget")
public class BudgetServlet extends HttpServlet {
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws IOException {

        User user = (User) req.getSession().getAttribute("user");

        Budget b = new Budget();
        b.setUserId(user.getUserId());
        b.setMonthlyBudget(Double.parseDouble(req.getParameter("budget")));

        new BudgetDAO().saveBudget(b);
        res.sendRedirect("dashboard.jsp");
    }
}

