package com.crud.Model;

public class Concern {
	
	private int id;
	private String name;
	private String email;
	private String quizname;
	private String module;
	private String date;
	private String reason;
	private String temail;
	private int stId;
	
	//overloaded constructor
	public Concern(String name, String email, String quizname, String module, String date, String reason, String temail) {
		
		this.name = name;
		this.email = email;
		this.quizname = quizname;
		this.module = module;
		this.date = date;
		this.reason = reason;
		this.temail = temail;
	}
	
	//default constructor
	public Concern() {
		
		id=0;
		name="";
		email="";
		quizname="";
		module="";
		date="";
		reason="";
		temail = "";
		stId=0;
	}

	public String getTemail() {
		return temail;
	}

	public void setTemail(String temail) {
		this.temail = temail;
	}

	public int getStId() {
		return stId;
	}

	public void setStId(int stId) {
		this.stId = stId;
	}

	// create the getters and setters
	public int getId() {
		return id;
	}

	public void setId(int id) {
		this.id = id;
	}

	public String getName() {
		return name;
	}

	public void setName(String name) {
		this.name = name;
	}

	public String getEmail() {
		return email;
	}

	public void setEmail(String email) {
		this.email = email;
	}

	public String getQuizname() {
		return quizname;
	}

	public void setQuizname(String quizname) {
		this.quizname = quizname;
	}

	public String getModule() {
		return module;
	}

	public void setModule(String module) {
		this.module = module;
	}

	public String getDate() {
		return date;
	}

	public void setDate(String date) {
		this.date = date;
	}

	public String getReason() {
		return reason;
	}

	public void setReason(String reason) {
		this.reason = reason;
	}
	
	
	
}
