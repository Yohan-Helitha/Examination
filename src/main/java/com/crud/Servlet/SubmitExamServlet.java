package com.crud.Servlet;

import java.io.IOException;
import java.util.HashMap;
import java.util.Map;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.crud.DAO.ResultService;
import com.crud.Model.Result;
import com.crud.Service.ResultServiceImp;


@WebServlet("/SubmitExamServlet")
public class SubmitExamServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
	
	private ResultService resultService;
	
	 @Override
	    public void init() {
	        resultService = new ResultServiceImp();
	    }


	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
	}


	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		String studentId = request.getParameter("studentId");
		
		System.out.println("Submit Exam Servlet");
		System.out.println("Student ID : "+studentId);
		
	    String examId = request.getParameter("examId");
	    int totalQuestions = Integer.parseInt(request.getParameter("totalQuestions"));
	    
	    System.out.println("Total Questions : "+totalQuestions);

	    Map<Integer, Integer> studentAnswers = new HashMap<>();

	    // Loop over parameter names to find all answer_* inputs
	    Map<String, String[]> paramMap = request.getParameterMap();
	    for (Map.Entry<String, String[]> entry : paramMap.entrySet()) {
	        String paramName = entry.getKey();
	        if (paramName.startsWith("answer_")) {
	            String qNumStr = paramName.substring("answer_".length());
	            String[] values = entry.getValue();
	            if (values != null && values.length > 0) {
	                try {
	                    int qNum = Integer.parseInt(qNumStr);
	                    int ansId = Integer.parseInt(values[0]);
	                    studentAnswers.put(qNum, ansId);
	                } catch (NumberFormatException e) {
	                    e.printStackTrace(); // skip bad input
	                }
	            }
	        }
	    }

	    int correctAnswers = resultService.calculateCorrectAnswers(examId, studentAnswers);

	    Result result = new Result();
	    result.setStudentId(studentId);
	    result.setExamId(examId);
	    result.setTotalQuestions(totalQuestions);
	    result.setCorrectAnswers(correctAnswers);

	    // Save to DB
	    resultService.saveResult(result);

	    // Forward to result.jsp
	    request.setAttribute("studentId", studentId);
	    request.setAttribute("examId", examId);
	    request.setAttribute("correctAnswers", correctAnswers);
	    request.setAttribute("totalQuestions", totalQuestions);

	    request.getRequestDispatcher("result.jsp").forward(request, response);
    }
		

}
