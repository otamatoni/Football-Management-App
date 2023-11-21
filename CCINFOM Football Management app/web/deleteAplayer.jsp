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
        int set_inactive = 0;
        String recordIdToDelete = request.getParameter("prof_to_delete");

        try {
            // Establish connection
            Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/dbfootball?useTimezone=true&serverTimezone=UTC&user=root&password=12345678");
            
            String cond=  "SELECT (SELECT COUNT(*) FROM contracts WHERE playerId = ?) AS contract_count,(SELECT COUNT(*) FROM careers WHERE playerId = ?) AS career_count, (SELECT COUNT(*) FROM transfers WHERE playerId = ?) AS transfer_count";
            
            PreparedStatement validate = conn.prepareStatement(cond);
            validate.setString(1, recordIdToDelete);
            validate.setString(2, recordIdToDelete);
            validate.setString(3, recordIdToDelete);
            
            
            ResultSet rs = validate.executeQuery();
            
            if (rs.next()) { 
                if(rs.getInt("contract_count") <= 0  && rs.getInt("career_count") <= 0 && rs.getInt("transfer_count") <= 0){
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
            }else {
                String del = "UPDATE profiles SET isDeleted=1 WHERE profileId=?";
                PreparedStatement stmnt = conn.prepareStatement(del);
                stmnt.setString(1,recordIdToDelete);
                stmnt.executeUpdate();
                stmnt.close();
                set_inactive = 1;

            
            } 
            }  
            conn.close();
            rs.close();
            validate.close();
            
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
    <%  }else if (set_inactive == 1) {
    %>    
            <h1>Since Player Contains Records, Deletion did not push through - Player set to deleted</h1>
            <a href="index.html"><button type="button">Back</button></a>
    <%
        }else if (ctr != 1){
    %> 
            <h1>Deleting Failed</h1><br>
            <a href="index.html"><button type="button">Back</button></a>
    <%
        }
    %>

    </body>
</html>
