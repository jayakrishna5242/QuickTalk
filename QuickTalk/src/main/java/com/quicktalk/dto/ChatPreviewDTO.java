package com.quicktalk.dto;

public class ChatPreviewDTO {

    private int userId;
    private String username;
    private String profilePic;
    private String lastMessage;
    private String lastMessageTime;

    public ChatPreviewDTO() {}

    public ChatPreviewDTO(int userId, String username, String profilePic, String lastMessage, String lastMessageTime) {
        this.userId = userId;
        this.username = username;
        this.profilePic = profilePic;
        this.lastMessage = lastMessage;
        this.lastMessageTime = lastMessageTime;
    }

    public int getUserId() {
        return userId;
    }

    public void setUserId(int userId) {
        this.userId = userId;
    }

    public String getUsername() {
        return username;
    }

    public void setUsername(String username) {
        this.username = username;
    }

    public String getProfilePic() {
        return profilePic;
    }

    public void setProfilePic(String profilePic) {
        this.profilePic = profilePic;
    }

    public String getLastMessage() {
        return lastMessage;
    }

    public void setLastMessage(String lastMessage) {
        this.lastMessage = lastMessage;
    }

    public String getLastMessageTime() {
        return lastMessageTime;
    }

    public void setLastMessageTime(String lastMessageTime) {
        this.lastMessageTime = lastMessageTime;
    }
}