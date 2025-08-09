package com.user;

import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/DeleteUserServlet")
public class DeleteUserServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		// Get the user ID from the form
		String id = request.getParameter("userid");
		
		boolean isTrue;
		
		// Call method to delete the user from the database
		isTrue = UserDBUtil.deleteUser(id);
		
		if(isTrue == true) {
			// End the session after successful deletion
            request.getSession().invalidate();
            
            // Redirect to registration page
			RequestDispatcher dispatcher = request.getRequestDispatcher("register.jsp");
			dispatcher.forward(request, response);
		}
		else {
			// If deletion fails, get user details again
			List <User> userDetails = UserDBUtil.getUser(id);
			request.setAttribute("userDetails",userDetails);
			
			// Redirect back to user account page with details
			RequestDispatcher dispatcher = request.getRequestDispatcher("useraccount.jsp");
			dispatcher.forward(request, response);
		}
	}

}
