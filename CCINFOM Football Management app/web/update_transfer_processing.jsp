<%-- 
    Document   : update_transfer_processing
    Created on : 11 19, 23, 1:52:07 AM
    Author     : ccslearner
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import= "java.sql.*, footballApp.*"%>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Update Transfer Processing</title>
    </head>
    <body>
        <jsp:useBean id="T" class="footballApp.Transfers" scope="session"/>
        <%          
            int acqId = T.getAcqId();
            int pId = Integer.parseInt(request.getParameter("pname"));
            int sId = Integer.parseInt(request.getParameter("sname"));
            int bId = Integer.parseInt(request.getParameter("bname"));
            double amnt = Double.parseDouble(request.getParameter("amount"));
            String acqdate = request.getParameter("acqdate");
            boolean isDel = Boolean.parseBoolean(request.getParameter("isDel"));
            
        try {
            // Establish connection
            Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/dbfootball?useTimezone=true&serverTimezone=UTC&user=root&password=12345678");

            String query = "UPDATE transfers SET playerId=?, buyerId=?, sellerId=?, amount=?, acquisitionDate=?, isDeleted=? WHERE transferId=?";
            PreparedStatement pstmt = conn.prepareStatement(query);
            pstmt.setInt(1, pId);
            pstmt.setInt(2, bId);
            pstmt.setInt(3, sId);
            pstmt.setDouble(4, amnt);
            pstmt.setString(5, acqdate);
            pstmt.setBoolean(6, isDel);
            pstmt.setInt(7, acqId);

            pstmt.executeUpdate();
            pstmt.close();
            %> <h1> Update success </h1> <%

            // Close the Connection
            conn.close();
        } catch (SQLException e) {
            // Handle SQL exceptions
            out.println("SQL Exception: " + e.getMessage());
            e.printStackTrace();
            %> 
            <h1>Update Failed</h1><br>
            <%
        } %>
        
        <a href="index.html"><button type="button">Back</button></a>  
    </body>
</html>
