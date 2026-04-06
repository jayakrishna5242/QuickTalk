package com.quicktalk.controller;

import java.io.IOException;

import com.quicktalk.dto.MessageDTO;
import com.quicktalk.dto.UserDTO;
import com.quicktalk.service.MessageService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/SendMessageServlet")
public class SendMessageServlet extends HttpServlet {

    private MessageService messageService = new MessageService();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        UserDTO user = (UserDTO) session.getAttribute("user");

        int senderId = user.getId();
        int receiverId = Integer.parseInt(request.getParameter("receiverId"));
        String messageText = request.getParameter("message");

        MessageDTO message = new MessageDTO();

        message.setSenderId(senderId);
        message.setReceiverId(receiverId);
        message.setMessage(messageText);

        messageService.sendMessage(message);

        response.sendRedirect("ChatServlet?friendId=" + receiverId);
    }
}