package com.billCategory;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class CategoryUpdateServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		//taking values from form
        int billId = Integer.parseInt(request.getParameter("billId"));
        String categoryName = request.getParameter("categoryName");
        String description = request.getParameter("description");
        
        BillCategory category = new BillCategory(billId, categoryName, description);
        
        try {
        	//calling method
            boolean success = BillCategoryDBUtil.updateCategory(category);
            if (success) {
                response.sendRedirect("CategoryViewServlet"); 
            } else {
                response.getWriter().println("Update Failed.");
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

}
