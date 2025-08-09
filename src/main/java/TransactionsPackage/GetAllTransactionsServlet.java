package TransactionsPackage;

import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

//Servlet annotation to map the URL pattern
//@WebServlet("/GetAllTransactionsServlet")
public class GetAllTransactionsServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	// Handles GET requests
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException{
		
		//Retrieve a list of all transactions from the database
		List <TransactionsModel> allTrans = TransactionsController.getAllTransactions();
		
		// Set the list of transactions as a request attribute
		request.setAttribute("allTrans", allTrans);
		
		// Forwards the request to the JSP page
		RequestDispatcher dispatcher = request.getRequestDispatcher("displayTransactions.jsp");
		dispatcher.forward(request, response);
	}
	
	// Handles POST requests
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		doGet(request, response);
	}

}

