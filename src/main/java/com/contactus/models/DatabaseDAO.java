package com.contactus.models;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;

public class DatabaseDAO {

    private static final String URL = "jdbc:postgresql://localhost:5432/contact_us_db";
    private static final String USERNAME = "postgres";
    private static final String PASSWORD = "12345678";

    private static Connection connection = null;

    public static Connection getConnection() {
        try {
            Class.forName("org.postgresql.Driver");

            if (connection == null || connection.isClosed()) {
                connection = DriverManager.getConnection(URL, USERNAME, PASSWORD);
            }
        } catch (Exception e) {
        	e.printStackTrace();
        }
        return connection;
    }
    
    public static int insertData(String fullName, String email, String message) {
        int rowsAffected = 0;

        String query = "INSERT INTO contact(fullname, email, messages) VALUES (?, ?, ?)";

        try (Connection con = getConnection();
             PreparedStatement preparedStatement = con.prepareStatement(query)) {

            preparedStatement.setString(1, fullName);
            preparedStatement.setString(2, email);
            preparedStatement.setString(3, message);

            rowsAffected = preparedStatement.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return rowsAffected;
    }
    
    public static int updateData(int id, Boolean newStatus) {
        String query = "UPDATE Contact SET is_archived = ? WHERE id = ?";
        int rowsUpdated = 0;

        try (Connection con = getConnection();
             PreparedStatement preparedStatement = con.prepareStatement(query)) {

            preparedStatement.setBoolean(1, newStatus);
            preparedStatement.setInt(2, id);

            rowsUpdated = preparedStatement.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return rowsUpdated;
    }
    
    public static ResultSet fetchActiveRows() {
        String query = "SELECT * FROM Contact WHERE is_archived = false";
        ResultSet result = null;

        try {
            Connection con = getConnection();
            Statement statement = con.createStatement();
            result = statement.executeQuery(query);
            return result;

        } catch (SQLException e) {
            e.printStackTrace();
            return null;
        }
    }

    public static ResultSet fetchArchivedRows() {
        String query = "SELECT * FROM Contact WHERE is_archived = true";
        ResultSet result = null;

        try {
            Connection con = getConnection();
            Statement statement = con.createStatement();
            result = statement.executeQuery(query);
            return result;

        } catch (SQLException e) {
            e.printStackTrace();
            return null;
        }
    }

}
