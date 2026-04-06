package com.quicktalk.controller;

import java.io.IOException;
import java.util.List;

import com.quicktalk.dto.MessageDTO;
import com.quicktalk.dto.UserDTO;
import com.quicktalk.service.FriendService;
import com.quicktalk.service.MessageService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/ChatServlet")
public class ChatServlet extends HttpServlet {

    private FriendService friendService = new FriendService();
    private MessageService messageService = new MessageService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        UserDTO currentUser = (UserDTO) session.getAttribute("user");

        // If user not logged in
        if (currentUser == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        int userId = currentUser.getId();

        System.out.println(userId);
        
        
        // Load friends list
        List<UserDTO> friends = friendService.getFriends(userId);
        request.setAttribute("friends", friends);

        // Debug
        System.out.println("Friends loaded: " + friends.size());

        // Load chat messages if friend selected
        String friendIdParam = request.getParameter("friendId");

        if (friendIdParam != null) {

            int friendId = Integer.parseInt(friendIdParam);

            List<MessageDTO> messages =
                    messageService.getChat(userId, friendId);

            request.setAttribute("messages", messages);
            request.setAttribute("selectedFriend", friendId);
        }

        // Forward to JSP
        request.getRequestDispatcher("chat.jsp").forward(request, response);
    }
}