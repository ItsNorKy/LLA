package dao;

import model.User;
import util.DBConnection;
import util.PasswordUtil;

import java.sql.*;
import java.util.UUID;

public class UserDAO {

    public static User authenticate(String email, String password) throws SQLException {
        String sql = "SELECT id, full_name, email, password_hash, role FROM users WHERE email = ?";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, email);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    String hash = rs.getString("password_hash");
                    if (PasswordUtil.verify(password, hash)) {
                        return new User(rs.getString("id"), rs.getString("full_name"), rs.getString("email"), rs.getString("role"));
                    }
                }
            }
        }
        return null;
    }

    public static boolean createUser(String fullName, String email, String password, String role) throws SQLException {
        String id = UUID.randomUUID().toString();
        String hash = PasswordUtil.sha256Hex(password);
        String sql = "INSERT INTO users (id, full_name, email, password_hash, role) VALUES (?, ?, ?, ?, ?)";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, id);
            ps.setString(2, fullName);
            ps.setString(3, email);
            ps.setString(4, hash);
            ps.setString(5, role);
            ps.executeUpdate();
            return true;
        }
    }
}
