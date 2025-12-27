package com.crud.Servlet;

import com.crud.Model.*;
import com.crud.Service.ConcernService;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/Request")
public class Request extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    public Request() {
        super();
       
    }
    
    @Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
    	
    	//delete action
    	
    	String action = request.getParameter("action");
    	
    	if("delete".equals(action)) {
    		
    		String idStr = request.getParameter("id");
    		
    		int id = Integer.parseInt(idStr);
    		
    		boolean success = ConcernService.DeleteConcern(id);
    		
    		if(success) {
				
				response.sendRedirect("Request?message=Concern deleted Successfully!");
				
			}
			else {
				
				response.sendRedirect("EditConcern?message=Concern deleted Unsuccessfully!");
			}
    		
    		return;
    		
    	}
    	
    	HttpSession session = request.getSession();
        Student student = (Student) session.getAttribute("student");
        int sid = student.getId();
    	
        List<Concern> concernList = ConcernService.getAllConcern(sid);
        request.setAttribute("reqList", concernList);
        request.setAttribute("message", "Exam Created Successfully");
        
       
        request.getRequestDispatcher("reqList.jsp").forward(request, response);
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		String id = request.getParameter("id");
		String name = request.getParameter("name");
		String email = request.getParameter("info");
		String quiz = request.getParameter("quiz");
		String module = request.getParameter("code");
		String date = request.getParameter("date");
		String reason = request.getParameter("reason");
		String temail = request.getParameter("tinfo");
		String stId = request.getParameter("stId");
		
		int stid = 0;
		
		if (ConcernService.isNumeric(stId)) {
		    stid = Integer.parseInt(stId);
		} else {
		    System.out.println("Invalid sid: not numeric");
		}

		System.out.println(stid);
		
		Concern c = new Concern(name , email ,quiz, module, date, reason, temail);
		c.setStId(stid);
		
		boolean success;
		
		if(id != null && !id.isEmpty()) {
			
			c.setId(Integer.parseInt(id));
			
			success = ConcernService.UpdateConcern(c); 
			
			if(success) {
				
				response.sendRedirect("Request?message=Concern updated Successfully!");
				
			}
			else {
				
				response.sendRedirect("EditConcern?message=Concern updated Unsuccessfully!");
			}
			
		}
		else {
			
			if(ConcernService.isDuplicateConcern(email,quiz)) {
				
				response.sendRedirect("re-correction.jsp?message=You have already submitted concern for this quiz.");
				return;
			}
		
		
			
			success = ConcernService.createConcern(c);
			
				if(success) {
			
					response.sendRedirect("Request?message=Conern Created Successfully");
					
				}
				else {
			
					response.sendRedirect("re-correction.jsp?message=Exam Created Unsuccessfully");
				}
			
		}
		
		
		
		
		
		
	}
	
}
