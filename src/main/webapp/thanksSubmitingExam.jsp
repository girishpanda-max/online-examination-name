<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
    // Security check: Only "students" who are logged in can see this
    if (session.getAttribute("user_role") == null || !session.getAttribute("user_role").equals("student")) {
        response.sendRedirect("studentLogin.jsp");
        return;
    }
    
    // Get the results calculated by the servlet
    Integer totalQuestions = (Integer) session.getAttribute("totalQuestions");
    Integer correctAnswers = (Integer) session.getAttribute("correctAnswers");
    Integer score = (Integer) session.getAttribute("score");
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Exam Result</title>
<style>
    body { font-family: Arial, sans-serif; display: flex; justify-content: center; align-items: center; height: 100vh; background-color: #f4f4f4; }
    .result-box { text-align: center; padding: 40px; background: #fff; border-radius: 8px; box-shadow: 0 4px 8px rgba(0,0,0,0.1); }
    .score { font-size: 72px; font-weight: bold; color: #007bff; margin: 20px 0; }
    .score-details { font-size: 18px; color: #555; }
    .btn { display: inline-block; padding: 10px 20px; margin-top: 30px; background-color: #6c757d; color: white; text-decoration: none; border-radius: 5px; }
</style>
</head>
<body>
    <div class="result-box">
        <h1>Your Exam Result</h1>
        
        <% if (score != null) { %>
        
            <div class="score"><%= score %>%</div>
            
            <div class="score-details">
                You answered <strong><%= correctAnswers %></strong> out of
                <strong><%= totalQuestions %></strong> questions correctly.
            </div>
            
        <% } else { %>
            <p>Could not calculate your score. Please try again.</p>
        <% } %>
        
        <a href="Logout" class="btn">Log Out</a>
    </div>
</body>
</html>