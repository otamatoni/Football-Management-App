<%-- 
    Document   : deletePlayer
    Created on : 11 18, 23, 11:19:13 AM
    Author     : ccslearner
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import= "java.sql.*, footballApp.*"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Delete Player</title>
    </head>
    <body>
        <h1>Delete a player</h1>
        
        <form action = "deleteAplayer.jsp" method = "GET">
        <h3>Select a player to delete: </h3>
        <select id = "prof_to_delete" name = "prof_to_delete">
            <option>Profiles</option>
            <%
                try{
                    Class.forName("com.mysql.jdbc.Driver");
                    Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/dbfootball?useTimezone=true&serverTimezone=UTC&user=root&password=12345678");
                    Statement st = con.createStatement();
                    String q = "SELECT profileId, firstName, lastName From profiles";
                    ResultSet rs = st.executeQuery(q);
                    
                    
                    while (rs.next()){
                        String profiles_ids = rs.getString("profileId");
                        String profiles_firstName = rs.getString("firstName");
                        String profiles_lastName = rs.getString("lastName");
                        String concatenatedString = "["+profiles_ids + "] " + profiles_firstName + " " + profiles_lastName;
                        %>
                        <option value = "<%= profiles_ids%>"><%=concatenatedString%></option>
                        <%
                    }
                    con.close();
                    st.close();
                    rs.close();
                } catch (Exception e){
                    
                }
                
            %>
        </select><br><br><br>
        <input type ="submit" value ="Submit">
            <a href = "index.html"><button type="button">Back</button></a>
        </form>
    </body>
</html>
