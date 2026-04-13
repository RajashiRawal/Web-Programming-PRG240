package com.example.service;

import com.example.dao.UserDAO;
import com.example.dto.UserDTO;
import com.example.model.User;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.HexFormat;
import java.util.List;

@Service
public class UserService {

    @Autowired
    private UserDAO userDAO;

    public boolean registerUserAccount(String username, String password, String email) {
        if (userDAO.findByUsername(username) != null) return false;
        UserDTO dto = new UserDTO();
        dto.setUsername(username);
        dto.setPassword(hashPassword(password));
        userDAO.save(dto);
        return true;
    }

    public boolean authenticate(String username, String password) {
        UserDTO user = userDAO.findByUsername(username);
        if (user == null) return false;
        return hashPassword(password).equals(user.getPassword());
    }

    public User registerUser(String firstName, String lastName, String username, String password, String contactNumber) {
        UserDTO dto = new UserDTO(firstName, lastName, username, password, contactNumber);
        UserDTO saved = userDAO.save(dto);
        return toModel(saved);
    }

    public List<UserDTO> getAllUsers() {
        return userDAO.findAll();
    }

    public UserDTO getUserById(Long id) {
        return userDAO.findById(id);
    }

    public UserDTO updateUser(Long id, UserDTO updated) {
        return userDAO.update(id, updated);
    }

    public boolean deleteUser(Long id) {
        return userDAO.delete(id);
    }

    private User toModel(UserDTO dto) {
        User user = new User(dto.getFirstName(), dto.getLastName(), dto.getUsername(), dto.getPassword(), dto.getContactNumber());
        user.setId(dto.getId());
        return user;
    }

    private String hashPassword(String password) {
        try {
            MessageDigest digest = MessageDigest.getInstance("SHA-256");
            byte[] hash = digest.digest(password.getBytes(StandardCharsets.UTF_8));
            return HexFormat.of().formatHex(hash);
        } catch (NoSuchAlgorithmException e) {
            throw new RuntimeException("SHA-256 not available", e);
        }
    }
}
