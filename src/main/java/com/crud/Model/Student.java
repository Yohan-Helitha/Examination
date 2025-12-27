package com.crud.Model;

public class Student extends Person {

	private String bday;

	public Student() {
		super();
	}

	public Student(String fname, String lname, String email, String phone, String pwd, String deg, String bday) {
		super(fname, lname, email, phone, pwd, deg);
		this.bday = bday;
		
	}

	public String getBday() {
		return bday;
	}

	public void setBday(String bday) {
		this.bday = bday;
	}
	
}
