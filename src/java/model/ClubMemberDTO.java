package model;

import java.sql.Timestamp;

public class ClubMemberDTO {
    private int memberId;
    private String userId;
    private String clubId;
    private Timestamp joinDate;
    private String roleInClub;
    private String status;
    
    // Helper fields for UI display
    private String userFullname;
    private String userEmail;
    private String clubName;

    public ClubMemberDTO() {
    }

    public ClubMemberDTO(int memberId, String userId, String clubId, Timestamp joinDate, String roleInClub, String status) {
        this.memberId = memberId;
        this.userId = userId;
        this.clubId = clubId;
        this.joinDate = joinDate;
        this.roleInClub = roleInClub;
        this.status = status;
    }

    public int getMemberId() {
        return memberId;
    }

    public void setMemberId(int memberId) {
        this.memberId = memberId;
    }

    public String getUserId() {
        return userId;
    }

    public void setUserId(String userId) {
        this.userId = userId;
    }

    public String getClubId() {
        return clubId;
    }

    public void setClubId(String clubId) {
        this.clubId = clubId;
    }

    public Timestamp getJoinDate() {
        return joinDate;
    }

    public void setJoinDate(Timestamp joinDate) {
        this.joinDate = joinDate;
    }

    public String getRoleInClub() {
        return roleInClub;
    }

    public void setRoleInClub(String roleInClub) {
        this.roleInClub = roleInClub;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public String getUserFullname() {
        return userFullname;
    }

    public void setUserFullname(String userFullname) {
        this.userFullname = userFullname;
    }

    public String getUserEmail() {
        return userEmail;
    }

    public void setUserEmail(String userEmail) {
        this.userEmail = userEmail;
    }

    public String getClubName() {
        return clubName;
    }

    public void setClubName(String clubName) {
        this.clubName = clubName;
    }
}
