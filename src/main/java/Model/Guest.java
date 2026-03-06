package Model;

public class Guest {

    private int guestId;
    private String guestName;
    private String address;
    private String phone;
    private String email;
    private String idNumber;

    
    public Guest() {}

    
    public Guest(String guestName, String address, String phone, String email, String idNumber) {
        this.guestName = guestName;
        this.address   = address;
        this.phone     = phone;
        this.email     = email;
        this.idNumber  = idNumber;
    }

    // Getters and Setters
    public int getGuestId() { return guestId; }
    public void setGuestId(int guestId) { this.guestId = guestId; }

    public String getGuestName() { return guestName; }
    public void setGuestName(String guestName) { this.guestName = guestName; }

    public String getAddress() { return address; }
    public void setAddress(String address) { this.address = address; }

    public String getPhone() { return phone; }
    public void setPhone(String phone) { this.phone = phone; }

    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }

    public String getIdNumber() { return idNumber; }
    public void setIdNumber(String idNumber) { this.idNumber = idNumber; }
}