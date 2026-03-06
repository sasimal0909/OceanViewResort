package Model;

import java.sql.Date;

public class Bill {

    private int    billId;
    private String billNumber;
    private int    reservationId;
    private int    guestId;
    private int    roomId;
    private int    nightsStayed;
    private double pricePerNight;
    private double totalAmount;
    private Date   billDate;

    
    private String guestName;
    private String roomNumber;
    private String roomType;
    private Date   checkInDate;
    private Date   checkOutDate;
    private String reservationNumber;

    public Bill() {}

    public Bill(String billNumber, int reservationId, int guestId, int roomId,
                int nightsStayed, double pricePerNight, double totalAmount, Date billDate) {
        this.billNumber     = billNumber;
        this.reservationId  = reservationId;
        this.guestId        = guestId;
        this.roomId         = roomId;
        this.nightsStayed   = nightsStayed;
        this.pricePerNight  = pricePerNight;
        this.totalAmount    = totalAmount;
        this.billDate       = billDate;
    }

   
    public int    getBillId()           { return billId; }
    public void   setBillId(int v)      { this.billId = v; }

    public String getBillNumber()           { return billNumber; }
    public void   setBillNumber(String v)   { this.billNumber = v; }

    public int    getReservationId()        { return reservationId; }
    public void   setReservationId(int v)   { this.reservationId = v; }

    public int    getGuestId()              { return guestId; }
    public void   setGuestId(int v)         { this.guestId = v; }

    public int    getRoomId()               { return roomId; }
    public void   setRoomId(int v)          { this.roomId = v; }

    public int    getNightsStayed()         { return nightsStayed; }
    public void   setNightsStayed(int v)    { this.nightsStayed = v; }

    public double getPricePerNight()        { return pricePerNight; }
    public void   setPricePerNight(double v){ this.pricePerNight = v; }

    public double getTotalAmount()          { return totalAmount; }
    public void   setTotalAmount(double v)  { this.totalAmount = v; }

    public Date   getBillDate()             { return billDate; }
    public void   setBillDate(Date v)       { this.billDate = v; }

    // JOIN display fields
    public String getGuestName()            { return guestName; }
    public void   setGuestName(String v)    { this.guestName = v; }

    public String getRoomNumber()           { return roomNumber; }
    public void   setRoomNumber(String v)   { this.roomNumber = v; }

    public String getRoomType()             { return roomType; }
    public void   setRoomType(String v)     { this.roomType = v; }

    public Date   getCheckInDate()          { return checkInDate; }
    public void   setCheckInDate(Date v)    { this.checkInDate = v; }

    public Date   getCheckOutDate()         { return checkOutDate; }
    public void   setCheckOutDate(Date v)   { this.checkOutDate = v; }

    public String getReservationNumber()        { return reservationNumber; }
    public void   setReservationNumber(String v){ this.reservationNumber = v; }
}