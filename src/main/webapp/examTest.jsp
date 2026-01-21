<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.ResultSet" %>
<%@ page import="com.connection.DatabaseConnection" %>
<%
    // This is the security check
    // It checks if a user is logged in and is a "student"
    if (session.getAttribute("user_role") == null || !session.getAttribute("user_role").equals("student")) {
        
        // If not, kick them back to the student login page
        response.sendRedirect("studentLogin.jsp");
        return; // Stop loading the rest of the page
    }
    
    /*
      The StudentLoginServlet has already set the session attributes "uid" and "selectTopic".
      We can now use them.
    */
    String studentTopic = (String) session.getAttribute("selectTopic");
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Exam Test</title>
<style>
    body { font-family: Arial, sans-serif; margin: 20px; background-color: #f4f4f4; }
    .container { width: 80%; margin: auto; padding: 20px; background-color: #fff; border-radius: 8px; box-shadow: 0 2px 5px rgba(0,0,0,0.1); }
    .question { margin-bottom: 25px; border-bottom: 1px solid #eee; padding-bottom: 15px; }
    .question h3 { margin: 0 0 10px 0; }
    .option { margin-left: 20px; line-height: 1.6; }
    .btn { background-color: #28a745; color: white; padding: 12px 20px; border: none; border-radius: 4px; cursor: pointer; font-size: 16px; }
    .btn:hover { background-color: #218838; }
</style>
</head>
<body>
    <div class="container">
        <h2><%= studentTopic %> Exam</h2>
        
        <form action="Examination" method="post">
            
            <%
                try {
                    // 1. Get questions for the student's topic
                    String sql = "select * from questions where subjectTopic='" + studentTopic + "'";
                    ResultSet rs = DatabaseConnection.getResultFromSqlQuery(sql);
                    
                    int questionNumber = 1;
                    
                    // 2. Loop through every question
                    while(rs.next()) {
                        String questionId = rs.getString("id");
            %>
                        <div class="question">
                            <h3>Q<%= questionNumber++ %>. <%= rs.getString("question") %></h3>
                            
                            <div class="option">
                                <input type="radio" name="<%= questionId %>" value="<%= rs.getString("option1") %>">
                                <%= rs.getString("option1") %>
                            </div>
                            <div class="option">
                                <input type="radio" name="<%= questionId %>" value="<%= rs.getString("option2") %>">
                                <%= rs.getString("option2") %>
                            </div>
                            <div class="option">
                                <input type="radio" name="<%= questionId %>" value="<%= rs.getString("option3") %>">
                                <%= rs.getString("option3") %>
                            </div>
                            <div class="option">
                                <input type="radio" name="<%= questionId %>" value="<%= rs.getString("option4") %>">
                                <%= rs.getString("option4") %>
                            </div>
                        </div>
            <%
                    }
                } catch(Exception e) {
                    out.println("Error loading questions: " + e.getMessage());
                }
            %>
            
            <button type="submit" class="btn">Submit Exam</button>
        </form>
        
    </div>
</body>
</html>