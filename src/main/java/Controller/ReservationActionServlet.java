package Controller;

import Dao.ReservationDao;
import Model.Reservation;

import java.io.IOException;
import java.sql.Date;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/ReservationAction")
public class ReservationActionServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;
    private ReservationDao reservationDao;

    @Override
    public void init() { reservationDao = new ReservationDao(); }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action     = request.getParameter("action");
        int reservationId = Integer.parseInt(request.getParameter("reservationId"));
        int roomId        = Integer.parseInt(request.getParameter("roomId"));

        
        if ("checkIn".equals(action)) {
            boolean success = reservationDao.checkIn(reservationId, roomId);
            response.sendRedirect("viewRooms.jsp?status=" + (success ? "success" : "failed")
                    + "&action=checkIn&id=" + reservationId);

        
        } else if ("checkOut".equals(action)) {
            Reservation res = reservationDao.getReservationById(reservationId);
            if (res != null) {
                Date today             = new Date(System.currentTimeMillis());
                Date scheduledCheckout = res.getCheckOutDate();
                // Early checkout guard
                if (today.before(scheduledCheckout)) {
                    response.sendRedirect("viewRooms.jsp?status=earlyCheckout&id="
                            + reservationId + "&scheduledDate=" + scheduledCheckout);
                    return;
                }
            }
            
            response.sendRedirect("printBill.jsp?reservationId=" + reservationId + "&roomId=" + roomId);

        
        } else if ("cancel".equals(action)) {
            boolean success = reservationDao.cancelReservation(reservationId);
            response.sendRedirect("viewRooms.jsp?status=" + (success ? "cancelled" : "cancelFailed")
                    + "&id=" + reservationId);

        
        } else if ("updateCheckout".equals(action)) {
            String newDateStr = request.getParameter("newCheckoutDate");
            if (newDateStr == null || newDateStr.isEmpty()) {
                response.sendRedirect("viewRooms.jsp?status=failed&id=" + reservationId);
                return;
            }

            Reservation res = reservationDao.getReservationById(reservationId);
            Date newDate    = Date.valueOf(newDateStr);

            
            if (res != null && !newDate.after(res.getCheckInDate())) {
                response.sendRedirect("viewRooms.jsp?status=sameDateError&id=" + reservationId);
                return;
            }

            boolean success = reservationDao.updateCheckoutDate(reservationId, newDate);
            response.sendRedirect("viewRooms.jsp?status=" + (success ? "dateUpdated" : "failed")
                    + "&id=" + reservationId);
        }
    }
}