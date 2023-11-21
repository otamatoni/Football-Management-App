<%-- 
    Document   : add_transfer
    Created on : 11 19, 23, 1:23:22 AM
    Author     : ccslearner
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <script>
            function validateForm() {
                var buyer = document.forms["addTransferForm"]["bname"].value;
                var seller = document.forms["addTransferForm"]["sname"].value;
             

              if (buyer == seller){
                  alert("Buyer must not be the same as the seller");
                  return false;
              }
              
         
            }
        </script>
        
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Add Transfer</title>
    </head>
    <body>
        <h1> Add Transfer</h1>
        <form name="addTransferForm" action="add_transfer_processing.jsp" onsubmit="return validateForm()" method="POST">
            <jsp:useBean id="T" class="footballApp.Transfers" scope="session"/>
            
            <label for="acqId">Transfer Id:</label>
            <input type="number" id="acqId" name="acqId" step="1" min="0" required><br>
            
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
            <input type="submit" value="Submit">

        </form>
        <a href = "index.html"><button type="button">Back</button></a>

    </body>
</html>
