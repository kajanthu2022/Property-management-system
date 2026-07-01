package com.example.demo.servelts.booking;

import com.example.demo.service.PropertyManager;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;

import java.io.*;
import java.util.*;

@WebServlet(name = "ConfirmBookingServlet", value = "/confirm-booking")
public class ConfirmBookingServlet extends HttpServlet {

    private static final String BOOKINGS_FILE_PATH =
            System.getProperty("catalina.home") + File.separator + "bin" + File.separator + "bookings.txt";

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String propertyId = request.getParameter("propertyId");
        String userEmail = request.getParameter("email");

        // 1. Remove property using your PropertyManager
        PropertyManager.removeProperty(propertyId);

        // 2. Remove the booking line from bookings.txt
        File file = new File(BOOKINGS_FILE_PATH);
        if (file.exists()) {
            List<String> updatedLines = new ArrayList<>();
            try (BufferedReader reader = new BufferedReader(new FileReader(file))) {
                String line;
                while ((line = reader.readLine()) != null) {
                    String[] parts = line.split(",");
                    if (parts.length >= 3) {
                        String pid = parts[0].trim();
                        String email = parts[1].trim();
                        // Only keep bookings that don't match the confirmed one
                        if (!(pid.equals(propertyId) && email.equalsIgnoreCase(userEmail))) {
                            updatedLines.add(line);
                        }
                    }
                }
            }

            // Write back filtered lines
            try (BufferedWriter writer = new BufferedWriter(new FileWriter(file, false))) {
                for (String updatedLine : updatedLines) {
                    writer.write(updatedLine);
                    writer.newLine();
                }
            }
        }

        request.setAttribute("message", "Booking confirmed and property removed.");
        request.getRequestDispatcher("seller-bookings.jsp").forward(request, response);
    }
}
