package com.example.demo.service;

import com.example.demo.models.User;
import com.example.demo.models.Seller;
import com.example.demo.utils.FileHandler;

import java.util.ArrayList;
import java.util.List;

public class UserManager {
    private String role;
    private String filePath;

    public UserManager(String role) {
        this.role = role;
        this.filePath = FileHandler.getFilePathByRole(role);
    }

    // CREATE - Adds a new user or seller
    public boolean addUser(User user) {
        // Change the order of fields: First Name, Last Name, Email, Password, Role
        String data = user.getFirstName() + "," + user.getLastName() + ","
                + user.getEmail() + "," + user.getPassword() + "," + user.getRole() + "\n";
        return FileHandler.writeToFile(filePath, true, data);
    }




    // READ - Get all users
    public List<User> getAllUsers() {
        List<User> users = new ArrayList<>();
        String[] lines = FileHandler.readFromFile(filePath);
        for (String line : lines) {
            String[] parts = line.split(",");
            if (parts.length >= 5) {
                String email = parts[2];
                String password = parts[3];
                String role = parts[4];
                String firstName = parts[0];
                String lastName = parts[1];

                if ("seller".equalsIgnoreCase(role)) {
                    users.add(new Seller(firstName, lastName, email, password));
                } else {
                    users.add(new User(firstName, lastName, email, password, role));
                }
            }
        }
        return users;
    }

    // FIND by email
    public User findUserByEmail(String email) {
        for (User user : getAllUsers()) {
            if (user.getEmail().equalsIgnoreCase(email)) {
                return user;
            }
        }
        return null;
    }

    // CHECK if email exists
    public boolean emailExists(String email) {
        return findUserByEmail(email) != null;
    }

    // Update user details: first name, last name, email, password, and role stay the same
    public boolean updateUser(String email, String newFirstName, String newLastName, String newPassword) {
        return FileHandler.updateCredentials(email, newPassword, role, newFirstName, newLastName);
    }


    // DELETE user
    public boolean deleteUserByEmail(String email) {
        return FileHandler.deleteUserByEmail(email);
    }

    // Static finder
    public static User findUserByEmail(String email, String role) {
        UserManager userManager = new UserManager(role);
        return userManager.findUserByEmail(email);
    }
}
