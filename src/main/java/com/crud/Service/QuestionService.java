package com.crud.Service;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.crud.Model.Option;
import com.crud.Model.Question;
import com.crud.util.DBConnection;

public class QuestionService {

	public List<Question> getQuestionsByBankId(int qBankNum) {
		
        List<Question> questions = new ArrayList<>();

        try (Connection con = DBConnection.getConnection()) {
        	
            PreparedStatement pst = con.prepareStatement("SELECT q_num, question FROM questions WHERE q_banknum = ?");
            pst.setInt(1, qBankNum);
            
            ResultSet rs = pst.executeQuery();

            while (rs.next()) {
                int qNum = rs.getInt("q_num");
                String questionText = rs.getString("question");
                List<Option> options = getOptionsByQuestion(con, qNum, qBankNum);
                questions.add(new Question(qNum, questionText, options));
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return questions;
    }

    private List<Option> getOptionsByQuestion(Connection con, int qNum, int qBankNum) throws SQLException {
        List<Option> options = new ArrayList<>();
        PreparedStatement pst = con.prepareStatement("SELECT ans_id, ans, type FROM q_ans WHERE q_num = ? AND q_banknum = ?");
        pst.setInt(1, qNum);
        pst.setInt(2, qBankNum);
        ResultSet rs = pst.executeQuery();

        while (rs.next()) {
            options.add(new Option(
                rs.getInt("ans_id"),
                rs.getString("ans"),
                rs.getString("type")
            ));
        }

        return options;
    }
	
}
