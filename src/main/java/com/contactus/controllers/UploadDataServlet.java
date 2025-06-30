package com.contactus.controllers;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

import com.contactus.models.DatabaseDAO;

@WebServlet("/UploadData")
public class UploadDataServlet extends HttpServlet {

	private static final long serialVersionUID = 1L;

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		String fullName = request.getParameter("fullname");
		String email = request.getParameter("email");
		String message = request.getParameter("message");

		int rowsAffected = DatabaseDAO.insertData(fullName, email, message);

		if (rowsAffected > 0) {
			RequestDispatcher dispatcher = request.getRequestDispatcher("views/upload.jsp");
			dispatcher.forward(request, response);
		} else {
			RequestDispatcher dispatcher = request.getRequestDispatcher("views/error.jsp");
			dispatcher.forward(request, response);
		}

	}
}
