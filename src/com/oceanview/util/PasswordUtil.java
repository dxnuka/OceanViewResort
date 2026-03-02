package com.oceanview.util;

import java.security.MessageDigest;
import java.nio.charset.StandardCharsets;

public class PasswordUtil {


    public static String hashPassword(String password) {

        try {
            MessageDigest md =
                    MessageDigest.getInstance("SHA-256");

            byte[] hash =
                    md.digest(password.getBytes(StandardCharsets.UTF_8));

            StringBuilder hex = new StringBuilder();

            for(byte b : hash){
                hex.append(String.format("%02x", b));
            }

            return hex.toString();

        } catch (Exception e) {
            throw new RuntimeException("Password hashing failed", e);
        }
    }


    public static boolean checkPassword(String inputPassword,
                                        String storedHash) {

        String inputHash = hashPassword(inputPassword);
        return inputHash.equals(storedHash);
    }
}