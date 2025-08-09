package com.offers;

import java.sql.Date;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;
import java.sql.Connection;
import com.user.DBConnection;

public class offersDBUtil {

	private static boolean isSuccess;
	private static Connection con = null;
	private static Statement stmt = null;
	private static ResultSet rs = null;
	
	// Method to validate and fetch offer details based on offer ID
	public static List<Offers> validate(int offerId) {
		
		ArrayList<Offers> off = new ArrayList<>();
			
		try {
			
			// Establish database connection
			con = DBConnection.getConnection();
        	stmt = con.createStatement();
        	
			String sql = "Select * from offers where offer_id = '"+offerId+"'";
			rs = stmt.executeQuery(sql);
			
			// If record found, create offer object and add to list
			if(rs.next()) {
				int Oid = rs.getInt(1);
				String title = rs.getString(2);
				String description = rs.getString(3);
				Date start_date = rs.getDate(4);
				Date end_date = rs.getDate(5);
				
				Offers offer = new Offers(Oid, title, description, start_date, end_date);
				off.add(offer);
			}
			
		} catch(Exception e) {
			e.printStackTrace();
		}
		
		return off;
	}

	// Method to insert a new offer into the database
	public static boolean insertOffer(String title, String description, Date startDate, Date endDate) {
		
		boolean isSuccess = false;
		
		try {

			con = DBConnection.getConnection();
        	stmt = con.createStatement();
        	
			String sql = "insert into offers values (0, '"+title+"', '"+description+"', '"+startDate+"', '"+endDate+"')";
			int rs = stmt.executeUpdate(sql);
			
			// Check if insertion was successful
			if(rs > 0) {
				isSuccess = true;
			} else {
				isSuccess = false;
			}
				
		} catch(Exception e) {
			e.printStackTrace();
		}
		
		return isSuccess;
	}

	// Method to update an existing offer
	public static boolean updateOffer(String id, String title, String description, Date startDate, Date endDate) {
		
		try {

			con = DBConnection.getConnection();
        	stmt = con.createStatement();
        	
			String sql = "UPDATE offers SET title='" + title + "', description='" + description + "', start_date='" + startDate + "', end_date='" + endDate + "' WHERE offer_id = " + id;
			
			int rs = stmt.executeUpdate(sql);
			
			// Check if update was successful
			if(rs > 0) {
				isSuccess = true;
			} else {
				isSuccess = false;
			}
			
		} catch(Exception e) {
			e.printStackTrace();
		}
		
		return isSuccess;
	}

	// Method to get the details of a specific offer
	public static List<Offers> getOfferDetails(String id) {
		
		int convertedID = Integer.parseInt(id);
		ArrayList<Offers> off = new ArrayList<>();
		
		try {
			con = DBConnection.getConnection();
        	stmt = con.createStatement();
        	
			String sql = "select * from offers where offer_id='"+convertedID+"'";
			rs = stmt.executeQuery(sql);
			
			// Loop through the results and add to list
			while(rs.next()) {
				int ID = rs.getInt(1);
				String title = rs.getString(2);
				String description = rs.getString(3);
				Date startDate = rs.getDate(4);
				Date endDate = rs.getDate(5);
				
				Offers o = new Offers(ID, title, description, startDate, endDate);
				off.add(o);
			}
		} catch(Exception e) {
			e.printStackTrace();
		}
		
		return off;
	}
	
	// Method to delete an offer by ID
	public static boolean deleteoffer(String id) {
		int convID = Integer.parseInt(id);
		
		try {
			Class.forName("com.mysql.jdbc.Driver");

			con = DBConnection.getConnection();
        	stmt = con.createStatement();
        	
			String sql = "delete from offers where offer_id='"+convID+"'";
			int r = stmt.executeUpdate(sql);
			
			// Check if delete was successful
			if(r > 0) {
				isSuccess = true;
			} else {
				isSuccess = false;
			}
			
		} catch(Exception e) {
			e.printStackTrace();
		}
		
		return isSuccess;
	}
}
