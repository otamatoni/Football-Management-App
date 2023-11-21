<%-- 
    Document   : report1
    Created on : 11 19, 23, 11:48:40 AM
    Author     : ccslearner
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import= "java.sql.*, footballApp.*"%>
<!DOCTYPE html>
<html>
   <head>
      <title>Overall Performance</title>
      <meta charset="UTF-8">
      <meta name="viewport" content="width=device-width, initial-scale=1.0">
   </head>
   <body>
      <h2>Player Performance Report</h2>
      <form action="player_performance.jsp" method="post">
          
          
          <select id = "playerId" name = "playerId">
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
         
         <button type="submit" name="reportType" value="overall">Overall Performance</button>
         <button type="submit" name="reportType" value="yearly">Yearly Performance</button>
         <button type="submit" name="reportType" value="monthly">Monthly Performance</button>
         
         <% 
            try {
               String playerId = request.getParameter("playerId");
               String reportType = request.getParameter("reportType");
            
               Class.forName("com.mysql.jdbc.Driver");
               Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/dbfootball?useTimezone=true&serverTimezone=UTC&user=root&password=12345678");
               Statement stmt = con.createStatement();

               String sql = "";
               if ("overall".equals(reportType)) {
                  sql = "SELECT " +
                           "p.firstName, " +
                           "p.lastName, " +
                           "SUM(career.appearances) AS totalAppearances, " +
                           "SUM(career.goals) AS totalGoals, " +
                           "SUM(career.assists) AS totalAssists " +
                        "FROM profiles p " +
                        "JOIN careers career ON p.profileId = career.playerId " +
                        "JOIN clubs c ON career.clubId = c.clubId " +
                        "WHERE p.profileId = " + playerId;
               } else if ("yearly".equals(reportType)) {
                  sql = "SELECT " +
                           "p.firstName, " +
                           "p.lastName, " +
                           "YEAR(c.dateStart) AS contractYear, " +
                           "SUM(ca.appearances) AS yearlyAppearances, " +
                           "SUM(ca.goals) AS yearlyGoals, " +
                           "SUM(ca.assists) AS yearlyAssists " +
                        "FROM profiles p " +
                        "JOIN contracts c ON p.profileId = c.playerId " +
                        "JOIN careers ca ON c.contractId = ca.mostRecentContractId " +
                        "WHERE p.profileId = " + playerId +
                        " GROUP BY contractYear " +
                        "ORDER BY contractYear";
               } else if ("monthly".equals(reportType)) {
                  sql = "SELECT " +
                           "p.firstName, " +
                           "p.lastName, " +
                           "DATE_FORMAT(c.dateStart, '%Y-%m') AS contractMonth, " +
                           "SUM(ca.appearances) AS monthlyAppearances, " +
                           "SUM(ca.goals) AS monthlyGoals, " +
                           "SUM(ca.assists) AS monthlyAssists " +
                        "FROM profiles p " +
                        "JOIN contracts c ON p.profileId = c.playerId " +
                        "JOIN careers ca ON c.contractId = ca.mostRecentContractId " +
                        "WHERE p.profileId = " + playerId +
                        " GROUP BY contractMonth " +
                        "ORDER BY contractMonth";
               }

               ResultSet rs = stmt.executeQuery(sql);

               if (rs.next()) {
                  // Display player performance
         %>
                     <table border="1">
                           <tr>
                              <th>First Name</th>
                              <th>Last Name</th>
                              <% if ("overall".equals(reportType)) { %>
                                 <th>Total Appearances</th>
                                 <th>Total Goals</th>
                                 <th>Total Assists</th>
                              <% } else if ("yearly".equals(reportType)) { %>
                                 <th>Year</th>
                                 <th>Yearly Appearances</th>
                                 <th>Yearly Goals</th>
                                 <th>Yearly Assists</th>
                              <% } else if ("monthly".equals(reportType)) { %>
                                 <th>Month</th>
                                 <th>Monthly Appearances</th>
                                 <th>Monthly Goals</th>
                                 <th>Monthly Assists</th>
                              <% } %>
                           </tr>
         <%
                     do {
         %>
                           <tr>
                              <td><%= rs.getString("firstName") %></td>
                              <td><%= rs.getString("lastName") %></td>
                              <% if ("overall".equals(reportType)) { %>
                                 <td><%= rs.getInt("totalAppearances") %></td>
                                 <td><%= rs.getInt("totalGoals") %></td>
                                 <td><%= rs.getInt("totalAssists") %></td>
                              <% } else if ("yearly".equals(reportType)) { %>
                                 <td><%= rs.getInt("contractYear") %></td>
                                 <td><%= rs.getInt("yearlyAppearances") %></td>
                                 <td><%= rs.getInt("yearlyGoals") %></td>
                                 <td><%= rs.getInt("yearlyAssists") %></td>
                              <% } else if ("monthly".equals(reportType)) { %>
                                 <td><%= rs.getString("contractMonth") %></td>
                                 <td><%= rs.getInt("monthlyAppearances") %></td>
                                 <td><%= rs.getInt("monthlyGoals") %></td>
                                 <td><%= rs.getInt("monthlyAssists") %></td>
                              <% } %>
                           </tr>
         <%
                     } while (rs.next());
         %>
                     </table>
         <%
                  } else {
         %>
                     <p>No results found for the given player ID or report type.</p>
         <%
                  }
                  
                  rs.close();
                  stmt.close();
                  con.close();
               } catch (Exception e) {
                  
               } 
         %>
      </form>
   </body>
</html>