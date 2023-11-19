<%-- 
    Document   : countryEnum
    Created on : 11 17, 23, 8:01:44 PM
    Author     : ccslearner
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import= "java.sql.*, footballApp.*"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Registering a profile</title>
    </head>
    <body>
        <form action = "registerProfile.jsp" method = "GET">
            Player First Name:<input type = "text" id ="prof_FN_reg" name = "prof_FN_reg"><br>
            Player Last Name:<input type = "text" id ="prof_LN_reg" name = "prof_LN_reg"><br>
            Player Birth Date:<input type = "date" id ="prof_BD_reg" name = "prof_BD_reg"><br>
            <select id = "prof_nat_reg" name = "prof_nat_reg">
            <option>nationalities</option>
            <%
                try{
                    Class.forName("com.mysql.jdbc.Driver");
                    Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/dbfootball?useTimezone=true&serverTimezone=UTC&user=root&password=12345678");
                    Statement st = con.createStatement();
                    String q = "SELECT * FROM countries";
                    ResultSet rs = st.executeQuery(q);
                    
                    while (rs.next()){
                        %>
                        <option><%=rs.getString("countryName")%></option>
                        <%

                    }
                    rs.close();
                    st.close();
                    con.close();
                } catch (Exception e){
                    
                }
            %>
        </select><br><br><br>
            
            <input type ="submit" value ="Submit">
            <a href = "index.html"><button type="button">Back</button></a>
        </form>
    </body>
</html>
 