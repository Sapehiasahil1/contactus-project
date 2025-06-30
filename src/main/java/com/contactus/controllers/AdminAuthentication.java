package com.contactus.controllers;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebServlet("/admin/requests")
public class AdminAuthentication extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		String email = request.getParameter("email");
		String password = request.getParameter("password");

		if (email.equals("sahil@gmail.com") && password.equals("123")) {

			HttpSession session = request.getSession();
			session.setAttribute("email", email);

			response.sendRedirect(request.getContextPath() + "/admin/contactus/requests");

		} else {
			response.sendRedirect(request.getContextPath() + "/views/error.jsp");
		}
	}

}
