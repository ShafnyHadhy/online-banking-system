package com.offers;

import java.io.IOException;
import java.sql.Date;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/offersInsert")
public class offersInsert extends HttpServlet {
	private static final long serialVersionUID = 1L;

	// Handles POST requests
		protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

			// Get input values from the request
			String title = request.getParameter("title");
			String description = request.getParameter("descrip");
			String startDateStr = request.getParameter("startd");
			String endDateStr = request.getParameter("endd");

			Date startDate = null;
			Date endDate = null;

			try {
			    // Validate if the date fields are empty
			    if (startDateStr == null || startDateStr.isEmpty() ||
			        endDateStr == null || endDateStr.isEmpty()) {
			        throw new IllegalArgumentException("One or both date fields are empty.");
			    }

			    // Convert string input to SQL Date
			    startDate = Date.valueOf(startDateStr); 
			    endDate = Date.valueOf(endDateStr);
			} catch (IllegalArgumentException e) {
			    // If invalid input, set an error message and forward back to the input page
			    request.setAttribute("error", "Invalid or missing date input.");
			    request.getRequestDispatcher("offerInsert.jsp").forward(request, response); 
			    return;
			}

			// Insert the offer details into the database
			boolean isTrue = offersDBUtil.insertOffer(title, description, startDate, endDate);

			// Redirect based on success or failure
			if (isTrue == true) {
				// If insert is successful, forward to manageOffers.jsp
				RequestDispatcher dis = request.getRequestDispatcher("manageOffers.jsp");
				dis.forward(request, response);
			} else {
				// If insert fails, forward to unsuccess.jsp
				RequestDispatcher dis2 = request.getRequestDispatcher("unsuccess.jsp");
				dis2.forward(request, response);
			}
		}

}
