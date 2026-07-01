package com.example.demo.service;

import com.example.demo.models.Review;

import java.io.IOException;
import java.nio.file.*;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.*;

public class ReviewManager {

    private static final String REVIEWS_FILE = "reviews.txt";
    private static final DateTimeFormatter FORMATTER = DateTimeFormatter.ISO_LOCAL_DATE_TIME;

    // Save a new review to the file
    public static void saveReview(Review review) throws IOException {
        StringBuilder record = new StringBuilder();
        record.append("Review ID: ").append(review.getId()).append(System.lineSeparator());
        record.append("User Email: ").append(review.getUserEmail()).append(System.lineSeparator());
        record.append("Property ID: ").append(review.getPropertyId()).append(System.lineSeparator());
        record.append("Review Text: ").append(review.getText()).append(System.lineSeparator());
        record.append("Rating: ").append(review.getRating()).append(System.lineSeparator());
        record.append("Review Type: ").append(review.getReviewType() == null ? "N/A" : review.getReviewType()).append(System.lineSeparator());
        record.append("Timestamp: ").append(review.getTimestamp() == null ? "" : review.getTimestamp().format(FORMATTER)).append(System.lineSeparator());
        record.append("----").append(System.lineSeparator());

        Path path = Paths.get(REVIEWS_FILE);
        Files.write(path, record.toString().getBytes(), StandardOpenOption.CREATE, StandardOpenOption.APPEND);
    }

    // Load all reviews from the file
    public static List<Review> getAllReviews() throws IOException {
        List<Review> reviews = new ArrayList<>();
        Path path = Paths.get(REVIEWS_FILE);

        if (!Files.exists(path)) {
            return reviews;
        }

        List<String> lines = Files.readAllLines(path);
        Map<String, String> current = new HashMap<>();

        for (String line : lines) {
            if (line.equals("----")) {
                Review review = parseReview(current);
                if (review != null) {
                    reviews.add(review);
                }
                current.clear();
            } else if (line.contains(":")) {
                String[] parts = line.split(":", 2);
                if (parts.length == 2) {
                    current.put(parts[0].trim(), parts[1].trim());
                }
            }
        }

        return reviews;
    }

    // Get reviews for a specific property ID
    public static List<Review> getReviewsByPropertyId(String propertyId) throws IOException {
        List<Review> allReviews = getAllReviews();
        List<Review> filtered = new ArrayList<>();

        for (Review review : allReviews) {
            if (propertyId.equals(review.getPropertyId())) {
                filtered.add(review);
            }
        }

        return filtered;
    }

    // Delete review by reviewId
    public static boolean deleteReview(String reviewId) throws IOException {
        List<Review> reviews = getAllReviews();
        boolean removed = reviews.removeIf(r -> r.getId() != null && r.getId().equals(reviewId));

        if (removed) {
            writeAllReviews(reviews);
        }

        return removed;
    }

    // Update review by reviewId
    public static boolean updateReview(Review updatedReview) throws IOException {
        List<Review> reviews = getAllReviews();
        boolean updated = false;

        for (int i = 0; i < reviews.size(); i++) {
            Review r = reviews.get(i);
            if (r.getId() != null && r.getId().equals(updatedReview.getId())) {
                // Update fields
                r.setText(updatedReview.getText());
                r.setRating(updatedReview.getRating());
                r.setTimestamp(updatedReview.getTimestamp());
                reviews.set(i, r);
                updated = true;
                break;
            }
        }

        if (updated) {
            writeAllReviews(reviews);
        }

        return updated;
    }

    // Helper method to write all reviews back to the file
    private static void writeAllReviews(List<Review> reviews) throws IOException {
        Path path = Paths.get(REVIEWS_FILE);
        List<String> allRecords = new ArrayList<>();
        for (Review r : reviews) {
            StringBuilder record = new StringBuilder();
            record.append("Review ID: ").append(r.getId() == null ? "" : r.getId()).append(System.lineSeparator());
            record.append("User Email: ").append(r.getUserEmail()).append(System.lineSeparator());
            record.append("Property ID: ").append(r.getPropertyId()).append(System.lineSeparator());
            record.append("Review Text: ").append(r.getText()).append(System.lineSeparator());
            record.append("Rating: ").append(r.getRating()).append(System.lineSeparator());
            record.append("Review Type: ").append(r.getReviewType() == null ? "N/A" : r.getReviewType()).append(System.lineSeparator());
            record.append("Timestamp: ").append(r.getTimestamp() == null ? "" : r.getTimestamp().format(FORMATTER)).append(System.lineSeparator());
            record.append("----").append(System.lineSeparator());
            allRecords.add(record.toString());
        }
        Files.write(path, allRecords, StandardOpenOption.CREATE, StandardOpenOption.TRUNCATE_EXISTING);
    }

    // Parse review data from key-value map
    private static Review parseReview(Map<String, String> data) {
        if (!data.containsKey("User Email") || !data.containsKey("Property ID") || !data.containsKey("Review Text")) {
            return null;
        }

        Review review = new Review();
        review.setId(data.getOrDefault("Review ID", null));
        review.setUserEmail(data.get("User Email"));
        review.setPropertyId(data.get("Property ID"));
        review.setText(data.get("Review Text"));
        review.setReviewType(data.getOrDefault("Review Type", "N/A"));

        try {
            review.setRating(Integer.parseInt(data.getOrDefault("Rating", "0")));
        } catch (NumberFormatException e) {
            review.setRating(0);
        }

        String timestampStr = data.get("Timestamp");
        if (timestampStr != null && !timestampStr.isEmpty()) {
            try {
                review.setTimestamp(LocalDateTime.parse(timestampStr, FORMATTER));
            } catch (Exception e) {
                review.setTimestamp(null);
            }
        }

        return review;
    }
}
