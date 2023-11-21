<%-- 
    Document   : delete_transfer_processing
    Created on : 11 19, 23, 12:01:23 AM
    Author     : ccslearner
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import= "java.sql.*, footballApp.*"%>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Delete Transfer Processing</title>
    </head>
    <body>
       
        <%
        int acqIdToDelete = Integer.parseInt(request.getParameter("acqId"));

        try {
            // Establish connection
            Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/dbfootball?useTimezone=true&serverTimezone=UTC&user=root&password=12345678");

            String deleteQuery = "UPDATE transfers SET isDeleted=1 WHERE transferId=?";
            PreparedStatement pstmt = conn.prepareStatement(deleteQuery);
            pstmt.setInt(1, acqIdToDelete);
            pstmt.executeUpdate();
            pstmt.close();
            %> <h1> Deletion success </h1> <%

            // Close the Connection
            conn.close();
        } catch (SQLException e) {
            // Handle SQL exceptions
            out.println("SQL Exception: " + e.getMessage());
            e.printStackTrace();
            %> 
            <h1>Deletion Failed</h1><br>
            <%
        } %>
        
                    <a href="index.html"><button type="button">Back</button></a>

    </body>
</html>
