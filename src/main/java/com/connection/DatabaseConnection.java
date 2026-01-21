package com.connection;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;

public class DatabaseConnection {

    // --- !! UPDATE THESE DETAILS !! ---
    private static final String DB_URL = "jdbc:mysql://localhost:3306/online_exam_db";
    private static final String USER = "root"; // Your MySQL username
    private static final String PASS = "7102367"; // Your MySQL password
    // ------------------------------------

    private static Connection connection = null;

    // Static method to get the connection
    public static Connection getConnection() {
        if (connection != null) {
            return connection;
        } else {
            try {
                // Load the MySQL JDBC Driver
                Class.forName("com.mysql.cj.jdbc.Driver");
                
                // Establish the connection
                connection = DriverManager.getConnection(DB_URL, USER, PASS);
            } catch (ClassNotFoundException e) {
                e.printStackTrace();
            } catch (SQLException e) {
                e.printStackTrace();
            }
            return connection;
        }
    }

    // Helper method from the report (for executing queries)
    public static ResultSet getResultFromSqlQuery(String sqlQuery) {
        try {
            Connection conn = getConnection();
            Statement stmt = conn.createStatement();
            return stmt.executeQuery(sqlQuery);
        } catch (SQLException e) {
            e.printStackTrace();
            return null;
        }
    }

    // Helper method from the report (for executing inserts/updates)
    public static int insertUpdateFromSqlQuery(String sqlQuery) {
        try {
            Connection conn = getConnection();
            Statement stmt = conn.createStatement();
            return stmt.executeUpdate(sqlQuery);
        } catch (SQLException e) {
            e.printStackTrace();
            return 0;
        }
    }
}