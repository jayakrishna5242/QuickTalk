package com.quicktalk.dao;

import com.quicktalk.dto.UserDTO;
import com.quicktalk.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class FriendDAO {

    // Add Friend
    public boolean addFriend(int userId, int friendId) {

    	
    	
        String sql = "INSERT INTO friends(user_id, friend_id) VALUES(?,?)";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, userId);
            ps.setInt(2, friendId);

            int rows = ps.executeUpdate();

            return rows > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }


    // Get All Friends of a User
    public List<UserDTO> getFriends(int userId) {

        List<UserDTO> friends = new ArrayList<>();

        String sql = """
                SELECT u.id, u.username, u.email, u.profile_pic, u.online
                FROM friends f
                JOIN users u ON f.friend_id = u.id
                WHERE f.user_id = ?
                """;

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, userId);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                UserDTO user = new UserDTO();

                user.setId(rs.getInt("id"));
                user.setUsername(rs.getString("username"));
                user.setEmail(rs.getString("email"));
                user.setProfilePic(rs.getString("profile_pic"));
                user.setOnline(rs.getBoolean("online"));

                friends.add(user);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return friends;
    }


    // Remove Friend
    public boolean removeFriend(int userId, int friendId) {

        String sql = "DELETE FROM friends WHERE user_id=? AND friend_id=?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, userId);
            ps.setInt(2, friendId);

            int rows = ps.executeUpdate();

            return rows > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }
}