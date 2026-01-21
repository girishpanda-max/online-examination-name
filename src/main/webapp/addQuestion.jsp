<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
    // This is the security check
    // It checks if a user is logged in and is an "admin"
    if (session.getAttribute("user_role") == null || !session.getAttribute("user_role").equals("admin")) {
        
        // If not, kick them back to the admin login page
        response.sendRedirect("adminLogin.jsp");
        return; // Stop loading the rest of the page
    }
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Question</title>
<style>
    body { font-family: Arial, sans-serif; margin: 20px; background-color: #f4f4f4; }
    .container { width: 600px; margin: auto; padding: 20px; background-color: #fff; border-radius: 8px; box-shadow: 0 2px 5px rgba(0,0,0,0.1); }
    h2 { text-align: center; }
    form div { margin-bottom: 15px; }
    form label { display: block; margin-bottom: 5px; font-weight: bold; }
    form input[type="text"], form select, form textarea {
        width: 100%;
        padding: 8px;
        box-sizing: border-box; /* Important for 100% width */
    }
    form textarea { resize: vertical; min-height: 80px; }
    .btn { background-color: #007bff; color: white; padding: 10px 15px; border: none; border-radius: 4px; cursor: pointer; }
    .btn:hover { background-color: #0056b3; }
</style>
</head>
<body>

    <div class="container">
        <h2>Add a New Question</h2>
        
        <form action="AddQuestion" method="post">
            
            <div>
                <label for="selectTopic">Topic:</label>
                <select id="selectTopic" name="selectTopic">
                    <option value="Java">Java</option>
                    <option value="MySQL">MySQL</option>
                    <option value="HTML">HTML</option>
                    <option value="Other">Other</option>
                </select>
            </div>
        
            <div>
                <label for="question">Question:</label>
                <textarea id="question" name="question" required></textarea>
            </div>
            
            <div>
                <label for="option1">Option 1:</label>
                <input type="text" id="option1" name="option1" required>
.
            </div>
            
            <div>
                <label for="option2">Option 2:</label>
                <input type="text" id="option2" name="option2" required>
            </div>
            
            <div>
                <label for="option3">Option 3:</label>
                <input type="text" id="option3" name="option3" required>
            </div>
            
            <div>
                <label for="option4">Option 4:</label>
                <input type="text" id="option4" name="option4" required>
            </div>
            
            <div>
                <label for="correctAnswer">Correct Answer (must match one of the options exactly):</label>
                <input type="text" id="correctAnswer" name="correctAnswer" required>
            </div>
            
            <div>
                <button type="submit" class="btn">Add Question</button>
            </div>
            
        </form>
    </div>

</body>
</html>