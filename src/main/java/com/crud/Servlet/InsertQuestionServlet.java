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

@WebServlet("/InsertQuestionServlet")
public class InsertQuestionServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
    	String targetSection = request.getParameter("targetSection");
        
        try {
            // 1. Get parameters from the form
        	String q_num = request.getParameter("q_num");
            String qBankNum = request.getParameter("q_banknum");
            String question = request.getParameter("question");
            String correctAnswerParam = request.getParameter("correctAnswer");
            
            // 2. Validate required fields
            if (qBankNum == null || qBankNum.trim().isEmpty() ||
                question == null || question.trim().isEmpty() ||
                correctAnswerParam == null) {
                
                request.setAttribute("error", "All required fields must be filled");
                request.getRequestDispatcher("error.jsp").forward(request, response);
                return;
            }
            
            int correctAnswerIndex = Integer.parseInt(correctAnswerParam);
            
            // 3. Collect all answers
            String[] answers = new String[4];
            answers[0] = request.getParameter("answer1");
            answers[1] = request.getParameter("answer2");
            answers[2] = request.getParameter("answer3");
            answers[3] = request.getParameter("answer4");
            
            // 4. Validate at least 2 answers are provided
            int validAnswersCount = 0;
            for (String answer : answers) {
                if (answer != null && !answer.trim().isEmpty()) {
                    validAnswersCount++;
                }
            }
            
            if (validAnswersCount < 2) {
                request.setAttribute("error", "At least 2 answers must be provided");
                request.getRequestDispatcher("error.jsp").forward(request, response);
                return;
            }
            
            // 5. Validate correct answer selection
            if (correctAnswerIndex < 1 || correctAnswerIndex > 4 || 
                answers[correctAnswerIndex-1] == null || 
                answers[correctAnswerIndex-1].trim().isEmpty()) {
                
                request.setAttribute("error", "Please select a valid correct answer");
                request.getRequestDispatcher("error.jsp").forward(request, response);
                return;
            }
            
            // 6. Insert question
            int qNum = Teacher_module_controller.InsertQuestion(qBankNum, question);
            if (qNum == -1) {
                request.setAttribute("error", "Failed to insert question");
                request.getRequestDispatcher("error.jsp").forward(request, response);
                return;
            }
            
            // 7. Insert answers
            boolean allAnswersInserted = true;
            for (int i = 0; i < answers.length; i++) {
                if (answers[i] == null || answers[i].trim().isEmpty()) {
                    continue; // Skip empty answers
                }
                
                String answerType = (i + 1 == correctAnswerIndex) ? "c" : "w";
                if (!Teacher_module_controller.InsertAnswers(qNum, qBankNum, answers[i], answerType)) {
                    allAnswersInserted = false;
                    break;
                }
            }
            
            // 8. Handle result
            if (allAnswersInserted) {
            	List<questions> q = Teacher_module_controller.getAllQuestions(qBankNum);
    			
    			request.setAttribute("q", q);
    			request.setAttribute("targetSection", targetSection);
    			
    			RequestDispatcher dispatcher = request.getRequestDispatcher("TeacherProfile.jsp");
    			dispatcher.forward(request, response);
            } else {
                request.setAttribute("error", "Failed to insert some answers");
                request.getRequestDispatcher("error.jsp").forward(request, response);
            }
            
        } catch (NumberFormatException e) {
            request.setAttribute("error", "Invalid correct answer selection");
            request.getRequestDispatcher("error.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "An unexpected error occurred");
            request.getRequestDispatcher("error.jsp").forward(request, response);
        }
    }
}