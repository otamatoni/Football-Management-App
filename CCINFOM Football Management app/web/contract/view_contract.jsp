<%-- 
    Document   : view_contract
    Created on : 11 20, 23, 9:26:01 PM
    Author     : ccslearner
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.*, footballManagement.*, java.text.*"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>View Contracts</title>
    </head>
    <body>
        <jsp:useBean id="contractList" class="footballManagement.Contracts" scope="session"/>
        <table border="1" cellpadding="5" cellspacing="3">
            <tr>
                <th>Contract Id</th>
                <th>Player Name</th>
                <th>Club Name</th>
                <th>Date Start</th>
                <th>Date End</th>
                <th>Salary</th>
            </tr>
            <%
                SimpleDateFormat dateFormat = new SimpleDateFormat("MMMM dd, yyyy");
                contractList.getContracts();
                for (int i = 0; i < contractList.getContractIdList().size(); i++) {
            %>
            <tr>
                <td><%=contractList.getContractIdList().get(i)%></td>
                <td><%=contractList.getPlayerNameList().get(i)%></td>
                <td><%=contractList.getClubNameList().get(i)%></td>
                <td><%=dateFormat.format(contractList.getDateStartList().get(i))%></td>
                <td><%=dateFormat.format(contractList.getDateEndList().get(i))%></td>
                <td><%=String.format("%,.2f", contractList.getSalaryList().get(i))%></td>
            </tr>
            <%}%>
            
        </table>
        <a href="../index.html"> <button>Back to Home Page</button> </a>
    </body>
</html>
