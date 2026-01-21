<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.ResultSet" %>
<%@ page import="com.connection.DatabaseConnection" %>
<%
    // Security check
    if (session.getAttribute("user_role") == null || !session.getAttribute("user_role").equals("admin")) {
        response.sendRedirect("adminLogin.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>View Student Results</title>
<style>
    body { font-family: Arial, sans-serif; margin: 20px; background-color: #f9f9f9; }
    .container { width: 80%; margin: auto; padding: 20px; background-color: #fff; border-radius: 8px; box-shadow: 0 2px 5px rgba(0,0,0,0.1); }
    h2 { text-align: center; color: #333; }
    table { width: 100%; border-collapse: collapse; margin-top: 20px; }
    th, td { padding: 12px; border: 1px solid #ddd; text-align: left; }
    th { background-color: #007bff; color: white; }
    tr:nth-child(even) { background-color: #f2f2f2; }
    .absent { color: #dc3545; font-weight: bold; }
    .nav { margin-bottom: 20px; }
    .nav a { text-decoration: none; background-color: #6c757d; color: white; padding: 8px 15px; border-radius: 5px; }
</style>
</head>
<body>
    <div class="container">
        <div class="nav">
            <a href="adminDashboard.jsp"> &larr; Back to Dashboard</a>
        </div>
        <h2>Student Exam Results</h2>
        
        <table>
            <tr>
                <th>Student Name</th>
                <th>Student Email</th>
                <th>Subject</th>
                <th>Score</th>
                <th>Result</th>
            </tr>
            
            <%
                try {
                    // This query joins the student table with the summary table
                    // A LEFT JOIN will show ALL students, even if they don't have a result
                    String sql = "SELECT s.Stu_Name, s.Stu_Email, es.subjectTopic, es.score " +
                                 "FROM student s " +
                                 "LEFT JOIN tblExamSummary es ON s.Stu_ID = es.studentId";
                    
                    ResultSet rs = DatabaseConnection.getResultFromSqlQuery(sql);
                    
                    while (rs.next()) {
            %>
                        <tr>
                            <td><%= rs.getString("Stu_Name") %></td>
                            <td><%= rs.getString("Stu_Email") %></td>
                            
                            <%
                                // Check if the score is NULL (meaning they didn't take the exam)
                                if (rs.getObject("score") == null) {
                            %>
                                <td colspan="2" class="absent">Not Taken / Absent</td>
                            <%
                                } else {
                            %>
                                <td><%= rs.getString("subjectTopic") %></td>
                                <td><strong><%= rs.getInt("score") %>%</strong></td>
                            <%
                                }
                            %>
                            
                            <% if (rs.getObject("score") == null) { %>
                            	<td><a href="#">Mark Absent</a></td> <% } else { %>
                           		<td>-</td>
                           	<% } %>
                        </tr>
            <%
                    }
                } catch (Exception e) {
                    out.println("Error: " + e.getMessage());
                }
            %>
            
        </table>
    </div>
</body>
</html>