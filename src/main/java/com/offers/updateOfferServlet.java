package com.offers;

import java.io.IOException;
import java.sql.Date;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/updateOfferServlet")
public class updateOfferServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	// Handles POST requests
		protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

			// Retrieve form data from the request
			String id = request.getParameter("offerid"); 
			String title = request.getParameter("title");
			String description = request.getParameter("descript");
			Date startDate = Date.valueOf(request.getParameter("startd"));
			Date endDate = Date.valueOf(request.getParameter("endd"));
			
			boolean isTrue;
			
			// Call database utility method to update offer details
			isTrue = offersDBUtil.updateOffer(id, title, description, startDate, endDate);
			
			if (isTrue == true) {
				// If update successful, retrieve updated offer details
				List<Offers> offDetails = offersDBUtil.getOfferDetails(id);
				request.setAttribute("offDetails", offDetails);
				
				// Forward to offerDetail.jsp page
				RequestDispatcher dis = request.getRequestDispatcher("offerDetail.jsp");
				dis.forward(request, response);
			}
			else {
				// If update fails, still retrieve offer details (may be unchanged) and forward
				List<Offers> offDetails = offersDBUtil.getOfferDetails(id);
				request.setAttribute("offDetails", offDetails);
				
				RequestDispatcher dis1 = request.getRequestDispatcher("offerDetail.jsp");
				dis1.forward(request, response);
			}
		}

}
