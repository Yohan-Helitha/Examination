package com.crud.Servlet;

import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.crud.Model.Teacher_Module;
import com.crud.Model.answers;
import com.crud.Model.questions;
import com.crud.Service.Teacher_module_controller;

@WebServlet("/UpdateQuestionServlet")
public class UpdateQuestionServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        
        try {
            // Get question ID from request
            int q_num = Integer.parseInt(request.getParameter("q_num"));
            
            // Get question details from database
            questions question = Teacher_module_controller.getQuestion(q_num);
            
            // Get answers for this question from database
            List<answers> answers = Teacher_module_controller.getAnswersForQuestion(q_num);
            
            // Set attributes for JSP
            request.setAttribute("question", question);
            request.setAttribute("answers", answers);
            
            // Forward to update form
            request.getRequestDispatcher("updateQuestionForm.jsp").forward(request, response);
            
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("error.jsp");
        }
    }

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		try {
			
			String q_num1 = request.getParameter("q_num");
			int q_num = Integer.parseInt(q_num1);
			
			String qBankNum = request.getParameter("q_banknum");
	        String question = request.getParameter("question");
	        
	        String correctAnswerParam = request.getParameter("correctAnswer");
	        int c_ans= Integer.parseInt(correctAnswerParam);
	        
	        String targetSection = request.getParameter("targetSection");
	        
	        String[] answers = new String[4];
            answers[0] = request.getParameter("answer1");
            answers[1] = request.getParameter("answer2");
            answers[2] = request.getParameter("answer3");
            answers[3] = request.getParameter("answer4");
            
            int [] ans_ids = new int[4];
            
            ans_ids[0] = Integer.parseInt(request.getParameter("ans_id1"));
            ans_ids[1] = Integer.parseInt(request.getParameter("ans_id2"));
            ans_ids[2] = Integer.parseInt(request.getParameter("ans_id3"));
            ans_ids[3] = Integer.parseInt(request.getParameter("ans_id4"));
            
            
            String[] type = new String[4];
            for(int i = 0; i < 4; i++) {
            	if(c_ans == i+1) {
            		type[i] = "c";
            	}
            	else {
            		type[i] = "w";
            	}
            }

            boolean isTrue = Teacher_module_controller.updateQuestion(q_num, qBankNum, question, answers, type, ans_ids);
            
            
            if(isTrue == true) {
            	
            	List<questions> q = Teacher_module_controller.getAllQuestions(qBankNum);
    			
    			request.setAttribute("q", q);
    			request.setAttribute("targetSection", targetSection);
    			
    			RequestDispatcher dispatcher = request.getRequestDispatcher("TeacherProfile.jsp");
    			dispatcher.forward(request, response);
    		
    		}
    		else {
    			List<Teacher_Module> Modules = Teacher_module_controller.getByid("1");
    			
    			request.setAttribute("AllModules", Modules);
    			
    			RequestDispatcher dispatcher = request.getRequestDispatcher("TeacherProfile.jsp?section=question-bank");
    			dispatcher.forward(request, response);
    		
    		}
		}
		catch(Exception e) {
			e.printStackTrace();
		}
	}

}


    

