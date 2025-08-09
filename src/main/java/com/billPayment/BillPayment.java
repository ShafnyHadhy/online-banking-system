package com.billPayment;

import java.sql.Date;

public class BillPayment {

	private int paymentId;
    private int userId;
    private int billId;
    private double amount;
    private Date paymentDate;
    
    public BillPayment(int paymentId, int userId, int billId, double amount, Date paymentDate) {
        this.paymentId = paymentId;
        this.userId = userId;
        this.billId = billId;
        this.amount = amount;
        this.paymentDate = paymentDate;
    }

    public BillPayment(int userId, int billId, double amount, Date paymentDate) {
        this.userId = userId;
        this.billId = billId;
        this.amount = amount;
        this.paymentDate = paymentDate;
    }
    
    public int getPaymentId() {
		return paymentId;
	}

	public void setPaymentId(int paymentId) {
		this.paymentId = paymentId;
	}

	public int getUserId() {
		return userId;
	}

	public void setUserId(int userId) {
		this.userId = userId;
	}

	public int getBillId() {
		return billId;
	}

	public void setBillId(int billId) {
		this.billId = billId;
	}

	public double getAmount() {
		return amount;
	}

	public void setAmount(double amount) {
		this.amount = amount;
	}

	public Date getPaymentDate() {
		return paymentDate;
	}

	public void setPaymentDate(Date paymentDate) {
		this.paymentDate = paymentDate;
	}
    
}
