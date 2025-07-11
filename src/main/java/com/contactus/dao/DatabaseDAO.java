package com.contactus.dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import com.contactus.models.ContactRequest;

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
		} catch (Exception exception) {
			exception.printStackTrace();
		}
		
		return connection;
	}

	public static int insertData(String fullName, String email, String message) {
		int rowsAffected = 0;
		String query = "INSERT INTO contact(fullname, email, messages) VALUES (?, ?, ?)";

		try (Connection databaseConnection = getConnection(); 
				PreparedStatement preparedStatement = databaseConnection.prepareStatement(query)) {
			preparedStatement.setString(1, fullName);
			preparedStatement.setString(2, email);
			preparedStatement.setString(3, message);

			rowsAffected = preparedStatement.executeUpdate();
		} catch (SQLException exception) {
			exception.printStackTrace();
		}
		
		return rowsAffected;
	}

	public static int updateData(int id, Boolean newStatus) {
		int rowsUpdated = 0;
		String query = "UPDATE Contact SET is_archived = ? WHERE id = ?";

		try (Connection databaseConnection = getConnection(); 
				PreparedStatement preparedStatement = databaseConnection.prepareStatement(query)) {
			preparedStatement.setBoolean(1, newStatus);
			preparedStatement.setInt(2, id);

			rowsUpdated = preparedStatement.executeUpdate();

		} catch (SQLException exception) {
			exception.printStackTrace();
		}
		
		return rowsUpdated;
	}
	
	public static List<ContactRequest> fetchActiveRows() {
		List<ContactRequest> contacts = new ArrayList<>();
		String query = "SELECT * FROM Contact WHERE is_archived = false";

		try (Connection databaseConnection = getConnection();
			 Statement statement = databaseConnection.createStatement();
			 ResultSet resultSet = statement.executeQuery(query)) {

			while (resultSet.next()) {
				int id = Integer.parseInt(resultSet.getString("id"));
				String name = resultSet.getString("fullname");
				String email = resultSet.getString("email");
				String message = resultSet.getString("messages");

				ContactRequest requestObject = new ContactRequest(id, name, email, message);
				contacts.add(requestObject);
			}
		} catch (SQLException exception) {
			exception.printStackTrace();
		}
		
		return contacts;
	}

	public static List<ContactRequest> fetchArchivedRows() {
		
		List<ContactRequest> archivedContacts = new ArrayList<>();
		String query = "SELECT * FROM Contact WHERE is_archived = true";

		try (Connection databaseConnection = getConnection();
			 Statement statement = databaseConnection.createStatement();
			 ResultSet resultSet = statement.executeQuery(query)) {

			while (resultSet.next()) {
				int id = Integer.parseInt(resultSet.getString("id"));
				String name = resultSet.getString("fullname");
				String email = resultSet.getString("email");
				String message = resultSet.getString("messages");

				ContactRequest requestObject = new ContactRequest(id, name, email, message);
				
				archivedContacts.add(requestObject);
			}
		} catch (SQLException exception) {
			exception.printStackTrace();
		}
		
		return archivedContacts;
	}
}
