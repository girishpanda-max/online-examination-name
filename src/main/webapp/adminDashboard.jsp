<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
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
<title>Admin Dashboard</title>
<style>
    body { font-family: Arial, sans-serif; display: flex; flex-direction: column; justify-content: center; align-items: center; height: 100vh; background-color: #f4f4f4; }
    .portal { text-align: center; padding: 40px; background: #fff; border-radius: 8px; box-shadow: 0 4px 8px rgba(0,0,0,0.1); }
    .btn { display: inline-block; width: 250px; padding: 15px 30px; margin: 10px; font-size: 18px; color: white; border: none; border-radius: 5px; cursor: pointer; text-decoration: none; }
    .btn-add { background-color: #007bff; }
    .btn-view { background-color: #28a745; }
    .btn-logout { background-color: #6c757d; font-size: 14px; padding: 10px 20px; width: auto; margin-top: 20px;}
</style>
</head>
<body>
    <div class="portal">
        <h1>Admin Dashboard</h1>
        <a href="addQuestion.jsp" class="btn btn-add">Add / Update Questions</a>
        <a href="viewResults.jsp" class="btn btn-view">View Student Results</a>
        <br>
        <a href="Logout" class="btn-logout">Log Out</a>
    </div>
</body>
</html>