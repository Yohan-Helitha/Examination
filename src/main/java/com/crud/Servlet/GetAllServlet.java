package com.crud.Servlet;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.crud.Model.Annou_model;
import com.crud.Model.Student;
import com.crud.Model.Teacher;
import com.crud.Service.annou_controller;

import javax.servlet.RequestDispatcher;



@WebServlet("/GetAllServlet")
public class GetAllServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		HttpSession session = request.getSession();
        Teacher teacher = (Teacher) session.getAttribute("teacher");
        int tid = teacher.getId();
        
        String tIds = String.valueOf(tid);

		List <Annou_model> allAnnou = annou_controller.getById(tIds);
		request.setAttribute("allAnnou", allAnnou);
		
		request.getRequestDispatcher("display.jsp").forward(request, response);
		
	}
	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		doGet(request, response);
		
		}
		
}
