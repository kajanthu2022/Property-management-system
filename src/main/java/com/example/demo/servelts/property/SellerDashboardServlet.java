package com.example.demo.servelts.property;

import com.example.demo.models.Property;
import com.example.demo.service.PropertyManager;
import com.example.demo.bst.PropertyTree;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

@WebServlet(name = "SellerDashboardServlet", value = "/seller-dashboard")
public class SellerDashboardServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {


        HttpSession session = request.getSession();
        String sellerEmail = (String) session.getAttribute("email");

        if (sellerEmail == null || sellerEmail.isEmpty()) {
            response.sendRedirect("login.jsp");
            return;
        }

        // Load all properties from file
        PropertyManager.readProperties();

        //  Filter prop by seller email
        List<Property> sellerProperties = PropertyManager.getPropertiesBySeller(sellerEmail);

        //   BST to sort seller's properties
        PropertyTree propertyTree = new PropertyTree();
        for (Property property : sellerProperties) {
            propertyTree.insert(property);
        }

        ArrayList<Property> sortedSellerProperties = propertyTree.getAllProperties();

        // Sending  seller's sorted properties to JSP
        request.setAttribute("properties", sortedSellerProperties);
        request.getRequestDispatcher("sellerdashboard.jsp").forward(request, response);
    }
}
