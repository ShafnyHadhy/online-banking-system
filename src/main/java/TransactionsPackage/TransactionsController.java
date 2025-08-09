package TransactionsPackage;

import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

//Controller class for operations related to Fund Transactions
public class TransactionsController {
	
	private static boolean isSuccess;
	private static Connection con = null;
	private static Statement stmt = null;
	private static ResultSet rs = null;
	
	// Method to insert a new Transaction into the database
	public static boolean insertTransactions(int user_id, String from_account, String to_account, String bank, double amount) {
		
		boolean isSuccess = false;
		try {
			// Establish DB connection
			con = DBConnection.getConnection();
			stmt = con.createStatement();
			
			// SQL query to insert transaction
			String sql = "insert into transactions values(0,'"+user_id+"', '"+from_account+"', '"+to_account+"', '"+bank+"', "+amount+" )";
			
			// Execute insert query
			int rs = stmt.executeUpdate(sql);
			
			// Check if insert was successful
			if(rs>0) {
				isSuccess = true;
			}
			else {
				isSuccess = false;
			}
			
		}
		catch(Exception e){
			// Print error if occurs
			e.printStackTrace();
		}
		return isSuccess;
	}
	
	// Method to insert a new Scheduled Transaction into the database
	public static boolean insertScheduledTransaction(int user_id, String s_from_account, String s_to_account, String s_bank, double s_amount, String date, String time) {
	    boolean isSuccess = false;

	    try {
	    	// Establish DB connection
	        con = DBConnection.getConnection();
	        stmt = con.createStatement();
	        
	        // SQL query to insert scheduled transaction
	        String sql = "INSERT INTO scheduled_transactions VALUES (0, '" + user_id + "', '" + s_from_account + "', '" + s_to_account + "', '" + s_bank + "', " + s_amount + ", '" + date + "', '" + time + "')";
	        
	        // Execute insert query
	        int rs = stmt.executeUpdate(sql);
	        
	        // Check if insert was successful
	        if(rs>0) {
				isSuccess = true;
			}
			else {
				isSuccess = false;
			}
	    } 
	    catch (Exception e) {
	    	// Print error if occurs
	        e.printStackTrace();
	    }

	    return isSuccess;
	}
	
	// Method to get all transactions by specific ID
	public static List<TransactionsModel> getById (int id){
		
		int convertedID = id;
		ArrayList <TransactionsModel> transaction = new ArrayList<>();
		
		try {
			// Establish DB connection
			con = DBConnection.getConnection();
	        stmt = con.createStatement();
	        
	        //SQL query
	        String sql = "select * from transactions where id = '" +convertedID+ "'";
	        
	        // Execute query
	        rs = stmt.executeQuery(sql);
	        
	        while(rs.next()) {
	        	// Extract data from result set
	        	int trans_id = rs.getInt(1);
	        	int user_id = rs.getInt(2);
	        	String from_account = rs.getString(3); 
	        	String to_account = rs.getString(4); 
	        	String bank = rs.getString(5); 
	        	double amount = rs.getDouble(6);
	        	
	        	// Create object and add to list
	        	TransactionsModel trans = new TransactionsModel(trans_id, user_id, from_account, to_account, bank, amount);
	        	transaction.add(trans);
	        }
		}
		catch(Exception e) {
			e.printStackTrace();
		}
		return transaction;
		
	} 
	
	// Method to get all transactions
	public static List<TransactionsModel> getAllTransactions() {
		
		ArrayList <TransactionsModel> transactions = new ArrayList<>();
		
		try {
			// Establish DB connection
			con = DBConnection.getConnection();
	        stmt = con.createStatement();
	        
	        // SQL query
	        String sql = "select * from transactions";
	        
	        // Execute query
	        rs = stmt.executeQuery(sql);
	        
	        while(rs.next()) {
	        	// Extract data from result set
	        	int trans_id = rs.getInt(1);
	        	int user_id = rs.getInt(2);
	        	String from_account = rs.getString(3); 
	        	String to_account = rs.getString(4); 
	        	String bank = rs.getString(5); 
	        	double amount = rs.getDouble(6);
	        	
	        	// Create object and add to list
	        	TransactionsModel trans = new TransactionsModel(trans_id, user_id, from_account, to_account, bank, amount);
	        	transactions.add(trans);
	        }
		}
		catch(Exception e) {
			e.printStackTrace();
		}
		
		return transactions;
	}
	
