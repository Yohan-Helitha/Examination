<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
    
<%@ page import="java.sql.*, com.crud.util.DBConnection" %>
<%@ page import="java.sql.*, java.util.*, com.crud.util.DBConnection, com.crud.Model.Teacher_Module" %>
<%@ include file="WEB-INF/includes/_sessionCheck.jsp" %>

<%
    String id = request.getParameter("id");

    String code = "", name = "", stime = "", etime = "", pwd = "", ins = "", status = "", navigation = "", qbank = "";

    if (id != null) {
        Connection con = DBConnection.getConnection();
        PreparedStatement ps = con.prepareStatement("SELECT * FROM exam WHERE id = ?");
        ps.setInt(1, Integer.parseInt(id));
        ResultSet rs = ps.executeQuery();
        if (rs.next()) {
            code = rs.getString("module_code");
            name = rs.getString("module");
            stime = rs.getString("start_time");
            etime = rs.getString("end_time");
            pwd = rs.getString("pwd");
            ins = rs.getString("ins");
            status = rs.getString("status");
            navigation = rs.getString("navigation");
            qbank = rs.getString("qbank");
        }
        rs.close();
        ps.close();
        con.close();
    }

    // Load question banks
    int tid = teacher.getId();
    List<Teacher_Module> questionBanks = new ArrayList<>();
    
    if (tid != 0) {
        Connection con = DBConnection.getConnection();
        PreparedStatement ps = con.prepareStatement("SELECT * FROM user_qbank_module WHERE username = ?");
        ps.setInt(1, tid);
        ResultSet rs = ps.executeQuery();

        while (rs.next()) {
            String qbNum = rs.getString("q_banknum");
            String username = rs.getString("username");
            String module = rs.getString("module");
            questionBanks.add(new Teacher_Module(qbNum, username, module));
        }

        rs.close();
        ps.close();
        con.close();
    }

    request.setAttribute("questionBanks", questionBanks);
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Edit Exam</title>
    <link rel="stylesheet" href="CSS/createExam.css">
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body>
    <div class="container">
        <div class="topic">
            <h1>Edit Exam</h1>
            <img src="Images/list.png" alt="">
        </div>

        <div class="form-container">
            <form action="ExamServlet" method="post">
                <input type="hidden" name="id" value="<%= id %>">

                <!-- Subject Code and Name -->
                <div class="code">
                    <div class="first-set">
                        <span>Subject Code:</span>
                        <input type="text" name="code" value="<%= code %>" required>
                    </div>
                    <div class="sec-set">
                        <span>Subject Name:</span>
                        <input type="text" name="name" value="<%= name %>" required>
                    </div>
                </div>

                <!-- Time -->
                <div class="time">
                    <div class="first-set">
                        <span>Start Time:</span>
                        <input type="time" name="stime" value="<%= stime %>" required>
                    </div>
                    <div class="sec-set">
                        <span>Duration (minutes):</span>
                        <input type="text" name="etime" value="<%= etime %>" required>
                    </div>
                </div>

                <!-- Password -->
                <div class="pwd">
                    <span>Quiz Password:</span>
                    <div class="rand">
                        <input type="text" id="passwordField" name="pass" value="<%= pwd %>">
                        <button type="button" onclick="generatePassword()">Generate</button>
                    </div>
                </div>

                <!-- Question Bank Dropdown -->
                <div class="question-bank">
				    <span>Select Question Bank :</span>
				    <select name="qbank" required>
				        <option value="">Select</option>
				        <c:forEach var="qb" items="${questionBanks}">
				            <c:set var="selected" value="${qb.q_banknum == qbank ? 'selected' : ''}" />
				            <option value="${qb.q_banknum}" ${selected}>
				                ${qb.q_banknum}
				            </option>
				        </c:forEach>
				    </select>
				</div>


                <!-- Navigation -->
                <div class="navigation-options">
                    <span>Navigation Mode:</span>
                    <select name="navigation" required>
                        <option value="Allowed" <%= "Allowed".equals(navigation) ? "selected" : "" %>>Allowed</option>
                        <option value="not Allowed" <%= "Sequential".equals(navigation) ? "selected" : "" %>>not Allowed</option>
                    </select>
                </div>

                <!-- Instructions -->
                <div class="instruction">
                    <span>Exam Instruction:</span>
                    <textarea name="ins" required><%= ins %></textarea>
                </div>

                <!-- Buttons -->
                <div class="form-actions">
                    <button type="submit" class="btn-submit" name="submit">Update</button>
                    <button type="button" class="btn-cancel" onclick="location.href='teacher.jsp'">Cancel</button>
                </div>
            </form>
        </div>
    </div>

    <!-- JavaScript for password generation -->
    <script>
        function generatePassword() {
            const chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789@#*';
            let password = '';
            for (let i = 0; i < 8; i++) {
                password += chars.charAt(Math.floor(Math.random() * chars.length));
            }
            document.getElementById('passwordField').value = password;
        }
    </script>
</body>
</html>
