/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package footballManagement;

/**
 *
 * @author ccslearner
 */
import java.sql.*;
import java.util.*;

public class Profiles {
    //Insert fields
    private int profileId;
    private String firstName;
    private String lastName;
    private java.sql.Date birthDate;
    private String nationality;
    
    private ArrayList<Integer> profileIdList = new ArrayList<>();
    private ArrayList<String> firstNameList = new ArrayList<>();
    private ArrayList<String> lastNameList = new ArrayList<>();
           
    public Profiles(){
        
    }
    
    //Insert Constructors
    public Profiles(String firstName, String lastName, java.sql.Date birthDate, String nationality) {
        try{
            this.firstName = firstName;
            this.lastName = lastName;
            this.birthDate = birthDate;
            this.nationality = nationality;
        } catch (Exception e){
            System.out.println("ERROR");
        }
    }
    
    public ArrayList<Integer> getProfileIdList() {
        return this.profileIdList;
    }
    
    public ArrayList<String> getFirstNameList() {
        return this.firstNameList;
    }
    
    public ArrayList<String> getLastNameList() {
        return this.lastNameList;
    }
    
    public void getProfilesChoices () {
        try {
            Connection conn;
            conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/dbfootball?useTimezone=true&serverTimezone=UTC&user=root&password=12345678");
            // System.out.println("Connection successful.");
            
            PreparedStatement ps = conn.prepareStatement("SELECT p.profileId, p.firstName, p.lastName FROM profiles p");
            
            ResultSet rst = ps.executeQuery();
            
            this.profileIdList.clear();
            this.firstNameList.clear();
            this.lastNameList.clear();
            
            while(rst.next()) {
                this.profileId = rst.getInt("profileId");
                this.firstName = rst.getString("firstName");
                this.lastName = rst.getString("lastName");
                
                this.profileIdList.add(this.profileId);
                this.firstNameList.add(this.firstName);
                this.lastNameList.add(this.lastName);
            }
            
            ps.close();
            conn.close();
        }
        catch (Exception e) {
            
        }
    }
    
    public int register_profile() {
        try{
            Connection conn;
            conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/dbfootball?useTimezone=true&serverTimezone=UTC&user=root&password=12345678");
            System.out.println("Connection SUCCESS!");
            
            PreparedStatement stmt = conn.prepareStatement("SELECT MAX(profileId) + 1 AS newId FROM profiles");

            ResultSet rst = stmt.executeQuery();

            while (rst.next()){
               this.profileId = rst.getInt("newId");
            }
            
            if(this.firstName == "" || this.lastName == "" || this.birthDate == null || this.nationality == ""){
                return 0;
            }
            
            stmt = conn.prepareStatement("INSERT INTO profiles VALUE(?,?,?,?,?)");
            stmt.setInt(1,this.profileId);
            stmt.setString(2,this.firstName);
            stmt.setString(3,this.lastName);
            stmt.setDate(4,this.birthDate);
            stmt.setString(5,this.nationality);
            
            stmt.executeUpdate();
            stmt.close();
            conn.close();
            return 1;
            
        } catch (Exception e){
            System.out.println("Error!");
            return 0;
        }
    }

    public java.sql.Date getBirthDate() {
        return birthDate;
    }

    public String getFirstName() {
        return firstName;
    }

    public String getLastName() {
        return lastName;
    }

    public String getNationality() {
        return nationality;
    }

    public int getProfileId() {
        return profileId;
    }

    public void setBirthDate(java.sql.Date birthDate) {
        this.birthDate = birthDate;
    }

    public void setFirstName(String firstName) {
        this.firstName = firstName;
    }

    public void setLastName(String lastName) {
        this.lastName = lastName;
    }

    public void setNationality(String nationality) {
        this.nationality = nationality;
    }

    
//    public static void main (String[] args) {
//        Profiles p = new Profiles();
//        p.getProfilesChoices();
//        System.out.println("hi");
//        for (int i = 0; i < p.getProfileIdList().size(); i++) {
//            System.out.println(p.getProfileIdList().get(i));
//        }
//        
//    }
    
}