<%-- 
    Document   : filterPlayer
    Created on : 11 21, 23, 2:28:22 PM
    Author     : ccslearner
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Filter Player</title>
    </head>
    <body>
        <h1>FILTER</h1><br>
        <h3>Filter by: </h3><br>
        
        <form action="filterData.jsp" method="get">
            
        
            <label> 
                <input type = "radio" name = "filter" value = "yearFilter"> Filter by Year
            </label>
            <label> 
                <input type = "radio" name = "filter" value = "Nationality"> Filter by Nationality
            </label><br>
        
        <input type="submit" value="Submit">
        </form>
        <a href = "index.html"><button type="button">Back</button></a>
    </body>
</html>
