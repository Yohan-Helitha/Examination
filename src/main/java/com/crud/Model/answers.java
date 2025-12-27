package com.crud.Model;

public class answers {
	private int ans_id;
	private int q_num;
	private String q_banknum;
	private String answer;
	private String type;
	
	public answers() {
		super();
		this.ans_id = 0;
		this.q_num = 0;
		this.q_banknum = "";
		this.answer = "";
		this.type = "";
	}
	
	public answers(int ans_id,int q_num, String q_banknum, String answer, String type) {
		super();
		this.ans_id = ans_id;
		this.q_num = q_num;
		this.q_banknum = q_banknum;
		this.answer = answer;
		this.type = type;
	}

	
	public int getAns_id() {
		return ans_id;
	}


	public void setAns_id(int ans_id) {
		this.ans_id = ans_id;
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


	public String getAnswer() {
		return answer;
	}


	public void setAnswer(String answer) {
		this.answer = answer;
	}


	public String getType() {
		return type;
	}


	public void setType(String type) {
		this.type = type;
	}

	public boolean isCorrect() {
        return "c".equals(type);
    }
}
