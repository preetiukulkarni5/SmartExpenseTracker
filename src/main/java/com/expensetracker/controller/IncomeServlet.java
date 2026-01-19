package com.expensetracker.controller;

import java.io.IOException;

import com.expensetracker.dao.IncomeDAO;
import com.expensetracker.model.Income;
import com.expensetracker.model.User;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/addIncome")
public class IncomeServlet extends HttpServlet {
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws IOException {

        User user = (User) req.getSession().getAttribute("user");

        Income i = new Income();
        i.setUserId(user.getUserId());
        i.setAmount(Double.parseDouble(req.getParameter("amount")));
        i.setSource(req.getParameter("source"));
        i.setDate(req.getParameter("date"));

        new IncomeDAO().addIncome(i);
        res.sendRedirect("dashboard.jsp");
    }
}

