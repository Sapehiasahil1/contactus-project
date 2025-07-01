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
	private static final String USER_PASSWORD = "123";
	private static final String USER_EMAIL = "sahil@gmail.com";

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		String email = request.getParameter("email");
		String password = request.getParameter("password");

		if (email.equals(USER_EMAIL) && password.equals(USER_PASSWORD)) {
			HttpSession session = request.getSession();
			session.setAttribute("email", email);

			response.sendRedirect(request.getContextPath() + "/admin/contactus/requests");
		} else {
			response.sendRedirect(request.getContextPath() + "/error");
		}
	}
}
