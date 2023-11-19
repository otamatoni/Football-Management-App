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

import java.text.SimpleDateFormat;
import java.util.Calendar;
import java.util.Date;

public class Helpers {
    
    public Helpers(){
    
    }
    
    public boolean isValidName(String name) {
        return name != null && !name.trim().isEmpty() && name.matches("[a-zA-Z\\s]+") && name.length() <= 100;       
    }
    
    
    public boolean isValidDate (String dateString) {
        try {
            // Parsing the input string date to a Date object
            SimpleDateFormat dateFormat = new SimpleDateFormat("yyyy-MM-dd");
            Date inputDate = dateFormat.parse(dateString);

            // Getting today's date
            Date today = Calendar.getInstance().getTime();

            // Comparing the input date with today's date
            return inputDate.before(today);
        } catch (Exception e) {
            // Handle parsing exceptions (invalid date format, etc.)
            return false;
        }
    }
}
