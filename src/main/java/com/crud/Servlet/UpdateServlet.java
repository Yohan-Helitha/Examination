package com.crud.Servlet;

import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.crud.Model.Annou_model;
import com.crud.Service.annou_controller;


@WebServlet("/UpdateServlet")
public class UpdateServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

		
		int id = Integer.parseInt(request.getParameter("id"));

		String annou_title = request.getParameter("annou_title");
		String date = request.getParameter("date");
		String target_audience = request.getParameter("target_audience");
		String details = request.getParameter("details");
		
		boolean isTrue;
		isTrue = annou_controller.updatedata(id,annou_title, date, target_audience, details);
		
		if(isTrue == true) {
			List<Annou_model> annouDetails = annou_controller.getById(String.valueOf(id));

			request.setAttribute("annouDetails", annouDetails);
			String alertMessage = "Data Update Successful";
			response.getWriter().println("<script> alert ('"+alertMessage+"'); window.location.href='GetAllServlet';</script>");
		}
		else {
			RequestDispatcher dis2 = request.getRequestDispatcher("wrong.jsp");
			dis2.forward(request, response);
		}
	}

}
