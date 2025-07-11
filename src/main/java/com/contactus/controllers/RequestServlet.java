package com.contactus.controllers;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

import com.contactus.dao.DatabaseDAO;
import com.contactus.models.ContactRequest;

@WebServlet("/admin/contactus/requests")
public class RequestServlet extends HttpServlet {

	protected void doGet(HttpServletRequest request, HttpServletResponse response) 
			throws ServletException, IOException {
		List<ContactRequest> activeRequests = DatabaseDAO.fetchActiveRows();
		List<ContactRequest> archivedRequests = DatabaseDAO.fetchArchivedRows();
		
		request.setAttribute("active", activeRequests);
		request.setAttribute("archived", archivedRequests);
		request.getRequestDispatcher("/views/requests.jsp").forward(request, response);

	}

}
