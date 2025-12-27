package com.crud.Service;
import java.util.ArrayList;


import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.Date;
import java.util.List;

import com.crud.Model.Annou_model;
import com.crud.util.DBConnection;

public class annou_controller {
	
	//Connect DB
	private static boolean isSuccess;
	private static Connection con = null;
	private static Statement stmt = null;
	private static ResultSet rs = null;

	//Insert data function 
	public static boolean insertdata (String annou_title, String date, String target_audience, String details, String tid) {
		
		boolean isSuccess = false;
		try {
			//DB connection call
			con = DBConnection.getConnection();
			stmt = con.createStatement();
			
			//SQL query
			String sql = "Insert into annou values(0, '"+annou_title+"', '"+date+"','"+target_audience+"','"+details+"', '"+tid+"')";
			int rs = stmt.executeUpdate(sql);
			if(rs > 0) {
				isSuccess = true;	
			}
			else {
				isSuccess = false;
			}
		}catch (Exception e) {
			e.printStackTrace();
		}
		
		return isSuccess;
	}
	
	//GetById
	public static List<Annou_model> getById (String Id){
		
		ArrayList <Annou_model> annou = new ArrayList<>();
		
		try {
			//DBConnection
			con = DBConnection.getConnection();
			stmt = con.createStatement();
			
			//Query 
			String sql = "select * from annou where tid = '"+Id+"'";
			
			rs = stmt.executeQuery(sql);
			
			while(rs.next()) {
				int id = rs.getInt("id");
				String annou_title =rs.getString("annou_title");
				String date =rs.getString("date");
				String target_audience =rs.getString("target_audience");
				String details =rs.getString("details");
				String tid = rs.getString("tid");
				
				System.out.println("title : "+annou_title);//debugging
				
				Annou_model an = new Annou_model(id, annou_title, date, target_audience, details, tid);
				annou.add(an);
			}
		}
		catch(Exception e) {
			e.printStackTrace();
		}
		return annou;
	}
	
	//GetAll Data
	public static List<Annou_model> getAllannou(){
		
		ArrayList <Annou_model> annou_s = new ArrayList<>();
		
		try {
			//DBConnection
			con = DBConnection.getConnection();
			stmt = con.createStatement();
			
			//Query 
			String sql = "select * from annou";
			
			rs = stmt.executeQuery(sql);
			
			while(rs.next()) {
				int id = rs.getInt("id");
				String annou_title =rs.getString("annou_title");
				String date =rs.getString("date");
				String target_audience =rs.getString("target_audience");
				String details =rs.getString("details");
				String tid = rs.getString("tid");
				
				System.out.println(id);
				System.out.println("Get all title : "+annou_title);
				System.out.println(date);
				System.out.println(target_audience);
				System.out.println(details);
				
				Annou_model an = new Annou_model(id, annou_title, date, target_audience, details, tid);
				annou_s.add(an);
			}
		}
		catch(Exception e) {
			e.printStackTrace();
		}
		return annou_s;
		
	}
	//Update data
		public static boolean updatedata(int id, String annou_title, String date, String target_Audience, String details) {
			
			boolean isSuccess = false;
			
			try {
				//DBConnection
				con = DBConnection.getConnection();
				stmt = con.createStatement();
				
				//SQL Query
				String sql = "update annou set annou_title ='"+annou_title+"', date ='"+date+"', target_audience ='"+target_Audience+"',details ='"+details+"'"
						+ "where id ='"+id+"' ";
				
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

	
	
	//Delete data
	public static boolean deletedata(String id) {
		int convID = Integer.parseInt(id);
		
		try {
			//DBConnection
			con = DBConnection.getConnection();
			stmt = con.createStatement();
			String sql = "delete from annou where id ='"+convID+"'";
			int rs = stmt.executeUpdate(sql);
			
			if(rs > 0) {
				isSuccess = true;	
			}
			else {
				isSuccess = false;
			}
		}
		catch (Exception e) {
			e.printStackTrace();
		}
		return isSuccess;
	}
	
}
	
