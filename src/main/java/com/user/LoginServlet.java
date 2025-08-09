package com.user;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.accounts.Account;
import com.accounts.AccountDBUtil;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

		PrintWriter out = response.getWriter();
		response.setContentType("text/html");
		
		// Get username and password from login form
		String username = request.getParameter("uid");
		String password = request.getParameter("pass");
		
		// Check if the username and password are valid
		boolean isTrue = UserDBUtil.validateUser(username, password);

		if (isTrue) {
			// Get user details from the database
			List<User> userDetails = UserDBUtil.getUser(username);
			
			// Get NIC and role from user details
			String nic = userDetails.get(0).getNic();
			String role = userDetails.get(0).getRole();
			
			// Get number of accounts related to the user
			List<Account> accDetails =  AccountDBUtil.getNoOfAccount(nic);
			
			// Create session and store user-related data
			HttpSession session = request.getSession();
			session.setAttribute("user", username); 
			session.setAttribute("userDetails", userDetails); 
			session.setAttribute("accDetails", accDetails); 
			session.setAttribute("role", role);
			
			// Redirect to home page
			RequestDispatcher dis = request.getRequestDispatcher("home.jsp");
			dis.forward(request, response);
				
		} else {
			// Show alert and redirect to login page if login fails
			out.println("<script type='text/javascript'>");
			out.println("alert('Your username or password is incorrect');");
			out.println("location='login.jsp';");
			out.println("</script>");
		}
	}
}
