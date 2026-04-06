<%@ page contentType="text/html;charset=UTF-8"%>
<%@ page import="java.util.List"%>
<%@ page import="com.quicktalk.dto.UserDTO"%>
<%@ page import="com.quicktalk.dto.MessageDTO"%>
<%@ page import="com.quicktalk.service.FriendService"%>

<%
UserDTO user = (UserDTO) session.getAttribute("user");

if (user == null) {
    response.sendRedirect("login.jsp");
    return;
}

FriendService friendService = new FriendService();
List<UserDTO> friends = friendService.getFriends(user.getId());

List<MessageDTO> messages = (List<MessageDTO>) request.getAttribute("messages");
Integer selectedFriend = (Integer) request.getAttribute("selectedFriend");
%>

<!DOCTYPE html>
<html>
<head>
    <title>QuickTalk · Chat</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            background: #faf9fb;
            height: 100vh;
            overflow: hidden;
            font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif;
        }

        /* Main container */
        .chat-container {
            height: 100vh;
            display: flex;
            background: white;
        }

        /* Sidebar */
        .sidebar {
            width: 300px;
            background: #ffffff;
            border-right: 1px solid #f0f0f0;
            display: flex;
            flex-direction: column;
        }

        .sidebar-header {
            padding: 24px 20px;
            border-bottom: 1px solid #f0f0f0;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .sidebar-header h4 {
            font-weight: 600;
            font-size: 20px;
            color: #1a1a1a;
            margin: 0;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .sidebar-header h4 i {
            color: #2563eb;
        }

        .add-friend-btn {
            width: 36px;
            height: 36px;
            background: #f0f0f0;
            border: none;
            border-radius: 10px;
            color: #4a4a4a;
            display: flex;
            align-items: center;
            justify-content: center;
            transition: all 0.2s;
            cursor: pointer;
        }

        .add-friend-btn:hover {
            background: #2563eb;
            color: white;
        }

        .friends-list {
            flex: 1;
            overflow-y: auto;
            padding: 16px;
        }

        .friend-item {
            display: flex;
            align-items: center;
            padding: 12px 16px;
            margin-bottom: 4px;
            border-radius: 10px;
            color: #4a4a4a;
            text-decoration: none;
            transition: background 0.2s;
        }

        .friend-item:hover {
            background: #f8f7fa;
        }

        .friend-item.active {
            background: #f0eef7;
            color: #2563eb;
        }

        .friend-avatar {
            width: 40px;
            height: 40px;
            background: linear-gradient(135deg, #667eea, #764ba2);
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            margin-right: 12px;
            color: white;
            font-weight: 500;
            font-size: 16px;
        }

        .friend-info {
            flex: 1;
        }

        .friend-name {
            font-weight: 500;
            color: #1a1a1a;
            margin-bottom: 2px;
        }

        .logout-btn {
            margin: 20px;
            padding: 10px;
            background: #f8f7fa;
            border: none;
            border-radius: 10px;
            color: #666;
            text-decoration: none;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
            transition: background 0.2s;
        }

        .logout-btn:hover {
            background: #fee2e2;
            color: #dc2626;
        }

        /* Chat area */
        .chat-area {
            flex: 1;
            display: flex;
            flex-direction: column;
            background: #ffffff;
        }

        .chat-header {
            padding: 24px 30px;
            border-bottom: 1px solid #f0f0f0;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .chat-header h5 {
            color: #1a1a1a;
            font-weight: 500;
            margin: 0;
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .chat-header h5 i {
            color: #2563eb;
            font-size: 20px;
        }

        .add-friend-header-btn {
            background: none;
            border: 1.5px solid #eaeaea;
            border-radius: 8px;
            padding: 8px 16px;
            font-size: 13px;
            color: #4a4a4a;
            display: flex;
            align-items: center;
            gap: 6px;
            cursor: pointer;
            transition: all 0.2s;
        }

        .add-friend-header-btn:hover {
            background: #2563eb;
            border-color: #2563eb;
            color: white;
        }

        .messages-container {
            flex: 1;
            overflow-y: auto;
            padding: 30px;
            background: #faf9fb;
        }

        .message-wrapper {
            margin-bottom: 20px;
            display: flex;
        }

        .message-wrapper.sent {
            justify-content: flex-end;
        }

        .message-bubble {
            max-width: 70%;
            padding: 12px 18px;
            border-radius: 18px;
            font-size: 14px;
            line-height: 1.5;
            position: relative;
            word-wrap: break-word;
        }

        .message-bubble.sent {
            background: #2563eb;
            color: white;
            border-bottom-right-radius: 4px;
        }

        .message-bubble.received {
            background: #f0f0f0;
            color: #1a1a1a;
            border-bottom-left-radius: 4px;
        }

        .message-time {
            font-size: 11px;
            opacity: 0.7;
            margin-top: 4px;
            text-align: right;
        }

        /* Input area */
        .input-area {
            padding: 20px 30px;
            background: white;
            border-top: 1px solid #f0f0f0;
        }

        .input-group-custom {
            display: flex;
            gap: 12px;
            align-items: center;
        }

        .message-input {
            flex: 1;
            padding: 14px 20px;
            border: 1px solid #eaeaea;
            border-radius: 12px;
            font-size: 14px;
            outline: none;
            transition: border-color 0.2s;
        }

        .message-input:focus {
            border-color: #2563eb;
        }

        .send-btn {
            width: 48px;
            height: 48px;
            background: #2563eb;
            border: none;
            border-radius: 12px;
            color: white;
            display: flex;
            align-items: center;
            justify-content: center;
            transition: background 0.2s;
        }

        .send-btn:hover {
            background: #1d4ed8;
        }

        /* Add Friend Modal */
        .modal-overlay {
            display: none;
            position: fixed;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: rgba(0, 0, 0, 0.5);
            align-items: center;
            justify-content: center;
            z-index: 1000;
        }

        .modal-overlay.show {
            display: flex;
        }

        .modal-content {
            background: white;
            border-radius: 24px;
            padding: 32px;
            width: 400px;
            max-width: 90%;
        }

        .modal-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 24px;
        }

        .modal-header h3 {
            font-size: 20px;
            font-weight: 600;
            color: #1a1a1a;
            margin: 0;
        }

        .modal-close {
            background: none;
            border: none;
            font-size: 24px;
            color: #999;
            cursor: pointer;
            padding: 0;
            line-height: 1;
        }

        .modal-close:hover {
            color: #1a1a1a;
        }

        .modal-body {
            margin-bottom: 24px;
        }

        .modal-input {
            width: 100%;
            padding: 14px 16px;
            border: 1.5px solid #eaeaea;
            border-radius: 12px;
            font-size: 14px;
            outline: none;
        }

        .modal-input:focus {
            border-color: #2563eb;
        }

        .modal-input::placeholder {
            color: #aaa;
        }

        .modal-footer {
            display: flex;
            gap: 12px;
            justify-content: flex-end;
        }

        .modal-btn {
            padding: 10px 20px;
            border-radius: 10px;
            font-size: 14px;
            font-weight: 500;
            cursor: pointer;
            border: none;
            transition: all 0.2s;
        }

        .modal-btn-cancel {
            background: #f0f0f0;
            color: #666;
        }

        .modal-btn-cancel:hover {
            background: #e4e4e4;
        }

        .modal-btn-submit {
            background: #2563eb;
            color: white;
        }

        .modal-btn-submit:hover {
            background: #1d4ed8;
        }

        /* Empty state */
        .empty-state {
            display: flex;
            align-items: center;
            justify-content: center;
            height: 100%;
            color: #999;
            font-size: 14px;
        }

        .empty-state i {
            font-size: 48px;
            color: #ddd;
            margin-bottom: 16px;
        }

        /* Scrollbar */
        ::-webkit-scrollbar {
            width: 6px;
        }

        ::-webkit-scrollbar-track {
            background: #f1f1f1;
        }

        ::-webkit-scrollbar-thumb {
            background: #ccc;
            border-radius: 3px;
        }
    </style>
</head>
<body>

    <div class="chat-container">
        <!-- SIDEBAR -->
        <div class="sidebar">
            <div class="sidebar-header">
                <h4>
                    <i class="bi bi-chat-dots-fill"></i>
                    QuickTalk
                </h4>
                <button class="add-friend-btn" onclick="showAddFriendModal()">
                    <i class="bi bi-person-plus-fill"></i>
                </button>
            </div>

            <div class="friends-list">
                <% if (friends != null && !friends.isEmpty()) { %>
                    <% for (UserDTO friend : friends) { %>
                        <a href="ChatServlet?friendId=<%=friend.getId()%>" 
                           class="friend-item <%= (selectedFriend != null && selectedFriend == friend.getId()) ? "active" : "" %>">
                            <div class="friend-avatar">
                                <%= friend.getUsername().substring(0, 1).toUpperCase() %>
                            </div>
                            <div class="friend-info">
                                <div class="friend-name"><%= friend.getUsername() %></div>
                            </div>
                        </a>
                    <% } %>
                <% } else { %>
                    <div style="text-align: center; color: #999; padding: 20px;">
                        <i class="bi bi-people" style="font-size: 32px; margin-bottom: 8px; display: block;"></i>
                        <p style="font-size: 14px;">No friends yet<br>Click + to add</p>
                    </div>
                <% } %>
            </div>

            <a href="LogoutServlet" class="logout-btn">
                <i class="bi bi-box-arrow-right"></i>
                Logout
            </a>
        </div>

        <!-- CHAT AREA -->
        <div class="chat-area">
            <% if (selectedFriend != null) { %>
                <!-- Chat Header -->
                <div class="chat-header">
                    <h5>
                        <i class="bi bi-person-circle"></i>
                        <% 
                            for (UserDTO friend : friends) {
                                if (friend.getId() == selectedFriend) {
                                    out.print(friend.getUsername());
                                    break;
                                }
                            }
                        %>
                    </h5>
                    <button class="add-friend-header-btn" onclick="showAddFriendModal()">
                        <i class="bi bi-person-plus"></i>
                        Add Friend
                    </button>
                </div>

                <!-- Messages -->
                <div class="messages-container">
                    <% if (messages != null && !messages.isEmpty()) { %>
                        <% for (MessageDTO msg : messages) { %>
                            <div class="message-wrapper <%= (msg.getSenderId() == user.getId()) ? "sent" : "" %>">
                                <div class="message-bubble <%= (msg.getSenderId() == user.getId()) ? "sent" : "received" %>">
                                    <%= msg.getMessage() %>
                                    <div class="message-time">
                                        <%= msg.getTimestamp() != null ? "just now" : "" %>
                                    </div>
                                </div>
                            </div>
                        <% } %>
                    <% } else { %>
                        <div class="empty-state">
                            <div class="text-center">
                                <i class="bi bi-chat"></i>
                                <p>No messages yet. Say hello! 👋</p>
                            </div>
                        </div>
                    <% } %>
                </div>

                <!-- Send Message -->
                <div class="input-area">
                    <form action="SendMessageServlet" method="post">
                        <input type="hidden" name="receiverId" value="<%= selectedFriend %>">
                        <div class="input-group-custom">
                            <input type="text" name="message" class="message-input" 
                                   placeholder="Type your message..." required autocomplete="off">
                            <button type="submit" class="send-btn">
                                <i class="bi bi-send-fill"></i>
                            </button>
                        </div>
                    </form>
                </div>
            <% } else { %>
                <!-- No chat selected -->
                <div class="empty-state">
                    <div class="text-center">
                        <i class="bi bi-chat-dots"></i>
                        <p>Select a friend to start chatting</p>
                        <button class="add-friend-header-btn" onclick="showAddFriendModal()" style="margin-top: 16px;">
                            <i class="bi bi-person-plus"></i>
                            Add Friend
                        </button>
                    </div>
                </div>
            <% } %>
        </div>
    </div>

    <!-- Add Friend Modal -->
    <div class="modal-overlay" id="addFriendModal" onclick="if(event.target === this) hideAddFriendModal()">
        <div class="modal-content">
            <div class="modal-header">
                <h3>Add Friend</h3>
                <button class="modal-close" onclick="hideAddFriendModal()">×</button>
            </div>
            <form action="AddFriendServlet" method="post">
                <div class="modal-body">
                    <input type="number" 
                           class="modal-input" 
                           name="friendId"
                           placeholder="Enter friend's ID" 
                           required>
                </div>
                <div class="modal-footer">
                    <button type="button" class="modal-btn modal-btn-cancel" onclick="hideAddFriendModal()">Cancel</button>
                    <button type="submit" class="modal-btn modal-btn-submit">
                        <i class="bi bi-person-plus"></i> Add Friend
                    </button>
                </div>
            </form>
        </div>
    </div>

    <script>
        // Show modal
        function showAddFriendModal() {
            document.getElementById('addFriendModal').classList.add('show');
        }

        // Hide modal
        function hideAddFriendModal() {
            document.getElementById('addFriendModal').classList.remove('show');
        }

        // Auto-scroll to bottom
        const messagesContainer = document.querySelector('.messages-container');
        if (messagesContainer) {
            messagesContainer.scrollTop = messagesContainer.scrollHeight;
        }

        // Close modal with Escape key
        document.addEventListener('keydown', function(e) {
            if (e.key === 'Escape') {
                hideAddFriendModal();
            }
        });
    </script>

</body>
</html>