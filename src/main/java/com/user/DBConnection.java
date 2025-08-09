package com.user;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnection {
		// JDBC URL to connect to the MySQL database
	 	private static String url = "jdbc:mysql://localhost:3306/online_banking_system_db?useSSL=false";
	    private static String username = "root";
	    private static String pwdpassword = "Shamhd@2002";
	    private static Connection con;
	    
	    public static Connection getConnection() {
	    	
	    	try {
	    		// Load MySQL JDBC driver
	    		Class.forName("com.mysql.jdbc.Driver");
	    		
	    		// Establish and return the database connection
	    		con = DriverManager.getConnection(url, username, pwdpassword);
	    	}
	    	// Print message if connection fails
	    	catch(Exception e){
	    		System.out.println("Database connection is not successfull!!!");
	    	}
	    	
	    	return con;
	    }
}