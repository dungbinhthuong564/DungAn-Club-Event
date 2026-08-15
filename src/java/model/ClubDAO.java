package model;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;

import utils.DbUtils;

public class ClubDAO implements IDAO<ClubDTO, String> {

    @Override
    public boolean add(ClubDTO t) {
        if (t == null) return false;
        String sql = "INSERT INTO Club (clubId, clubName, description, categoryId, createdDate, status) VALUES (?, ?, ?, ?, ?, ?)";
        try (Connection conn = DbUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, t.getClubId());
            ps.setString(2, t.getClubName());
            ps.setString(3, t.getDescription());
            ps.setString(4, t.getCategoryId());
            ps.setDate(5, t.getCreatedDate() != null ? t.getCreatedDate() : new java.sql.Date(System.currentTimeMillis()));
            ps.setBoolean(6, t.isStatus());
            return ps.executeUpdate() > 0;
        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    @Override
    public boolean remove(ClubDTO t) {
        if (t == null || t.getClubId() == null) return false;
        String sql = "DELETE FROM Club WHERE clubId = ?";
        try (Connection conn = DbUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, t.getClubId());
            return ps.executeUpdate() > 0;
        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    @Override
    public boolean update(ClubDTO t) {
        if (t == null || t.getClubId() == null) return false;
        String sql = "UPDATE Club SET clubName = ?, description = ?, categoryId = ?, status = ? WHERE clubId = ?";
        try (Connection conn = DbUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, t.getClubName());
            ps.setString(2, t.getDescription());
            ps.setString(3, t.getCategoryId());
            ps.setBoolean(4, t.isStatus());
            ps.setString(5, t.getClubId());
            return ps.executeUpdate() > 0;
        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    @Override
    public ArrayList<ClubDTO> listAll() {
        ArrayList<ClubDTO> list = new ArrayList<>();
        String sql = "SELECT c.clubId, c.clubName, c.description, c.categoryId, c.createdDate, c.status, cat.name AS categoryName " +
                     "FROM Club c " +
                     "LEFT JOIN Category cat ON c.categoryId = cat.categoryId";
        try (Connection conn = DbUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                ClubDTO club = new ClubDTO(
                        rs.getString("clubId"),
                        rs.getString("clubName"),
                        rs.getString("description"),
                        rs.getString("categoryId"),
                        rs.getDate("createdDate"),
                        rs.getBoolean("status")
                );
                club.setCategoryName(rs.getString("categoryName"));
                list.add(club);
            }
        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    @Override
    public ClubDTO searchByID(String id) {
        if (id == null) return null;
        String sql = "SELECT c.clubId, c.clubName, c.description, c.categoryId, c.createdDate, c.status, cat.name AS categoryName " +
                     "FROM Club c " +
                     "LEFT JOIN Category cat ON c.categoryId = cat.categoryId " +
                     "WHERE c.clubId = ?";
        try (Connection conn = DbUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    ClubDTO club = new ClubDTO(
                            rs.getString("clubId"),
                            rs.getString("clubName"),
                            rs.getString("description"),
                            rs.getString("categoryId"),
                            rs.getDate("createdDate"),
                            rs.getBoolean("status")
                    );
                    club.setCategoryName(rs.getString("categoryName"));
                    return club;
                }
            }
        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public ArrayList<ClubDTO> listActiveClubs() {
        ArrayList<ClubDTO> list = new ArrayList<>();
        String sql = "SELECT c.clubId, c.clubName, c.description, c.categoryId, c.createdDate, c.status, cat.name AS categoryName " +
                     "FROM Club c " +
                     "LEFT JOIN Category cat ON c.categoryId = cat.categoryId " +
                     "WHERE c.status = 1";
        try (Connection conn = DbUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                ClubDTO club = new ClubDTO(
                        rs.getString("clubId"),
                        rs.getString("clubName"),
                        rs.getString("description"),
                        rs.getString("categoryId"),
                        rs.getDate("createdDate"),
                        rs.getBoolean("status")
                );
                club.setCategoryName(rs.getString("categoryName"));
                list.add(club);
            }
        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public ArrayList<ClubDTO> searchClubs(String query) {
        ArrayList<ClubDTO> list = new ArrayList<>();
        if (query == null) return list;
        String sql = "SELECT c.clubId, c.clubName, c.description, c.categoryId, c.createdDate, c.status, cat.name AS categoryName " +
                     "FROM Club c " +
                     "LEFT JOIN Category cat ON c.categoryId = cat.categoryId " +
                     "WHERE c.status = 1 AND (c.clubName LIKE ? OR c.description LIKE ?)";
        try (Connection conn = DbUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            String likeQuery = "%" + query + "%";
            ps.setString(1, likeQuery);
            ps.setString(2, likeQuery);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    ClubDTO club = new ClubDTO(
                            rs.getString("clubId"),
                            rs.getString("clubName"),
                            rs.getString("description"),
                            rs.getString("categoryId"),
                            rs.getDate("createdDate"),
                            rs.getBoolean("status")
                    );
                    club.setCategoryName(rs.getString("categoryName"));
                    list.add(club);
                }
            }
        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
        }
        return list;
    }
}

