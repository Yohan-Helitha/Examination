package com.crud.Servlet;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.crud.Model.Exam;
import com.crud.Model.Question;
import com.crud.Service.ExamInsert;
import com.crud.Service.ExamService;

@WebServlet("/ExamSearchServlet")
public class ExamSearchServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
   
    public ExamSearchServlet() {
        super();
      
    }

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		String action = request.getParameter("action");
		
		if("search".equals(action)) {
			String idStr = request.getParameter("examId");
	        String code = request.getParameter("moduleCode");
	
	        Exam exam = null;
	
	        try {
	            int id = Integer.parseInt(idStr);
	            exam = ExamInsert.getExam(id, code);
	        } catch (NumberFormatException e) {
	            request.setAttribute("message", "Invalid Exam ID format.");
	        }
	
	        if (exam != null) {
	            request.setAttribute("exam", exam);
	        } else if (request.getAttribute("message") == null) {
	            request.setAttribute("message", "No active exam found for the given details.");
	        }
	
	        request.getRequestDispatcher("studentExam.jsp").forward(request, response);
	        
		}else if("validate".equals(action)) {
			
			String examIDS = request.getParameter("examId");
			String actualPwd = request.getParameter("actualPwd");
		    String enteredPwd = request.getParameter("enteredPwd");
		    String qBankNum = request.getParameter("qbank");
		    
		    System.out.println("Exam ID :"+examIDS);
		    System.out.println("Entered password : "+enteredPwd);
		    System.out.println("Actual Password : "+actualPwd);
		    System.out.println("Question bank number : "+qBankNum);
		    
		    if (examIDS == null || actualPwd == null || enteredPwd == null) {
		        response.sendRedirect("studentExam.jsp?message=Missing data");
		        return;
		    }
		    
		    if (!actualPwd.equals(enteredPwd)) {
		        response.sendRedirect("studentExam.jsp?message=Invalid password");
		        return;
		    }
		    
		    if (qBankNum == null) {
	            response.sendRedirect("error.jsp?message=Missing exam data");
	            return;
	        }

	        List<Question> questionList = ExamService.getQuestionsByBank(qBankNum);
	        boolean navigationAllowed = ExamService.isNavigationAllowed(examIDS);
	        
	        System.out.println("Forwarding to FaceExam.jsp");
	        System.out.println("Questions size: " + (questionList != null ? questionList.size() : "null"));
	        System.out.println("navigationAllowed: " + navigationAllowed);

	        request.setAttribute("examId", examIDS);
	        request.setAttribute("navigationAllowed", navigationAllowed);
	        request.setAttribute("questions", questionList);
	        request.getRequestDispatcher("FaceExam.jsp").forward(request, response);
			
		}

    }
		
	

}
