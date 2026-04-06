package com.quicktalk.service;

import com.quicktalk.dao.FriendDAO;
import com.quicktalk.dto.UserDTO;

import java.util.List;

public class FriendService {

    private FriendDAO friendDAO = new FriendDAO();

    public boolean addFriend(int userId, int friendId){
        return friendDAO.addFriend(userId, friendId);
    }

    public List<UserDTO> getFriends(int userId){
        return friendDAO.getFriends(userId);
    }

    public boolean removeFriend(int userId, int friendId){
        return friendDAO.removeFriend(userId, friendId);
    }
}