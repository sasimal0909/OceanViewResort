package tests;

import static org.junit.jupiter.api.Assertions.*;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.BeforeEach;
import Dao.ReceptionistDao;
import Model.Receptionist;

public class ReceptionistDaoTest {

    private ReceptionistDao receptionistDao;

    @BeforeEach
    void setUp() {
        receptionistDao = new ReceptionistDao();
    }

    

    @Test
    void testLoginReceptionistSuccess() {
        
        String username = "sunil_admin";
        String password = "pass1234";

        
        Receptionist result = receptionistDao.loginReceptionist(username, password);

        
        assertNotNull(result, "");
        assertEquals("Sunil Perera", result.getFullName(), "");
    }

    @Test
    void testLoginReceptionistFailure() {
        
        String username = "sunil_admin";
        String password = "wrongpassword";

       
        Receptionist result = receptionistDao.loginReceptionist(username, password);

        
        assertNull(result, ").");
    }
}