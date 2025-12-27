package com.crud.DAO;

import java.util.List;
import java.util.Map;

import com.crud.Model.Result;

public interface ResultService {

	int calculateCorrectAnswers(String examId, Map<Integer, Integer> studentAnswers);
	boolean saveResult(Result result);
	public List<Result> getResultsByStudentId(int studentId);
	
}
