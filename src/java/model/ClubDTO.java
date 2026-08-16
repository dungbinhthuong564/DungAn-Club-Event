package model;

import java.sql.Date;

public class ClubDTO {
    private String clubId;
    private String clubName;
    private String description;
    private String categoryId;
    private Date createdDate;
    private boolean status;
    private String categoryName;
    private String membershipStatus;

    public ClubDTO() {
    }

    public ClubDTO(String clubId, String clubName, String description, String categoryId, Date createdDate, boolean status) {
        this.clubId = clubId;
        this.clubName = clubName;
        this.description = description;
        this.categoryId = categoryId;
        this.createdDate = createdDate;
        this.status = status;
    }

    public String getClubId() {
        return clubId;
    }

    public void setClubId(String clubId) {
        this.clubId = clubId;
    }

    public String getClubName() {
        return clubName;
    }

    public void setClubName(String clubName) {
        this.clubName = clubName;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public String getCategoryId() {
        return categoryId;
    }

    public void setCategoryId(String categoryId) {
        this.categoryId = categoryId;
    }

    public Date getCreatedDate() {
        return createdDate;
    }

    public void setCreatedDate(Date createdDate) {
        this.createdDate = createdDate;
    }

    public boolean isStatus() {
        return status;
    }

    public void setStatus(boolean status) {
        this.status = status;
    }

    public String getCategoryName() {
        return categoryName;
    }

    public void setCategoryName(String categoryName) {
        this.categoryName = categoryName;
    }

    public String getMembershipStatus() {
        return membershipStatus;
    }

    public void setMembershipStatus(String membershipStatus) {
        this.membershipStatus = membershipStatus;
    }
}

