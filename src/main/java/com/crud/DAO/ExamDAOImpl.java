package com.crud.DAO;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.crud.Model.Exam;
import com.crud.util.DBConnection;

public class ExamDAOImpl implements IExamDAO {
	
	@Override
	public boolean createExam(Exam exam) {
		
		boolean isSuccess = false;
		
		try {
			
			Connection con = DBConnection.getConnection();
			
			String sql = "INSERT INTO exam (module_code, module, start_time, end_time, pwd, ins, tid, navigation, qbank) values (?,?,?,?,?,?,?,?,?)";
			PreparedStatement stmt = con.prepareStatement(sql);
			
			stmt.setString(1, exam.getCode());
            stmt.setString(2, exam.getName());
            stmt.setString(3, exam.getStime());
            stmt.setString(4, exam.getEtime());
            stmt.setString(5, exam.getPwd());
            stmt.setString(6, exam.getIns());
            stmt.setInt(7, exam.getTid());
            stmt.setString(8, exam.isNavigation());
            stmt.setString(9, exam.getQubankId());
            
            int rows = stmt.executeUpdate();
            
            if(rows > 0) {
            	isSuccess = true;
            }
			
		}catch(Exception e) {
			e.printStackTrace();
		}
		
		return isSuccess;
		
	}
	
	@Override
	public List<Exam> getAllExam(int tid){
		
		List<Exam> em = new ArrayList<>();
		
		try {
			Connection con = DBConnection.getConnection();
			
			String sql = "SELECT * FROM exam WHERE tid=?";
			PreparedStatement stmt = con.prepareStatement(sql);
			stmt.setInt(1, tid);
			
			ResultSet rs = stmt.executeQuery();
			
			while(rs.next()) {
				
				Exam exam = new Exam();
				
				exam.setId(rs.getInt(1));
				exam.setCode(rs.getString(2));
				exam.setName(rs.getString(3));
				exam.setStime(rs.getString(4));
				exam.setEtime(rs.getString(5));
				exam.setPwd(rs.getString(6));
				exam.setIns(rs.getString(7));
				exam.setStatus(rs.getString(8));
				exam.setNavigation(rs.getString(10));
				em.add(exam);
				
			}
			
		}
		catch(Exception e) {
			e.printStackTrace();
		}
		
		return em;
		
	}
	
	@Override
	public boolean updateExam(Exam exam) {
		
		boolean isSuccess = false;
		
		try {
			
			Connection con = DBConnection.getConnection();
			
			String sql = "UPDATE exam SET module_code=?, module=?, start_time=?, end_time=?, pwd=?, ins=?, navigation=?, qbank=? WHERE id=? ";
			PreparedStatement stmt = con.prepareStatement(sql);
			
			stmt.setString(1, exam.getCode());
            stmt.setString(2, exam.getName());
            stmt.setString(3, exam.getStime());
            stmt.setString(4, exam.getEtime());
            stmt.setString(5, exam.getPwd());
            stmt.setString(6, exam.getIns());
            stmt.setString(7, exam.isNavigation());
            stmt.setString(8, exam.getQubankId());
            stmt.setInt(9, exam.getId());
            
            
            int rows = stmt.executeUpdate();
            
            if(rows > 0) {
            	isSuccess = true;
            }
			
		}catch(Exception e) {
			e.printStackTrace();
		}
		
		return isSuccess;
		
	}
	
	@Override
	public boolean deleteExam(int id) {
		
		boolean isSuccess = false;
		
		try {
			
			Connection con = DBConnection.getConnection();
			
			String sql = "DELETE FROM exam WHERE id=?";
			PreparedStatement stmt = con.prepareStatement(sql);
			stmt.setInt(1, id);
			
			int rows = stmt.executeUpdate();
			
			if(rows > 0) {
				isSuccess = true;
			}
			
		}catch(Exception e) {
			e.printStackTrace();
		}
		
		
		return isSuccess;
		
	}
	
	@Override
	public boolean updateStatus (int id, String status)  {
		
		boolean isSuccess = false;
		
		try {
			
			Connection con = DBConnection.getConnection();
			
			String sql = "UPDATE exam SET status =? WHERE id =?";
			
			PreparedStatement stmt = con.prepareStatement(sql);
			stmt.setString(1, status);
			stmt.setInt(2, id);
			
			int rows = stmt.executeUpdate();
			
			if(rows > 0) {
				
				isSuccess = true;
			}
			
		}catch(Exception e) {
			e.printStackTrace();
		}
		
		return isSuccess;
		
	}
	
	@Override
	public Exam getExam(int id, String code) {
	    Connection conn = DBConnection.getConnection();
	    String sql = "SELECT * FROM exam WHERE id = ? AND module_code = ? AND status = 'Start'";

	    try {
	        PreparedStatement stmt = conn.prepareStatement(sql);
	        stmt.setInt(1, id);
	        stmt.setString(2, code);

	        ResultSet rs = stmt.executeQuery();

	        if (rs.next()) {
	            Exam exam = new Exam(
	                rs.getString("module_code"),
	                rs.getString("module"),
	                rs.getString("start_time"),
	                rs.getString("end_time"),
	                rs.getString("pwd"),
	                rs.getString("ins")
	            );
	            exam.setId(rs.getInt("id"));
	            exam.setStatus(rs.getString("status"));
	            exam.setNavigation(rs.getString("navigation"));
	            exam.setQubankId(rs.getString("qbank"));
	            return exam;
	        }

	    } catch (Exception e) {
	        e.printStackTrace();
	    }

	    return null;
	}

	
	


}
