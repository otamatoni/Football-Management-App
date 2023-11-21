<%-- 
    Document   : registerPlayertoClub
    Created on : 11 19, 23, 3:31:46 PM
    Author     : ccslearner
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*, footballApp.*, java.util.*,java.text.SimpleDateFormat"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Player Registration</title>
    </head>
    <body>
        <h1>REGISTER A PLAYER TO A CLUB !</h1>
        <h3>Choose a player: </h3> 
        <form action = "addtoclub.jsp" method = "GET"> 
        <select id = "player_to_register" name = "player_to_register">
        <option value="" disabled selected>Select Profile</option>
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
                } catch (Exception e){
                    
                }
        %>
        </select><br><br>
        <h3>Choose a club: </h3>
        
        <select id = "club_to_register_to" name = "club_to_register_to">
        <option value="" disabled selected>Select Club</option>
        <%
                try{
                    Class.forName("com.mysql.jdbc.Driver");
                    Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/dbfootball?useTimezone=true&serverTimezone=UTC&user=root&password=12345678");
                    Statement st = con.createStatement();
                    String q = "SELECT clubId, clubName FROM clubs";
                    ResultSet rs = st.executeQuery(q);
                    
                    
                    while (rs.next()){
                        String club_ids = rs.getString("clubId");
                        String club_Name = rs.getString("clubName");
                        String concatenatedString = "["+club_ids + "] " + club_Name;
                        
                        %>
                        <option value = "<%= club_ids%>"><%=concatenatedString%></option>
                        <%

                    }
                } catch (Exception e){
                    
                }
        %>
        </select><br><br>
        Contract End Date:<input type = "date" id ="contract_end_date" name = "contract_end_date"><br>
        Contract Value:<input type = "text" id ="contract_value" name = "contract_value"><br>
        
        
        
        <input type ="submit" value ="Submit">
            <a href = "index.html"><button type="button">Back</button></a>
        </form>

    </body>
</html>
