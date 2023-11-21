<%-- 
    Document   : transfer
    Created on : 11 14, 23, 10:51:52 PM
    Author     : ccslearner
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Transfer Player</title>
    </head>
    <body>
        <form name="transferForm" action="transfer2.jsp" onsubmit="return validateForm()" method="POST">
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
            
            
            <input type="submit" value="Submit">

        </form>
            <a href = "index.html"><button type="button">Back</button></a>

    </body>
</html>
