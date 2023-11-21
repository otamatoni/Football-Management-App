<%-- 
    Document   : update_transfer2
    Created on : 11 19, 23, 1:50:25 AM
    Author     : ccslearner
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import= "java.sql.*, footballApp.*"%>

<!DOCTYPE html>
<html>
    <head>
        
        <script>
            function validateForm() {
                var buyer = document.forms["updateTransferForm"]["bname"].value;
                var seller = document.forms["updateTransferForm"]["sname"].value;
             

              if (buyer == seller){
                  alert("Buyer must not be the same as the seller");
                  return false;
              }
              
         
            }
        </script>
        
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Update Transfer</title>
    </head>
    <body>
        <h1>Update Transfer</h1>
        <form name="updateTransferForm" action="update_transfer_processing.jsp" onsubmit="return validateForm()">
            <jsp:useBean id="T" class="footballApp.Transfers" scope="session"/>
            
            <%
                int acqId = Integer.parseInt(request.getParameter("acqId"));
                T.setAcqId(acqId);
                
            try {
                // Establish connection
                Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/dbfootball?useTimezone=true&serverTimezone=UTC&user=root&password=12345678");
                String query = "SELECT transferId, playerId, buyerId, sellerId, amount, DATE_FORMAT(acquisitionDate, '%M %e, %Y') AS acquisitionDate, isDeleted FROM transfers WHERE transferId = ?";
                PreparedStatement pstmt = conn.prepareStatement(query);
                pstmt.setInt(1, acqId);
                ResultSet rs = pstmt.executeQuery();
                while(rs.next()) {
                %>
                <h3> Previous Values </h3>
                Transfer ID: <%=rs.getInt("transferId")%><br>
                Player ID: <%=rs.getInt("playerId")%><br>
                Seller ID: <%=rs.getInt("sellerId")%><br>
                Buyer ID: <%=rs.getInt("buyerId")%><br>
                Amount: <%=rs.getDouble("amount")%><br>
                Acquisition Date: <%=rs.getString("acquisitionDate")%><br>
                Is Deleted: <%=rs.getBoolean("isDeleted")%><br><br>

                <%
                    }
                pstmt.close();

                // Close the Connection
                conn.close();
            } catch (SQLException e) {
                // Handle SQL exceptions
                out.println("SQL Exception: " + e.getMessage());
                e.printStackTrace();
        } %>

            
            <label for="pname">Player name: </label>
            <select id="pname" name="pname">
            <%
                T.getAllPlayerData();
                for (int i = 0; i < T.getProfileLen(); i++){
            %>
            <option value="<%=T.getProfileIdAt(i)%>"> <%=T.getProfileIdAt(i)%> <%=T.getPlayerNameAt(i)%> </option>
            <%
                }
            %>
            </select><br>
            
            <label for="sname">Seller name: </label>
            <select id="sname" name="sname">
            <%
                T.getAllClubData();
                for (int i = 0; i < T.getClubLen(); i++){
            %>
            <option value="<%=T.getClubIdAt(i)%>"> <%=T.getClubIdAt(i)%> <%=T.getClubNameAt(i)%> </option>
            <%
                }
            %>
            </select><br>
            
            <label for="bname">Buyer name: </label>        
            <select id="bname" name="bname">
            <%
                T.getAllClubData();
                for (int i = 0; i < T.getClubLen(); i++){
            %>
            <option value="<%=T.getClubIdAt(i)%>"> <%=T.getClubIdAt(i)%> <%=T.getClubNameAt(i)%> </option>
            <%
                }
            %>
            </select><br>
                      
            <label for="amount">Amount for transaction: </label>
            <input type="number" id="amount" name="amount" min="0" required><br>
            
            <label for="acqdate">Acquisition date: </label>
            <input type="date" id="acqdate" name="acqdate" required> <br>
            
            <label for="isDel"> Is Deleted? </label>
            <input type="checkbox" id="isDel" name="isDel" value="true"><br>
            
            <input type="submit" value="Submit">
        </form>
        <a href = "index.html"><button type="button">Back</button></a>
    </body>
</html>
