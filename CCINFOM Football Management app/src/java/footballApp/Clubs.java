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

import java.util.*;
import java.sql.*;

public class Clubs {

    private int clubId;
    private String clubName;
    private String hostCountry;
    private String hostCountryName;
    private boolean isActive;
    
    private ArrayList<Integer> clubIdList = new ArrayList<>();
    private ArrayList<String> clubNameList = new ArrayList<>();
    private ArrayList<String> hostCountryList = new ArrayList<>();
    private ArrayList<String> hostCountryNameList = new ArrayList<>();
    private ArrayList<Boolean> isActiveList = new ArrayList<>();
    
    public int getClubId() {
        return this.clubId;
    }
    
    public String getClubName() {
        return this.clubName;
    }
    
    public String getHostCountry() {
        return this.hostCountry;
    }
    
    public String getHostCountryName() {
        return this.hostCountryName;
    }

    public boolean getIsActive() {
        return isActive;
    }
    
    public ArrayList<Integer> getClubIdList () {
        return this.clubIdList;
    }
    
    public ArrayList<String> getClubNameList() {
        return this.clubNameList;
    }
    
    public ArrayList<String> getHostCountryList() {
        return this.hostCountryList;
    }
    
    public ArrayList<String> getHostCountryNameList() {
        return this.hostCountryNameList;
    }

    public ArrayList<Boolean> getIsActiveList() {
        return isActiveList;
     }
    
    public void setClubId (int clubId) {
        this.clubId = clubId;
    }
    
    public void setClubName (String clubName) {
        this.clubName = clubName;
    }
    
    public void setHostCountry (String hostCountry) {
        this.hostCountry = hostCountry;
    }

    public void setIsActive(boolean isActive) {
        this.isActive = isActive;
    }
    
    public String createClub() {
        try {
            Connection conn;
            conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/dbfootball?useTimezone=true&serverTimezone=UTC&user=root&password=12345678");

            PreparedStatement ps = conn.prepareStatement("SELECT MAX(clubId) + 1 AS nextId FROM clubs");
            ResultSet rst = ps.executeQuery();

            while (rst.next()) {
                this.clubId = rst.getInt("nextId");
            }

            ps = conn.prepareStatement("INSERT INTO clubs (clubId, clubName, hostCountry, isDeleted) VALUE (?, ?, ?, ?)");
            ps.setInt(1, this.clubId);
            ps.setString(2, this.clubName);
            ps.setString(3, this.hostCountry);
            ps.setBoolean(4, false);

            ps.executeUpdate();

            ps.close();
            conn.close();

            return "Create Club Success!";

        } catch (Exception e) {
            return e.getMessage();
        }
    }
    
    public void getClubsDisplay () {
        try {
            Connection conn;
            conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/dbfootball?useTimezone=true&serverTimezone=UTC&user=root&password=12345678");
            // System.out.println("Connection successful.");
            
            PreparedStatement ps = conn.prepareStatement("SELECT c.clubId, c.clubName, co.countryName, c.isDeleted FROM clubs c JOIN countries co ON c.hostCountry = co.countryCode");
            
            ResultSet rst = ps.executeQuery();
            
            this.clubIdList.clear();
            this.clubNameList.clear();
            this.hostCountryNameList.clear();
            this.isActiveList.clear();
            
            while(rst.next()) {
                this.clubId = rst.getInt("clubId");
                this.clubName = rst.getString("clubName");
                this.hostCountryName = rst.getString("countryName");
                this.isActive = rst.getBoolean("isDeleted");
                
                this.clubIdList.add(this.clubId);
                this.clubNameList.add(this.clubName);
                this.hostCountryNameList.add(this.hostCountryName);
                this.isActiveList.add(this.isActive);
            }
            
            ps.close();
            conn.close();
        }
        
        catch (Exception e){
            
        }
    }
    
