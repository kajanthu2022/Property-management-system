package com.example.demo.servelts.review;

import com.example.demo.models.Review;
import com.example.demo.service.ReviewManager;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.time.LocalDateTime;
import java.util.UUID;

@WebServlet("/SubmitReviewServlet")
public class SubmitReviewServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String userEmail = request.getParameter("userEmail");
        String propertyId = request.getParameter("propertyId");
        String reviewText = request.getParameter("reviewText");
        String ratingStr = request.getParameter("rating");
        String reviewType = request.getParameter("reviewType"); // "property" or "seller"

        if (userEmail == null || propertyId == null || reviewText == null || reviewText.trim().isEmpty() || reviewType == null) {
            response.sendRedirect("addreview.jsp?propertyId=" + propertyId + "&error=Missing fields");
            return;
        }

        int rating = 0;
        try {
            rating = Integer.parseInt(ratingStr);
        } catch (NumberFormatException e) {
            // Keep default value (0)
        }

        if (!reviewType.equals("property") && !reviewType.equals("seller")) {
            response.sendRedirect("comments.jsp?propertyId=" + propertyId + "&error=Invalid review type");
            return;
        }

        // Generate UUID and timestamp
        String reviewId = UUID.randomUUID().toString();
        LocalDateTime timestamp = LocalDateTime.now();

        // Construct review object
        Review review = new Review();
        review.setId(reviewId);
        review.setUserEmail(userEmail);
        review.setPropertyId(propertyId);
        review.setText(reviewText);
        review.setRating(rating);
        review.setReviewType(reviewType);
        review.setTimestamp(timestamp);

        // Save review
        ReviewManager.saveReview(review);

        // Redirect with success
        response.sendRedirect("addreview.jsp?propertyId=" + propertyId + "&successflly submited");
    }
}
