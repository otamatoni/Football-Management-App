public class Name {
    private String firstName;
    private String lastName;
    private String middileName;

    public Name (String firstName, String lastName, String middlename){
        this.firstName = firstName;
        this.lastName = lastName;
        this.middileName = middlename;
    }

    public String getFirstName() {
        return firstName;
    }

    public void setFirstName(String firstName) {
        this.firstName = firstName;
    }

    public String getLastName() {
        return lastName;
    }


}
