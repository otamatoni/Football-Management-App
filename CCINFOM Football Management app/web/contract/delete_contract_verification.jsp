<%-- 
    Document   : delete_contract_verification
    Created on : 11 20, 23, 10:59:51 PM
    Author     : ccslearner
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.*, footballManagement.*, java.text.*"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Delete Contract Verification</title>
    </head>
    <body>
        <jsp:useBean id="contract" class="footballManagement.Contracts" scope="session"/>
        <%  SimpleDateFormat df = new SimpleDateFormat("MMMM dd, yyyy");
            contract.setContractId(Integer.parseInt(request.getParameter("contractId")));
            contract.getContract();
            %>
            <form action="delete_contract_processing.jsp">
                <h1>Contract Id:</h1>
                Contract Id: <input type="text" id ="contractId" name="contractId" value="<%=contract.getContractId()%>" readonly/> <br>
                <h1>Player Name:</h1>
                <%=contract.getPlayerName()%>
                <h1>Club Name</h1>
                <%=contract.getClubName()%>
                <h1>Date Start</h1>
                <%=df.format(contract.getDateStart())%>
                <h1>Date End</h1>
                <%=df.format(contract.getDateEnd())%>
                <h1>Salary</h1>
                <%=String.format("%,.2f", contract.getSalary())%> <br>
                <input type="submit" value="Proceed" name="proceedButton" />
            </form>
            <a href="../index.html"> <button>Back to Home Page</button> </a>
    </body>
</html>
