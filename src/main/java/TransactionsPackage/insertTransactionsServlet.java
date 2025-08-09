package TransactionsPackage;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

//Servlet annotation to map URL pattern
//@WebServlet("/insertTransactionsServlet")
public class insertTransactionsServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
	// Handles POST requests
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		// Get input values from the request
		int user_id = Integer.parseInt(request.getParameter("user_id"));
		String from_account = request.getParameter("from_account");
		String to_account = request.getParameter("to_account");
		String bank = request.getParameter("bank");
		double amount = Double.parseDouble(request.getParameter("amount"));
		
		boolean isTrue;
		
		isTrue = TransactionsController.insertTransactions(user_id, from_account, to_account, bank, amount);
		
		// Redirect based on success or failure
		if(isTrue == true) {
			String alertMessage = "Transaction Successful";
			response.getWriter().println("<script> alert('"+alertMessage+"'); window.location.href = 'GetAllTransactionsServlet' </script>");
		}
		else {
			RequestDispatcher dis2 = request.getRequestDispatcher("wrong.jsp");
			dis2.forward(request, response);
		}
		
	}

}
