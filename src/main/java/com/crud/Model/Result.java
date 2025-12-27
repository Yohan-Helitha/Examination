package com.crud.Model;

public class Result {

	private int resultId;
    private String studentId;
    private String examId;
    private String module;
    private String startTime;
    private int totalQuestions;
    private int correctAnswers;
    private double marks;
    
    public Result() {
    	
    }
    
	public Result(String studentId, String examId, String module, String startTime, int totalQuestions,
			int correctAnswers) {
		super();
		this.studentId = studentId;
		this.examId = examId;
		this.module = module;
		this.startTime = startTime;
		this.totalQuestions = totalQuestions;
		this.correctAnswers = correctAnswers;
	}

	public int getResultId() {
		return resultId;
	}

	public String getStudentId() {
		return studentId;
	}

	public String getExamId() {
		return examId;
	}

	public String getModule() {
		return module;
	}

	public String getStartTime() {
		return startTime;
	}

	public int getTotalQuestions() {
		return totalQuestions;
	}

	public int getCorrectAnswers() {
		return correctAnswers;
	}

	public void setResultId(int resultId) {
		this.resultId = resultId;
	}

	public void setStudentId(String studentId) {
		this.studentId = studentId;
	}

	public void setExamId(String examId) {
		this.examId = examId;
	}

	public void setModule(String module) {
		this.module = module;
	}

	public void setStartTime(String startTime) {
		this.startTime = startTime;
	}

	public void setTotalQuestions(int totalQuestions) {
		this.totalQuestions = totalQuestions;
	}

	public void setCorrectAnswers(int correctAnswers) {
		this.correctAnswers = correctAnswers;
	}

	public double getMarks() {
		return marks;
	}

	public void setMarks(double marks) {
	
		this.marks = marks;
	}
	
	
	
}
