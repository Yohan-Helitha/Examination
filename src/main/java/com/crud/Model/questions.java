package com.crud.Model;

public class questions {
	private int q_num;
	private String q_banknum;
	private String question;
	
	public questions() {
		super();
		this.q_num = 0;
		this.q_banknum = "";
		this.question = "";
	}
	
	public questions(int q_num, String q_banknum, String question) {
		super();
		this.q_num = q_num;
		this.q_banknum = q_banknum;
		this.question = question;
	}

	public int getQ_num() {
		return q_num;
	}

	public void setQ_num(int q_num) {
		this.q_num = q_num;
	}

	public String getQ_banknum() {
		return q_banknum;
	}

	public void setQ_banknum(String q_banknum) {
		this.q_banknum = q_banknum;
	}

	public String getQuestion() {
		return question;
	}

	public void setQuestion(String question) {
		this.question = question;
	}
	
	
}
