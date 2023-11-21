<%-- 
    Document   : update_contract
    Created on : 11 21, 23, 11:24:49 AM
    Author     : ccslearner
newContract.getPlayerId()%>"><%=playerList.getFirstNameList().get(playerList.getProfileIdList().indexOf(newContract.getPlayerId())) + " " + playerList.getLastNameList().get(playerList.getProfileIdList().indexOf(newContract.getPlayerId()))%>
clubList.getClubNameList().get(clubList.getClubIdList().indexOf(newContract.getClubId()))
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.text.*"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Update Contract</title>
    </head>
    <body>
        <jsp:useBean id="playerList" class="footballManagement.Profiles" scope="session" />
            <jsp:useBean id="clubList" class="footballManagement.Clubs" scope="session"/>
            <jsp:useBean id="newContract" class="footballManagement.Contracts" scope="session"/>
            <form action="update_contract_processing.jsp">
        <%  int vContractId = Integer.parseInt(request.getParameter("contractId"));
            newContract.setContractId(vContractId);
            newContract.getContract();
        %>
        
        Contract Id : <input type="text" id="contractId"         name="contractId" value="<%=request.getParameter("contractId")%>"readonly/> <br>
            
        Player    : <select id="playerId" name="playerId" value="">
            <option value="<%=newContract.getPlayerId()%>">(retain player)</option>
                <%
                    playerList.getProfilesChoices();
                    for (int i = 0; i < playerList.getProfileIdList().size(); i++) {
                %>
                <option value="<%=playerList.getProfileIdList().get(i)%>"><%=playerList.getFirstNameList().get(i) + " " + playerList.getLastNameList().get(i)%></option>
                <%}
                %>
            </select><br>
            
            
            
            
            Club      : <select id="clubId" name="clubId" value="">
                
                <option value="<%=newContract.getClubId()%>">(retain club)</option>
                <%
                    clubList.getClubsDisplay();
                    for (int i = 0; i < clubList.getClubIdList().size(); i++) {
                %>
                <option value="<%=clubList.getClubIdList().get(i)%>"><%=clubList.getClubNameList().get(i)%></option>
                <%}
                %>
            </select><br>
            
            Date Start: <input type="date" id="dateStart" name="dateStart" value="<%=newContract.getDateStart()%>"/><br>
            
            Date End  : <input type="date" id="dateEnd" name="dateEnd" value="<%=newContract.getDateEnd()%>"/><br>
            
            Salary    : <input type="" id="salary" name="salary" value="<%=Double.valueOf(newContract.getSalary()).toString()%>" min="0" step="0.01"/><br>
            
            <input type="submit" value="Submit" name="submitButton" />
        </form>
            <a href="../index.html"> <button>Back to Home Page</button> </a>
    </body>
</html>
