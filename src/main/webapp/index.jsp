<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Online Exam Portal</title>
<style>
    body { font-family: Arial, sans-serif; display: flex; justify-content: center; align-items: center; height: 100vh; background-color: #f4f4f4; }
    .portal { text-align: center; padding: 40px; background: #fff; border-radius: 8px; box-shadow: 0 4px 8px rgba(0,0,0,0.1); }
    .btn { display: inline-block; padding: 15px 30px; margin: 10px; font-size: 18px; color: white; border: none; border-radius: 5px; cursor: pointer; text-decoration: none; }
    .btn-admin { background-color: #dc3545; }
    .btn-student { background-color: #007bff; }
</style>
</head>
<body>
    <div class="portal">
        <h1>Welcome to the Online Examination System</h1>
        <a href="adminLogin.jsp" class="btn btn-admin">Admin Login</a>
        <a href="studentLogin.jsp" class="btn btn-student">Student Login</a>
    </div>
</body>
</html>