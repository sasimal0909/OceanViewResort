package Dao;

import Model.Guest;
import Model.Reservation;
import Model.Room;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ReservationDao {

    
    public List<Guest> searchGuests(String keyword) {
        List<Guest> list = new ArrayList<>();
        String sql = "SELECT * FROM guests WHERE guest_name LIKE ? OR id_number LIKE ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            String kw = "%" + keyword + "%";
            ps.setString(1, kw);
            ps.setString(2, kw);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Guest g = new Guest();
                    g.setGuestId(rs.getInt("guest_id"));
                    g.setGuestName(rs.getString("guest_name"));
                    g.setPhone(rs.getString("phone"));
                    g.setEmail(rs.getString("email"));
                    g.setIdNumber(rs.getString("id_number"));
                    g.setAddress(rs.getString("address"));
                    list.add(g);
                }
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    
    public List<Room> getAvailableRooms(String roomType, String checkIn, String checkOut) {
        List<Room> list = new ArrayList<>();
        String sql = "SELECT * FROM rooms " +
                     "WHERE room_type = ? " +
                     "AND status != 'Maintenance' " +
                     "AND room_id NOT IN (" +
                     "    SELECT room_id FROM reservations " +
                     "    WHERE status NOT IN ('CheckedOut','Cancelled') " +
                     "    AND check_in_date  < ? " +
                     "    AND check_out_date >= ? " +
                     ")";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, roomType);
            ps.setString(2, checkOut);
            ps.setString(3, checkIn);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Room r = new Room();
                    r.setId(rs.getInt("room_id"));
                    r.setRoomNumber(rs.getString("room_number"));
                    r.setRoomType(rs.getString("room_type"));
                    r.setPrice(rs.getDouble("price"));
                    r.setCapacity(rs.getInt("capacity"));
                    r.setDescription(rs.getString("description"));
                    r.setStatus(rs.getString("status"));
                    list.add(r);
                }
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    
    public String generateReservationNumber() {
        String prefix = "RES";
        String sql    = "SELECT COUNT(*) FROM reservations";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) return String.format("%s%05d", prefix, rs.getInt(1) + 1);
        } catch (SQLException e) { e.printStackTrace(); }
        return prefix + System.currentTimeMillis();
    }

    
    public boolean addReservation(Reservation reservation) {
        String sql = "INSERT INTO reservations " +
                     "(reservation_number, guest_id, room_id, check_in_date, check_out_date, status) " +
                     "VALUES (?, ?, ?, ?, ?, 'Pending')";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, reservation.getReservationNumber());
            ps.setInt   (2, reservation.getGuestId());
            ps.setInt   (3, reservation.getRoomId());
            ps.setDate  (4, reservation.getCheckInDate());
            ps.setDate  (5, reservation.getCheckOutDate());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); return false; }
    }

    
    public List<Reservation> getAllReservations() {
        List<Reservation> list = new ArrayList<>();
        String sql = "SELECT r.*, g.guest_name, ro.room_number, ro.room_type, ro.price AS room_price " +
                     "FROM reservations r " +
                     "JOIN guests g  ON r.guest_id = g.guest_id " +
                     "JOIN rooms  ro ON r.room_id  = ro.room_id " +
                     "ORDER BY r.created_at DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) list.add(mapRow(rs));
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }

    
    public Reservation getReservationById(int id) {
        String sql = "SELECT r.*, g.guest_name, ro.room_number, ro.room_type, ro.price AS room_price " +
                     "FROM reservations r " +
                     "JOIN guests g  ON r.guest_id = g.guest_id " +
                     "JOIN rooms  ro ON r.room_id  = ro.room_id " +
                     "WHERE r.reservation_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) return mapRow(rs);
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return null;
    }

    
    public boolean checkIn(int reservationId, int roomId) {
        String sqlRes  = "UPDATE reservations SET status='CheckedIn' WHERE reservation_id=?";
        String sqlRoom = "UPDATE rooms SET status='Booked' WHERE room_id=?";
        try (Connection conn = DBConnection.getConnection()) {
            conn.setAutoCommit(false);
            try (PreparedStatement ps1 = conn.prepareStatement(sqlRes);
                 PreparedStatement ps2 = conn.prepareStatement(sqlRoom)) {
                ps1.setInt(1, reservationId); ps2.setInt(1, roomId);
                ps1.executeUpdate(); ps2.executeUpdate();
                conn.commit(); return true;
            } catch (SQLException e) { conn.rollback(); e.printStackTrace(); return false; }
        } catch (SQLException e) { e.printStackTrace(); return false; }
    }

    
    public boolean checkOut(int reservationId, int roomId) {
        String sqlRes  = "UPDATE reservations SET status='CheckedOut' WHERE reservation_id=?";
        String sqlRoom = "UPDATE rooms SET status='Available' WHERE room_id=?";
        try (Connection conn = DBConnection.getConnection()) {
            conn.setAutoCommit(false);
            try (PreparedStatement ps1 = conn.prepareStatement(sqlRes);
                 PreparedStatement ps2 = conn.prepareStatement(sqlRoom)) {
                ps1.setInt(1, reservationId); ps2.setInt(1, roomId);
                ps1.executeUpdate(); ps2.executeUpdate();
                conn.commit(); return true;
            } catch (SQLException e) { conn.rollback(); e.printStackTrace(); return false; }
        } catch (SQLException e) { e.printStackTrace(); return false; }
    }

    
    public boolean cancelReservation(int reservationId) {
        String sql = "UPDATE reservations SET status='Cancelled' " +
                     "WHERE reservation_id=? AND status='Pending'";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, reservationId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); return false; }
    }

    
    public boolean updateCheckoutDate(int reservationId, Date newCheckoutDate) {
        String sql = "UPDATE reservations SET check_out_date=? " +
                     "WHERE reservation_id=? AND status='CheckedIn'";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setDate(1, newCheckoutDate);
            ps.setInt (2, reservationId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); return false; }
    }

    
    private Reservation mapRow(ResultSet rs) throws SQLException {
        Reservation res = new Reservation();
        res.setReservationId    (rs.getInt   ("reservation_id"));
        res.setReservationNumber(rs.getString("reservation_number"));
        res.setGuestId          (rs.getInt   ("guest_id"));
        res.setRoomId           (rs.getInt   ("room_id"));
        res.setCheckInDate      (rs.getDate  ("check_in_date"));
        res.setCheckOutDate     (rs.getDate  ("check_out_date"));
        res.setStatus           (rs.getString("status"));
        res.setGuestName        (rs.getString("guest_name"));
        res.setRoomNumber       (rs.getString("room_number"));
        res.setRoomType         (rs.getString("room_type"));
        res.setRoomPrice        (rs.getDouble("room_price"));
        return res;
    }
}