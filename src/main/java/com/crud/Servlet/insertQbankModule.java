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


@WebServlet("/insertQbankModule")
public class insertQbankModule extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
	public void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String username = request.getParameter("username");
		
		String module = request.getParameter("module");
		String q_banknum = request.getParameter("q_banknum");
		
		boolean isTrue;
		
		isTrue = Teacher_module_controller.InsertData(q_banknum, username, module);
		
		if(isTrue == true) {
			List<Teacher_Module> Modules = Teacher_module_controller.getByid("username");
			
			request.setAttribute("AllModules", Modules);
			
			response.sendRedirect("getModuleServlet?message=Question bank created successfully!");
		
		}
		else {
			List<Teacher_Module> Modules = Teacher_module_controller.getByid("username");
			
			request.setAttribute("AllModules", Modules);
			
			RequestDispatcher dispatcher = request.getRequestDispatcher("TeacherProfile.jsp?section=question-bank");
			dispatcher.forward(request, response);
		
		}
		
	}

}
