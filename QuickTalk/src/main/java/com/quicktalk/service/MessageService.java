package com.quicktalk.service;

import com.quicktalk.dao.MessageDAO;
import com.quicktalk.dto.MessageDTO;

import java.util.List;

public class MessageService {

    private MessageDAO messageDAO = new MessageDAO();

    public boolean sendMessage(MessageDTO message){
        return messageDAO.sendMessage(message);
    }

    public List<MessageDTO> getChat(int user1, int user2){
        return messageDAO.getChatMessages(user1,user2);
    }

    public boolean markSeen(int senderId,int receiverId){
        return messageDAO.markAsSeen(senderId,receiverId);
    }
}