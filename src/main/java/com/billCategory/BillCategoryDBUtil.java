package com.billCategory;

import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import java.sql.Connection;

public class BillCategoryDBUtil {
	
	//connection url
	private static final String URL = "jdbc:mysql://localhost:3306/online_banking_system_db?useSSL=false";
    private static final String USER = "root";
    private static final String PASS = "Shamhd@2002";

    //method to getCategory details
    public static List<BillCategory> getCategory() {
        List<BillCategory> list = new ArrayList<>();
        
        try {
            Class.forName("com.mysql.jdbc.Driver");
            Connection con = (Connection) DriverManager.getConnection(URL, USER, PASS);
            
            //query
            String sql = "SELECT * FROM bill_category";
            PreparedStatement stmt = con.prepareStatement(sql);
            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
                int id = rs.getInt("bill_id");
                String name = rs.getString("category_name");
                String desc = rs.getString("description");
                
                //inserting to category object
                BillCategory cat = new BillCategory(id, name, desc);
                list.add(cat);
            }

            con.close();
        } catch (Exception e) {
            e.printStackTrace(); // Log error 
        }

        return list;
    }


    public static boolean updateCategory(BillCategory category) throws Exception {
    	
        Class.forName("com.mysql.jdbc.Driver");
        Connection con = (Connection) DriverManager.getConnection(URL, USER, PASS);
        
        String sql = "UPDATE bill_category SET category_name = ?, description = ? WHERE bill_id = ?";
        
        PreparedStatement stmt = con.prepareStatement(sql);
        stmt.setString(1, category.getCategoryName());
        stmt.setString(2, category.getDescription());
        stmt.setInt(3, category.getBillId());

        int rows = stmt.executeUpdate();
        con.close();
        return rows > 0;
    }
}
