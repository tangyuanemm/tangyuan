package com.booksms.dao;

import com.bookms.util.DBUtil;
import java.sql.*;

public class LoginAttemptDAO {
    private static final int MAX_ATTEMPTS = 5;
    private static final int LOCK_MINUTES = 10;

    public void recordFailedAttempt(String username, String ipAddress) {
        String sql = "INSERT INTO login_attempt (username, ip_address) VALUES (?, ?)";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, username);
            ps.setString(2, ipAddress);
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public void clearFailedAttempts(String username) {
        String sql = "DELETE FROM login_attempt WHERE username = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, username);
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public boolean isLocked(String username) {
        String sql = "SELECT COUNT(*) FROM login_attempt WHERE username = ? AND attempt_time > DATE_SUB(NOW(), INTERVAL ? MINUTE)";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, username);
            ps.setInt(2, LOCK_MINUTES);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1) >= MAX_ATTEMPTS;
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public int getRecentFailedCount(String username) {
        String sql = "SELECT COUNT(*) FROM login_attempt WHERE username = ? AND attempt_time > DATE_SUB(NOW(), INTERVAL ? MINUTE)";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, username);
            ps.setInt(2, LOCK_MINUTES);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }
}