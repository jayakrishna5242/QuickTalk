package com.quicktalk.controller;

import java.io.IOException;

import com.quicktalk.dto.UserDTO;
import com.quicktalk.service.AuthService;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {

	private AuthService authService = new AuthService();

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		String email = request.getParameter("email");
		String password = request.getParameter("password");

		System.out.println(email + " : " + password);

		UserDTO user = authService.login(email, password);

		if (user != null) {

			HttpSession session = request.getSession();
			session.setAttribute("user", user);

			request.getRequestDispatcher("chat.jsp").forward(request, response);

		} else {

			request.setAttribute("error", "Invalid email or password");
			request.getRequestDispatcher("login.jsp").forward(request, response);

		}
	}
}