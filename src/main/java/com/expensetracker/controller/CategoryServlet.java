package com.expensetracker.controller;

import java.io.IOException;

import com.expensetracker.dao.CategoryDAO;
import com.expensetracker.model.Category;
import com.expensetracker.model.User;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/addCategory")
public class CategoryServlet extends HttpServlet {
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws IOException {

        User user = (User) req.getSession().getAttribute("user");

        Category c = new Category();
        c.setName(req.getParameter("name"));
        c.setUserId(user.getUserId());

        new CategoryDAO().addCategory(c);
        res.sendRedirect("category.jsp");
    }
}

