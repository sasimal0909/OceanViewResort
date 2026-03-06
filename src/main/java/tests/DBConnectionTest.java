package tests;

import static org.junit.jupiter.api.Assertions.*;
import org.junit.jupiter.api.Test;
import java.sql.Connection;
import java.sql.SQLException;
import Dao.DBConnection;

public class DBConnectionTest {

    @Test
    void testGetConnectionSuccess() {
        try {
           
            Connection con = DBConnection.getConnection();
            
            
            assertNotNull(con, "Database සම්බන්ධතාවය සාර්ථකව පිහිටුවිය යුතුය.");
            
            
            assertFalse(con.isClosed(), "සම්බන්ධතාවය විවෘතව (Open) පැවතිය යුතුය.");
            
            
            con.close();
            
        } catch (SQLException e) {
            fail("Database සම්බන්ධතාවය ගොඩනැගීමේදී දෝෂයක් ඇති විය: " + e.getMessage());
        }
    }
}