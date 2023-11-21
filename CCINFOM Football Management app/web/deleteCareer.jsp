<%-- 
    Document   : deleteCareer
    Created on : 11 21, 23, 10:47:26 AM
    Author     : ccslearner
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import= "java.sql.*, footballApp.*"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Delete a Career</title>
    </head>
    <body>
        <h1>Delete a Career</h1>
        
        <form action="deleteCareer.jsp" method="GET">
            <label for="career_to_delete">Select Career ID:</label>
            <select id="career_to_delete" name="career_to_delete">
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
                        con.close();
                        st.close();
                        rs.close();
                    } catch (Exception e) {
                        e.printStackTrace();
                    }
                %>
            </select><br><br>
            <input type ="submit" value ="Submit">
        </form>
            
        <%
            String careerIdToDelete = request.getParameter("career_to_delete");
             
            if (careerIdToDelete != null && !careerIdToDelete.isEmpty()) {
                try {
                    // Establish connection
                    Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/dbfootball?useTimezone=true&serverTimezone=UTC&user=root&password=12345678");

                    // Prepare SQL statements with parameterized queries for each table
                    String deleteQuery = "DELETE FROM careers WHERE careerId = ?";

                    PreparedStatement preparedStatement = conn.prepareStatement(deleteQuery);
                    preparedStatement.setString(1, careerIdToDelete);
                    int success = preparedStatement.executeUpdate();
                    preparedStatement.close();

                    // Close the Connection
                    conn.close();
                    
                    if (success > 0) {
                        %>
                        <p> Career deleted successfully!</p>
                        <a href="index.html"><button type="button">Back</button></a>
                        <%
                    } else {
                    %>
                        <p>Deleting Failed</p><br>
                        <a href="index.html"><button type="button">Back</button></a>
                        <%
                    }
                } catch (SQLException e) {
                    // Handle SQL exceptions
                    out.println("SQL Exception: " + e.getMessage());
                    e.printStackTrace();
                    %>
                    <p>Deleting Failed</p><br>
                    <a href="index.html"><button type="button">Back</button></a>
                    <%
                }

            } else {
        %>
                <p>Deleting Failed</p><br>
                <a href = "careers.html"><button type="button">Back</button></a>
        <%
            }
        %>
    </body>
</html>
