package TransactionsPackage;

//Model class to represent a scheduled transaction record
public class ScheduledTransactionsModel {
	
	// Scheduled Transaction fields
	private int s_trans_id;
    private int user_id;
    private String s_from_account;
    private String s_to_account;
    private String s_bank;
    private double s_amount;
    private String date;
    private String time;
    
    // Constructor to initialize a scheduled transaction object
    public ScheduledTransactionsModel(int s_trans_id, int user_id, String s_from_account, String s_to_account, String s_bank, double s_amount, String date, String time) {
        
    	this.s_trans_id = s_trans_id;
        this.user_id = user_id;
        this.s_from_account = s_from_account;
        this.s_to_account = s_to_account;
        this.s_bank = s_bank;
        this.s_amount = s_amount;
        this.date = date;
        this.time = time;
    }

    // Getters and setters
	public int getS_trans_id() {
		return s_trans_id;
	}

	public void setS_trans_id(int s_trans_id) {
		this.s_trans_id = s_trans_id;
	}

	public int getUser_id() {
		return user_id;
	}

	public void setUser_id(int user_id) {
		this.user_id = user_id;
	}

	public String getS_from_account() {
		return s_from_account;
	}

	public void setS_from_account(String s_from_account) {
		this.s_from_account = s_from_account;
	}

	public String getS_to_account() {
		return s_to_account;
	}

	public void setS_to_account(String s_to_account) {
		this.s_to_account = s_to_account;
	}

	public String getS_bank() {
		return s_bank;
	}

	public void setS_bank(String s_bank) {
		this.s_bank = s_bank;
	}

	public double getS_amount() {
		return s_amount;
	}

	public void setS_amount(double s_amount) {
		this.s_amount = s_amount;
	}

	public String getDate() {
		return date;
	}

	public void setDate(String date) {
		this.date = date;
	}

	public String getTime() {
		return time;
	}

	public void setTime(String time) {
		this.time = time;
	}
    
    

}
