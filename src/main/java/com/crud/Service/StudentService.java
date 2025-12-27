package com.crud.Service;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.crud.Model.Student;
import com.crud.util.DBConnection;

public class StudentService {

	public static boolean insertStudent(Student st) {
		
		boolean isSuccess = false;
		
		try {
			
			Connection con = DBConnection.getConnection();
			
			String sql = "INSERT INTO student (fname,lname,email,phone,password,deg,bday) values (?,?,?,?,?,?,?)";
			PreparedStatement stmt = con.prepareStatement(sql);
			
			stmt.setString(1, st.getFname());
			stmt.setString(2, st.getLname());
			stmt.setString(3, st.getEmail());
			stmt.setString(4, st.getPhone());
			stmt.setString(5, st.getPwd());
			stmt.setString(6, st.getDegree());
			stmt.setString(7, st.getBday());
			
			int rows = stmt.executeUpdate();
			
			if(rows > 0) {
				isSuccess = true;
			}
			
		}catch(Exception e) {
			
			e.printStackTrace();
			
		}
		
		
		return isSuccess;
		
	}
	
	public static Student validateStudent(String email, String pwd) {
		
		Student st = null;
		
		try {
			
			Connection con = DBConnection.getConnection();
			
			String sql = "SELECT * FROM student WHERE email =? and password =?";
			PreparedStatement stmt = con.prepareStatement(sql);
			
			stmt.setString(1, email);
	        stmt.setString(2, pwd);
	        
	        ResultSet rs = stmt.executeQuery();
	        
	        if (rs.next()) {
	            st = new Student(
	                rs.getString("fname"),
	                rs.getString("lname"),
	                rs.getString("email"),
	                rs.getString("phone"),
	                rs.getString("password"),
	                rs.getString("deg"),
	                rs.getString("bday")
	            );
	            st.setId(rs.getInt("id"));
	        }
			
		}catch(Exception e) {
			e.printStackTrace();
		}
		
		return st;
		
	}
	
}
