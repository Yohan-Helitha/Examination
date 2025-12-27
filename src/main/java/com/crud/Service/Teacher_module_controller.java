package com.crud.Service;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import com.crud.Model.Teacher_Module;
import com.crud.Model.answers;
import com.crud.Model.questions;
import com.crud.util.DBConnection;

public class Teacher_module_controller {
	
	//connect DB
	private static boolean isSuccess;
	private static Connection con = null;
	private static Statement stmt = null;
	private static ResultSet rs = null;
	
	//To create data bank for module
	public static boolean InsertData(String q_banknum, String username, String module) {
		
		boolean isSuccess = false;
		
		try {
			//DB Connection CAll
			con = DBConnection.getConnection();
			stmt = con.createStatement();
			
			//Query
			String sql = "insert into user_qbank_module(q_banknum, username, module) values ('"+q_banknum+"', '"+username+"', '"+module+"')";
			
			int rs = stmt.executeUpdate(sql);
			
			if(rs > 0) {
				isSuccess = true;
			}
			else {
				isSuccess = false;
			}
			
		}
		catch(Exception e) {
			e.printStackTrace();
		}
		return isSuccess;
	}
	
	
	//To Display Questionbank module
	public static List<Teacher_Module> getByid (String Username){
		
		
		ArrayList <Teacher_Module> qbank = new ArrayList<>();
		
		try {
			con = DBConnection.getConnection();
			stmt = con.createStatement();
			
			String sql = "select * from user_qbank_module where username='"+Username+"'";
			
			rs = stmt.executeQuery(sql);
			
			while(rs.next()) {
				String q_banknum = rs.getString(1);
				String username = rs.getString(2);
				String module = rs.getString(3);
				
				Teacher_Module TM = new Teacher_Module(q_banknum, username, module);
				qbank.add(TM);
			}
			
		}
		catch(Exception e) {
			e.printStackTrace();
		}
		
		return qbank;
	}
	
	
	//For delete module question bank
	public static boolean deleteModule(String Username, String bid) {
		
		try {
			con = DBConnection.getConnection();
			stmt = con.createStatement();
			
			String sql = "delete from user_qbank_module where username = '"+Username+"' AND q_banknum = '"+bid+"'";
			
			int rs = stmt.executeUpdate(sql);
		}
		catch(Exception e) {
			e.printStackTrace();
		}
		
		return isSuccess;
	}
	
	//Retrieve questions
	public static List<questions> getAllQuestions(String bid){
		
		ArrayList <questions> qs = new ArrayList<>();

		try {
			con = DBConnection.getConnection();
			stmt = con.createStatement();
			
			String sql = "select * from questions where q_banknum = '"+bid+"'";
			
			rs = stmt.executeQuery(sql);
			
			while(rs.next()) {
				int q_num = rs.getInt(1);
				String q_banknum = rs.getString(2);
				String question = rs.getString(3);
				
				questions q = new questions(q_num, q_banknum, question);
				qs.add(q);
			}
			
		}
		catch(Exception e) {
			e.printStackTrace();
		}
		
		return qs;
	}
	
	//To view a question
	public static List<answers> getAnswers(int q_num){
		
		ArrayList <answers> qbankAns = new ArrayList<>();
		
		try {
			con = DBConnection.getConnection();
			stmt = con.createStatement();
			
			String sql = "select * from q_ans where q_num = '"+q_num+"'";
			
			rs = stmt.executeQuery(sql);
			
			while(rs.next()) {
				int q_number = q_num;
				int ans_id = rs.getInt("ans_id");
				String q_banknum = rs.getString("q_banknum");
				String ans = rs.getString("ans");
				String type = rs.getString("type");
				
				answers answer = new answers(ans_id, q_number, q_banknum, ans, type);
				
				qbankAns.add(answer);
			}
			
		}
		catch(Exception e) {
			e.printStackTrace();
		}
		
		return qbankAns;
	}
	
	//Delete Question
	public static boolean deleteQuestion(int q_id) {
		try {
			con = DBConnection.getConnection();
			stmt = con.createStatement();

			String sql = "delete from questions where q_num = '"+q_id+"'";
			
			int rs = stmt.executeUpdate(sql);
		}
		catch(Exception e) {
			e.printStackTrace();
		}
		
		return isSuccess;
	}
	
