package com.crud.Model;

public class Annou_model {
	
	private int id;
	private String annou_title;
	private String date;
	private String target_audience;
	private String details;
	private String tid;
	
	public Annou_model(int id, String annou_title, String date, String target_audience, String details, String tid) {
		super();
		this.id = id;
		this.annou_title = annou_title;
		this.date = date;
		this.target_audience = target_audience;
		this.details = details;
		this.tid = tid;
	}
	
	public String getTid() {
		return tid;
	}

	public void setTid(String tid) {
		this.tid = tid;
	}

	public int getId() {
		return id;
	}

	public void setId(int id) {
		this.id = id;
	}

	public String getAnnou_title() {
		return annou_title;
	}

	public void setAnnou_title(String annou_titlename) {
		this.annou_title = annou_titlename;
	}

	public String getDate() {
		return date;
	}

	public void setDate(String date) {
		this.date = date;
	}

	public String getTarget_audience() {
		return target_audience;
	}

	public void setTarget_audience(String target_audience) {
		this.target_audience = target_audience;
	}

	public String getDetails() {
		return details;
	}

	public void setDetails(String details) {
		this.details = details;
	}
	
}
