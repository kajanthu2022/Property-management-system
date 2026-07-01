package com.example.demo.servelts.review;

import com.example.demo.service.ReviewManager;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;

@WebServlet("/deleteReview")
public class DeleteReviewServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String reviewId = request.getParameter("reviewId");
        String propertyId = request.getParameter("propertyId");

        HttpSession session = request.getSession();

        if (reviewId == null || reviewId.isEmpty()) {
            session.setAttribute("reviewMessage", "Missing review ID for deletion.");
            response.sendRedirect("all-comments.jsp" + (propertyId != null ? "?propertyId=" + URLEncoder.encode(propertyId, StandardCharsets.UTF_8) : ""));
            return;
        }

        try {
            boolean deleted = ReviewManager.deleteReview(reviewId);
            if (deleted) {
                session.setAttribute("reviewMessage", "Review deleted successfully!");
            } else {
                session.setAttribute("reviewMessage", "No matching review found to delete.");
            }
        } catch (IOException e) {
            throw new ServletException("Failed to delete review", e);
        }

        response.sendRedirect("all-comments.jsp" + (propertyId != null ? "?propertyId=" + URLEncoder.encode(propertyId, StandardCharsets.UTF_8) : ""));
    }
}
