package com.billCategory;

import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class CategoryViewServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	 protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		 
	        try {
	        	//calling method
	            List<BillCategory> categories = BillCategoryDBUtil.getCategory();
	            request.setAttribute("categoryList", categories);
	            
	            RequestDispatcher rd = request.getRequestDispatcher("viewCategory.jsp"); //redirects to viewCategory page
	            rd.forward(request, response);
	        } catch (Exception e) {
	            e.printStackTrace();
	        }
	    }

}
