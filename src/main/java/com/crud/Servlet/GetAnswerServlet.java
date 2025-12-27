package com.crud.Servlet;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.crud.Model.answers;
import com.crud.Service.Teacher_module_controller;

@WebServlet("/GetAnswerServlet")
public class GetAnswerServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response)  throws ServletException, IOException {
        
        response.setContentType("text/html");
        response.setCharacterEncoding("UTF-8");
        
        String q_num = request.getParameter("q_num");
        
        try (PrintWriter out = response.getWriter()) {
            
            if (q_num == null || q_num.isEmpty()) {
                out.write("<li style='color:red'>Missing question number parameter</li>");
                return;
            }
            
            try {
                int questionNumber = Integer.parseInt(q_num);
                List<answers> answers = Teacher_module_controller.getAnswers(questionNumber);
                
                if (answers == null || answers.isEmpty()) {
                    out.write("<li>No answers found for this question</li>");
                } else {
                    for (answers answer : answers) {
                        out.print("<li");
                        if (answer.isCorrect()) {
                            out.print(" style='color:green;font-weight:bold'");
                        }
                        out.print(">");
                        out.print(escapeHtml(answer.getAnswer()));
                        out.print(answer.isCorrect() ? " (Correct)" : " (Incorrect)");
                        out.println("</li>");
                    }
                }
            } catch (NumberFormatException e) {
                out.write("<li style='color:red'>Invalid question number format</li>");
            } catch (Exception e) {
                out.write("<li style='color:red'>Error loading answers: " + e.getMessage() + "</li>");
                e.printStackTrace();
            }
        }
    }
    
    private String escapeHtml(String input) {
        if (input == null) return "";
        return input.replace("&", "&amp;")
                   .replace("<", "&lt;")
                   .replace(">", "&gt;")
                   .replace("\"", "&quot;")
                   .replace("'", "&#39;");
    }
}