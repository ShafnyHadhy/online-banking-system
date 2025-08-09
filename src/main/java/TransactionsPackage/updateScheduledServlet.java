package TransactionsPackage;

import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

//Servlet annotation to map the URL pattern
//@WebServlet("/updateScheduledServlet")
public class updateScheduledServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
	// Handles POST requests
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		// Retrieve form data from the request
		int s_trans_id = Integer.parseInt(request.getParameter("s_trans_id"));
		int user_id = Integer.parseInt(request.getParameter("user_id"));
        String s_from_account = request.getParameter("s_from_account");
        String s_to_account = request.getParameter("s_to_account");
        String s_bank = request.getParameter("s_bank");
        double s_amount = Double.parseDouble(request.getParameter("s_amount"));
        String date = request.getParameter("date");   
        String time = request.getParameter("time");
        
        // Call controller method to update scheduled transactions
        boolean isTrue;
        isTrue = TransactionsController.updateSheduledTransactions(s_trans_id, user_id, s_from_account, s_to_account, s_bank, s_amount, date, time);
        
        if (isTrue) {
        	// If the update was successful retrieve the updated record and pass it back
        	List<ScheduledTransactionsModel> strans = TransactionsController.getScheduledTransactionsByTransId(s_trans_id);
        	request.setAttribute("strans", strans);
        	
        	// Send a success alert and redirect
            response.getWriter().println("<script>alert('Transaction Updated Successfully'); window.location.href='GetAllScheduledTransactionsServlet';</script>");
        } else {
        	// If the update failed, forward the request to error page
            RequestDispatcher dis2 = request.getRequestDispatcher("wrong.jsp");
            dis2.forward(request, response);
        }
	}

}
