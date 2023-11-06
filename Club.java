public class Club {
    int clubid;
    String clubName;
    String hostCountry;
    Profile[] profiles;
    float money;

    public Club(int clubid, String clubName, String hostCountry, Profile[] profiles, float money){
        this.clubid = clubid;
        this.clubName = clubName;
        this.hostCountry = hostCountry;
        this.profiles = profiles;
        this.money = money;
    }

    public Club(int clubid, String clubName, String hostCountry, float money){
        this.clubid = clubid;
        this.clubName = clubName;
        this.hostCountry = hostCountry;
        this.money = money;
    }

    public boolean deposit (float money){
        if (money > 0){
           this.money += money; 
           return true;
        }
        return false;
    }

    public boolean withdraw (float money){
        if (money > 0){
           this.money -= money; 
           return true;
        }
        return false;
    }
}  
