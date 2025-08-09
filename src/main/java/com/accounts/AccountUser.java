package com.accounts;

public class AccountUser {

	private int accNo;
	private String name;
	private String nic;
	private double balance;
	private String accType;
	
	public AccountUser(int accNo, String name, String nic, double balance, String accType) {
	    this.accNo = accNo;
	    this.name = name;
	    this.nic = nic;
	    this.balance = balance;
	    this.accType = accType;
	}
	
	public int getAccNo() {
		return accNo; 
	}
	public String getName() { 
		return name; 
	}
	public String getNic() {
		return nic; 
	}
	public double getBalance() {
		return balance; 
	}
	public String getAccType() {
		return accType;
	}
}
