package TransactionsPackage;

import java.io.IOException;
import javax.servlet.*;
import javax.servlet.http.*;

//Servlet annotation to map URL pattern
//@WebServlet("/insertScheduledTransactionsServlet")
public class insertScheduledTransactionsServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    // Handles POST requests
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
    	
    	// Get input values from the request
        int user_id = Integer.parseInt(request.getParameter("user_id"));
        String s_from_account = request.getParameter("s_from_account");
        String s_to_account = request.getParameter("s_to_account");
        String s_bank = request.getParameter("s_bank");
        double s_amount = Double.parseDouble(request.getParameter("s_amount"));
        String date = request.getParameter("date");   
        String time = request.getParameter("time");   

        boolean isTrue = TransactionsController.insertScheduledTransaction(user_id, s_from_account, s_to_account, s_bank, s_amount, date, time);
        
        // Redirect based on success or failure
        if (isTrue) {
            response.getWriter().println("<script>alert('Transaction Scheduled Successfully'); window.location.href='GetAllScheduledTransactionsServlet';</script>");
        } else {
            RequestDispatcher dis2 = request.getRequestDispatcher("wrong.jsp");
            dis2.forward(request, response);
        }
    }
}

