package com.example.demo.utils;


import java.io.*;
import java.util.ArrayList;
import java.util.List;
import java.util.function.Function;

public class FileHandler1<T> {
    private final String filePath;
    private final Function<String, T> parser;
    private final Function<T, String> serializer;

    public FileHandler1(String filePath, Function<String, T> parser, Function<T, String> serializer) {
        this.filePath = filePath;
        this.parser = parser;
        this.serializer = serializer;
    }

    public List<T> load() throws IOException {
        List<T> items = new ArrayList<>();
        File file = new File(filePath);
        if (!file.exists()) {
            file.createNewFile();
            return items;
        }
        try (BufferedReader reader = new BufferedReader(new FileReader(file))) {
            String line;
            while ((line = reader.readLine()) != null) {
                if (!line.trim().isEmpty()) {
                    items.add(parser.apply(line));
                }
            }
        }
        return items;
    }

    public void save(List<T> items) throws IOException {
        try (BufferedWriter writer = new BufferedWriter(new FileWriter(filePath))) {
            for (T item : items) {
                writer.write(serializer.apply(item));
                writer.newLine();
            }
        }
    }
}