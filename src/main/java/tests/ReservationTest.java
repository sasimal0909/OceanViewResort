package tests;

import static org.junit.jupiter.api.Assertions.*;
import org.junit.jupiter.api.Test;
import Model.Reservation;
import java.sql.Date;

public class ReservationTest {

    @Test
    void testReservationConstructorAndGetters() {
        
        String resNum = "RES-2026-001";
        int guestId = 10;
        int roomId = 5;
        Date checkIn = Date.valueOf("2026-03-10");
        Date checkOut = Date.valueOf("2026-03-15");

        
        Reservation res = new Reservation(resNum, guestId, roomId, checkIn, checkOut);

        
        assertEquals(resNum, res.getReservationNumber());
        assertEquals(guestId, res.getGuestId());
        assertEquals(roomId, res.getRoomId());
        assertEquals(checkIn, res.getCheckInDate());
        assertEquals(checkOut, res.getCheckOutDate());
        assertEquals("Pending", res.getStatus(), "නව වෙන්කිරීමක තත්ත්වය 'Pending' විය යුතුය.");
    }

    @Test
    void testJoinFieldsSetters() {
        Reservation res = new Reservation();
        
        
        res.setGuestName("Kamal Gunaratne");
        res.setRoomPrice(7500.00);
        res.setRoomType("Deluxe Double");

        assertEquals("Kamal Gunaratne", res.getGuestName());
        assertEquals(7500.00, res.getRoomPrice());
        assertEquals("Deluxe Double", res.getRoomType());
    }
}