package com.crud.Model;

public class Teacher_Module {
	private String username;
	private String module;
	private String q_banknum;
	
	public Teacher_Module() {
		
	}
	
	public Teacher_Module(String q_banknum, String username, String module) {
		super();
	
		this.username = username;
		this.module = module;
		this.q_banknum = q_banknum;
	}

	public String getUsername() {
		return username;
	}

	public void setUsername(String username) {
		this.username = username;
	}

	public String getModule() {
		return module;
	}

	public void setModule(String module) {
		this.module = module;
	}

	public String getQ_banknum() {
		return q_banknum;
	}

	public void setQ_banknum(String q_banknum) {
		this.q_banknum = q_banknum;
	}
	
	
}
