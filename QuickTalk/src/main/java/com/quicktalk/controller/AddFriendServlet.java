package com.quicktalk.controller;

import java.io.IOException;

import com.quicktalk.dto.UserDTO;
import com.quicktalk.service.FriendService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/AddFriendServlet")
public class AddFriendServlet extends HttpServlet {

	private FriendService friendService = new FriendService();

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		HttpSession session = request.getSession();
		UserDTO user = (UserDTO) session.getAttribute("user");

		int userId = user.getId();
		int friendId = Integer.parseInt(request.getParameter("friendId"));

		// Add both directions

		if (userId != friendId) {
			
			friendService.addFriend(userId, friendId);
			friendService.addFriend(friendId, userId);

			request.getRequestDispatcher("chat.jsp").forward(request, response);
		} else {
			request.getRequestDispatcher("chat.jsp").forward(request, response);
		}
	}

}