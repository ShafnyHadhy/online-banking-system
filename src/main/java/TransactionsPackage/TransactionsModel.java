package TransactionsPackage;

//Model class to represent a transaction record
public class TransactionsModel {
	
	// Transaction fields
	private int trans_id;
	private int user_id;
	private String from_account;
	private String to_account;
	private String bank;
	private double amount;
	
	// Constructor to initialize a transaction object
	public TransactionsModel(int trans_id, int user_id, String from_account, String to_account, String bank, double amount) {
		
		this.trans_id = trans_id;
		this.user_id = user_id;
		this.from_account = from_account;
		this.to_account = to_account;
		this.bank = bank;
		this.amount = amount;
	}

	// Getters and setters
	public int getTrans_id() {
		return trans_id;
	}

	public void setTrans_id(int trans_id) {
		this.trans_id = trans_id;
	}

	public int getUser_id() {
		return user_id;
	}

	public void setUser_id(int user_id) {
		this.user_id = user_id;
	}

	public String getFrom_account() {
		return from_account;
	}

	public void setFrom_account(String from_account) {
		this.from_account = from_account;
	}

	public String getTo_account() {
		return to_account;
	}

	public void setTo_account(String to_account) {
		this.to_account = to_account;
	}

	public String getBank() {
		return bank;
	}

	public void setBank(String bank) {
		this.bank = bank;
	}

	public double getAmount() {
		return amount;
	}

	public void setAmount(double amount) {
		this.amount = amount;
	}
	
	
	

}
