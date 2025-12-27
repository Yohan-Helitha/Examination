package com.crud.Service;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import com.crud.Model.Teacher;
import com.crud.util.DBConnection;

public class TeacherService {

	public static boolean insertTeacher(Teacher t) {
			
			boolean isSuccess = false;
			
			try {
				
				Connection con = DBConnection.getConnection();
				
				String sql = "INSERT INTO teacher (t_fname,t_lname,tmail,tphone,uni,tdeg,posi,exp,pwd) values (?,?,?,?,?,?,?,?,?)";
				PreparedStatement stmt = con.prepareStatement(sql);
				
				stmt.setString(1, t.getFname());
				stmt.setString(2, t.getLname());
				stmt.setString(3, t.getEmail());
				stmt.setString(4, t.getPhone());
				stmt.setString(5, t.getUni());
				stmt.setString(6, t.getDegree());
				stmt.setString(7, t.getPost());
				stmt.setInt(8, t.getExp());
				stmt.setString(9, t.getPwd());
				
				int rows = stmt.executeUpdate();
				
				if(rows > 0) {
					isSuccess = true;
				}
				
			}catch(Exception e) {
				
				e.printStackTrace();
				
			}
			
			
			return isSuccess; 
		
	}
	
	public static Teacher validateTeacher(String email, String pwd) {
		
		Teacher tc = null;
		
		try {
			
			Connection con = DBConnection.getConnection();
			
			String sql = "SELECT * FROM teacher WHERE tmail =? and pwd =?";
			PreparedStatement stmt = con.prepareStatement(sql);
			
			stmt.setString(1, email);
	        stmt.setString(2, pwd);
	        
	        ResultSet rs = stmt.executeQuery();
	        
	        if (rs.next()) {
	            tc = new Teacher(
	                rs.getString("t_fname"),
	                rs.getString("t_lname"),
	                rs.getString("tmail"),
	                rs.getString("tphone"),
	                rs.getString("pwd"),
	                rs.getString("tdeg"),
	                rs.getString("uni"),
	                rs.getString("posi"),
	                rs.getInt("exp")  
	            );
	            
	            tc.setId(rs.getInt("tid"));
	            
	        }

			
		}catch(Exception e) {
			e.printStackTrace();
		}
		
		return tc;
		
	}

}	