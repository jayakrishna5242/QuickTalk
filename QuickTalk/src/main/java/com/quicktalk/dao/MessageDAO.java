package com.quicktalk.dao;

import com.quicktalk.dto.MessageDTO;
import com.quicktalk.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class MessageDAO {

    // Send Message
    public boolean sendMessage(MessageDTO message) {

        String sql = "INSERT INTO messages(sender_id, receiver_id, message) VALUES(?,?,?)";

        try(Connection conn = DBConnection.getConnection();
            PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, message.getSenderId());
            ps.setInt(2, message.getReceiverId());
            ps.setString(3, message.getMessage());

            int rows = ps.executeUpdate();

            return rows > 0;

        } catch(Exception e){
            e.printStackTrace();
        }

        return false;
    }


    // Get Chat History
    public List<MessageDTO> getChatMessages(int user1, int user2){

        List<MessageDTO> messages = new ArrayList<>();

        String sql = """
                SELECT *
                FROM messages
                WHERE
                (sender_id = ? AND receiver_id = ?)
                OR
                (sender_id = ? AND receiver_id = ?)
                ORDER BY sent_at
                """;

        try(Connection conn = DBConnection.getConnection();
            PreparedStatement ps = conn.prepareStatement(sql)){

            ps.setInt(1, user1);
            ps.setInt(2, user2);
            ps.setInt(3, user2);
            ps.setInt(4, user1);

            ResultSet rs = ps.executeQuery();

            while(rs.next()){

                MessageDTO msg = new MessageDTO();

                msg.setId(rs.getInt("id"));
                msg.setSenderId(rs.getInt("sender_id"));
                msg.setReceiverId(rs.getInt("receiver_id"));
                msg.setMessage(rs.getString("message"));
                msg.setSeen(rs.getBoolean("seen"));

                messages.add(msg);
            }

        }catch(Exception e){
            e.printStackTrace();
        }

        return messages;
    }


    // Mark Messages As Seen
    public boolean markAsSeen(int senderId, int receiverId){

        String sql = """
                UPDATE messages
                SET seen = true
                WHERE sender_id = ? AND receiver_id = ?
                """;

        try(Connection conn = DBConnection.getConnection();
            PreparedStatement ps = conn.prepareStatement(sql)){

            ps.setInt(1, senderId);
            ps.setInt(2, receiverId);

            int rows = ps.executeUpdate();

            return rows > 0;

        }catch(Exception e){
            e.printStackTrace();
        }

        return false;
    }


    // Get Last Message Between Users
    public MessageDTO getLastMessage(int user1, int user2){

        String sql = """
                SELECT *
                FROM messages
                WHERE
                (sender_id = ? AND receiver_id = ?)
                OR
                (sender_id = ? AND receiver_id = ?)
                ORDER BY sent_at DESC
                LIMIT 1
                """;

        try(Connection conn = DBConnection.getConnection();
            PreparedStatement ps = conn.prepareStatement(sql)){

            ps.setInt(1, user1);
            ps.setInt(2, user2);
            ps.setInt(3, user2);
            ps.setInt(4, user1);

            ResultSet rs = ps.executeQuery();

            if(rs.next()){

                MessageDTO msg = new MessageDTO();

                msg.setId(rs.getInt("id"));
                msg.setSenderId(rs.getInt("sender_id"));
                msg.setReceiverId(rs.getInt("receiver_id"));
                msg.setMessage(rs.getString("message"));
                msg.setSeen(rs.getBoolean("seen"));

                return msg;
            }

        }catch(Exception e){
            e.printStackTrace();
        }

        return null;
    }

}