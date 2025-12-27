package com.crud.DAO;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.crud.Model.Concern;
import com.crud.util.DBConnection;

public class IConcernDAOImpl implements IConcernDAO {
	
	@Override
	public boolean isNumeric(String str) {
	    if (str == null) return false;
	    try {
	        Integer.parseInt(str);
	        return true;
	    } catch (NumberFormatException e) {
	        return false;
	    }
	}
	
	@Override
	public boolean createConcern(Concern concern) {
		
		boolean isSuccess = false;
		
		try {
			
			Connection con = DBConnection.getConnection();
			
			String sql = "insert into request(name, email, quizname, module, date, reason, 	stId, temail) values(?,?,?,?,?,?,?,?)";
			PreparedStatement stmt = con.prepareStatement(sql);
			
			stmt.setString(1, concern.getName());
			stmt.setString(2, concern.getEmail());
			stmt.setString(3, concern.getQuizname());
			stmt.setString(4, concern.getModule());
			stmt.setString(5, concern.getDate());
			stmt.setString(6, concern.getReason());
			stmt.setInt(7, concern.getStId());
			stmt.setString(8, concern.getTemail());
			
			int row = stmt.executeUpdate();
			
			if(row > 0) {
				
				isSuccess = true;
			}
			
		}catch(Exception e) {
			
			e.printStackTrace();

		}
		
		return isSuccess;
		
	}
	//read part
	@Override
	public List<Concern> getAllConcern(int id) {
	    List<Concern> concerns = new ArrayList<>();

	    try {
	        Connection con = DBConnection.getConnection();

	        String sql = "SELECT id, name, email, quizname, module, date, reason, temail FROM request where stId=?";
	        PreparedStatement stmt = con.prepareStatement(sql);
	        stmt.setInt(1, id);
	        
	        ResultSet rs = stmt.executeQuery();

	        while (rs.next()) {
	            Concern c = new Concern();
	            
	            c.setId(rs.getInt("id"));
	            c.setName(rs.getString("name"));
	            c.setEmail(rs.getString("email"));
	            c.setQuizname(rs.getString("quizname"));
	            c.setModule(rs.getString("module"));
	            c.setDate(rs.getString("date"));
	            c.setReason(rs.getString("reason"));
	            c.setTemail(rs.getString("temail"));

	            concerns.add(c);
	        }

	        rs.close();
	        stmt.close();
	        con.close();

	    } catch (Exception e) {
	        e.printStackTrace();
	    }

	    return concerns;
	}
	//update part
	@Override
	public boolean UpdateConcern(Concern concern){
		
		boolean isSuccess = false;
		
		try {
			
			Connection con = DBConnection.getConnection();
			
			String sql = "Update request set name=?, email=?, quizname=?, module=?, date=?, reason=?, temail=? where id =?";
			PreparedStatement stmt = con.prepareStatement(sql);
			
			stmt.setString(1, concern.getName());
			stmt.setString(2, concern.getEmail());
			stmt.setString(3, concern.getQuizname());
			stmt.setString(4, concern.getModule());
			stmt.setString(5, concern.getDate());
			stmt.setString(6, concern.getReason());
			stmt.setString(7, concern.getTemail());
			stmt.setInt(8, concern.getId());
			
			int rows = stmt.executeUpdate();
			
			if(rows > 0) {
				
				isSuccess = true;
				
			}
			
		}catch (Exception e) {
			
			e.printStackTrace();
		}
		
		return isSuccess;
		
	}	
		//delete part
	@Override
	public boolean DeleteConcern(int id) {
			
			boolean isSuccess = false;
			
			try {
				
				Connection con = DBConnection.getConnection();
				
				String sql = "delete from request where id=?";
				PreparedStatement stmt = con.prepareStatement(sql);
				
				stmt.setInt(1,id);
				
				int rows = stmt.executeUpdate();
				
				if(rows > 0) {
					
					isSuccess = true;
				}
				
				
			}catch(Exception e) {
				
				e.printStackTrace();
				
			}
			
		return isSuccess;
	}
	
	//get concern by teacher side.
	@Override
	
	public List<Concern> getAllConcern(String temail){
		
		List<Concern> concerns = new ArrayList<>();

	    try {
	        Connection con = DBConnection.getConnection();

	        String sql = "SELECT id, name, email, quizname, module, date, reason, temail FROM request where temail=?";
	        PreparedStatement stmt = con.prepareStatement(sql);
	        stmt.setString(1, temail);
	        
	        ResultSet rs = stmt.executeQuery();

	        while (rs.next()) {
	            Concern c = new Concern();
	            
	            c.setId(rs.getInt("id"));
	            c.setName(rs.getString("name"));
	            c.setEmail(rs.getString("email"));
	            c.setQuizname(rs.getString("quizname"));
	            c.setModule(rs.getString("module"));
	            c.setDate(rs.getString("date"));
	            c.setReason(rs.getString("reason"));
	            c.setTemail(rs.getString("temail"));

	            concerns.add(c);
	        }

	        rs.close();
	        stmt.close();
	        con.close();

	    } catch (Exception e) {
	        e.printStackTrace();
	    }

	    return concerns;
		
	}
	
	//check the duplicate concern using email and quiz name
    @Override
    
    public boolean isDuplicateConcern(String email, String quizname) {
    	
        boolean isDuplicate = false;
        
        try {
        	
            Connection con = DBConnection.getConnection();
            
            String sql = "SELECT COUNT(*) FROM request WHERE email=? AND quizname=?";
            PreparedStatement stmt = con.prepareStatement(sql);
            
            stmt.setString(1, email);
            stmt.setString(2, quizname);
            
            ResultSet rs = stmt.executeQuery();

            if(rs.next() && rs.getInt(1) > 0) {
            	
            	isDuplicate = true;
            	
            }

        } catch(Exception e) {
        	
            e.printStackTrace();
            
        }
        
        return isDuplicate;
    }

}
