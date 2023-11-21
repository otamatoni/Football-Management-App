<%-- 
    Document   : readCareer
    Created on : 11 21, 23, 10:47:01 AM
    Author     : ccslearner
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import= "java.sql.*, footballApp.*"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Read Career Information</title>
    </head>
    <body>
        <h2>Read Career Information</h2>
        <form action="readCareer.jsp" method="post">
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

            <button type="submit">View Career Information</button>
        </form>

        <hr>

        <h2>Career Information</h2>

        <%
            // Check if a career is selected
            String selectedCareerId = request.getParameter("careerId");
            if (selectedCareerId != null && !selectedCareerId.isEmpty()) {
                try {
                    Class.forName("com.mysql.jdbc.Driver");
                    Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/dbfootball?useTimezone=true&serverTimezone=UTC&user=root&password=12345678");
                    Statement stmt = con.createStatement();

                    // Retrieve career information for the selected player
                    String careerInfoQuery = "SELECT * FROM careers WHERE careerId = " + selectedCareerId;
                    ResultSet careerInfoResult = stmt.executeQuery(careerInfoQuery);

                    if (careerInfoResult.next()) {
        %>
                        <table border="1">
                            <tr>
                                <th>Career ID</th>
                                <th>Player ID</th>
                                <th>Club ID</th>
                                <th>Most Recent Contract ID</th>
                                <th>Appearances</th>
                                <th>Goals</th>
                                <th>Assists</th>
                            </tr>
                            <tr>
                                <td><%= careerInfoResult.getInt("careerId") %></td>
                                <td><%= careerInfoResult.getInt("playerId") %></td>
                                <td><%= careerInfoResult.getInt("clubId") %></td>
                                <td><%= careerInfoResult.getInt("mostRecentContractId") %></td>
                                <td><%= careerInfoResult.getInt("appearances") %></td>
                                <td><%= careerInfoResult.getInt("goals") %></td>
                                <td><%= careerInfoResult.getInt("assists") %></td>
                                
                            </tr>
                        </table>
        <%
                    } else {
        %>
                        <p>No career information found for the selected player.</p>
        <%
                    }

                    careerInfoResult.close();
                    stmt.close();
                    con.close();
                } catch (Exception e) {
                    e.printStackTrace();
                }
            }
        %>
        <a href = "careers.html"><button type="button">Back</button></a>
    </body>
</html>
