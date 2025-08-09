package TransactionsPackage;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnection {

	 	private static String url = "jdbc:mysql://localhost:3306/online_banking_system_db?useSSL=false";
	    private static String username = "root";
	    private static String pwdpassword = "Shamhd@2002";
	    private static Connection con;
	    
	    public static Connection getConnection() {
	    	
	    	try {
	    	
	    		Class.forName("com.mysql.jdbc.Driver");
	    		
	    		con = DriverManager.getConnection(url, username, pwdpassword);
	    	}
	    	catch(Exception e){
	    		System.out.println("Database connection is not successfull!!!");
	    	}
	    	
	    	return con;
	    }
}