    public void getClubsWhereCountryCode (String countryCode) {
        try {
            Connection conn;
            conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/dbfootball?useTimezone=true&serverTimezone=UTC&user=root&password=12345678");
            // System.out.println("Connection successful.");
            
            PreparedStatement ps = conn.prepareStatement("SELECT c.clubId, c.clubName, co.countryName, c.isDeleted FROM clubs c JOIN countries co ON c.hostCountry = co.countryCode WHERE c.hostCountry = ?");
            ps.setString(1, countryCode);
            
            ResultSet rst = ps.executeQuery();
            
            this.clubIdList.clear();
            this.clubNameList.clear();
            this.hostCountryNameList.clear();
            this.isActiveList.clear();
            
            while(rst.next()) {
                this.clubId = rst.getInt("clubId");
                this.clubName = rst.getString("clubName");
                this.hostCountryName = rst.getString("countryName");
                this.isActive = rst.getBoolean("isDeleted");
                
                this.clubIdList.add(this.clubId);
                this.clubNameList.add(this.clubName);
                this.hostCountryNameList.add(this.hostCountryName);
                this.isActiveList.add(this.isActive);
            }
            
            ps.close();
            conn.close();
        }
        
        catch (Exception e){
            
        }
    }
    
    public void getClub () {
        try {
            Connection conn;
            conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/dbfootball?useTimezone=true&serverTimezone=UTC&user=root&password=12345678");
            // System.out.println("Connection successful.");
            
            PreparedStatement ps = conn.prepareStatement("SELECT c.clubId, c.clubName, c.hostCountry, co.countryName, c.isDeleted AS hostCountryName FROM clubs c JOIN countries co ON c.hostCountry = co.countryCode WHERE c.clubId = ?");
            ps.setInt(1, this.clubId);
            
            ResultSet rst = ps.executeQuery();
            
            while(rst.next()) {
                this.clubId = rst.getInt("clubId");
                this.clubName = rst.getString("clubName");
                this.hostCountry = rst.getString("hostCountry");
                this.hostCountryName = rst.getString("hostCountryName");
                this.isActive = rst.getBoolean("isDeleted");
            }
            
            ps.close();
            conn.close();
        }
        
        catch (Exception e){
            
        }
    }
    
    public String updateClub () {
        try {
            Connection conn;
            conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/dbfootball?useTimezone=true&serverTimezone=UTC&user=root&password=12345678");
            // System.out.println("Connection successful.");
            
            PreparedStatement ps;
            

            ps = conn.prepareStatement("UPDATE clubs SET clubName = ?, hostCountry = ?, isDeleted = ? WHERE clubId = ?");
            ps.setString(1, this.clubName);
            ps.setString(2, this.hostCountry);
            ps.setBoolean(3, this.isActive);
            ps.setInt(4, this.clubId);

            ps.executeUpdate();

            ps.close();
            conn.close();
            return "Update Club Success!";
        }
        
        catch (Exception e){
            return e.getMessage();
        }
    }
    
    public String deleteClub () {
        try {
            Connection conn;
            conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/dbfootball?useTimezone=true&serverTimezone=UTC&user=root&password=12345678");
            // System.out.println("Connection successful.");
            
            PreparedStatement ps;
            
            ps = conn.prepareStatement("DELETE FROM transfers WHERE buyerId = ?");
            ps.setInt(1, this.clubId);
            ps.executeUpdate();
            
            ps = conn.prepareStatement("DELETE FROM transfers WHERE sellerId = ?");
            ps.setInt(1, this.clubId);
            ps.executeUpdate();
            
            ps = conn.prepareStatement("DELETE FROM careers WHERE clubId = ?");
            ps.setInt(1, this.clubId);
            ps.executeUpdate();
            
            ps = conn.prepareStatement("DELETE FROM contracts WHERE clubId = ?");
            ps.setInt(1, this.clubId);
            ps.executeUpdate();
            
            ps = conn.prepareStatement("DELETE FROM clubs WHERE clubId = ?");
            ps.setInt(1, this.clubId);
            ps.executeUpdate();
            
            ps.close();
            conn.close();
            return "Delete Club Success!";
        }
        
        catch (Exception e){
            return e.getMessage();
        }
    }
    
    public static void main (String[] args) {
        Clubs c = new Clubs();
        c.getClubsDisplay();
        for (int i = 0; i < c.getClubIdList().size(); i++)
        {
            System.out.println(c.getClubIdList().get(i));
        }
    }
}
