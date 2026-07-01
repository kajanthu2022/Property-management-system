package com.example.demo.models;

import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;

public class Review {
    private String id;
    private String userEmail;
    private String propertyId;
    private String text;
    private int rating;
    private String reviewType;
    private LocalDateTime timestamp;

    public Review() {}

    public Review(String id, String userEmail, String propertyId, String text, int rating, String reviewType, LocalDateTime timestamp) {
        this.id = id;
        this.userEmail = userEmail;
        this.propertyId = propertyId;
        this.text = text;
        this.rating = rating;
        this.reviewType = reviewType;
        this.timestamp = timestamp;
    }

    // --- Getters and Setters ---

    public String getId() {
        return id;
    }

    public void setId(String id) {
        this.id = id;
    }

    public String getUserEmail() {
        return userEmail;
    }

    public void setUserEmail(String userEmail) {
        this.userEmail = userEmail;
    }

    public String getPropertyId() {
        return propertyId;
    }

    public void setPropertyId(String propertyId) {
        this.propertyId = propertyId;
    }

    public String getText() {
        return text;
    }

    public void setText(String text) {
        this.text = text;
    }

    public int getRating() {
        return rating;
    }

    public void setRating(int rating) {
        this.rating = rating;
    }

    public String getReviewType() {
        return reviewType;
    }

    public void setReviewType(String reviewType) {
        this.reviewType = reviewType;
    }

    public LocalDateTime getTimestamp() {
        return timestamp;
    }

    public void setTimestamp(LocalDateTime timestamp) {
        this.timestamp = timestamp;
    }

    public String getFormattedTimestamp() {
        if (timestamp == null) return "";
        DateTimeFormatter formatter = DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss");
        return timestamp.format(formatter);
    }

    @Override
    public String toString() {
        return "Review{" +
                "id='" + id + '\'' +
                ", userEmail='" + userEmail + '\'' +
                ", propertyId='" + propertyId + '\'' +
                ", text='" + text + '\'' +
                ", rating=" + rating +
                ", reviewType='" + reviewType + '\'' +
                ", timestamp=" + getFormattedTimestamp() +
                '}';
    }
}
