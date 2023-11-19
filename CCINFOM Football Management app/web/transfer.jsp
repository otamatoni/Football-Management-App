<%-- 
    Document   : transfer
    Created on : 11 14, 23, 10:51:52 PM
    Author     : ccslearner
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <script>
            function validateForm() {
                var buyer = document.forms["transferForm"]["bname"].value;
                var seller = document.forms["transferForm"]["sname"].value;
                var startDate = new Date(document.getElementById('startdate').value);
                var endDate = new Date(document.getElementById('enddate').value);
                var acqDate = new Date(document.getElementById('acqdate').value);

              if (buyer == seller){
                  alert("Buyer must not be the same as the seller");
                  return false;
              }
              
            if (startDate > endDate || startDate < acqDate) {
                alert("Contract start date must be on or before end date and on or after acquisition date.");
                return false;
                }
            }
        </script>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Transfer Player</title>
    </head>
    <body>
        <form name="transferForm" action="transfer_processing.jsp" onsubmit="return validateForm()" method="POST">
            <jsp:useBean id="T" class="footballApp.Transfers" scope="session"/>
            <label for="pname">Player name: </label>
            <select id="pname" name="pname" required>
            <%
                T.getPlayerData();
                for (int i = 0; i < T.getProfileLen(); i++){
            %>
            <option value="<%=T.getProfileIdAt(i)%>"> <%=T.getProfileIdAt(i)%> <%=T.getPlayerNameAt(i)%> </option>
            <%
                }
            %>
            </select><br>
            
            <label for="sname">Seller name: </label>
            <select id="sname" name="sname" required>
            <%
                T.getClubData();
                for (int i = 0; i < T.getClubLen(); i++){
            %>
            <option value="<%=T.getClubIdAt(i)%>"> <%=T.getClubIdAt(i)%> <%=T.getClubNameAt(i)%> </option>
            <%
                }
            %>
            </select><br>
            
            <label for="bname">Buyer name: </label>        
            <select id="bname" name="bname" required>
            <%
                T.getClubData();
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
            
            <label for="salary">Salary of player: </label>
            <input type="number" id="salary" name="salary" min="0" required><br>
            
            <label for="startdate">Contract start date:  </label>
            <input type="date" id="startdate" name="startdate" required><br>
            
            <label for="enddate">Contract end date </label>
            <input type="date" id="enddate" name="enddate" required><br>
            
            <input type="submit" value="Submit">

        </form>
            <a href = "index.html"><button type="button">Back</button></a>

    </body>
</html>
