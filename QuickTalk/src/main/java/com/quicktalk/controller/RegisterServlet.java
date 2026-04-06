package com.quicktalk.controller;

import com.quicktalk.dto.UserDTO;
import com.quicktalk.service.AuthService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;

@WebServlet("/RegisterServlet")
public class RegisterServlet extends HttpServlet {

    private AuthService authService = new AuthService();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String username = request.getParameter("username");
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        UserDTO user = new UserDTO();
        user.setUsername(username);
        user.setEmail(email);
        user.setPassword(password);
        user.setProfilePic("default.png");
        user.setOnline(false);

        
        
        
        boolean success = authService.register(user);

        if (success) {
            request.getRequestDispatcher("chat.jsp").forward(request, response);
        } else {
            request.setAttribute("error", "Registration failed");
            request.getRequestDispatcher("signup.jsp").forward(request, response);
        }
    }
}