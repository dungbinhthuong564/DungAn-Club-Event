package model;

import java.sql.Timestamp;

public class EventDTO {
    private String eventId;
    private String clubId;
    private String title;
    private String description;
    private String location;
    private Timestamp eventDate;
    private boolean status;
    private String clubName;
    private int maxParticipants;
    private int joinedCount;
    private int registeredCount;

    public EventDTO() {
    }

    public EventDTO(String eventId, String clubId, String title, String description, String location, Timestamp eventDate, boolean status) {
        this.eventId = eventId;
        this.clubId = clubId;
        this.title = title;
        this.description = description;
        this.location = location;
        this.eventDate = eventDate;
        this.status = status;
    }

    public EventDTO(String eventId, String clubId, String title, String description, String location, Timestamp eventDate, boolean status, int maxParticipants) {
        this.eventId = eventId;
        this.clubId = clubId;
        this.title = title;
        this.description = description;
        this.location = location;
        this.eventDate = eventDate;
        this.status = status;
        this.maxParticipants = maxParticipants;
    }

    public String getEventId() {
        return eventId;
    }

    public void setEventId(String eventId) {
        this.eventId = eventId;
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

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public String getLocation() {
        return location;
    }

    public void setLocation(String location) {
        this.location = location;
    }

    public Timestamp getEventDate() {
        return eventDate;
    }

    public void setEventDate(Timestamp eventDate) {
        this.eventDate = eventDate;
    }

    public boolean isStatus() {
        return status;
    }

    public void setStatus(boolean status) {
        this.status = status;
    }

    public String getClubName() {
        return clubName;
    }

    public void setClubName(String clubName) {
        this.clubName = clubName;
    }

    public int getMaxParticipants() {
        return maxParticipants;
    }

    public void setMaxParticipants(int maxParticipants) {
        this.maxParticipants = maxParticipants;
    }

    public int getJoinedCount() {
        return joinedCount;
    }

    public void setJoinedCount(int joinedCount) {
        this.joinedCount = joinedCount;
    }

    public int getRegisteredCount() {
        return registeredCount;
    }

    public void setRegisteredCount(int registeredCount) {
        this.registeredCount = registeredCount;
    }

    public String getRealTimeStatus() {
        if (!this.status) {
            return "Đã hủy";
        }
        if (this.eventDate != null && this.eventDate.before(new java.util.Date())) {
            return "Đã diễn ra";
        }
        return "Sắp diễn ra";
    }
}

