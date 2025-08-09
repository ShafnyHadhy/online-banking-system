package com.accounts;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/AccountInsertServlet")
public class AccountInsertServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
        String nic = request.getParameter("nic");
        String type = request.getParameter("type");
        double balance = 0;
        

        try {
            balance = Double.parseDouble(request.getParameter("balance"));
        } catch (NumberFormatException e) {
            request.setAttribute("error", "Invalid balance amount");
            request.getRequestDispatcher("createaccount.jsp").forward(request, response);
            return;
        }
        

        if (nic == null || nic.trim().isEmpty() || 
            type == null || type.trim().isEmpty()) {
            request.setAttribute("error", "NIC and Account Type are required");
            request.getRequestDispatcher("createaccount.jsp").forward(request, response);
            return;
        }
        
        boolean isSuccess = AccountDBUtil.insertAccount(nic, type, balance);
        
        if (isSuccess) {
            request.setAttribute("message", "Account created successfully!");
        } else {
            request.setAttribute("error", "Failed to create account. Please try again.");
        }
        
        response.sendRedirect("viewaccounts");
    }

}
