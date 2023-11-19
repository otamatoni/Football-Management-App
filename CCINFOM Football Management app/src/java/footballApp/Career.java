/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package footballApp;

/**
 *
 * @author ccslearner
 */
import java.sql.*;

public class Career {
   private int careerId;
   private int playerId;
   private int clubId;
   private int latestContractId;
   private int appearances;
   private int goals;
   private int assists;
   
   public Career() {

   }

   public Career(int careerId, int playerId, int clubId, int latestContractId, int appearances, int goals, int assists) {
      this.careerId = careerId;
      this.playerId = playerId;
      this.clubId = clubId;
      this.latestContractId = latestContractId;
      this.appearances = appearances;
      this.goals = goals;
      this.assists = assists;
   }
   
   public Career(){

    }
   public int createCareer() {
      try{
         Connection connection;
         connection = DriverManager.getConnection("jdbc:mysql://localhost:3306/dbfootball?useTimezone=true&serverTimezone=UTC&user=root&password=12345678");
         System.out.println("Connection SUCCESS!");
         
         PreparedStatement prepStatement = connection.prepareStatement("SELECT MAX(careerId) + 1 AS newId FROM careers");

         ResultSet resultSet = prepStatement.executeQuery();

         while (resultSet.next()){
            this.careerId = resultSet.getInt("newId");
         }
         
         prepStatement = connection.prepareStatement("INSERT INTO careers VALUE(?,?,?,?,?,?,?)");
         prepStatement.setInt(1, this.careerId);
         prepStatement.setInt(2, this.playerId);
         prepStatement.setInt(3, this.clubId);
         prepStatement.setInt(4, this.latestContractId);
         prepStatement.setInt(5, this.appearances);
         prepStatement.setInt(6, this.goals);
         prepStatement.setInt(7, this.assists);
         
         prepStatement.executeUpdate();
         prepStatement.close();
         connection.close();
         return 1;
      } catch (Exception e){
         System.out.println("Error!");
         return 0;
      }
   }

   // Getters
   public int getCareerId() {
      return careerId;
   }

   public int getPlayerId() {
         return playerId;
   }

   public int getClubId() {
         return clubId;
   }

   public int getLatestContractId() {
         return latestContractId;
   }

   public int getAppearances() {
         return appearances;
   }

   public int getGoals() {
         return goals;
   }

   public int getAssists() {
         return assists;
   }
<<<<<<< HEAD:CCINFOM Football Management app/src/java/Careers.java

   // Setters
   public void setCareerId(int careerId) {
      this.careerId = careerId;
   }

   public void setPlayerId(int playerId) {
      this.playerId = playerId;
   }

   public void setClubId(int clubId) {
      this.clubId = clubId;
   }

   public void setLatestContractId(int latestContractId) {
      this.latestContractId = latestContractId;
   }

   public void setAppearances(int appearances) {
      this.appearances = appearances;
   }

   public void setGoals(int goals) {
      this.goals = goals;
   }

   public void setAssists(int assists) {
      this.assists = assists;
   }
}
=======
}
>>>>>>> 9aa3e678675ac5b470150b11568ccf9a1039fb4f:CCINFOM Football Management app/src/java/footballApp/Career.java
