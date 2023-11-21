<%-- 
    Document   : update_transfer
    Created on : 11 19, 23, 1:37:08 AM
    Author     : ccslearner
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import= "java.sql.*, footballApp.*"%>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Update Transfer</title>
    </head>
    <body>
        <h1>Update Transfer</h1>
        <form action="update_transfer2.jsp">
            <jsp:useBean id="T" class="footballApp.Transfers" scope="session"/>
            <label for="acqId">Transfer ID: </label>
            <select id="acqId" name="acqId">
            
                    <%
                try{
                    Class.forName("com.mysql.jdbc.Driver");
                    Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/dbfootball?useTimezone=true&serverTimezone=UTC&user=root&password=12345678");
                    Statement st = con.createStatement();
                    String q = "SELECT t.transferId, CONCAT(p.firstName, \" \", p.lastName) AS name, buyer.clubName AS buyerName, seller.clubName AS sellerName FROM transfers t JOIN profiles p ON p.profileId=t.playerId JOIN clubs buyer ON buyer.clubId=t.buyerId JOIN clubs seller ON seller.clubId=t.sellerId";
                    ResultSet rs = st.executeQuery(q);
                    
                    
                    while (rs.next()){
                        String acqId = rs.getString("transferId");
                        String pname = rs.getString("name");
                        String sellerName = rs.getString("sellerName");
                        String buyerName = rs.getString("buyerName");
                        
                        String concatenatedString = "["+acqId + "] " + pname + " (from " + sellerName + " to " + buyerName + ")";
                        %>
                        <option value = "<%=acqId%>"><%=concatenatedString%></option>
                        <%

                    }
                } catch (Exception e){
                    
                }
                
            %>
            </select><br>
            <input type="submit" value="Submit">
        </form>
        <a href="index.html"><button type="button">Back</button></a>    </body>

    </body>
</html>
