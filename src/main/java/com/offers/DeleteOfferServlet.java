package com.offers;

import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/DeleteOfferServlet")
public class DeleteOfferServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	// Handles POST requests
		protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

			// Get the offer ID from the request
			String id = request.getParameter("offerid");
			boolean isTrue;
			
			// Call the deleteoffer method from offersDBUtil
			isTrue = offersDBUtil.deleteoffer(id);
			
			if (isTrue == true) {
				// If deletion is successful, forward to the offerInsert.jsp page
				RequestDispatcher dispatcher = request.getRequestDispatcher("offerInsert.jsp");
				dispatcher.forward(request, response);
			} else {
				// If deletion fails, get the offer details
				List<Offers> offDetails = offersDBUtil.getOfferDetails(id);
				// Set the offer details as a request attribute
				request.setAttribute("offDetails", offDetails);
				
				// Forward to the offerDetail.jsp page
				RequestDispatcher dispatcher = request.getRequestDispatcher("offerDetail.jsp");
				dispatcher.forward(request, response);
			}
		}

}
