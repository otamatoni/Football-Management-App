<%-- 
    Document   : search_contract
    Created on : 11 21, 23, 4:32:37 PM
    Author     : ccslearner
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.*, footballManagement.*, java.text.*"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Select Contract To Search</title>
    </head>
    <body>
            <jsp:useBean id="contractList" class="footballManagement.Contracts" scope="session"/>
            <jsp:useBean id="contract" class="footballManagement.Contracts" scope="session"/>
        <form action="search_contract.jsp">
            ID of Contract to Display: <select id="contractId" name="contractId" value="">
                <%
                    contractList.getContractIds();
                    for (int i = 0; i < contractList.getContractIdList().size(); i++) {
                %>
                <option value="<%=contractList.getContractIdList().get(i)%>"><%=contractList.getContractIdList().get(i)%></option>
                <%}
                %>
            </select><br>
            <input type="submit" value="Select" name="selectButton" />
        </form>
            
            <%
            if (request.getParameter("contractId") == null) {}
            
            else {
                SimpleDateFormat df = new SimpleDateFormat("MMMM dd, yyyy");
                contract.setContractId(Integer.parseInt(request.getParameter("contractId")));
                contract.getContract();
            
        %>
        <h1>Contract Id</h1>
                <%=contract.getContractId()%>
                <h1>Player Name</h1>
                <%=contract.getPlayerName()%>
                <h1>Club Name</h1>
                <%=contract.getClubName()%>
                <h1>Date Start</h1>
                <%=df.format(contract.getDateStart())%>
                <h1>Date End</h1>
                <%=df.format(contract.getDateEnd())%>
                <h1>Salary</h1>
                <%=String.format("%,.2f", contract.getSalary())%> <br>
        
        <%}%>
            <a href="../index.html"> <button>Back to Home Page</button> </a>
    </body>
</html>
