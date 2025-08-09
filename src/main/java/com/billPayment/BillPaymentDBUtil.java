package com.billPayment;

import java.sql.*;
import java.util.*;

public class BillPaymentDBUtil {
	//connection url
    private static final String URL = "jdbc:mysql://localhost:3306/online_banking_system_db?useSSL=false";
    private static final String USER = "root";
    private static final String PASS = "Shamhd@2002";
    
    //method to insert data
    public static boolean insertPayment(BillPayment payment) throws Exception {
        Class.forName("com.mysql.jdbc.Driver");
        Connection con = DriverManager.getConnection(URL, USER, PASS);
        
        //query
        String sql = "INSERT INTO bill_payment (user_id, bill_id, amount, payment_date) VALUES (?, ?, ?, ?)";
        PreparedStatement stmt = con.prepareStatement(sql);
        
        stmt.setInt(1, payment.getUserId());
        stmt.setInt(2, payment.getBillId());
        stmt.setDouble(3, payment.getAmount());
        stmt.setDate(4, new java.sql.Date(payment.getPaymentDate().getTime()));

        int rows = stmt.executeUpdate();
        con.close();
        return rows > 0;
    }

    //method to get all payments
    public static List<BillPayment> getAllPayments() throws Exception {
        List<BillPayment> list = new ArrayList<>();
        Class.forName("com.mysql.jdbc.Driver");
        Connection con = DriverManager.getConnection(URL, USER, PASS);
        
        //select query
        String sql = "SELECT * FROM bill_payment";
        PreparedStatement stmt = con.prepareStatement(sql);
        ResultSet rs = stmt.executeQuery();
        
        while (rs.next()) {
            BillPayment p = new BillPayment(
                rs.getInt("payment_id"),
                rs.getInt("user_id"),
                rs.getInt("bill_id"),
                rs.getDouble("amount"),
                rs.getDate("payment_date")
            );
            list.add(p);
        }
        con.close();
        return list;
    }
    
    //delete payment records
    public static boolean deletePayment(int id) throws Exception {
        Class.forName("com.mysql.jdbc.Driver");
        Connection con = DriverManager.getConnection(URL, USER, PASS);

        String sql = "DELETE FROM bill_payment WHERE payment_id = ?";
        PreparedStatement stmt = con.prepareStatement(sql);
        stmt.setInt(1, id);

        int rows = stmt.executeUpdate();
        con.close();
        return rows > 0;
    }
}

