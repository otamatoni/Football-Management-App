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
        
        <h1>Hello World!</h1>
        
        <jsp:useBean id = "A" class = "footballApp.Profiles" scope = "session"/>
        <% 
            String recordIdToDelete = request.getParameter("prof_to_delete");
            try (Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/dbfootball?useTimezone=true&serverTimezone=UTC&user=root&password=12345678")) {
            // Create SQL statement
            Statement statement = conn.createStatement();

            // SQL query to delete a record with a specific ID from the table
            String deleteQuery = "DELETE FROM profiles WHERE profileId = " + recordIdToDelete;
            
            statement.executeUpdate(deleteQuery);
            // Close the statement
            statement.close();
            conn.close();
        } catch (SQLException e) {
            // Handle SQL exceptions
            e.printStackTrace();
        }
            
        %>
    </body>
</html>
<%--
DELETE FROM profiles WHERE profileId = "9007";
--%>