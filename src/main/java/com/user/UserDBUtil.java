package com.user;

import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

public class UserDBUtil {
	
	private static boolean isSuccess;
	private static Connection con = null;
	private static Statement stmt = null;
	private static ResultSet rs = null;
	
	// Check if user credentials are correct
	public static boolean validateUser(String username, String password) {
		
		try {
			con = DBConnection.getConnection(); // Get DB connection
        	stmt = con.createStatement(); // Create SQL statement
        	
        	// Run the query
        	String sql = "SELECT * FROM users WHERE username='"+username+"' and password='"+password+"'";
        	rs = stmt.executeQuery(sql);
        	
        	if(rs.next()) {
        		isSuccess = true; // User found
        	}
        	else {
        		isSuccess = false; // User not found
        	}
		}
		catch(Exception e) {
			e.printStackTrace();
		}
		
		return isSuccess;
	}
	
	
	// Get user details using username
	public static List<User> getUser(String userName) {
		
	    ArrayList<User> user = new ArrayList<>();

	    try {
	        con = DBConnection.getConnection();
	        stmt = con.createStatement();
	        String sql = "SELECT * FROM users WHERE username='" + userName + "'";
	        rs = stmt.executeQuery(sql);

	        while (rs.next()) {
	        	 // Get user data from result
	            int id = rs.getInt("user_id");
	            String name = rs.getString("name");
	            String nic = rs.getString("nic");
	            String email = rs.getString("email");
	            String phone = rs.getString("phone");
	            String username = rs.getString("username");
	            String password = rs.getString("password");
	            String role = rs.getString("role");
	            
	            // Create user object and add to list
	            User u = new User(id, name, nic, email, phone, username, password, role);
	            user.add(u);
	        }

	    } catch (Exception e) {
	        e.printStackTrace();
	    }
	    return user;
	}

	
	// Get user details using user ID
	public static List <User> getUserDetails(String ID) {
		
		int convertedID = Integer.parseInt(ID);// Convert string ID to int
		
	    ArrayList<User> user = new ArrayList<>();

	    try {
	        con = DBConnection.getConnection();
	        stmt = con.createStatement();
	        String sql = "SELECT * FROM users WHERE user_id='" + convertedID + "'";
	        rs = stmt.executeQuery(sql);

	        while (rs.next()) {
	            int id = rs.getInt("user_id");
	            String name = rs.getString("name");
	            String nic = rs.getString("nic");
	            String email = rs.getString("email");
	            String phone = rs.getString("phone");
	            String username = rs.getString("username");
	            String password = rs.getString("password");
	            String role = rs.getString("role");

	            User u = new User(id, name, nic, email, phone, username, password, role);
	            user.add(u);
	        }

	    } catch (Exception e) {
	        e.printStackTrace();
	    }
	    return user;
	}
	
	 
	// Insert new user into database
    public static boolean insertUser(String name, String nic, String email, String phone, String username, String password) {
	    	
    	boolean isSuccess = false;

         try {
             con = DBConnection.getConnection();
             stmt = con.createStatement();
             
             // Insert user data into table
             String sql = "INSERT INTO users (user_id, name, nic, email, phone, username, password) " +
                     "VALUES (0, '"+name+"','"+nic+"','"+email+"','"+phone+"','"+username+"','"+password+"')";

             int rs = stmt.executeUpdate(sql);  // Returns number of rows affected
             
             if(rs > 0) {
            	 isSuccess = true; // Insert success
             }
             else {
            	 isSuccess = false;
             }  
         }
         catch(Exception e){
        	 e.printStackTrace();
         }
         
    	return isSuccess;
	 }
	 
    
     // Update user info based on user ID
	 public static boolean updateUser(String id, String name, String nic, String email, String phone, String username, String password) {
		    boolean isSuccess = false;

		    try {
		        con = DBConnection.getConnection();
		        stmt = con.createStatement();
		        
		        // Update user record
		        String sql = "UPDATE users SET name='" + name + "', email='" + email + "', phone='" + phone + "', "
		                   + "username='" + username + "', password='" + password + "' WHERE user_id='" + id + "'";

		        int rs = stmt.executeUpdate(sql);

		        if (rs > 0) {
		            isSuccess = true;
		        }
		        else {
	    			isSuccess = false;
	    		}

		    } catch (Exception e) {
		        e.printStackTrace();
		    }

		    return isSuccess;
	 }

	 
     // Delete user by ID
	 public static boolean deleteUser(String id) {
		 
		 int convID = Integer.parseInt(id);
	    	
	    	try {
	    		con = DBConnection.getConnection();
	    		stmt = con.createStatement();
	    		
	    		// Delete user from database
	    		String sql = "DELETE FROM users WHERE user_id='"+convID+"'";
	    		int r = stmt.executeUpdate(sql);
	    		
	    		if(r > 0) {
	    			isSuccess = true;
	    		}
	    		else {
	    			isSuccess = false;
	    		}
	    	}
	    	catch(Exception e) {
	    		e.printStackTrace();
	    	}
		 
		 return isSuccess;
	 }
}



