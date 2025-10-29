package com.mindmosaic.dto;

public class PatientRequest {
    private String name;
    private String dob;
    private String gender;
    private String notes;
    private String avatarUrl;

    public PatientRequest() {
    }

    public PatientRequest(String name, String dob, String gender, String notes, String avatarUrl) {
        this.name = name;
        this.dob = dob;
        this.gender = gender;
        this.notes = notes;
        this.avatarUrl = avatarUrl;
    }

    // Getters and setters
    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public String getDob() { return dob; }
    public void setDob(String dob) { this.dob = dob; }

    public String getGender() { return gender; }
    public void setGender(String gender) { this.gender = gender; }

    public String getNotes() { return notes; }
    public void setNotes(String notes) { this.notes = notes; }

    public String getAvatarUrl() { return avatarUrl; }
    public void setAvatarUrl(String avatarUrl) { this.avatarUrl = avatarUrl; }
}
