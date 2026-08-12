package model.notification;

import java.sql.Timestamp;

public class NotificationDTO {
    private int notificationId;
    private String userId;
    private String title;
    private String content;
    private boolean isRead;
    private Timestamp createdDate;

    public NotificationDTO() {
    }

    public NotificationDTO(int notificationId, String userId, String title, String content, boolean isRead, Timestamp createdDate) {
        this.notificationId = notificationId;
        this.userId = userId;
        this.title = title;
        this.content = content;
        this.isRead = isRead;
        this.createdDate = createdDate;
    }

    public NotificationDTO(String userId, String title, String content) {
        this.userId = userId;
        this.title = title;
        this.content = content;
        this.isRead = false;
    }

    public int getNotificationId() {
        return notificationId;
    }

    public void setNotificationId(int notificationId) {
        this.notificationId = notificationId;
    }

    public String getUserId() {
        return userId;
    }

    public void setUserId(String userId) {
        this.userId = userId;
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

    public boolean isIsRead() {
        return isRead;
    }

    public void setIsRead(boolean isRead) {
        this.isRead = isRead;
    }

    public Timestamp getCreatedDate() {
        return createdDate;
    }

    public void setCreatedDate(Timestamp createdDate) {
        this.createdDate = createdDate;
    }
}
