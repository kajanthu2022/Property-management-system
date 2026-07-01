package com.example.demo.servelts.review;

import com.example.demo.models.Review;
import com.example.demo.service.ReviewManager;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.time.LocalDateTime;
import java.util.UUID;

@WebServlet("/addReview")
public class AddReviewServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String userEmail = request.getParameter("email");
        String propertyId = request.getParameter("propertyId");
        String text = request.getParameter("text");
        String reviewType = request.getParameter("reviewType"); // "property" or "seller"
        int rating = 0;

        try {
            rating = Integer.parseInt(request.getParameter("rating"));
        } catch (NumberFormatException e) {
            rating = 0; // Default if invalid input
        }

        // Generate unique ID
        String reviewId = UUID.randomUUID().toString();
        LocalDateTime timestamp = LocalDateTime.now();

        // Create and populate the Review object
        Review review = new Review();
        review.setId(reviewId);
        review.setUserEmail(userEmail);
        review.setPropertyId(propertyId);
        review.setText(text);
        review.setRating(rating);
        review.setReviewType(reviewType);
        review.setTimestamp(timestamp);

        try {
            // Save the review
            ReviewManager.saveReview(review);

            // Add a success message to session
            HttpSession session = request.getSession();
            session.setAttribute("commentMessage", "Review added successfully!");

            // Redirect after success
            response.sendRedirect("addreview.jsp");

        } catch (IOException e) {
            throw new ServletException("Failed to save review", e);
        }
    }
}
