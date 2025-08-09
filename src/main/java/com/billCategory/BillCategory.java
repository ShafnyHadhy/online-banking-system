package com.billCategory;

public class BillCategory {
	
	private int billId;
    private String categoryName;
    private String description;

    public BillCategory() {
    	
    }
    
    public BillCategory(int billId, String categoryName, String description) {
        this.billId = billId;
        this.categoryName = categoryName;
        this.description = description;
    }
    
    public int getBillId() {
        return billId;
    }

    public void setBillId(int billId) {
        this.billId = billId;
    }

    public String getCategoryName() {
        return categoryName;
    }

    public void setCategoryName(String categoryName) {
        this.categoryName = categoryName;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

}
