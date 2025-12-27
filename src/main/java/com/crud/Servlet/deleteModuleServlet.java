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
import com.crud.Service.Teacher_module_controller;


@WebServlet("/deleteModuleServlet")
public class deleteModuleServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
	
		response.getWriter().append("Served at: ").append(request.getContextPath());
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		String bid = request.getParameter("q_banknum");
		String tid = request.getParameter("username");
		
		boolean isTrue;
		
		isTrue = Teacher_module_controller.deleteModule(tid, bid);
		
		if(isTrue == true) {
			String msg = "Deleted";
			List<Teacher_Module> Modules = Teacher_module_controller.getByid(tid);
			
			request.setAttribute("AllModules", Modules);
			
			RequestDispatcher dispatcher = request.getRequestDispatcher("TeacherProfile.jsp");
			dispatcher.forward(request, response);
		}
		else {
			List<Teacher_Module> Modules = Teacher_module_controller.getByid(tid);
			
			request.setAttribute("AllModules", Modules);
			
			RequestDispatcher dispatcher = request.getRequestDispatcher("TeacherProfile.jsp");
			dispatcher.forward(request, response);
		}
	}

}
