package tests;

import static org.junit.jupiter.api.Assertions.*;
import org.junit.jupiter.api.Test;
import Model.Room;

public class RoomTest {

    @Test
    void testRoomConstructorAndGetters() {
        
        String roomNo = "R-101";
        String type = "Deluxe Double";
        double price = 8500.00;
        int capacity = 2;
        String desc = "Sea view with balcony";

        
        Room room = new Room(roomNo, type, price, capacity, desc);

        
        assertEquals(roomNo, room.getRoomNumber());
        assertEquals(type, room.getRoomType());
        assertEquals(price, room.getPrice());
        assertEquals(capacity, room.getCapacity());
        assertEquals(desc, room.getDescription());
        assertEquals("Available", room.getStatus(), "අලුතින් සාදන කාමරයක Status එක 'Available' විය යුතුය.");
    }

    @Test
    void testRoomSetters() {
        
        Room room = new Room();
        
        
        room.setRoomNumber("B-303");
        room.setStatus("Occupied");
        room.setCapacity(4);
        
        
        assertEquals("B-303", room.getRoomNumber());
        assertEquals("Occupied", room.getStatus());
        assertEquals(4, room.getCapacity());
    }
}