package com.quicktalk.service;

import com.quicktalk.dao.UserDAO;
import com.quicktalk.dto.UserDTO;

public class AuthService {

    private UserDAO userDAO = new UserDAO();

    public boolean register(UserDTO user){
        return userDAO.registerUser(user);
    }

    public UserDTO login(String email, String password){
        return userDAO.loginUser(email, password);
    }

    public UserDTO getUser(int id){
        return userDAO.getUserById(id);
    }
}