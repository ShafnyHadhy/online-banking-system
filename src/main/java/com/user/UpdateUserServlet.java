package com.user;

import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/UpdateUserServlet")
public class UpdateUserServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		// Get updated user details from the form
		String id = request.getParameter("cusid");
		String name = request.getParameter("name");
		String nic = request.getParameter("nic");
		String email = request.getParameter("email");
		String phone = request.getParameter("phone");
		String username = request.getParameter("uname");
		String password = request.getParameter("pass");
		
		boolean isTrue;
		
		// Call method to update user details in the database
		isTrue = UserDBUtil.updateUser(id, name, nic, email, phone, username, password);
		
		if(isTrue == true) {
			
			// Update session values with new user data
			request.getSession().setAttribute("id", id);
			request.getSession().setAttribute("name", name);
			request.getSession().setAttribute("nic", nic);
			request.getSession().setAttribute("email", email);
			request.getSession().setAttribute("phone", phone);
			request.getSession().setAttribute("username", username);
			request.getSession().setAttribute("password", password);
			
			// Fetch latest user details and store in session
			List<User> userDetails = UserDBUtil.getUser(username);
			request.getSession().setAttribute("userDetails", userDetails);
			
			// Redirect to user account page
			RequestDispatcher dis = request.getRequestDispatcher("useraccount.jsp");
			dis.forward(request, response);
		}
		else {
			// If update fails, get user details and go to error page
			List<User> userDetails = UserDBUtil.getUserDetails(id);
			request.setAttribute("userDetails", userDetails);
			
			RequestDispatcher dis2 = request.getRequestDispatcher("unsuccess.jsp");
     		dis2.forward(request, response);
		}
	}
}

