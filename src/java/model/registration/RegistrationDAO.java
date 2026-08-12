package model.registration;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Timestamp;
import java.util.ArrayList;
import model.IDAO;
import utils.DbUtils;

public class RegistrationDAO implements IDAO<RegistrationDTO, Integer> {

    @Override
    public boolean add(RegistrationDTO t) {
        if (t == null) return false;
        String sql = "INSERT INTO Registration (userId, eventId, registerDate, status) VALUES (?, ?, ?, ?)";
        try (Connection conn = DbUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, t.getUserId());
            ps.setString(2, t.getEventId());
            ps.setTimestamp(3, t.getRegisterDate() != null ? t.getRegisterDate() : new Timestamp(System.currentTimeMillis()));
            ps.setString(4, t.getStatus() != null ? t.getStatus() : "Pending");
            return ps.executeUpdate() > 0;
        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    @Override
    public boolean remove(RegistrationDTO t) {
        if (t == null) return false;
        String sql = "DELETE FROM Registration WHERE registrationId = ?";
        try (Connection conn = DbUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, t.getRegistrationId());
            return ps.executeUpdate() > 0;
        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    @Override
    public boolean update(RegistrationDTO t) {
        if (t == null) return false;
        String sql = "UPDATE Registration SET status = ? WHERE registrationId = ?";
        try (Connection conn = DbUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, t.getStatus());
            ps.setInt(2, t.getRegistrationId());
            return ps.executeUpdate() > 0;
        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    @Override
    public ArrayList<RegistrationDTO> listAll() {
        ArrayList<RegistrationDTO> list = new ArrayList<>();
        String sql = "SELECT r.registrationId, r.userId, r.eventId, r.registerDate, r.status, u.fullname AS userFullname, e.title AS eventTitle " +
                     "FROM Registration r " +
                     "LEFT JOIN [User] u ON r.userId = u.id " +
                     "LEFT JOIN Event e ON r.eventId = e.eventId " +
                     "ORDER BY r.registerDate DESC";
        try (Connection conn = DbUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                RegistrationDTO reg = new RegistrationDTO(
                        rs.getInt("registrationId"),
                        rs.getString("userId"),
                        rs.getString("eventId"),
                        rs.getTimestamp("registerDate"),
                        rs.getString("status")
                );
                reg.setUserFullname(rs.getString("userFullname"));
                reg.setEventTitle(rs.getString("eventTitle"));
                list.add(reg);
            }
        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    @Override
    public RegistrationDTO searchByID(Integer id) {
        if (id == null) return null;
        String sql = "SELECT r.registrationId, r.userId, r.eventId, r.registerDate, r.status, u.fullname AS userFullname, e.title AS eventTitle " +
                     "FROM Registration r " +
                     "LEFT JOIN [User] u ON r.userId = u.id " +
                     "LEFT JOIN Event e ON r.eventId = e.eventId " +
                     "WHERE r.registrationId = ?";
        try (Connection conn = DbUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    RegistrationDTO reg = new RegistrationDTO(
                            rs.getInt("registrationId"),
                            rs.getString("userId"),
                            rs.getString("eventId"),
                            rs.getTimestamp("registerDate"),
                            rs.getString("status")
                    );
                    reg.setUserFullname(rs.getString("userFullname"));
                    reg.setEventTitle(rs.getString("eventTitle"));
                    return reg;
                }
            }
        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public ArrayList<RegistrationDTO> listByUserId(String userId) {
        ArrayList<RegistrationDTO> list = new ArrayList<>();
        String sql = "SELECT r.registrationId, r.userId, r.eventId, r.registerDate, r.status, u.fullname AS userFullname, e.title AS eventTitle " +
                     "FROM Registration r " +
                     "LEFT JOIN [User] u ON r.userId = u.id " +
                     "LEFT JOIN Event e ON r.eventId = e.eventId " +
                     "WHERE r.userId = ? " +
                     "ORDER BY r.registerDate DESC";
        try (Connection conn = DbUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    RegistrationDTO reg = new RegistrationDTO(
                            rs.getInt("registrationId"),
                            rs.getString("userId"),
                            rs.getString("eventId"),
                            rs.getTimestamp("registerDate"),
                            rs.getString("status")
                    );
                    reg.setUserFullname(rs.getString("userFullname"));
                    reg.setEventTitle(rs.getString("eventTitle"));
                    list.add(reg);
                }
            }
        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public boolean checkRegistrationExists(String userId, String eventId) {
        String sql = "SELECT 1 FROM Registration WHERE userId = ? AND eventId = ?";
        try (Connection conn = DbUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, userId);
            ps.setString(2, eventId);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next();
            }
        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
}
