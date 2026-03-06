package com.oceanview.database;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {

    private DBConnection() {}

    public static Connection getConnection() throws SQLException {
        try {

            Class.forName("com.mysql.cj.jdbc.Driver");

            Connection connection = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/ocean_view_resort?useSSL=false&serverTimezone=UTC",
                    "root",
                    "root123"
            );

            System.out.println("DEBUG: Database Connected Successfully!");
            return connection;

        } catch (ClassNotFoundException e) {
            System.err.println("ERROR: MySQL Driver not found!");
            e.printStackTrace();
            throw new SQLException(e);
        }
    }
}