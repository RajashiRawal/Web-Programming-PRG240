package com.example.service;

import com.example.dao.UserDAO;
import com.example.dto.UserDTO;
import com.example.model.User;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class UserService {

    @Autowired
    private UserDAO userDAO;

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
}
