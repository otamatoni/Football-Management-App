<%-- 
    Document   : deleteAplayer
    Created on : 11 18, 23, 11:32:18 AM
    Author     : ccslearner
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import= "java.sql.*, footballApp.*"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Deletion</title>
    </head>
    <body>
    <%
        int success = 0;
        int ctr = 0;
        String recordIdToDelete = request.getParameter("prof_to_delete");

        try {
            // Establish connection
            Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/dbfootball?useTimezone=true&serverTimezone=UTC&user=root&password=12345678");

            // Prepare SQL statements with parameterized queries for each table
            String deleteQuery1 = "DELETE FROM careers WHERE playerId = ?";
            String deleteQuery2 = "DELETE FROM contracts WHERE playerId = ?";
            String deleteQuery3 = "DELETE FROM transfers WHERE playerId = ?";
            String deleteQuery4 = "DELETE FROM profiles WHERE profileId = ?";

            // Execute the delete query for table 'careers'
            PreparedStatement preparedStatement1 = conn.prepareStatement(deleteQuery1);
            preparedStatement1.setString(1, recordIdToDelete);
            success += preparedStatement1.executeUpdate();
            preparedStatement1.close();

            // Execute the delete query for table 'contracts'
            PreparedStatement preparedStatement2 = conn.prepareStatement(deleteQuery2);
            preparedStatement2.setString(1, recordIdToDelete);
            success += preparedStatement2.executeUpdate();
            preparedStatement2.close();

            // Execute the delete query for table 'transfers'
            PreparedStatement preparedStatement3 = conn.prepareStatement(deleteQuery3);
            preparedStatement3.setString(1, recordIdToDelete);
            success += preparedStatement3.executeUpdate();
            preparedStatement3.close();

            // Execute the delete query for table 'Profiles'
            PreparedStatement preparedStatement4 = conn.prepareStatement(deleteQuery4);
            preparedStatement4.setString(1, recordIdToDelete);
            success += preparedStatement4.executeUpdate();
            preparedStatement4.close();

            // Close the Connection
            conn.close();
        } catch (SQLException e) {
            // Handle SQL exceptions
            out.println("SQL Exception: " + e.getMessage());
            ctr = 1;
            e.printStackTrace();
            %> 
            <h1>Deleting Failed</h1><br>
            <a href="index.html"><button type="button">Back</button></a>
            <%
        }

        if (success > 0) {
    %>
            <h1>Deleting Success</h1><br>
            <a href="index.html"><button type="button">Back</button></a>
    <%
        } else if (ctr != 1){
    %> 
            <h1>Deleting Failed</h1><br>
            <a href="index.html"><button type="button">Back</button></a>
    <%
        }
    %>

    </body>
</html>
<%--
DELETE FROM profiles WHERE profileId = "9007";
--%>