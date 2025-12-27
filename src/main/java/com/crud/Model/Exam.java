package com.crud.Model;
//import java.sql.Time;

public class Exam {
	
	private int id;
	private int tid;
    private String code;
    private String name;
    private String stime;
    private String etime;
    private String pwd;
    private String ins;
    private String status;
    private String qubankId;
    private String navigation;

    public Exam() {
    	this.id = 0;
		this.code = "";
		this.name = "";
		this.stime = "";
		this.etime = "";
		this.pwd = "";
		this.ins = "";
		this.qubankId = "";
		this.navigation = "";
	}
    
    public Exam(String code, String name, String stime, String etime, String pwd, String ins) {
		this.code = code;
		this.name = name;
		this.stime = stime;
		this.etime = etime;
		this.pwd = pwd;
		this.ins = ins;
	}
    
    

	public String getQubankId() {
		return qubankId;
	}

	public String isNavigation() {
		return navigation;
	}

	public void setQubankId(String qubankId) {
		this.qubankId = qubankId;
	}

	public void setNavigation(String navigation) {
		this.navigation = navigation;
	}

	public String getStatus() {
		return status;
	}

	public void setStatus(String status) {
		this.status = status;
	}

	public int getTid() {
		return tid;
	}

	public void setTid(int tid) {
		this.tid = tid;
	}

	public String getCode() {
		return code;
	}

	public String getName() {
		return name;
	}

	public String getStime() {
		return stime;
	}

	public String getEtime() {
		return etime;
	}

	public String getPwd() {
		return pwd;
	}

	public String getIns() {
		return ins;
	}
	
	public int getId() {
		return id;
	}

	public void setId(int id) {
		this.id = id;
	}

	public void setCode(String code) {
		this.code = code;
	}

	public void setName(String name) {
		this.name = name;
	}

	public void setStime(String stime) {
		this.stime = stime;
	}

	public void setEtime(String etime) {
		this.etime = etime;
	}

	public void setPwd(String pwd) {
		this.pwd = pwd;
	}

	public void setIns(String ins) {
		this.ins = ins;
	}

    
    
}

