package com.contactus.controllers;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

import com.contactus.models.DatabaseDAO;

@WebServlet("/ToggleArchiveServlet")
public class ToggleArchiveServlet extends HttpServlet {

	private static final long serialVersionUID = 1L;

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {
		int id = Integer.parseInt(request.getParameter("id"));
		String currentStatusParam = request.getParameter("currentStatus");

		boolean currentStatus = Boolean.parseBoolean(currentStatusParam);
		boolean newStatus = !currentStatus;

		int rowsAffected = DatabaseDAO.updateData(id, newStatus);

		if (rowsAffected > 0) {
			response.sendRedirect(request.getContextPath() + "/admin/contactus/requests");
		} else {
			response.sendRedirect(request.getContextPath() + "/views/error.jsp");
		}
	}
}
