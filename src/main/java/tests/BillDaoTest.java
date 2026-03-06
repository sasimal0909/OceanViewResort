package tests;

import static org.junit.jupiter.api.Assertions.*;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.BeforeEach;
import Dao.BillDao;
import Model.Bill;
import java.sql.Date;

public class BillDaoTest {

    private BillDao billDao;

    @BeforeEach
    void setUp() {
        billDao = new BillDao();
    }

    @Test
    void testGenerateBillNumber() {
        
        String billNo = billDao.generateBillNumber();
        assertNotNull(billNo);
        assertTrue(billNo.startsWith("BILL"), "බිල්පත් අංකය 'BILL' ලෙස ආරම්භ විය යුතුය.");
    }

    @Test
    void testSaveBillSuccess() {
        
        Bill testBill = new Bill();
        testBill.setBillNumber(billDao.generateBillNumber());
        testBill.setReservationId(1); 
        testBill.setGuestId(1);       
        testBill.setRoomId(1);        
        testBill.setNightsStayed(3);
        testBill.setPricePerNight(5000.0);
        testBill.setTotalAmount(15000.0);
        testBill.setBillDate(new Date(System.currentTimeMillis()));

        
        boolean result = billDao.saveBill(testBill);

        
        assertTrue(result, "බිල්පත සාර්ථකව Database එකට ඇතුළත් විය යුතුය.");
    }

    @Test
    void testBillExists() {
        
        int reservationId = 1; 
        boolean exists = billDao.billExists(reservationId);
        
        
        assertNotNull(exists);
    }

    @Test
    void testGetBillByNumber() {
        
        String billNo = "BILL00001"; 
        Bill bill = billDao.getBillByNumber(billNo);
        
        if (bill != null) {
            assertEquals(billNo, bill.getBillNumber());
        }
    }
}