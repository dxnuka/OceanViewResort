package com.oceanview.database;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnection {

    private static Connection connection;

    private DBConnection() {}

    public static Connection getConnection() {

        try {

            if (connection == null || connection.isClosed()) {


                Class.forName("com.mysql.cj.jdbc.Driver");


                connection = DriverManager.getConnection(
                        "jdbc:mysql://localhost:3306/ocean_view_resort",
                        "root",
                        "root123"
                );

                System.out.println("Database Connected Successfully!");
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return connection;
    }
}