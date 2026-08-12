package model.announcement;

import java.sql.Timestamp;

public class AnnouncementDTO {
    private String announcementId;
    private String clubId;
    private String title;
    private String content;
    private Timestamp createdDate;
    private String clubName;

    public AnnouncementDTO() {
    }

    public AnnouncementDTO(String announcementId, String clubId, String title, String content, Timestamp createdDate) {
        this.announcementId = announcementId;
        this.clubId = clubId;
        this.title = title;
        this.content = content;
        this.createdDate = createdDate;
    }

    public String getAnnouncementId() {
        return announcementId;
    }

    public void setAnnouncementId(String announcementId) {
        this.announcementId = announcementId;
    }

    public String getClubId() {
        return clubId;
    }

    public void setClubId(String clubId) {
        this.clubId = clubId;
    }

    public String getTitle() {
        return title;
    }

    public void setTitle(String title) {
        this.title = title;
    }

    public String getContent() {
        return content;
    }

    public void setContent(String content) {
        this.content = content;
    }

    public Timestamp getCreatedDate() {
        return createdDate;
    }

    public void setCreatedDate(Timestamp createdDate) {
        this.createdDate = createdDate;
    }

    public String getClubName() {
        return clubName;
    }

    public void setClubName(String clubName) {
        this.clubName = clubName;
    }
}
