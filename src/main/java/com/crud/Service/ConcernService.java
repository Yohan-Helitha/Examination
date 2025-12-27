package com.crud.Service;
import java.util.List;

import com.crud.Model.*;
import com.crud.DAO.*;


public class ConcernService {
	
	private static IConcernDAO dao = new IConcernDAOImpl();
	

	  public static boolean isNumeric(String str)  {
		  return dao.isNumeric(str);
	  }
	 
	
	public static boolean createConcern(Concern concern) {
		
		return dao.createConcern(concern);
	}
	//read part
	public static List<Concern> getAllConcern(int id) {
	    
		return dao.getAllConcern(id);
		
	}
	//update part
	public static boolean UpdateConcern(Concern concern){
		
		return dao.UpdateConcern(concern);
		
	}	
		//delete part
		
		public static boolean DeleteConcern(int id) {
			
			return dao.DeleteConcern(id);
	}
		
	public static List<Concern> getAllConcern(String temail){
		return dao.getAllConcern(temail);
	}
	
	//check the duplicate concern using email and quiz name
	
	public static boolean isDuplicateConcern(String email, String quizname) {
		
		return dao.isDuplicateConcern(email, quizname);
	}
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	

	
}
