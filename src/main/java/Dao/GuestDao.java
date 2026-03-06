package Dao;

import Model.Guest;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

public class GuestDao {

    
    public boolean addGuest(Guest guest) {
        String query = "INSERT INTO guests (guest_name, address, phone, email, id_number) "
                     + "VALUES (?, ?, ?, ?, ?)";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(query)) {

            stmt.setString(1, guest.getGuestName());
            stmt.setString(2, guest.getAddress());
            stmt.setString(3, guest.getPhone());
            stmt.setString(4, guest.getEmail());
            stmt.setString(5, guest.getIdNumber());

            return stmt.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    

    
    public Guest getGuestById(int guestId) {
        String sql = "SELECT guest_id, guest_name, address, phone, email, id_number "
                   + "FROM guests WHERE guest_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, guestId);
            try (java.sql.ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    Guest g = new Guest();
                    g.setGuestId  (rs.getInt   ("guest_id"));
                    g.setGuestName(rs.getString("guest_name"));
                    g.setAddress  (rs.getString("address"));
                    g.setPhone    (rs.getString("phone"));
                    g.setEmail    (rs.getString("email"));
                    g.setIdNumber (rs.getString("id_number"));
                    return g;
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }
    
    
}