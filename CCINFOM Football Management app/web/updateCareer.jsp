<%-- 
    Document   : updateCareer
    Created on : 11 21, 23, 10:47:16 AM
    Author     : ccslearner
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import= "java.sql.*, footballApp.*"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Update Career Info</title>
    </head>
    <body>
        <h2>Update Career Information</h2>

        <form action="updateCareer.jsp" method="post">
            <label for="careerSelect">Select Career ID:</label>
            <select id="careerSelect" name="careerId">
                <option value="">Select Career ID</option>
                <%
                    try {
                        Class.forName("com.mysql.jdbc.Driver");
                        Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/dbfootball?useTimezone=true&serverTimezone=UTC&user=root&password=12345678");
                        Statement st = con.createStatement();
                        String q = "SELECT careerId, playerId, p.firstName, p.lastName FROM careers JOIN profiles p ON careers.playerId = p.profileId ORDER BY careerId";
                        ResultSet rs = st.executeQuery(q);

                        while (rs.next()) {
                %>
                            <option value="<%= rs.getInt("careerId") %>">
                                <%= rs.getInt("careerId") %> - Player ID <%= rs.getInt("playerId") %> <%= rs.getString("firstName") %> <%= rs.getString("lastName") %>
                            </option>
                <%
                        }
                        st.close();
                        rs.close();
                    } catch (Exception e) {
                        e.printStackTrace();
                    }
                %>
            </select><br><br>

            <label for="appearances">Updated Appearances:</label>
            <input type="text" id="appearances" name="appearances" required><br>

            <label for="goals">Updated Goals:</label>
            <input type="text" id="goals" name="goals" required><br>

            <label for="assists">Updated Assists:</label>
            <input type="text" id="assists" name="assists" required><br><br>

            <button type="submit">Update Career Information</button>
        </form>

        <%
            String careerId = request.getParameter("careerId");
            String updatedAppearances = request.getParameter("appearances");
            String updatedGoals = request.getParameter("goals");
            String updatedAssists = request.getParameter("assists");

            // Validate if the input values are valid integers
            if (careerId != null && !careerId.isEmpty() &&
                updatedAppearances != null && updatedAppearances.matches("\\d+") &&
                updatedGoals != null && updatedGoals.matches("\\d+") &&
                updatedAssists != null && updatedAssists.matches("\\d+")) {

                try {
                    int appearances = Integer.parseInt(updatedAppearances);
                    int goals = Integer.parseInt(updatedGoals);
                    int assists = Integer.parseInt(updatedAssists);

                    // Check if the values are not negative
                    if (appearances >= 0 && goals >= 0 && assists >= 0) {
                        Class.forName("com.mysql.jdbc.Driver");
                        Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/dbfootball?useTimezone=true&serverTimezone=UTC&user=root&password=12345678");

                        // Update the career information in the database
                        String updateCareerQuery = "UPDATE careers SET appearances=?, goals=?, assists=? WHERE careerId=?";
                        PreparedStatement pstmt = con.prepareStatement(updateCareerQuery);
                        pstmt.setInt(1, appearances);
                        pstmt.setInt(2, goals);
                        pstmt.setInt(3, assists);
                        pstmt.setInt(4, Integer.parseInt(careerId));

                        int rowsAffected = pstmt.executeUpdate();
                        pstmt.close();
                        con.close();

                        if (rowsAffected > 0) {
        %>
                            <p>Career information updated successfully!</p>
        <%
                        } else {
        %>
                            <p>Error updating career information. Please try again.</p>
        <%
                        }
                    } else {
        %>
                        <p>Please enter non-negative values for appearances, goals, and assists.</p>
        <%
                    }
                } catch (NumberFormatException | SQLException e) {
                    e.printStackTrace();
        %>
                    <p>Error processing the update. Please try again.</p>
        <%
                }
            } else if (!(careerId != null && !careerId.isEmpty() &&
                updatedAppearances != null && updatedAppearances.matches("\\d+") &&
                updatedGoals != null && updatedGoals.matches("\\d+") &&
                updatedAssists != null && updatedAssists.matches("\\d+"))){
        %>
                <p>Invalid form submission. Please fill out all required fields with valid positive integers.</p>
        <%
            }
        %>
        <a href = "careers.html"><button type="button">Back</button></a>
    </body>
</html>
