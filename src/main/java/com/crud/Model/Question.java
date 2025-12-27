package com.crud.Model;

import java.util.List;

public class Question {
	
	private int qNum;
    private String questionText;
    private List<Option> options;

    public Question(int qNum, String questionText, List<Option> options) {
        this.qNum = qNum;
        this.questionText = questionText;
        this.options = options;
    }

    public int getQNum() { return qNum; }
    public String getQuestionText() { return questionText; }
    public List<Option> getOptions() { return options; }

}
