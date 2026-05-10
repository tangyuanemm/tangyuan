package com.bookms.controller;

import com.bookms.service.UserService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/UpdatePasswordServlet")
public class UpdatePasswordServlet extends HttpServlet {
    private UserService userService = new UserService();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String username = req.getParameter("username");
        String oldPassword = req.getParameter("oldPassword");
        String newPassword = req.getParameter("newPassword");
        String confirmPassword = req.getParameter("confirmPassword");

        // 检查新密码是否一致
        if (!newPassword.equals(confirmPassword)) {
            req.setAttribute("error", "两次输入的新密码不一致");
            req.getRequestDispatcher("/jsp/forgotPassword.jsp").forward(req, resp);
            return;
        }

        // 修改密码
        boolean success = userService.updatePassword(username, md5(oldPassword), md5(newPassword));

        if (success) {
            req.setAttribute("success", "密码修改成功，请重新登录");
            req.getRequestDispatcher("/jsp/login.jsp").forward(req, resp);
        } else {
            req.setAttribute("error", "用户名或当前密码错误");
            req.getRequestDispatcher("/jsp/forgotPassword.jsp").forward(req, resp);
        }
    }

    private String md5(String input) {
        try {
            java.security.MessageDigest md = java.security.MessageDigest.getInstance("MD5");
            byte[] digest = md.digest(input.getBytes());
            StringBuilder sb = new StringBuilder();
            for (byte b : digest) {
                sb.append(String.format("%02x", b));
            }
            return sb.toString();
        } catch (Exception e) {
            return input;
        }
    }
}