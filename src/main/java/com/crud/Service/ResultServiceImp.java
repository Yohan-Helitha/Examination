package com.crud.Service;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import com.crud.DAO.ResultService;
import com.crud.Model.Result;
import com.crud.util.DBConnection;

public class ResultServiceImp implements ResultService {

	@Override
	public boolean saveResult(Result result) {

        try {
        	
        	Connection conn = DBConnection.getConnection();
        	
        	String qs = "Select module, start_time from exam where id=?";
        	PreparedStatement ps = conn.prepareStatement(qs);
        	
        	ps.setInt(1, Integer.parseInt(result.getExamId()));
        	
        	ResultSet rs = ps.executeQuery();
        	
        	if(rs.next()) {
        		String module = rs.getString("module");
        		String start_time = rs.getString("start_time");
        		
        		result.setModule(module);
        		result.setStartTime(start_time);
        	}
        	
        	
        	String sql = "INSERT INTO exam_results (student_id, exam_id, module, start_time, total_questions, correct_answers, submitted_at) " +
                    "VALUES (?, ?, ?, ?, ?, ?, NOW())";
            PreparedStatement stmt = conn.prepareStatement(sql);
            
            

            stmt.setString(1, result.getStudentId());
            stmt.setString(2, result.getExamId());
            stmt.setString(3, result.getModule());
            stmt.setString(4, result.getStartTime());
            stmt.setInt(5, result.getTotalQuestions());
            stmt.setInt(6, result.getCorrectAnswers());

            return stmt.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
	
	@Override
	 public int calculateCorrectAnswers(String examId, Map<Integer, Integer> studentAnswers) {
	        int correctCount = 0;

	        Connection conn = null;
	        PreparedStatement ps = null;
	        ResultSet rs = null;
	        String qbank = "";

	        try {
	            conn = DBConnection.getConnection();
	            
	            String qs = "Select qbank from exam where id=?";
	            ps = conn.prepareStatement(qs);
	            ps.setInt(1, Integer.parseInt(examId));
	            
	            rs = ps.executeQuery();
	            
	            if(rs.next()) {
	            	qbank = rs.getString("qbank"); 
	            }
	            
	            String sql = "SELECT ans_id FROM q_ans WHERE q_banknum = ? AND type = 'c'";
	            ps = conn.prepareStatement(sql);
	            ps.setString(1, qbank);
	            rs = ps.executeQuery();

	            // Store correct answers in memory for fast lookup
	            // key: q_num, value: correct ans_id
	            Map<Integer, Integer> correctAnswersMap = new HashMap<>();
	            while (rs.next()) {
	                int correctAnsId = rs.getInt("ans_id");
	                correctAnswersMap.put(correctAnsId, correctAnsId);
	            }

	            for (Map.Entry<Integer, Integer> entry : studentAnswers.entrySet()) {
	                int studentAnsId = entry.getValue();
	                if (correctAnswersMap.containsKey(studentAnsId)) {
	                    correctCount++;
	                }
	            }

	        } catch (Exception e) {
	            e.printStackTrace();
	        }

	        return correctCount;
	    }
	
	@Override
	public List<Result> getResultsByStudentId(int studentId) {
        List<Result> results = new ArrayList<>();
        double percentage = 0.0;

        try (Connection conn = DBConnection.getConnection()) {
            String sql = "SELECT module, start_time, submitted_at, total_questions, correct_answers FROM exam_results WHERE student_id = ?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, studentId);

            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
            	Result er = new Result();
                er.setModule(rs.getString("module"));
                er.setStartTime(rs.getString("start_time"));
                er.setTotalQuestions(rs.getInt("total_questions"));
                int total = rs.getInt("total_questions");
                int correct = rs.getInt("correct_answers");
                
                if(total > 0) {
                	
                	percentage = ((double)correct / total) * 100.0;
                	
                }
                
                
                er.setMarks(percentage);
                
                System.out.println(""+total);
                System.out.println(""+correct);
                System.out.println(""+er.getMarks());
                System.out.println("er.getMarks() = " + er.getMarks());
                results.add(er);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return results;
    }
	
}
