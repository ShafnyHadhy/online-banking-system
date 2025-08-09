package com.offers;

import java.sql.Date;

public class Offers {

	private int id;
	private String title;
	private String description;
	private Date startDate;
	private Date endDate;
	
	public Offers(int id, String title, String description, Date startDate, Date endDate) {
		this.id = id;
		this.title = title;
		this.description = description;
		this.startDate = startDate;
		this.endDate = endDate;
	}

	public int getId() {
		return id;
	}

	public String getTitle() {
		return title;
	}

	public String getDescription() {
		return description;
	}

	public Date getStartDate() {
		return startDate;
	}

	public Date getEndDate() {
		return endDate;
	}
}
