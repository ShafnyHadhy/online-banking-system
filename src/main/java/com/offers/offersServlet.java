package com.offers;

import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

//Servlet annotation to map to /offerServlet URL
@WebServlet("/offersServlet")
public class offersServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	// Handles POST requests
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		// Get the offer ID from the request and convert it to integer
		int offer_id = Integer.parseInt(request.getParameter("id"));
		
		try {
			// Retrieve offer details using the offer ID
			List<Offers> offDetails = offersDBUtil.validate(offer_id);
			
			// Set the offer details as a request attribute
			request.setAttribute("offDetails", offDetails);
			
		} catch(Exception e) {
			// Print the stack trace in case of an exception
			e.printStackTrace();
		}
		
		// Forward the request and response to the offerDetail.jsp page
		RequestDispatcher dis = request.getRequestDispatcher("offerDetail.jsp");
		dis.forward(request, response);
	}

}
