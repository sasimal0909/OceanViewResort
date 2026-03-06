package Controller;

import Dao.BillDao;

import Dao.GuestDao;
import Dao.ReservationDao;
import Model.Bill;
import Model.Guest;
import Model.Reservation;

import java.io.IOException;
import java.sql.Date;
import java.text.NumberFormat;
import java.time.temporal.ChronoUnit;
import java.util.Locale;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/GenerateBill")
public class GenerateBillServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;
    private ReservationDao reservationDao;
    
    private BillDao        billDao;
    private GuestDao       guestDao;

    @Override
    public void init() {
        reservationDao = new ReservationDao();
       
        billDao        = new BillDao();
        guestDao       = new GuestDao();
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int reservationId = Integer.parseInt(request.getParameter("reservationId"));
        int roomId        = Integer.parseInt(request.getParameter("roomId"));

        
        if (billDao.billExists(reservationId)) {
            Bill existing = billDao.getBillByReservationId(reservationId);
            
            reservationDao.checkOut(reservationId, roomId);
            response.sendRedirect("printBill.jsp?billNumber=" + existing.getBillNumber() + "&receipt=true");
            return;
        }

        Reservation res = reservationDao.getReservationById(reservationId);
        if (res == null) {
            response.sendRedirect("printBill.jsp?reservationId=" + reservationId + "&status=error");
            return;
        }

        
        long nights = ChronoUnit.DAYS.between(
            res.getCheckInDate().toLocalDate(),
            res.getCheckOutDate().toLocalDate()
        );
        if (nights < 1) nights = 1;

        
        double pricePerNightLKR = res.getRoomPrice();
        double totalAmountLKR   = nights * pricePerNightLKR;

        String billNumber = billDao.generateBillNumber();
        Date   billDate   = new Date(System.currentTimeMillis());

        Bill bill = new Bill(
            billNumber,
            reservationId,
            res.getGuestId(),
            res.getRoomId(),
            (int) nights,
            pricePerNightLKR,
            totalAmountLKR,
            billDate
        );

        boolean saved = billDao.saveBill(bill);
        if (saved) {
            
            reservationDao.checkOut(reservationId, roomId);
            
         
            Bill  fullBill = billDao.getBillByNumber(billNumber);
            Guest guest    = guestDao.getGuestById(res.getGuestId());
            sendBillMessage(fullBill, guest);
            
  
            
         
            response.sendRedirect("printBill.jsp?billNumber=" + billNumber + "&receipt=true");
        } else {
            response.sendRedirect("printBill.jsp?reservationId=" + reservationId + "&status=error");
        }
    }
    
    

     void sendBillMessage(Bill bill, Guest guest) {
        if (bill == null || guest == null) {
            System.err.println("sendBillMessage: bill or guest is null — skipping.");
            return;
        }

        String body      = composeBillMessage(bill);
        String recipient = (guest.getEmail() != null && !guest.getEmail().isBlank())
                            ? guest.getEmail() : guest.getPhone();
        String channel   = (guest.getEmail() != null && !guest.getEmail().isBlank())
                            ? "EMAIL" : "SMS";

        System.out.println("=================================================");
        System.out.println("Sending " + channel + " to " + recipient);
        System.out.println("=================================================");
        System.out.println(body);
        System.out.println("=================================================");
    }

    
    private String composeBillMessage(Bill bill) {
        NumberFormat nf = NumberFormat.getNumberInstance(Locale.US);
        nf.setMinimumFractionDigits(2);
        nf.setMaximumFractionDigits(2);

        return "Ocean View Resort - Bill Receipt\n"
             + "\n"
             + "Guest Name: " + bill.getGuestName()                   + "\n"
             + "Room Number: " + bill.getRoomNumber()                  + "\n"
             + "Check-in Date: " + bill.getCheckInDate()                 + "\n"
             + "Check-out Date: " + bill.getCheckOutDate()                + "\n"
             + "Nights Stayed: " + bill.getNightsStayed()                + "\n"
             + "\n"
             + "Price per Night: LKR " + nf.format(bill.getPricePerNight()) + "\n"
             + "Total Amount: LKR " + nf.format(bill.getTotalAmount())   + "\n"
             + "\n"
             + "Thank you for staying with Ocean View Resort.\n"
             + "We hope to see you again!";
    }
    
    
    
}