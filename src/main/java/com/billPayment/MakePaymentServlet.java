package com.billPayment;

import java.io.IOException;
import java.text.SimpleDateFormat;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class MakePaymentServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
	    try {
	        int userId = Integer.parseInt(request.getParameter("userId"));
	        int billId = Integer.parseInt(request.getParameter("billId"));
	        double amount = Double.parseDouble(request.getParameter("amount"));
	        String dateStr = request.getParameter("paymentDate");

	        java.util.Date utilDate = new SimpleDateFormat("yyyy-MM-dd").parse(dateStr);
	        java.sql.Date paymentDate = new java.sql.Date(utilDate.getTime());

	        BillPayment payment = new BillPayment(userId, billId, amount, paymentDate);

	        boolean success = BillPaymentDBUtil.insertPayment(payment);
	        
	        if (success) {
	            response.sendRedirect("ViewPaymentServlet");
	        } else {
	            response.getWriter().println("Payment failed.");
	        }
	    } catch (Exception e) {
	        e.printStackTrace();
	    }
	}

}
