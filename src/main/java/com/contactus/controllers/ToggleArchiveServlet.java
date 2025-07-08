package com.contactus.controllers;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

import com.contactus.dao.DatabaseDAO;

@WebServlet("/ToggleArchiveServlet")
public class ToggleArchiveServlet extends HttpServlet {

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response) 
			throws IOException {
		int rowsAffected = 0;
		int id = Integer.parseInt(request.getParameter("id"));
		String currentStatusParam = request.getParameter("currentStatus");
		boolean currentStatus = Boolean.parseBoolean(currentStatusParam);
		boolean newStatus = !currentStatus;

		rowsAffected = DatabaseDAO.updateData(id, newStatus);

		if (rowsAffected > 0) {
			response.sendRedirect(request.getContextPath() + "/admin/contactus/requests");
		} else {
			response.sendRedirect(request.getContextPath() + "/error");
		}
	}
}
