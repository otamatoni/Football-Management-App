<%-- 
    Document   : createCareer
    Created on : 11 21, 23, 10:46:46 AM
    Author     : ccslearner
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import= "java.sql.*, footballApp.*"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Create a Career</title>
    </head>
    <body>
        <h2>Create Career</h2>
        <%-- <jsp:useBean id = "C" class = "footballApp.Career" scope = "session"/> --%> <%--  FOR HANS --%>
        <jsp:useBean id = "C" class = "Career" scope = "session"/> <%-- FOR ETHAN --%>
        <form action="createCareer.jsp" method="post">
            <label for="playerId">Enter Player ID:</label>
            <input type="text" id="playerId" name="playerId" required>

            <label for="clubId">Enter Club ID:</label>
            <input type="text" id="clubId" name="clubId" required>

            <label for="latestContractId">Enter Latest Contract ID:</label>
            <input type="text" id="latestContractId" name="latestContractId" required>

            <button type="submit">Create Career</button>
        </form>

        <% 
            String playerId = request.getParameter("playerId");
            String clubId = request.getParameter("clubId");
            String latestContractId = request.getParameter("latestContractId");

            if (playerId != null && !playerId.isEmpty() &&
                clubId != null && !clubId.isEmpty() &&
                latestContractId != null && !latestContractId.isEmpty()) {
                try {
                    Class.forName("com.mysql.jdbc.Driver");
                    Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/dbfootball?useTimezone=true&serverTimezone=UTC&user=root&password=12345678");
                    Statement stmt = con.createStatement();

                    // Check if the entered player ID exists
                    String checkPlayerQuery = "SELECT * FROM profiles WHERE profileId = " + playerId;
                    ResultSet playerResult = stmt.executeQuery(checkPlayerQuery);

                    // Check if the entered club ID exists
                    String checkClubQuery = "SELECT * FROM clubs WHERE clubId = " + clubId;
                    ResultSet clubResult = stmt.executeQuery(checkClubQuery);

                    // Check if the entered contract ID exists
                    String checkContractQuery = "SELECT * FROM contracts WHERE contractId = " + latestContractId;
                    ResultSet contractResult = stmt.executeQuery(checkContractQuery);

                    if (!playerResult.next()) {
        %>
                        <p style="color: red;">Player ID does not exist. Please enter valid a ID.</p>
        <%
                    } else if (!clubResult.next()) {
                        
                        <p style="color: red;">One or more entered IDs do not exist. Please enter valid IDs.</p>

                    } else if (!contractResult.next()) {

                        <p style="color: red;">One or more entered IDs do not exist. Please enter valid IDs.</p>

                    } else {
                       
                        C.setPlayerId(Integer.parseInt(playerId));
                        C.setClubId(Integer.parseInt(clubId));
                        C.setLatestContractId(Integer.parseInt(latestContractId));
                        C.setAppearances(0);
                        C.setGoals(0);
                        C.setAssists(0);
                        C.createCareer();

                    }

                    playerResult.close();
                    clubResult.close();
                    contractResult.close();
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
