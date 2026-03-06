package Dao;

import Model.Receptionist;
import java.util.List;
import java.util.ArrayList;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class ReceptionistDao {

    
    public boolean registerReceptionist(Receptionist receptionist) {
        String query = "INSERT INTO receptionists (full_name, email, phone, address, username, password) VALUES (?, ?, ?, ?, ?, ?)";
        boolean rowInserted = false;
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(query)) {

            stmt.setString(1, receptionist.getFullName());
            stmt.setString(2, receptionist.getEmail());
            stmt.setString(3, receptionist.getPhone());
            stmt.setString(4, receptionist.getAddress());
            stmt.setString(5, receptionist.getUsername());
            stmt.setString(6, receptionist.getPassword());
            rowInserted = stmt.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return rowInserted;
    }

    
    public Receptionist loginReceptionist(String username, String password) {
        String query = "SELECT * FROM receptionists WHERE username = ? AND password = ?";
        Receptionist receptionist = null;

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(query)) {

            stmt.setString(1, username);
            stmt.setString(2, password);

            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    receptionist = new Receptionist();
                    receptionist.setId(rs.getInt("id"));
                    receptionist.setFullName(rs.getString("full_name"));
                    receptionist.setEmail(rs.getString("email"));
                    receptionist.setPhone(rs.getString("phone"));
                    receptionist.setAddress(rs.getString("address"));
                    receptionist.setUsername(rs.getString("username"));
                    receptionist.setPassword(rs.getString("password"));
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return receptionist;
    }
    
    
 
    public List<Receptionist> getAllReceptionists() {

        List<Receptionist> list = new ArrayList<>();

        String query = "SELECT * FROM receptionists";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(query);
             ResultSet rs = stmt.executeQuery()) {

            while (rs.next()) {

                Receptionist receptionist = new Receptionist();

                receptionist.setId(rs.getInt("id"));
                receptionist.setFullName(rs.getString("full_name"));
                receptionist.setEmail(rs.getString("email"));
                receptionist.setPhone(rs.getString("phone"));
                receptionist.setAddress(rs.getString("address"));
                receptionist.setUsername(rs.getString("username"));
                receptionist.setPassword(rs.getString("password"));

                list.add(receptionist);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return list;
    }
}