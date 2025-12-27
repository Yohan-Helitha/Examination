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
import com.crud.Model.questions;
import com.crud.Service.Teacher_module_controller;


@WebServlet("/DeleteQuestionServlet")
public class DeleteQuestionServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
	
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		response.getWriter().append("Served at: ").append(request.getContextPath());
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String bid = request.getParameter("q_banknum");
		String targetSection = request.getParameter("targetSection");
		
		int q_id = Integer.parseInt(request.getParameter("q_num"));
		
		boolean isTrue;
			
		isTrue = Teacher_module_controller.deleteQuestion(q_id);
			
		if(isTrue == true) {
			String msg = "Deleted";
			response.getWriter().println("<script>alert('"+msg+"');"+"window.location.href='TeacherProfile'</script>");
			
			List<questions> q= Teacher_module_controller.getAllQuestions(bid);
			
			request.setAttribute("q", q);
			request.setAttribute("targetSection", targetSection);
			
			RequestDispatcher dispatcher = request.getRequestDispatcher("TeacherProfile.jsp");
			dispatcher.forward(request, response);
		}
		else {
			String msg = "Not Deleted";
			response.getWriter().println("<script>alert('"+msg+"');"+"window.location.href='TeacherProfile'</script>");
			
			List<questions> q= Teacher_module_controller.getAllQuestions(bid);
			
			request.setAttribute("q", q);
			request.setAttribute("targetSection", targetSection);
			
			RequestDispatcher dispatcher = request.getRequestDispatcher("TeacherProfile.jsp");
			dispatcher.forward(request, response);
		}
	}

}
