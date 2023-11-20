<%-- 
    Document   : delete_contract_select
    Created on : 11 20, 23, 10:53:07 PM
    Author     : ccslearner
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Select Contract to Delete</title>
    </head>
    <body>
        <form action="delete_contract_verification.jsp">
            <jsp:useBean id="contractList" class="footballManagement.Contracts" scope="session"/>
            ID of Contract to Delete: <select id="contractId" name="contractId" value="">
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
            <a href="../index.html"> <button>Back to Home Page</button> </a>
    </body>
</html>
