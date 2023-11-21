<%-- 
    Document   : updateAplayer
    Created on : 11 18, 23, 7:48:53 PM
    Author     : ccslearner
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import= "java.sql.*, footballApp.*, java.util.*,java.text.ParseException,java.text.SimpleDateFormat"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>updating player</title>
    </head>
    <body>
        <%String res = request.getParameter("prof_to_update");%>
        <form action = "updateAplayer.jsp" method = "GET">
            <input type="hidden" name="player_id" value="<%= res %>">
            Player Id : <%= res%><br>
            Player First Name:<input type = "text" id ="prof_FN_reg" name = "prof_FN_reg"><br>
            Player Last Name:<input type = "text" id ="prof_LN_reg" name = "prof_LN_reg"><br>
            Player Birth Date:<input type = "date" id ="prof_BD_reg" name = "prof_BD_reg"><br>
            <select id = "prof_nat_up" name = "prof_nat_up">
            <option value="" disabled selected>Select Nationality</option>
            <%
                try{
                    Class.forName("com.mysql.jdbc.Driver");
                    Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/dbfootball?useTimezone=true&serverTimezone=UTC&user=root&password=12345678");
                    Statement st = con.createStatement();
                    String q = "SELECT * FROM countries";
                    ResultSet rs = st.executeQuery(q);
                    
                    while (rs.next()){
                        String countryCode = rs.getString("countryCode");
                        %>
 
                        <option value="<%=countryCode%>"><%=rs.getString("countryName")%></option>
                        <%

                    }
                    rs.close();
                    st.close();
                    con.close();
                } catch (Exception e){
                    
                }
            %>
        
        </select><br><br><br>
            <label> 
                <input type = "radio" name = "isDeleted" value = "1"> Deleted
            </label>
            <label> 
                <input type = "radio" name = "isDeleted" value = "0" checked="checked"> Undeleted
            </label><br>
            <input type ="submit" value ="Submit">
            <a href = "index.html"><button type="button">Back</button></a>
        </form>
    </body>
</html>


