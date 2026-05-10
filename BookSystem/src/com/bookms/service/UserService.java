package com.bookms.service;

import com.bookms.dao.UserDAO;
import com.bookms.model.User;

public class UserService {
    private UserDAO userDAO = new UserDAO();

    public User login(String username, String password) {
        return userDAO.login(username, password);
    }

    public boolean register(User user) {
        User existing = userDAO.findByUsername(user.getUsername());
        if (existing != null) {
            return false;
        }
        return userDAO.register(user);
    }

    // 添加这个方法
    public boolean updatePassword(String username, String oldPassword, String newPassword) {
        return userDAO.updatePassword(username, oldPassword, newPassword);
    }
}