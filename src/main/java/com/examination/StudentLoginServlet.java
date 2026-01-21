package com.examination;

import java.io.IOException;
import java.sql.ResultSet;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import com.connection.DatabaseConnection;

@WebServlet("/StudentLogin")
public class StudentLoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        try {
            String sql = "SELECT * FROM student WHERE Stu_Email='" + email + "' AND Stu_Password='" + password + "'";
            ResultSet rs = DatabaseConnection.getResultFromSqlQuery(sql);

            if (rs.next()) {
                // If login is successful
                HttpSession session = request.getSession();
                
                // Save the student's ID and role in the session
                session.setAttribute("uid", rs.getInt("Stu_ID"));
                session.setAttribute("user_role", "student");
                
                // We also set the topic, you can change this later
                session.setAttribute("selectTopic", "Java"); 

                // Send the student to the exam
                response.sendRedirect("examTest.jsp");
                
            } else {
                // If login fails
                response.sendRedirect("studentLogin.jsp?msg=failed");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("studentLogin.jsp?msg=error");
        }
    }
}