package com.crud.DAO;

import java.util.List;

import com.crud.Model.Exam;

public interface IExamDAO {
	
	boolean createExam(Exam exam);
	List<Exam> getAllExam(int tid);
	boolean updateExam(Exam exam);
	boolean deleteExam(int id);
	boolean updateStatus (int id, String status);
	Exam getExam(int id, String code);

}
