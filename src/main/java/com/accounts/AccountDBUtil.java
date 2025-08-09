package com.accounts;

import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import com.user.DBConnection;

public class AccountDBUtil {

	private static Connection con = null;
	private static Statement stmt = null;
	private static ResultSet rs = null;
	
	public static boolean insertAccount(String nic, String type, double balance) {
		
		boolean isSuccess = false;
		
		try {
			con = DBConnection.getConnection();
        	stmt = con.createStatement();
        	
        	 String sql = "INSERT INTO accounts (nic, acc_type, balance) " +
                     "VALUES ('" + nic + "', '" + type + "', " + balance + ")";
        	 
        	int rs = stmt.executeUpdate(sql); 
        	
        	if(rs > 0) {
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
	
	
	public static List <Account> getAllAccounts(){
	    	
    	ArrayList <Account> account = new ArrayList<>();
    	
    	try {
    		con = DBConnection.getConnection();
        	stmt = con.createStatement();
        	
    		String sql = "SELECT * FROM accounts";
    		
    		rs = stmt.executeQuery(sql);
    		
    		while(rs.next()) {
    			int accno = rs.getInt(1);
    			String nic1 = rs.getString(2);
    			String  type = rs.getString(3);
    			Double balance = rs.getDouble(4);
    			
    			Account a = new Account(accno,nic1,type,balance);
    			account.add(a);	
    		}	
    	}
    	catch(Exception e) {
    		e.printStackTrace();
    	}
    	return account;
	 }
	
	
	public static List<AccountUser> getLoggedAccount() {
		
	    ArrayList<AccountUser> userList = new ArrayList<>();

	    try {
	        con = DBConnection.getConnection();
	        stmt = con.createStatement();

	        String sql = "SELECT a.acc_no, u.name, a.nic, a.balance, a.acc_type "
	                   + "FROM users u "
	                   + "INNER JOIN accounts a ON u.nic = a.nic";

	        rs = stmt.executeQuery(sql);

	        while (rs.next()) {
	            int accNo = rs.getInt("acc_no");
	            String name = rs.getString("name");
	            String nic = rs.getString("nic");
	            double balance = rs.getDouble("balance");
	            String accType = rs.getString("acc_type");

	            AccountUser accountUser = new AccountUser(accNo, name, nic, balance, accType);
	            userList.add(accountUser);
	        }

	    } catch (Exception e) {
	        e.printStackTrace();
	    }

	    return userList;
	}
	
	
	public static List<Account> getNoOfAccount(String aa) {
		
	    ArrayList<Account> noAccounts = new ArrayList<>();

	    try {
	        con = DBConnection.getConnection();
	        stmt = con.createStatement();

	        String sql = "SELECT acc_no, nic, balance, acc_type "
	                + "FROM accounts "
	                + "WHERE nic LIKE '%" + aa + "%'";
	        
	        rs = stmt.executeQuery(sql);
	        
	        if(!rs.wasNull()) {
		        while (rs.next()) {
		            int accNo = rs.getInt("acc_no");
		            String nic2 = rs.getString("nic");
		            double balance = rs.getDouble("balance");
		            String accType = rs.getString("acc_type");
	
		            Account bb = new Account(accNo, nic2, accType, balance);
		            noAccounts.add(bb);
		        }
	        }else {
	            noAccounts.add(null);
	        }

	    } catch (Exception e) {
	    	
	        e.printStackTrace();
	    }

	    return noAccounts;
	}
}
