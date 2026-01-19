package com.expensetracker.controller;

import java.io.IOException;

import com.expensetracker.dao.ExpenseDAO;
import com.expensetracker.model.Expense;
import com.expensetracker.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/addExpense")
public class ExpenseServlet extends HttpServlet {
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws IOException {

        User user = (User) req.getSession().getAttribute("user");

        Expense e = new Expense();
        e.setUserId(user.getUserId());
        e.setCategory(req.getParameter("category"));
        e.setAmount(Double.parseDouble(req.getParameter("amount")));
        e.setDate(req.getParameter("date"));
        e.setDescription(req.getParameter("desc"));

        new ExpenseDAO().addExpense(e);
        res.sendRedirect("viewExpenses.jsp");
    }
}

