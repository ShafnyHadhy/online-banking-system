package com.accounts;

public class Account {

	private int accno;
	private String nic;
	private String type;
	private double balance;
	
	public Account() {
		this.accno = 0;
		this.nic = "";
		this.type = "";
		this.balance = 0.0;
	}
	
	public Account(int accno, String nic, String type, double balance) {
		this.accno = accno;
		this.nic = nic;
		this.type = type;
		this.balance = balance;
	}

	public int getAccno() {
		return accno;
	}

	public String getNic() {
		return nic;
	}

	public String getType() {
		return type;
	}

	public double getBalance() {
		return balance;
	}

}
