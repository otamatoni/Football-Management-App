<%-- 
    Document   : search_transfer
    Created on : 11 18, 23, 6:17:44 PM
    Author     : ccslearner
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<style>
table, th, td {
  border:1px solid black;
}
</style>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Search Transfers</title>
    </head>
    <body>
        <h1>Search Transfers</h1>
        
        <form name="searchTransferForm" method="POST" action="">
            <jsp:useBean id="T" class="footballApp.Transfers" scope="session"/>
            <label for="pname">Player name: </label>
            <select id="pname" name="pname">
                <option value=""> All </option> 
            <%
                T.getAllPlayerData();
                for (int i = 0; i < T.getProfileLen(); i++){
            %>
            <option value="<%=T.getProfileIdAt(i)%>"> <%=T.getProfileIdAt(i)%> <%=T.getPlayerNameAt(i)%> </option>
            <%
                }
            %>
            </select><br>
            <input type="submit" value="Submit">
        </form>
            <a href = "index.html"><button type="button">Back</button></a>
            
        <%
            // Check if the form has been submitted
            if ("POST".equalsIgnoreCase(request.getMethod())) { %>
                <table style="width:100%">
            <tr>
              <th>Acquisition ID</th>
              <th>Player ID</th>
              <th>Player Name</th>
              <th>Buyer Club Name</th>
              <th>Seller Club Name</th>
              <th>Amount</th>
              <th>Acquisition Date</th>
              <th>Is Deleted</th>

            </tr>       <%
                if (request.getParameter("pname").isEmpty()){
                    T.getTransferData(1);
                } else {
                    T.setPlayerId(Integer.parseInt(request.getParameter("pname")));
                    T.getTransferData(0);
                } 
                
                for (int i = 0; i < T.getAcqLen(); i++){    %>
                <tr>
                    <td> <%=T.getAcqIdAt(i)%> </td>
                    <td> <%=T.getProfileIdAt(i)%> </td>
                    <td> <%=T.getPlayerNameAt(i)%> </td>
                    <td> <%=T.getClubNameAt(i)%> </td>
                    <td> <%=T.getSellerNameAt(i)%> </td>
                    <td> <%=T.getAmountFormattedAt(i)%> </td>
                    <td> <%=T.getAcqDateAt(i)%> </td>
                    <td> <%=T.getIsDeletedAt(i)%> </td>

              </tr>
                        <%
                    }
            }
        %>
        </table>
    </body>
</html>
