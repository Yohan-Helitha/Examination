package com.crud.Service;

import com.crud.DAO.ExamDAOImpl;
import com.crud.DAO.IExamDAO;
import com.crud.Model.Exam;
import java.util.List;

public class ExamInsert {

	private static IExamDAO dao = new ExamDAOImpl(); 
	
	public static boolean createExam(Exam exam) {
		
		return dao.createExam(exam);
		
	}
	
	public static List<Exam> getAllExam(int tid){
		
		return dao.getAllExam(tid);
	}
	
	
	public static boolean updateExam(Exam exam) {
		
		return dao.updateExam(exam);
		
	}

	
	public static boolean deleteExam(int id) {
		
		return dao.deleteExam(id);
		
	}
	

	public static boolean updateStatus (int id, String status)  {
		
		return dao.updateStatus(id, status);
		
	}
	

	public static Exam getExam(int id, String code) {
	
		return dao.getExam(id, code);
		
	}
	
	
	
}
