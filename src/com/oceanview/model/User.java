package com.oceanview.model;

public class User {
    private int userId; // new field
    private String firstName;
    private String lastName;
    private String email;
    private String password;
    private String phone;
    private String role;

    // Constructor for existing users with userId
    public User(int userId, String firstName, String lastName,
                String email, String password,
                String phone, String role) {
        this.userId = userId;
        this.firstName = firstName;
        this.lastName = lastName;
        this.email = email;
        this.password = password;
        this.phone = phone;
        this.role = role;
    }

    // Constructor for registration (no userId yet)
    public User(String firstName, String lastName,
                String email, String password,
                String phone, String role) {
        this.firstName = firstName;
        this.lastName = lastName;
        this.email = email;
        this.password = password;
        this.phone = phone;
        this.role = role;
    }

    // Getters
    public int getUserId() { return userId; }
    public String getFirstName() { return firstName; }
    public String getLastName() { return lastName; }
    public String getEmail() { return email; }
    public String getPassword() { return password; }
    public String getPhone() { return phone; }
    public String getRole() { return role; }

    // Setters (optional)
    public void setUserId(int userId) { this.userId = userId; }
}