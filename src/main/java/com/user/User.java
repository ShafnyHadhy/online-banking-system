package com.user;

public class User {
	
	private int id;
	private String name;
	private String nic;
	private String phone;
	private String email;
	private String username;
	private String password;
	private String role; 
	
	// Constructor without role (for general use)
	public User(int id, String name, String nic, String email, String phone,  String username, String password) {
		this.id = id;
		this.name = name;
		this.nic = nic;
		this.phone = phone;
		this.email = email;
		this.username = username;
		this.password = password;
	}
	
	// Constructor with role (for admin or system roles)
	public User(int id, String name, String nic, String email, String phone,  String username, String password, String role) {
		this.id = id;
		this.name = name;
		this.nic = nic;
		this.phone = phone;
		this.email = email;
		this.username = username;
		this.password = password;
		this.role = role;
	}

	// Getter methods to access private attributes
	public int getId() {
		return id;
	}

	public String getName() {
		return name;
	}

	public String getNic() {
		return nic;
	}

	public String getPhone() {
		return phone;
	}

	public String getEmail() {
		return email;
	}

	public String getUsername() {
		return username;
	}

	public String getPassword() {
		return password;
	}
	
	public String getRole() {
		return role;
	}
	
}