	// Method to get all scheduled transactions by specific ID
	public static List<ScheduledTransactionsModel> getScheduledTransactionsByTransId(int id) {
		
		int convertedID = id;
		
	    ArrayList<ScheduledTransactionsModel> userList = new ArrayList<>();
	    
	    try {
	    	// Establish DB connection
	        con = DBConnection.getConnection();
	        stmt = con.createStatement();
	        
	        // SQL query
	        String sql = "SELECT * FROM scheduled_transactions WHERE s_trans_id = '" +convertedID+ "'";
	        
	        // Execute query
	        rs = stmt.executeQuery(sql);
	        
	        while (rs.next()) {
	        	// Extract data from result set
	        	int s_trans_id = rs.getInt(1);
	            int user_id = rs.getInt(2);
	            String s_from_account = rs.getString(3);
	            String s_to_account = rs.getString(4);
	            String s_bank = rs.getString(5);
	            double s_amount = rs.getDouble(6);
	            String date = rs.getString(7);
	            String time = rs.getString(8);

	            // Create object and add to list
	            ScheduledTransactionsModel s = new ScheduledTransactionsModel(s_trans_id, user_id, s_from_account, s_to_account, s_bank, s_amount, date, time);
	            userList.add(s);
	        }
	    } 
	    catch (Exception e) {
	        e.printStackTrace();
	    }
	    return userList;
	}
	
	// Method to get all scheduled transactions
	public static List<ScheduledTransactionsModel> getAllScheduledTransactions() {
		
	    ArrayList<ScheduledTransactionsModel> scheduledList = new ArrayList<>();
	    
	    try {
	    	// Establish DB connection
	        con = DBConnection.getConnection();
	        stmt = con.createStatement();
	        
	        // SQL query
	        String sql = "SELECT * FROM scheduled_transactions";
	        
	        // Execute query
	        rs = stmt.executeQuery(sql);
	        
	        while (rs.next()) {
	        	// Extract data from result set
	        	int s_trans_id = rs.getInt(1);
	            int user_id = rs.getInt(2);
	            String s_from_account = rs.getString(3);
	            String s_to_account = rs.getString(4);
	            String s_bank = rs.getString(5);
	            double s_amount = rs.getDouble(6);
	            String date = rs.getString(7);
	            String time = rs.getString(8);

	            // Create object and add to list
	            ScheduledTransactionsModel s = new ScheduledTransactionsModel(s_trans_id, user_id, s_from_account, s_to_account, s_bank, s_amount, date, time);
	            scheduledList.add(s);
	        }
	    } 
	    catch (Exception e) {
	        e.printStackTrace();
	    }
	    
	    return scheduledList;
	}
	
	// Method to update a scheduled transaction
	public static boolean updateSheduledTransactions(int s_trans_id, int user_id, String s_from_account, String s_to_account, String s_bank, double s_amount, String date, String time) {
		
		try {
			// Establish DB connection
	        con = DBConnection.getConnection();
	        stmt = con.createStatement();
	        
	        // SQL query to update a scheduled transaction
	        String sql = "update scheduled_transactions set user_id='"+user_id+"', s_from_account='"+s_from_account+"', s_to_account='"+s_to_account+"', s_bank='"+s_bank+"',  s_amount='"+s_amount+"', date='"+date+"', time='"+time+"' "
	        		+"where s_trans_id='"+s_trans_id+"'";
	        
	        // Execute query
	        int rs = stmt.executeUpdate(sql);
	        
	        // Check if update was successful
			if(rs>0) {
				isSuccess = true;
			}
			else {
				isSuccess = false;
			}
		}
		catch (Exception e) {
	        e.printStackTrace();
	    }
		return isSuccess;
	}
	
	// Method to delete a transaction by ID
	public static boolean deleteTransactions(int trans_id) {
		
		int convID = trans_id;
		
		try {
			// Establish DB connection
			con = DBConnection.getConnection();
	        stmt = con.createStatement();
	        
	        // SQL query to delete transaction
	        String sql = "delete from transactions where trans_id='"+convID+"'";
	        
	        // Execute delete query
	        int rs = stmt.executeUpdate(sql);
	        

	        // Check if delete was successful
			if(rs>0) {
				isSuccess = true;
			}
			else {
				isSuccess = false;
			}
	        
		}
		catch (Exception e) {
	        e.printStackTrace();
	    }
		return isSuccess;
	}
	
	// Method to delete a scheduled transaction by ID
	public static boolean deleteScheduledTransactions(int s_trans_id) {
		
		int convID = s_trans_id;
		
		try {
			// Establish DB connection
			con = DBConnection.getConnection();
	        stmt = con.createStatement();
	        
	        // SQL query to delete scheduled transaction
	        String sql = "delete from scheduled_transactions where s_trans_id='"+convID+"'";
	        
	        // Execute delete query
	        int rs = stmt.executeUpdate(sql);
	        
	        // Check if delete was successful
			if(rs>0) {
				isSuccess = true;
			}
			else {
				isSuccess = false;
			}
	        
		}
		catch (Exception e) {
			// Print error if occurs
	        e.printStackTrace();
	    }
		return isSuccess;
	}
	
}
