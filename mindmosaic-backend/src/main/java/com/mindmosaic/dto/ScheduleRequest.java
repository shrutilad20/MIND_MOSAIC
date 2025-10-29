package com.mindmosaic.dto;

import java.time.LocalDateTime;

public class ScheduleRequest {
    private String title;
    private String description;
    private LocalDateTime scheduledAt;
    private boolean active;
    private Long patientId;

    public ScheduleRequest() {
    }

    public ScheduleRequest(String title, String description, LocalDateTime scheduledAt, boolean active, Long patientId) {
        this.title = title;
        this.description = description;
        this.scheduledAt = scheduledAt;
        this.active = active;
        this.patientId = patientId;
    }

    // Getters and setters
    public String getTitle() { return title; }
    public void setTitle(String title) { this.title = title; }

    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }

    public LocalDateTime getScheduledAt() { return scheduledAt; }
    public void setScheduledAt(LocalDateTime scheduledAt) { this.scheduledAt = scheduledAt; }

    public boolean isActive() { return active; }
    public void setActive(boolean active) { this.active = active; }

    public Long getPatientId() { return patientId; }
    public void setPatientId(Long patientId) { this.patientId = patientId; }
}
