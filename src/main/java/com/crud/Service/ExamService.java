package com.crud.Service;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.crud.Model.Option;
import com.crud.Model.Question;
import com.crud.util.DBConnection;

public class ExamService {

	public static List<Question> getQuestionsByBank(String qBankNum) {
        List<Question> questions = new ArrayList<>();

        try (Connection conn = DBConnection.getConnection()) {
            // Fetch all questions
            String sql = "SELECT q_num, question FROM questions WHERE q_banknum = ?";
            PreparedStatement Stmt = conn.prepareStatement(sql);
            Stmt.setString(1, qBankNum);
            ResultSet qRs = Stmt.executeQuery();

            while (qRs.next()) {
                int qNum = qRs.getInt("q_num");
                String text = qRs.getString("question");

                // Fetch options for each question
                String aQuery = "SELECT ans_id, ans, type FROM q_ans WHERE q_num = ? AND q_banknum = ?";
                PreparedStatement aStmt = conn.prepareStatement(aQuery);
                aStmt.setInt(1, qNum);
                aStmt.setString(2, qBankNum);
                ResultSet aRs = aStmt.executeQuery();

                List<Option> options = new ArrayList<>();
                while (aRs.next()) {
                    options.add(new Option(aRs.getInt("ans_id"), aRs.getString("ans"), aRs.getString("type")));
                }

                questions.add(new Question(qNum, text, options));
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return questions;
    }

    public static boolean isNavigationAllowed(String examId) {
        boolean allowed = false;

        try (Connection conn = DBConnection.getConnection()) {
            String query = "SELECT navigation FROM exam WHERE id = ?";
            PreparedStatement stmt = conn.prepareStatement(query);
            stmt.setString(1, examId);
            ResultSet rs = stmt.executeQuery();

            if (rs.next()) {
                allowed = "Allowed".equalsIgnoreCase(rs.getString("navigation"));
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return allowed;
    }
	
    
	
	
}
