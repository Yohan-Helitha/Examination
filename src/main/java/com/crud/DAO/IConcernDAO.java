package com.crud.DAO;

import java.util.List;

import com.crud.Model.Concern;

public interface IConcernDAO {
	
	boolean isNumeric(String str);
	boolean createConcern(Concern concern);
	List<Concern> getAllConcern(int id);
	boolean UpdateConcern(Concern concern);
	boolean DeleteConcern(int id);
	List<Concern> getAllConcern(String temail);
	boolean isDuplicateConcern(String email, String quizname);
	
}
