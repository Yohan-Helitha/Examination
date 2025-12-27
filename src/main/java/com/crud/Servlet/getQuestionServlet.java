package com.crud.Servlet;

import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.crud.Model.questions;
import com.crud.Service.Teacher_module_controller;

@WebServlet("/getQuestionServlet")
public class getQuestionServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String bid = request.getParameter("q_banknum");
		String targetSection = request.getParameter("targetSection");
		
		try {
			
			List<questions> q = Teacher_module_controller.getAllQuestions(bid);
			
			request.setAttribute("q", q);
			request.setAttribute("targetSection", targetSection);
			
			RequestDispatcher dispatcher = request.getRequestDispatcher("TeacherProfile.jsp");
			dispatcher.forward(request, response);}
			
			catch(Exception e) {
				e.printStackTrace();
			}
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		doGet(request, response);
	}

}
