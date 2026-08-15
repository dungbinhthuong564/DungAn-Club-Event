package model;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;

import utils.DbUtils;
import utils.PasswordUtils;

public class UserDAO implements IDAO<UserDTO, String> {

    @Override
    public boolean add(UserDTO t) {
        if (t == null) return false;
        String sql = "INSERT INTO [User] (id, username, password, fullname, email, role, status) VALUES (?, ?, ?, ?, ?, ?, ?)";
        
        String hashedPassword = t.getPassword();
        if (hashedPassword != null && hashedPassword.length() != 64) {
            hashedPassword = PasswordUtils.hashPassword(hashedPassword);
        }

        try (Connection conn = DbUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, t.getId());
            ps.setString(2, t.getUsername());
            ps.setString(3, hashedPassword);
            ps.setString(4, t.getFullname());
            ps.setString(5, t.getEmail());
            ps.setString(6, t.getRole());
            ps.setBoolean(7, t.isStatus());
            return ps.executeUpdate() > 0;
        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    @Override
    public boolean remove(UserDTO t) {
        if (t == null || t.getId() == null) return false;
        String sql = "DELETE FROM [User] WHERE id = ?";
        try (Connection conn = DbUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, t.getId());
            return ps.executeUpdate() > 0;
        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    @Override
    public boolean update(UserDTO t) {
        if (t == null || t.getId() == null) return false;
        
        boolean hasPassword = t.getPassword() != null && !t.getPassword().trim().isEmpty();
        String sql;
        if (hasPassword) {
            sql = "UPDATE [User] SET username = ?, password = ?, fullname = ?, email = ?, role = ?, status = ? WHERE id = ?";
        } else {
            sql = "UPDATE [User] SET username = ?, fullname = ?, email = ?, role = ?, status = ? WHERE id = ?";
        }

        try (Connection conn = DbUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, t.getUsername());
            if (hasPassword) {
                String hashedPassword = t.getPassword();
                if (hashedPassword.length() != 64) {
                    hashedPassword = PasswordUtils.hashPassword(hashedPassword);
                }
                ps.setString(2, hashedPassword);
                ps.setString(3, t.getFullname());
                ps.setString(4, t.getEmail());
                ps.setString(5, t.getRole());
                ps.setBoolean(6, t.isStatus());
                ps.setString(7, t.getId());
            } else {
                ps.setString(2, t.getFullname());
                ps.setString(3, t.getEmail());
                ps.setString(4, t.getRole());
                ps.setBoolean(5, t.isStatus());
                ps.setString(6, t.getId());
            }
            return ps.executeUpdate() > 0;
        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    @Override
    public ArrayList<UserDTO> listAll() {
        ArrayList<UserDTO> list = new ArrayList<>();
        String sql = "SELECT id, username, password, fullname, email, role, status FROM [User]";
        try (Connection conn = DbUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                list.add(new UserDTO(
                        rs.getString("id"),
                        rs.getString("username"),
                        rs.getString("password"),
                        rs.getString("fullname"),
                        rs.getString("email"),
                        rs.getString("role"),
                        rs.getBoolean("status")
                ));
            }
        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    @Override
    public UserDTO searchByID(String id) {
        if (id == null) return null;
        String sql = "SELECT id, username, password, fullname, email, role, status FROM [User] WHERE id = ?";
        try (Connection conn = DbUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return new UserDTO(
                            rs.getString("id"),
                            rs.getString("username"),
                            rs.getString("password"),
                            rs.getString("fullname"),
                            rs.getString("email"),
                            rs.getString("role"),
                            rs.getBoolean("status")
                    );
                }
            }
        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public UserDTO searchByUsername(String username) {
        if (username == null) return null;
        String sql = "SELECT id, username, password, fullname, email, role, status FROM [User] WHERE username = ?";
        try (Connection conn = DbUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, username);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return new UserDTO(
                            rs.getString("id"),
                            rs.getString("username"),
                            rs.getString("password"),
                            rs.getString("fullname"),
                            rs.getString("email"),
                            rs.getString("role"),
                            rs.getBoolean("status")
                    );
                }
            }
        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public boolean updatePassword(String username, String newPassword) {
        if (username == null || newPassword == null) return false;
        String sql = "UPDATE [User] SET password = ? WHERE username = ?";
        try (Connection conn = DbUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            String hashedPassword = PasswordUtils.hashPassword(newPassword);
            ps.setString(1, hashedPassword);
            ps.setString(2, username);
            return ps.executeUpdate() > 0;
        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public boolean checkEmailExists(String email, String userId) {
        if (email == null || userId == null) return false;
        String sql = "SELECT COUNT(*) FROM [User] WHERE email = ? AND id != ?";
        try (Connection conn = DbUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, email);
            ps.setString(2, userId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1) > 0;
                }
            }
        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public ArrayList<UserDTO> searchUsers(String query) {
        ArrayList<UserDTO> list = new ArrayList<>();
        if (query == null) return list;
        String sql = "SELECT id, username, password, fullname, email, role, status FROM [User] " +
                     "WHERE fullname LIKE ? OR username LIKE ? OR email LIKE ?";
        try (Connection conn = DbUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            String likeQuery = "%" + query + "%";
            ps.setString(1, likeQuery);
            ps.setString(2, likeQuery);
            ps.setString(3, likeQuery);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(new UserDTO(
                            rs.getString("id"),
                            rs.getString("username"),
                            rs.getString("password"),
                            rs.getString("fullname"),
                            rs.getString("email"),
                            rs.getString("role"),
                            rs.getBoolean("status")
                    ));
                }
            }
        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
        }
        return list;
    }
}

