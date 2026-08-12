package model.notification;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import model.IDAO;
import utils.DbUtils;

public class NotificationDAO implements IDAO<NotificationDTO, Integer> {

    @Override
    public boolean add(NotificationDTO t) {
        if (t == null) return false;
        String sql = "INSERT INTO Notification (userId, title, content, isRead) VALUES (?, ?, ?, ?)";
        try (Connection conn = DbUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, t.getUserId());
            ps.setString(2, t.getTitle());
            ps.setString(3, t.getContent());
            ps.setBoolean(4, t.isIsRead());
            return ps.executeUpdate() > 0;
        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    @Override
    public boolean remove(NotificationDTO t) {
        if (t == null) return false;
        return delete(t.getNotificationId());
    }

    @Override
    public boolean update(NotificationDTO t) {
        if (t == null) return false;
        String sql = "UPDATE Notification SET userId = ?, title = ?, content = ?, isRead = ? WHERE notificationId = ?";
        try (Connection conn = DbUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, t.getUserId());
            ps.setString(2, t.getTitle());
            ps.setString(3, t.getContent());
            ps.setBoolean(4, t.isIsRead());
            ps.setInt(5, t.getNotificationId());
            return ps.executeUpdate() > 0;
        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    @Override
    public ArrayList<NotificationDTO> listAll() {
        ArrayList<NotificationDTO> list = new ArrayList<>();
        String sql = "SELECT notificationId, userId, title, content, isRead, createdDate FROM Notification ORDER BY createdDate DESC";
        try (Connection conn = DbUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                list.add(new NotificationDTO(
                    rs.getInt("notificationId"),
                    rs.getString("userId"),
                    rs.getString("title"),
                    rs.getString("content"),
                    rs.getBoolean("isRead"),
                    rs.getTimestamp("createdDate")
                ));
            }
        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    @Override
    public NotificationDTO searchByID(Integer id) {
        String sql = "SELECT notificationId, userId, title, content, isRead, createdDate FROM Notification WHERE notificationId = ?";
        try (Connection conn = DbUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return new NotificationDTO(
                        rs.getInt("notificationId"),
                        rs.getString("userId"),
                        rs.getString("title"),
                        rs.getString("content"),
                        rs.getBoolean("isRead"),
                        rs.getTimestamp("createdDate")
                    );
                }
            }
        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    // Helper methods specifically for User Notifications

    public ArrayList<NotificationDTO> listByUserId(String userId) {
        ArrayList<NotificationDTO> list = new ArrayList<>();
        String sql = "SELECT notificationId, userId, title, content, isRead, createdDate FROM Notification WHERE userId = ? ORDER BY createdDate DESC";
        try (Connection conn = DbUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(new NotificationDTO(
                        rs.getInt("notificationId"),
                        rs.getString("userId"),
                        rs.getString("title"),
                        rs.getString("content"),
                        rs.getBoolean("isRead"),
                        rs.getTimestamp("createdDate")
                    ));
                }
            }
        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public int getUnreadCount(String userId) {
        String sql = "SELECT COUNT(*) FROM Notification WHERE userId = ? AND isRead = 0";
        try (Connection conn = DbUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1);
                }
            }
        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    public boolean markAsRead(int notificationId) {
        String sql = "UPDATE Notification SET isRead = 1 WHERE notificationId = ?";
        try (Connection conn = DbUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, notificationId);
            return ps.executeUpdate() > 0;
        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public boolean markAllAsRead(String userId) {
        String sql = "UPDATE Notification SET isRead = 1 WHERE userId = ? AND isRead = 0";
        try (Connection conn = DbUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, userId);
            return ps.executeUpdate() > 0;
        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public boolean delete(int notificationId) {
        String sql = "DELETE FROM Notification WHERE notificationId = ?";
        try (Connection conn = DbUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, notificationId);
            return ps.executeUpdate() > 0;
        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public boolean deleteAll(String userId) {
        String sql = "DELETE FROM Notification WHERE userId = ?";
        try (Connection conn = DbUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, userId);
            return ps.executeUpdate() > 0;
        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
}
