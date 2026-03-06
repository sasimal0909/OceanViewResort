package Model;

import java.sql.Date;

public class Reservation {

    private int    reservationId;
    private String reservationNumber;
    private int    guestId;
    private int    roomId;
    private Date   checkInDate;
    private Date   checkOutDate;
    private String status;

    // JOIN display fields
    private String guestName;
    private String roomNumber;
    private String roomType;
    private double roomPrice; 

    public Reservation() {}

    public Reservation(String reservationNumber, int guestId, int roomId,
                       Date checkInDate, Date checkOutDate) {
        this.reservationNumber = reservationNumber;
        this.guestId           = guestId;
        this.roomId            = roomId;
        this.checkInDate       = checkInDate;
        this.checkOutDate      = checkOutDate;
        this.status            = "Pending";
    }

    public int    getReservationId()     { return reservationId; }
    public void   setReservationId(int v){ this.reservationId = v; }

    public String getReservationNumber()     { return reservationNumber; }
    public void   setReservationNumber(String v){ this.reservationNumber = v; }

    public int    getGuestId()           { return guestId; }
    public void   setGuestId(int v)      { this.guestId = v; }

    public int    getRoomId()            { return roomId; }
    public void   setRoomId(int v)       { this.roomId = v; }

    public Date   getCheckInDate()       { return checkInDate; }
    public void   setCheckInDate(Date v) { this.checkInDate = v; }

    public Date   getCheckOutDate()      { return checkOutDate; }
    public void   setCheckOutDate(Date v){ this.checkOutDate = v; }

    public String getStatus()            { return status; }
    public void   setStatus(String v)    { this.status = v; }

    public String getGuestName()         { return guestName; }
    public void   setGuestName(String v) { this.guestName = v; }

    public String getRoomNumber()        { return roomNumber; }
    public void   setRoomNumber(String v){ this.roomNumber = v; }

    public String getRoomType()          { return roomType; }
    public void   setRoomType(String v)  { this.roomType = v; }

    public double getRoomPrice()         { return roomPrice; }
    public void   setRoomPrice(double v) { this.roomPrice = v; }
}