package com.example.dao;

import com.example.dto.UserDTO;
import org.springframework.stereotype.Repository;

import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.atomic.AtomicLong;

@Repository
public class UserDAOImpl implements UserDAO {

    private final Map<Long, UserDTO> store = new ConcurrentHashMap<>();
    private final AtomicLong idCounter = new AtomicLong(1);

    @Override
    public UserDTO save(UserDTO user) {
        Long id = idCounter.getAndIncrement();
        user.setId(id);
        store.put(id, user);
        return user;
    }

    @Override
    public List<UserDTO> findAll() {
        return new ArrayList<>(store.values());
    }

    @Override
    public UserDTO findById(Long id) {
        return store.get(id);
    }

    @Override
    public UserDTO update(Long id, UserDTO updated) {
        UserDTO existing = store.get(id);
        if (existing == null) return null;
        existing.setFirstName(updated.getFirstName());
        existing.setLastName(updated.getLastName());
        existing.setUsername(updated.getUsername());
        existing.setPassword(updated.getPassword());
        existing.setContactNumber(updated.getContactNumber());
        return existing;
    }

    @Override
    public boolean delete(Long id) {
        return store.remove(id) != null;
    }

    @Override
    public UserDTO findByUsername(String username) {
        return store.values().stream()
                .filter(u -> username.equals(u.getUsername()))
                .findFirst().orElse(null);
    }
}
