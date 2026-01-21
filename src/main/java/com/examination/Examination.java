package com.examination;

import java.io.IOException;
import java.sql.ResultSet;
import java.sql.Timestamp;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import com.connection.DatabaseConnection;

@WebServlet("/Examination")
public class Examination extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        // --- NEW --- Score calculation variables
        int totalQuestions = 0;
        int correctAnswers = 0;
        // -----------
        
        try {
            HttpSession session = request.getSession();
            int studentId = (Integer) session.getAttribute("uid");
            String subjectTopic = (String) session.getAttribute("selectTopic");

            ResultSet resultSet = DatabaseConnection.getResultFromSqlQuery(
                    "select * from questions where subjectTopic='" + subjectTopic + "'");
            
            Timestamp timestamp = new Timestamp(System.currentTimeMillis());

            while (resultSet.next()) {
                // --- NEW ---
                totalQuestions++; // Count each question
                // -----------
                
                int id = resultSet.getInt("id");
                String questionId = String.valueOf(id);
                String submittedAnswer = request.getParameter(questionId);
                
                // --- NEW --- Get the correct answer from the DB
                String correctAnswer = resultSet.getString("answer");
                
                // Check if the submitted answer is correct
                if (submittedAnswer != null && submittedAnswer.equals(correctAnswer)) {
                    correctAnswers++; // Increment correct count
                }
                // -----------

                // We still save their answer, regardless of whether it's correct
                if (submittedAnswer != null) {
                    DatabaseConnection.insertUpdateFromSqlQuery(
                            "insert into tblStudentResult(studentId, question_id, hitAnswer, examdate, subjectTopic) values('"
                                    + studentId + "','" + id + "','" + submittedAnswer + "','" + timestamp + "','"
                                    + subjectTopic + "')");
                }
            }
            
            // --- NEW --- Calculate and save the score in the session
            int score = 0;
            if (totalQuestions > 0) {
                score = (correctAnswers * 100) / totalQuestions;
            }
            
            session.setAttribute("totalQuestions", totalQuestions);
            session.setAttribute("correctAnswers", correctAnswers);
            session.setAttribute("score", score);
            // -----------

            
         
            // Save the final score summary to the new table
            String summarySql = "INSERT INTO tblExamSummary (studentId, subjectTopic, score, totalQuestions, correctAnswers, examDate) VALUES ('"
                    + studentId + "', '" + subjectTopic + "', " + score + ", " + totalQuestions + ", " + correctAnswers + ", NOW())";
            
            DatabaseConnection.insertUpdateFromSqlQuery(summarySql);
            

            // Redirect to the result page
            response.sendRedirect("thanksSubmitingExam.jsp");
            
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("examTest.jsp?msg=error");
        }
    }
}