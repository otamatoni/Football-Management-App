/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package footballManagement;

import java.util.*;
import java.sql.*;

/**
 *
 * @author ccslearner
 */
public class Countries {
    private String countryCode;
    private String countryName;
    
    private ArrayList<String> countryCodeList = new ArrayList<>();
    private ArrayList<String> countryNameList = new ArrayList<>();
    
    public Countries() {}
    
    public String getCountryCode() {
        return this.countryCode;
    }
    
    public String getCountryName() {
        return this.countryName;
    }
    
    public ArrayList<String> getCountryCodeList() {
        return this.countryCodeList;
    }
    
    public ArrayList<String> getCountryNameList() {
        return this.countryNameList;
    }
    
    public void setCountryCode(String countryCode) {
        this.countryCode = countryCode;
    }
    
    public void setCountryName(String countryName) {
        this.countryName = countryName;
    }
    
    public boolean checkCurrentCountryCode() {
        if (this.countryCode.length() != 3) {
            return false;
        }
        
        for (int i = 0; i < this.countryCode.length(); i++) {
            if (this.countryCode.charAt(i) < 'A' || this.countryCode.charAt(i) > 'Z') {
                return false;
            }
        }
        
        return true;
    }
    
    public String createCountry() {
        try {
            this.countryCode = this.countryCode.trim().toUpperCase();
            
            if (!this.checkCurrentCountryCode()) {
                return "Country code must be alphabetic and must have three characters!";
            }
            
            Connection conn;
            conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/dbfootball?useTimezone=true&serverTimezone=UTC&user=root&password=12345678");
            // System.out.println("Connection successful.");
            
            PreparedStatement ps = conn.prepareStatement("INSERT INTO countries (countryCode, countryName) VALUE (?, ?)");
            ps.setString(1, this.getCountryCode());
            ps.setString(2, this.getCountryName());
            
            ps.executeUpdate();
            
            ps.close();
            conn.close();
            return "Create Country Success!";
        }
        
        catch (Exception e){
            return e.getMessage();
        }
    }
    
    public void getCountries() {
        try {
            Connection conn;
            conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/dbfootball?useTimezone=true&serverTimezone=UTC&user=root&password=12345678");
            // System.out.println("Connection successful.");
            
            PreparedStatement ps = conn.prepareStatement("SELECT countryCode, countryName FROM countries");
            
            ResultSet rst = ps.executeQuery();
            
            this.countryCodeList.clear();
            this.countryNameList.clear();
            
            while(rst.next()) {
                this.countryCode = rst.getString("countryCode");
                this.countryName = rst.getString("countryName");
                
                this.countryCodeList.add(this.countryCode);
                this.countryNameList.add(this.countryName);
            }
            
            ps.close();
            conn.close();
        }
        
        catch (Exception e){
            
        }
    }
    
    public void getCountry() {
        try {
            Connection conn;
            conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/dbfootball?useTimezone=true&serverTimezone=UTC&user=root&password=12345678");
            // System.out.println("Connection successful.");
            
            PreparedStatement ps = conn.prepareStatement("SELECT countryCode, countryName FROM countries WHERE countryCode = ?");
            ps.setString(1, this.countryCode);
            
            ResultSet rst = ps.executeQuery();
            
            while(rst.next()) {
                this.countryCode = rst.getString("countryCode");
                this.countryName = rst.getString("countryName");
            }
            
            ps.close();
            conn.close();
        }
        
        catch (Exception e){
            
        }
    }
    
    public String updateCountry () {
        try {
            Connection conn;
            conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/dbfootball?useTimezone=true&serverTimezone=UTC&user=root&password=12345678");
            // System.out.println("Connection successful.");
            
            PreparedStatement ps;
            
            ps = conn.prepareStatement("UPDATE countries SET countryName = ? WHERE countryCode = ?");
            ps.setString(1, this.countryName);
            ps.setString(2, this.countryCode);

            ps.executeUpdate();

            ps.close();
            conn.close();
            return "Update Country Success!";
  
        }
        
        catch (Exception e){
            return e.getMessage();
        }
    }
    
    public String deleteCountry () {
        try {
            Connection conn;
            conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/dbfootball?useTimezone=true&serverTimezone=UTC&user=root&password=12345678");
            // System.out.println("Connection successful.");
            
            PreparedStatement ps;
            
            ps = conn.prepareStatement("DELETE FROM careers WHERE clubId IN (SELECT cl.clubId FROM clubs cl WHERE cl.hostCountry = ?) OR playerId IN (SELECT p.profileId FROM profiles p WHERE p.nationality = ?)");
            ps.setString(1, this.countryCode);
            ps.setString(2, this.countryCode);
            ps.executeUpdate();
            
            ps = conn.prepareStatement("DELETE FROM contracts WHERE clubId IN (SELECT cl.clubId FROM clubs cl WHERE cl.hostCountry = ?) OR playerId IN (SELECT p.profileId FROM profiles p WHERE p.nationality = ?)");
            ps.setString(1, this.countryCode);
            ps.setString(2, this.countryCode);
            ps.executeUpdate();
            
            ps = conn.prepareStatement("DELETE FROM transfers WHERE buyerId IN (SELECT cl.clubId FROM clubs cl WHERE cl.hostCountry = ?) OR sellerId IN (SELECT cl2.clubId FROM clubs cl2 WHERE cl2.hostCountry = ?) OR playerId IN (SELECT p.profileId FROM profiles p WHERE p.nationality = ?)");
            ps.setString(1, this.countryCode);
            ps.setString(2, this.countryCode);
            ps.setString(3, this.countryCode);
            ps.executeUpdate();
            
            ps = conn.prepareStatement("DELETE FROM profiles WHERE nationality = ?");
            ps.setString(1, this.countryCode);
            ps.executeUpdate();
            
            ps = conn.prepareStatement("DELETE FROM clubs WHERE hostCountry = ?");
            ps.setString(1, this.countryCode);
            ps.executeUpdate();
            
            ps = conn.prepareStatement("DELETE FROM countries WHERE countryCode = ?");
            ps.setString(1, this.countryCode);
            ps.executeUpdate();
            
            ps.close();
            conn.close();
            return "Delete Country Success!";
        }
        
        catch (Exception e){
            return e.getMessage();
        }
    }
    
//    public static void main (String[] args) {
//        Countries c = new Countries();
//        c.setCountryCode("AAB");
//        c.updateCountry("AAC", "Aardvark Commune");
//    }
    
}
