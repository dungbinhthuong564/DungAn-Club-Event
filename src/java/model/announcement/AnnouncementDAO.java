package model.announcement;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Timestamp;
import java.util.ArrayList;
import model.IDAO;
import utils.DbUtils;

public class AnnouncementDAO implements IDAO<AnnouncementDTO, String> {

    @Override
    public boolean add(AnnouncementDTO t) {
        if (t == null) return false;
        String sql = "INSERT INTO Announcement (announcementId, clubId, title, content, createdDate) VALUES (?, ?, ?, ?, ?)";
        try (Connection conn = DbUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, t.getAnnouncementId());
            ps.setString(2, t.getClubId());
            ps.setString(3, t.getTitle());
            ps.setString(4, t.getContent());
            ps.setTimestamp(5, t.getCreatedDate() != null ? t.getCreatedDate() : new Timestamp(System.currentTimeMillis()));
            return ps.executeUpdate() > 0;
        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    @Override
    public boolean remove(AnnouncementDTO t) {
        if (t == null || t.getAnnouncementId() == null) return false;
        String sql = "DELETE FROM Announcement WHERE announcementId = ?";
        try (Connection conn = DbUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, t.getAnnouncementId());
            return ps.executeUpdate() > 0;
        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    @Override
    public boolean update(AnnouncementDTO t) {
        if (t == null || t.getAnnouncementId() == null) return false;
        String sql = "UPDATE Announcement SET clubId = ?, title = ?, content = ? WHERE announcementId = ?";
        try (Connection conn = DbUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, t.getClubId());
            ps.setString(2, t.getTitle());
            ps.setString(3, t.getContent());
            ps.setString(4, t.getAnnouncementId());
            return ps.executeUpdate() > 0;
        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    @Override
    public ArrayList<AnnouncementDTO> listAll() {
        ArrayList<AnnouncementDTO> list = new ArrayList<>();
        String sql = "SELECT a.announcementId, a.clubId, a.title, a.content, a.createdDate, c.clubName " +
                     "FROM Announcement a " +
                     "LEFT JOIN Club c ON a.clubId = c.clubId " +
                     "ORDER BY a.createdDate DESC";
        try (Connection conn = DbUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                AnnouncementDTO ann = new AnnouncementDTO(
                        rs.getString("announcementId"),
                        rs.getString("clubId"),
                        rs.getString("title"),
                        rs.getString("content"),
                        rs.getTimestamp("createdDate")
                );
                ann.setClubName(rs.getString("clubName"));
                list.add(ann);
            }
        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    @Override
    public AnnouncementDTO searchByID(String id) {
        if (id == null) return null;
        String sql = "SELECT a.announcementId, a.clubId, a.title, a.content, a.createdDate, c.clubName " +
                     "FROM Announcement a " +
                     "LEFT JOIN Club c ON a.clubId = c.clubId " +
                     "WHERE a.announcementId = ?";
        try (Connection conn = DbUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    AnnouncementDTO ann = new AnnouncementDTO(
                            rs.getString("announcementId"),
                            rs.getString("clubId"),
                            rs.getString("title"),
                            rs.getString("content"),
                            rs.getTimestamp("createdDate")
                    );
                    ann.setClubName(rs.getString("clubName"));
                    return ann;
                }
            }
        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public ArrayList<AnnouncementDTO> listByClubId(String clubId) {
        ArrayList<AnnouncementDTO> list = new ArrayList<>();
        String sql = "SELECT a.announcementId, a.clubId, a.title, a.content, a.createdDate, c.clubName " +
                     "FROM Announcement a " +
                     "LEFT JOIN Club c ON a.clubId = c.clubId " +
                     "WHERE a.clubId = ? " +
                     "ORDER BY a.createdDate DESC";
        try (Connection conn = DbUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, clubId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    AnnouncementDTO ann = new AnnouncementDTO(
                            rs.getString("announcementId"),
                            rs.getString("clubId"),
                            rs.getString("title"),
                            rs.getString("content"),
                            rs.getTimestamp("createdDate")
                    );
                    ann.setClubName(rs.getString("clubName"));
                    list.add(ann);
                }
            }
        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
        }
        return list;
    }
}
