package com.crud.Model;

public class Teacher extends Person {

	private String uni;
	private String post;
	private int exp;
	
	public Teacher() {
		super();
	}
	
	public Teacher(String fname, String lname, String email, String phone, String pwd, String deg, String uni, String post, int exp) {
		super(fname, lname, email, phone, pwd, deg);
		this.uni = uni;
		this.post = post;
		this.exp = exp;
		
	}

	public String getUni() {
		return uni;
	}

	public String getPost() {
		return post;
	}

	public int getExp() {
		return exp;
	}

	public void setUni(String uni) {
		this.uni = uni;
	}

	public void setPost(String post) {
		this.post = post;
	}

	public void setExp(int exp) {
		this.exp = exp;
	}
	
	
	
	
	
	
}
