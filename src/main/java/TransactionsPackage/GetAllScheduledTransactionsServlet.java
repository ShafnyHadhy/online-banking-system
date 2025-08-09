package TransactionsPackage;

import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

//Servlet annotation to map the URL pattern
//@WebServlet("/GetAllScheduledTransactionsServlet")
public class GetAllScheduledTransactionsServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
    	
    	//Retrieve a list of all scheduled transactions from the database
        List<ScheduledTransactionsModel> scheduledList = TransactionsController.getAllScheduledTransactions();
        
        // Sets the list of scheduled transactions as a request attribute 
        request.setAttribute("scheduledList", scheduledList);
        
        // Forwards the request to the JSP page
        RequestDispatcher dispatcher = request.getRequestDispatcher("displayScheduledTransactions.jsp");
        dispatcher.forward(request, response);
    }

    	
    // Handles POST requests
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doGet(request, response);
    }
}