	//To insert question
		public static int InsertQuestion(String q_banknum, String question) {
		    Connection con = null;
		    PreparedStatement stmt = null;
		    ResultSet rs = null;
		    int generatedId = -1;
		    
		    try {
		        con = DBConnection.getConnection();
		        String sql = "INSERT INTO questions(q_banknum, question) VALUES (?, ?)";
		        
		        stmt = con.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS);
		        stmt.setString(1, q_banknum);
		        stmt.setString(2, question);
		        
		        int affectedRows = stmt.executeUpdate();
		        
		        if (affectedRows > 0) {
		            // Get the generated keys
		            rs = stmt.getGeneratedKeys();
		            if (rs.next()) {
		                generatedId = rs.getInt(1);
		            }
		        }
		    } catch(Exception e) {
		        e.printStackTrace();
		    } finally {
		        try { if(rs != null) rs.close(); } catch(Exception e) {}
		        try { if(stmt != null) stmt.close(); } catch(Exception e) {}
		        try { if(con != null) con.close(); } catch(Exception e) {}
		    }
		    return generatedId;
		}
		
		//To insert answers
		public static boolean InsertAnswers(int q_num, String q_banknum, String answer, String type) {
		    Connection con = null;
		    PreparedStatement stmt = null;
		    boolean isSuccess = false;
		    
		    try {
		        con = DBConnection.getConnection();
		        
		        
		        String sql = "INSERT INTO q_ans(q_num, q_banknum, ans, type) VALUES (?, ?, ?, ?)";
		        stmt = con.prepareStatement(sql);
		        
		        
		        stmt.setInt(1, q_num);         
		        stmt.setString(2, q_banknum);   
		        stmt.setString(3, answer);      
		        stmt.setString(4, type);        
		        
		        int affectedRows = stmt.executeUpdate();
		        isSuccess = affectedRows > 0;
		        
		    } catch(Exception e) {
		        e.printStackTrace();
		    } finally {
		       
		        try { if(stmt != null) stmt.close(); } catch(Exception e) {}
		        try { if(con != null) con.close(); } catch(Exception e) {}
		    }
		    return isSuccess;
		}
	
		//Update question
		
		public static boolean updateQuestion(int q_num, String q_banknum, String question, String ans[], String type[], int ans_ids[]) {
			try {
				con = DBConnection.getConnection();
				stmt = con.createStatement();
			
				String sql1 = "update questions set question = '"+question+"'"+ "where q_num = '"+q_num+"'";
				
				int rs1 = stmt.executeUpdate(sql1);
				
				for(int i =0; i < 4; i++) {
					String sql2 = "UPDATE q_ans SET ans = '"+ans[i]+"', type = '"+type[i]+"' "+ " WHERE q_num = '"+q_num+"' AND ans_id = '"+ans_ids[i]+"'";
					
					int rs2 = stmt.executeUpdate(sql2);
					
					if(rs1 > 0) {
						if(rs2 > 0) {
							isSuccess = true;
						}
					}
					else {
						isSuccess = false;
					}
				}
			}
			catch(Exception e) {
				e.printStackTrace();
			}
			return isSuccess;
		}
		
		
		public static questions getQuestion(int q_num) {
		questions question = null;
	    try (Connection con = DBConnection.getConnection();
	         PreparedStatement stmt = con.prepareStatement(
	             "SELECT * FROM questions WHERE q_num = ?")) {
	        
	        stmt.setInt(1, q_num);
	        ResultSet rs = stmt.executeQuery();
	        
	        if (rs.next()) {
	        	question = new questions();
	            question.setQ_num(rs.getInt("q_num"));
	            question.setQ_banknum(rs.getString("q_banknum"));
	            question.setQuestion(rs.getString("question"));
	        }
	    } catch (Exception e) {
	        e.printStackTrace();
	    }
	    return question;
	}

	// Get answers for a question
	public static List<answers> getAnswersForQuestion(int q_num) {
	    List<answers> answers = new ArrayList<>();
	    try (Connection con = DBConnection.getConnection();
	         PreparedStatement stmt = con.prepareStatement(
	             "SELECT * FROM q_ans WHERE q_num = ? ORDER BY ans_id")) {
	        
	        stmt.setInt(1, q_num);
	        ResultSet rs = stmt.executeQuery();
	        
	        while (rs.next()) {
	            answers answer =  new answers();
	            answer.setAns_id(rs.getInt("ans_id"));
	            answer.setAnswer(rs.getString("ans"));
	            answer.setType(rs.getString("type"));
	            answers.add(answer);
	        }
	    } catch (Exception e) {
	        e.printStackTrace();
	    }
	    return answers;
	}
}
