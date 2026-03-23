package com.example.service;

import com.example.model.User;
import org.springframework.stereotype.Service;

@Service
public class UserService {

    public User registerUser(String firstName, String lastName, String username, String password, String contactNumber) {
        return new User(firstName, lastName, username, password, contactNumber);
    }
}
