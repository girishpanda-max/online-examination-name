package com.examination;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/AdminLogin")
public class AdminLoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String username = request.getParameter("username");
        String password = request.getParameter("password");

        // --- Hardcoded Admin Login (for testing) ---
        // In a real project, you would check this against a database table.
        if ("admin".equals(username) && "pass123".equals(password)) {
            
            // Create a session and mark the user as an admin
            HttpSession session = request.getSession();
            session.setAttribute("user_role", "admin");
            
            // Send the admin to the "Add Question" page
            response.sendRedirect("adminDashboard.jsp");
            
        } else {
            // If login fails, send back to the login page
            response.sendRedirect("adminLogin.jsp?msg=failed");
        }
    }
}