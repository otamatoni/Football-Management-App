<%-- 
    Document   : create_contract
    Created on : 11 19, 23, 2:04:43 PM
    Author     : ccslearner
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Create Contract</title>
    </head>
    <body>
        <form action="create_contract_processing.jsp">
            <jsp:useBean id="playerList" class="footballManagement.Profiles" scope="session" />
            <jsp:useBean id="clubList" class="footballManagement.Clubs" scope="session"/>
            
            
            Player    : <select id="playerId" name="playerId" value="">
                <option value=""></option>
                <%
                    playerList.getProfilesChoices();
                    for (int i = 0; i < playerList.getProfileIdList().size(); i++) {
                %>
                <option value="<%=playerList.getProfileIdList().get(i)%>"><%=playerList.getFirstNameList().get(i) + " " + playerList.getLastNameList().get(i)%></option>
                <%}
                %>
            </select><br>
            Club      : <select id="clubId" name="clubId" value="">
                
                <option value=""></option>
                <%
                    clubList.getClubsDisplay();
                    for (int i = 0; i < clubList.getClubIdList().size(); i++) {
                %>
                <option value="<%=clubList.getClubIdList().get(i)%>"><%=clubList.getClubNameList().get(i)%></option>
                <%}
                %>
            </select><br>
            
            Date Start: <input type="date" id="dateStart" name="dateStart"/><br>
            
            Date End  : <input type="date" id="dateEnd" name="dateEnd"/><br>
            
            Salary    : <input type="numeric" id="salary" name="salary" value="" min="0" step="0.01"/><br>
            
            <input type="submit" value="Submit" name="submitButton" />
        </form>
            <a href="../index.html"> <button>Back to Home Page</button> </a>
            
    </body>
</html>
