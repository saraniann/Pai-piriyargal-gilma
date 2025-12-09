package com.icekacang.util;

import java.io.BufferedReader;
import java.io.FileReader;
import java.io.IOException;
import java.sql.Connection;
import java.sql.Statement;

public class DatabaseInitializer {
    public static void main(String[] args) {
        String schemaFile = "schema.sql"; // Assumes run from project root

        try (Connection conn = DBConnection.getConnection();
                Statement stmt = conn.createStatement();
                BufferedReader br = new BufferedReader(new FileReader(schemaFile))) {

            System.out.println("Connected to database.");

            StringBuilder sql = new StringBuilder();
            String line;
            while ((line = br.readLine()) != null) {
                // Ignore comments and empty lines
                if (line.trim().startsWith("--") || line.trim().isEmpty()) {
                    continue;
                }

                sql.append(line);
                if (line.trim().endsWith(";")) {
                    // Execute the statement
                    String query = sql.toString();
                    System.out.println("Executing: " + query);
                    try {
                        stmt.execute(query);
                    } catch (Exception e) {
                        System.out.println("Error executing query: " + e.getMessage());
                    }
                    sql.setLength(0); // Reset buffer
                }
            }
            System.out.println("Database initialized successfully.");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
