package com.crud.Model;

public class Person {

	private int id;
	private String fname;
	private String lname;
	private String email;
	private String phone;
	private String pwd;
	private String degree;
	
	public Person() {
		this.id = 0;
		this.fname = "";
		this.lname = "";
		this.email = "";
		this.phone = "";
		this.pwd = "";
		this.degree = "";
	}
	
	public Person(String fname, String lname, String email, String phone, String pwd, String deg) {
		this.fname = fname;
		this.lname = lname;
		this.email = email;
		this.phone = phone;
		this.pwd = pwd;
		this.degree = deg;
	}

	public int getId() {
		return id;
	}

	public String getFname() {
		return fname;
	}

	public String getLname() {
		return lname;
	}

	public String getEmail() {
		return email;
	}

	public String getPhone() {
		return phone;
	}

	public String getPwd() {
		return pwd;
	}

	public String getDegree() {
		return degree;
	}

	public void setDegree(String degree) {
		this.degree = degree;
	}

	public void setId(int id) {
		this.id = id;
	}

	public void setFname(String fname) {
		this.fname = fname;
	}

	public void setLname(String lname) {
		this.lname = lname;
	}

	public void setEmail(String email) {
		this.email = email;
	}

	public void setPhone(String phone) {
		this.phone = phone;
	}

	public void setPwd(String pwd) {
		this.pwd = pwd;
	}
	
	
	
	
	
}
