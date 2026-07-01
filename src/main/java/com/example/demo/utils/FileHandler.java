package com.example.demo.utils;

import java.io.*;
import java.util.ArrayList;
import java.util.List;

public class FileHandler {

    private static final String FILE_PATH = "users.txt"; // Unified user storage

    public static boolean isFileExist(String fileName) {
        return new File(fileName).exists();
    }

    public static boolean createFile(String fileName) {
        try {
            return new File(fileName).createNewFile();
        } catch (IOException e) {
            System.out.println("Error creating file: " + fileName);
            return false;
        }
    }

    public static boolean writeToFile(String fileName, boolean append, String data) {
        if (!isFileExist(fileName)) {
            if (!createFile(fileName)) return false;
        }
        try (FileWriter writer = new FileWriter(fileName, append)) {
            writer.write(data);
            return true;
        } catch (IOException e) {
            System.out.println("Write error: " + e.getMessage());
            return false;
        }
    }

    public static String[] readFromFile(String fileName) {
        if (!isFileExist(fileName)) return new String[0];

        StringBuilder data = new StringBuilder();
        try (BufferedReader reader = new BufferedReader(new FileReader(fileName))) {
            String line;
            while ((line = reader.readLine()) != null) {
                data.append(line).append("\n");
            }
        } catch (IOException e) {
            System.out.println("Read error: " + e.getMessage());
        }
        return data.toString().isEmpty() ? new String[0] : data.toString().split("\n");
    }

    public static boolean updateCredentials(String email, String newPassword, String role, String newFirstName, String newLastName) {
        File file = new File(FILE_PATH);
        if (!file.exists()) return false;

        List<String> updatedLines = new ArrayList<>();
        boolean updated = false;

        try (BufferedReader reader = new BufferedReader(new FileReader(file))) {
            String line;
            while ((line = reader.readLine()) != null) {
                String[] parts = line.split(",");
                // Check if the line matches both email and role
                if (parts.length == 5 && parts[2].equalsIgnoreCase(email) && parts[4].equalsIgnoreCase(role)) {
                    // User found, update their details
                    String newLine = newFirstName + "," + newLastName + "," + email + "," + newPassword + "," + role;
                    updatedLines.add(newLine);
                    updated = true;
                } else {
                    updatedLines.add(line);  // Keep existing lines
                }
            }
        } catch (IOException e) {
            e.printStackTrace();
            return false;
        }

        if (!updated) return false;

        // Rewrite the file with updated user details
        try (BufferedWriter writer = new BufferedWriter(new FileWriter(file))) {
            for (String updatedLine : updatedLines) {
                writer.write(updatedLine);
                writer.newLine();
            }
            return true;
        } catch (IOException e) {
            e.printStackTrace();
            return false;
        }
    }


    public static boolean deleteUserByEmail(String email) {
        File file = new File(FILE_PATH);
        if (!file.exists()) return false;

        List<String> updatedLines = new ArrayList<>();
        boolean deleted = false;

        String[] lines = readFromFile(FILE_PATH);
        for (String line : lines) {
            String[] parts = line.split(",");
            if (parts.length >= 1) {
                String fileEmail = parts[0].trim();
                if (fileEmail.equalsIgnoreCase(email.trim())) {
                    deleted = true; // Skip this line
                    continue;
                }
            }
            updatedLines.add(line);
        }

        if (!deleted) return false;

        try (BufferedWriter writer = new BufferedWriter(new FileWriter(FILE_PATH))) {
            for (String updatedLine : updatedLines) {
                writer.write(updatedLine);
                writer.newLine();
            }
            return true;
        } catch (IOException e) {
            e.printStackTrace();
            return false;
        }
    }

    // Optional: consistent file path logic (supports roles if needed)
    public static String getFilePathByRole(String role) {
        return FILE_PATH; // Can be customized if needed
    }
}
