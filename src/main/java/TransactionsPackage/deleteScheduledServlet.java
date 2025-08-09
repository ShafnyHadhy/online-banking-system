package TransactionsPackage;

import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

//Servlet annotation to map the URL pattern
//@WebServlet("/deleteScheduledServlet")
public class deleteScheduledServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
	// Handles POST requests
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		// Get the trans ID from the request
		int s_trans_id = Integer.parseInt(request.getParameter("s_trans_id"));
		
		// Call the method to delete scheduled transaction from controller
		boolean isTrue;
        isTrue = TransactionsController.deleteScheduledTransactions(s_trans_id);
        
        if (isTrue) {
        	// If deletion is successful alert success message and redirect
            response.getWriter().println("<script>alert('Transaction Canceled Successfully'); window.location.href='GetAllScheduledTransactionsServlet';</script>");
        } else {
        	// If deletion fails retrieve scheduled transactions and set as a request attribute 
        	List<ScheduledTransactionsModel> strans = TransactionsController.getScheduledTransactionsByTransId(s_trans_id);
        	request.setAttribute("strans", strans);
        	
        	// Forward to jsp page
            RequestDispatcher dis2 = request.getRequestDispatcher("wrong.jsp");
            dis2.forward(request, response);
        }
        
	}

}
