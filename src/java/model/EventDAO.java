package model;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Timestamp;
import java.util.ArrayList;

import utils.DbUtils;

public class EventDAO implements IDAO<EventDTO, String> {

    @Override
    public boolean add(EventDTO t) {
        if (t == null) return false;
        String sql = "INSERT INTO Event (eventId, clubId, title, description, location, eventDate, status, maxParticipants) VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
        try (Connection conn = DbUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, t.getEventId());
            ps.setString(2, t.getClubId());
            ps.setString(3, t.getTitle());
            ps.setString(4, t.getDescription());
            ps.setString(5, t.getLocation());
            ps.setTimestamp(6, t.getEventDate());
            ps.setBoolean(7, t.isStatus());
            ps.setInt(8, t.getMaxParticipants());
            return ps.executeUpdate() > 0;
        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    @Override
    public boolean remove(EventDTO t) {
        if (t == null || t.getEventId() == null) return false;
        String sql = "DELETE FROM Event WHERE eventId = ?";
        try (Connection conn = DbUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, t.getEventId());
            return ps.executeUpdate() > 0;
        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    @Override
    public boolean update(EventDTO t) {
        if (t == null || t.getEventId() == null) return false;
        String sql = "UPDATE Event SET clubId = ?, title = ?, description = ?, location = ?, eventDate = ?, status = ?, maxParticipants = ? WHERE eventId = ?";
        try (Connection conn = DbUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, t.getClubId());
            ps.setString(2, t.getTitle());
            ps.setString(3, t.getDescription());
            ps.setString(4, t.getLocation());
            ps.setTimestamp(5, t.getEventDate());
            ps.setBoolean(6, t.isStatus());
            ps.setInt(7, t.getMaxParticipants());
            ps.setString(8, t.getEventId());
            return ps.executeUpdate() > 0;
        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    @Override
    public ArrayList<EventDTO> listAll() {
        ArrayList<EventDTO> list = new ArrayList<>();
        String sql = "SELECT e.eventId, e.clubId, e.title, e.description, e.location, e.eventDate, e.status, c.clubName, e.maxParticipants, " +
                     "(SELECT COUNT(*) FROM Registration r WHERE r.eventId = e.eventId AND r.status = 'Approved') AS joinedCount, " +
                     "(SELECT COUNT(*) FROM Registration r WHERE r.eventId = e.eventId AND r.status != 'Rejected') AS registeredCount " +
                     "FROM Event e " +
                     "LEFT JOIN Club c ON e.clubId = c.clubId";
        try (Connection conn = DbUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                EventDTO event = new EventDTO(
                        rs.getString("eventId"),
                        rs.getString("clubId"),
                        rs.getString("title"),
                        rs.getString("description"),
                        rs.getString("location"),
                        rs.getTimestamp("eventDate"),
                        rs.getBoolean("status"),
                        rs.getInt("maxParticipants")
                );
                event.setJoinedCount(rs.getInt("joinedCount"));
                event.setRegisteredCount(rs.getInt("registeredCount"));
                event.setClubName(rs.getString("clubName"));
                list.add(event);
            }
        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    @Override
    public EventDTO searchByID(String id) {
        if (id == null) return null;
        String sql = "SELECT e.eventId, e.clubId, e.title, e.description, e.location, e.eventDate, e.status, c.clubName, e.maxParticipants, " +
                     "(SELECT COUNT(*) FROM Registration r WHERE r.eventId = e.eventId AND r.status = 'Approved') AS joinedCount, " +
                     "(SELECT COUNT(*) FROM Registration r WHERE r.eventId = e.eventId AND r.status != 'Rejected') AS registeredCount " +
                     "FROM Event e " +
                     "LEFT JOIN Club c ON e.clubId = c.clubId " +
                     "WHERE e.eventId = ?";
        try (Connection conn = DbUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    EventDTO event = new EventDTO(
                            rs.getString("eventId"),
                            rs.getString("clubId"),
                            rs.getString("title"),
                            rs.getString("description"),
                            rs.getString("location"),
                            rs.getTimestamp("eventDate"),
                            rs.getBoolean("status"),
                            rs.getInt("maxParticipants")
                    );
                    event.setJoinedCount(rs.getInt("joinedCount"));
                    event.setRegisteredCount(rs.getInt("registeredCount"));
                    event.setClubName(rs.getString("clubName"));
                    return event;
                }
            }
        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public ArrayList<EventDTO> listActiveEvents() {
        ArrayList<EventDTO> list = new ArrayList<>();
        String sql = "SELECT e.eventId, e.clubId, e.title, e.description, e.location, e.eventDate, e.status, c.clubName, e.maxParticipants, " +
                     "(SELECT COUNT(*) FROM Registration r WHERE r.eventId = e.eventId AND r.status = 'Approved') AS joinedCount, " +
                     "(SELECT COUNT(*) FROM Registration r WHERE r.eventId = e.eventId AND r.status != 'Rejected') AS registeredCount " +
                     "FROM Event e " +
                     "LEFT JOIN Club c ON e.clubId = c.clubId " +
                     "WHERE e.status = 1 AND c.status = 1";
        try (Connection conn = DbUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                EventDTO event = new EventDTO(
                        rs.getString("eventId"),
                        rs.getString("clubId"),
                        rs.getString("title"),
                        rs.getString("description"),
                        rs.getString("location"),
                        rs.getTimestamp("eventDate"),
                        rs.getBoolean("status"),
                        rs.getInt("maxParticipants")
                );
                event.setJoinedCount(rs.getInt("joinedCount"));
                event.setRegisteredCount(rs.getInt("registeredCount"));
                event.setClubName(rs.getString("clubName"));
                list.add(event);
            }
        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public ArrayList<EventDTO> searchEvents(String query) {
        ArrayList<EventDTO> list = new ArrayList<>();
        if (query == null) return list;
        String sql = "SELECT e.eventId, e.clubId, e.title, e.description, e.location, e.eventDate, e.status, c.clubName, e.maxParticipants, " +
                     "(SELECT COUNT(*) FROM Registration r WHERE r.eventId = e.eventId AND r.status = 'Approved') AS joinedCount, " +
                     "(SELECT COUNT(*) FROM Registration r WHERE r.eventId = e.eventId AND r.status != 'Rejected') AS registeredCount " +
                     "FROM Event e " +
                     "LEFT JOIN Club c ON e.clubId = c.clubId " +
                     "WHERE e.status = 1 AND c.status = 1 AND (e.title LIKE ? OR e.description LIKE ?)";
        try (Connection conn = DbUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            String likeQuery = "%" + query + "%";
            ps.setString(1, likeQuery);
            ps.setString(2, likeQuery);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    EventDTO event = new EventDTO(
                            rs.getString("eventId"),
                            rs.getString("clubId"),
                            rs.getString("title"),
                            rs.getString("description"),
                            rs.getString("location"),
                            rs.getTimestamp("eventDate"),
                            rs.getBoolean("status"),
                            rs.getInt("maxParticipants")
                    );
                    event.setJoinedCount(rs.getInt("joinedCount"));
                    event.setRegisteredCount(rs.getInt("registeredCount"));
                    event.setClubName(rs.getString("clubName"));
                    list.add(event);
                }
            }
        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
        }
        return list;
    }
}

