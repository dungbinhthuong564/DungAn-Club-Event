package model;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Timestamp;
import java.util.ArrayList;

import utils.DbUtils;

public class ClubMemberDAO implements IDAO<ClubMemberDTO, Integer> {

    @Override
    public boolean add(ClubMemberDTO t) {
        if (t == null) return false;
        String sql = "INSERT INTO ClubMember (userId, clubId, joinDate, roleInClub, status) VALUES (?, ?, ?, ?, ?)";
        try (Connection conn = DbUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, t.getUserId());
            ps.setString(2, t.getClubId());
            ps.setTimestamp(3, t.getJoinDate() != null ? t.getJoinDate() : new Timestamp(System.currentTimeMillis()));
            ps.setString(4, t.getRoleInClub() != null ? t.getRoleInClub() : "Thành viên");
            ps.setString(5, t.getStatus() != null ? t.getStatus() : "Approved");
            return ps.executeUpdate() > 0;
        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    @Override
    public boolean remove(ClubMemberDTO t) {
        if (t == null) return false;
        String sql = "DELETE FROM ClubMember WHERE memberId = ?";
        try (Connection conn = DbUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, t.getMemberId());
            return ps.executeUpdate() > 0;
        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    @Override
    public boolean update(ClubMemberDTO t) {
        if (t == null) return false;
        String sql = "UPDATE ClubMember SET roleInClub = ?, status = ? WHERE memberId = ?";
        try (Connection conn = DbUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, t.getRoleInClub());
            ps.setString(2, t.getStatus());
            ps.setInt(3, t.getMemberId());
            return ps.executeUpdate() > 0;
        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    @Override
    public ArrayList<ClubMemberDTO> listAll() {
        ArrayList<ClubMemberDTO> list = new ArrayList<>();
        String sql = "SELECT cm.memberId, cm.userId, cm.clubId, cm.joinDate, cm.roleInClub, cm.status, " +
                     "u.fullname AS userFullname, u.email AS userEmail, c.clubName AS clubName " +
                     "FROM ClubMember cm " +
                     "LEFT JOIN [User] u ON cm.userId = u.id " +
                     "LEFT JOIN Club c ON cm.clubId = c.clubId " +
                     "ORDER BY cm.joinDate DESC";
        try (Connection conn = DbUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                ClubMemberDTO cm = new ClubMemberDTO(
                        rs.getInt("memberId"),
                        rs.getString("userId"),
                        rs.getString("clubId"),
                        rs.getTimestamp("joinDate"),
                        rs.getString("roleInClub"),
                        rs.getString("status")
                );
                cm.setUserFullname(rs.getString("userFullname"));
                cm.setUserEmail(rs.getString("userEmail"));
                cm.setClubName(rs.getString("clubName"));
                list.add(cm);
            }
        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    @Override
    public ClubMemberDTO searchByID(Integer id) {
        if (id == null) return null;
        String sql = "SELECT cm.memberId, cm.userId, cm.clubId, cm.joinDate, cm.roleInClub, cm.status, " +
                     "u.fullname AS userFullname, u.email AS userEmail, c.clubName AS clubName " +
                     "FROM ClubMember cm " +
                     "LEFT JOIN [User] u ON cm.userId = u.id " +
                     "LEFT JOIN Club c ON cm.clubId = c.clubId " +
                     "WHERE cm.memberId = ?";
        try (Connection conn = DbUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    ClubMemberDTO cm = new ClubMemberDTO(
                            rs.getInt("memberId"),
                            rs.getString("userId"),
                            rs.getString("clubId"),
                            rs.getTimestamp("joinDate"),
                            rs.getString("roleInClub"),
                            rs.getString("status")
                    );
                    cm.setUserFullname(rs.getString("userFullname"));
                    cm.setUserEmail(rs.getString("userEmail"));
                    cm.setClubName(rs.getString("clubName"));
                    return cm;
                }
            }
        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public ArrayList<ClubMemberDTO> listByClubId(String clubId) {
        ArrayList<ClubMemberDTO> list = new ArrayList<>();
        String sql = "SELECT cm.memberId, cm.userId, cm.clubId, cm.joinDate, cm.roleInClub, cm.status, " +
                     "u.fullname AS userFullname, u.email AS userEmail, c.clubName AS clubName " +
                     "FROM ClubMember cm " +
                     "LEFT JOIN [User] u ON cm.userId = u.id " +
                     "LEFT JOIN Club c ON cm.clubId = c.clubId " +
                     "WHERE cm.clubId = ? " +
                     "ORDER BY cm.joinDate DESC";
        try (Connection conn = DbUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, clubId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    ClubMemberDTO cm = new ClubMemberDTO(
                            rs.getInt("memberId"),
                            rs.getString("userId"),
                            rs.getString("clubId"),
                            rs.getTimestamp("joinDate"),
                            rs.getString("roleInClub"),
                            rs.getString("status")
                    );
                    cm.setUserFullname(rs.getString("userFullname"));
                    cm.setUserEmail(rs.getString("userEmail"));
                    cm.setClubName(rs.getString("clubName"));
                    list.add(cm);
                }
            }
        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public ArrayList<ClubMemberDTO> listByUserId(String userId) {
        ArrayList<ClubMemberDTO> list = new ArrayList<>();
        String sql = "SELECT cm.memberId, cm.userId, cm.clubId, cm.joinDate, cm.roleInClub, cm.status, " +
                     "u.fullname AS userFullname, u.email AS userEmail, c.clubName AS clubName " +
                     "FROM ClubMember cm " +
                     "LEFT JOIN [User] u ON cm.userId = u.id " +
                     "LEFT JOIN Club c ON cm.clubId = c.clubId " +
                     "WHERE cm.userId = ? " +
                     "ORDER BY cm.joinDate DESC";
        try (Connection conn = DbUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    ClubMemberDTO cm = new ClubMemberDTO(
                            rs.getInt("memberId"),
                            rs.getString("userId"),
                            rs.getString("clubId"),
                            rs.getTimestamp("joinDate"),
                            rs.getString("roleInClub"),
                            rs.getString("status")
                    );
                    cm.setUserFullname(rs.getString("userFullname"));
                    cm.setUserEmail(rs.getString("userEmail"));
                    cm.setClubName(rs.getString("clubName"));
                    list.add(cm);
                }
            }
        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public boolean checkMembershipExists(String userId, String clubId) {
        String sql = "SELECT 1 FROM ClubMember WHERE userId = ? AND clubId = ?";
        try (Connection conn = DbUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, userId);
            ps.setString(2, clubId);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next();
            }
        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
}
