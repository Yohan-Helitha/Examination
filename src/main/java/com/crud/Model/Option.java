package com.crud.Model;

public class Option {

	private int ansId;
    private String text;
    private String type; // 'c' for correct, 'w' for wrong

    public Option(int ansId, String text, String type) {
        this.ansId = ansId;
        this.text = text;
        this.type = type;
    }

    public int getAnsId() { return ansId; }
    public String getText() { return text; }
    public String getType() { return type; }
	
}
