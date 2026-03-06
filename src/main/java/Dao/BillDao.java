package Dao;

import Model.Bill;
import java.sql.*;

public class BillDao {

    
    public String generateBillNumber() {
        String sql = "SELECT COUNT(*) FROM bills";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) return String.format("BILL%05d", rs.getInt(1) + 1);
        } catch (SQLException e) { e.printStackTrace(); }
        return "BILL" + System.currentTimeMillis();
    }

    
    public boolean saveBill(Bill bill) {
        String sql = "INSERT INTO bills " +
                     "(bill_number, reservation_id, guest_id, room_id, " +
                     " nights_stayed, price_per_night, total_amount, bill_date) " +
                     "VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, bill.getBillNumber());
            ps.setInt   (2, bill.getReservationId());
            ps.setInt   (3, bill.getGuestId());
            ps.setInt   (4, bill.getRoomId());
            ps.setInt   (5, bill.getNightsStayed());
            ps.setDouble(6, bill.getPricePerNight());
            ps.setDouble(7, bill.getTotalAmount());
            ps.setDate  (8, bill.getBillDate());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); return false; }
    }

    
    public Bill getBillByReservationId(int reservationId) {
        String sql = "SELECT b.*, g.guest_name, ro.room_number, ro.room_type, " +
                     "r.check_in_date, r.check_out_date, r.reservation_number " +
                     "FROM bills b " +
                     "JOIN reservations r ON b.reservation_id = r.reservation_id " +
                     "JOIN guests g       ON b.guest_id = g.guest_id " +
                     "JOIN rooms  ro      ON b.room_id  = ro.room_id " +
                     "WHERE b.reservation_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, reservationId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) return mapRow(rs);
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return null;
    }

    
    public Bill getBillByNumber(String billNumber) {
        String sql = "SELECT b.*, g.guest_name, ro.room_number, ro.room_type, " +
                     "r.check_in_date, r.check_out_date, r.reservation_number " +
                     "FROM bills b " +
                     "JOIN reservations r ON b.reservation_id = r.reservation_id " +
                     "JOIN guests g       ON b.guest_id = g.guest_id " +
                     "JOIN rooms  ro      ON b.room_id  = ro.room_id " +
                     "WHERE b.bill_number = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, billNumber);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) return mapRow(rs);
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return null;
    }

    
    public boolean billExists(int reservationId) {
        String sql = "SELECT COUNT(*) FROM bills WHERE reservation_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, reservationId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) return rs.getInt(1) > 0;
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }

    private Bill mapRow(ResultSet rs) throws SQLException {
        Bill b = new Bill();
        b.setBillId         (rs.getInt   ("bill_id"));
        b.setBillNumber     (rs.getString("bill_number"));
        b.setReservationId  (rs.getInt   ("reservation_id"));
        b.setGuestId        (rs.getInt   ("guest_id"));
        b.setRoomId         (rs.getInt   ("room_id"));
        b.setNightsStayed   (rs.getInt   ("nights_stayed"));
        b.setPricePerNight  (rs.getDouble("price_per_night"));
        b.setTotalAmount    (rs.getDouble("total_amount"));
        b.setBillDate       (rs.getDate  ("bill_date"));
        b.setGuestName      (rs.getString("guest_name"));
        b.setRoomNumber     (rs.getString("room_number"));
        b.setRoomType       (rs.getString("room_type"));
        b.setCheckInDate    (rs.getDate  ("check_in_date"));
        b.setCheckOutDate   (rs.getDate  ("check_out_date"));
        b.setReservationNumber(rs.getString("reservation_number"));
        return b;
    }
}