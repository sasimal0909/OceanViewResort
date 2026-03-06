package Controller;

import Dao.ReservationDao;
import Model.Guest;
import Model.Reservation;
import Model.Room;

import java.io.IOException;
import java.sql.Date;
import java.util.List;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/BookRoom")
public class BookRoomServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;
    private ReservationDao reservationDao;

    @Override
    public void init() { reservationDao = new ReservationDao(); }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        
        if ("searchGuest".equals(action)) {
            String keyword = request.getParameter("keyword");
            List<Guest> guests = reservationDao.searchGuests(keyword);
            request.setAttribute("guests", guests);
            request.setAttribute("keyword", keyword);
            request.getRequestDispatcher("bookRoom.jsp").forward(request, response);

        
        } else if ("searchRooms".equals(action)) {
            String guestId   = request.getParameter("guestId");
            String guestName = request.getParameter("guestName");
            String roomType  = request.getParameter("roomType");
            String checkIn   = request.getParameter("checkInDate");
            String checkOut  = request.getParameter("checkOutDate");

           
            if (checkIn != null && checkOut != null) {
                Date ci = Date.valueOf(checkIn);
                Date co = Date.valueOf(checkOut);
                if (!co.after(ci)) {
                    request.setAttribute("dateError", "Check-out date must be at least one day after check-in date.");
                    request.setAttribute("selectedGuestId",   guestId);
                    request.setAttribute("selectedGuestName", guestName);
                    request.setAttribute("roomType",          roomType);
                    request.setAttribute("checkInDate",       checkIn);
                    request.setAttribute("checkOutDate",      checkOut);
                    request.getRequestDispatcher("bookRoom.jsp").forward(request, response);
                    return;
                }
            }

            List<Room> availableRooms = reservationDao.getAvailableRooms(roomType, checkIn, checkOut);
            String reservationNumber  = reservationDao.generateReservationNumber();

            request.setAttribute("availableRooms",    availableRooms);
            request.setAttribute("reservationNumber", reservationNumber);
            request.setAttribute("selectedGuestId",   guestId);
            request.setAttribute("selectedGuestName", guestName);
            request.setAttribute("roomType",          roomType);
            request.setAttribute("checkInDate",       checkIn);
            request.setAttribute("checkOutDate",      checkOut);
            request.getRequestDispatcher("bookRoom.jsp").forward(request, response);

        
        } else if ("confirmBooking".equals(action)) {
            String reservationNumber = request.getParameter("reservationNumber");
            int    guestId           = Integer.parseInt(request.getParameter("guestId"));
            int    roomId            = Integer.parseInt(request.getParameter("roomId"));
            Date   checkIn           = Date.valueOf(request.getParameter("checkInDate"));
            Date   checkOut          = Date.valueOf(request.getParameter("checkOutDate"));

            Reservation reservation = new Reservation(reservationNumber, guestId, roomId, checkIn, checkOut);
            boolean success = reservationDao.addReservation(reservation);

            if (success) {
                response.sendRedirect("bookRoom.jsp?status=success&resNum=" + reservationNumber);
            } else {
                response.sendRedirect("bookRoom.jsp?status=failed");
            }
        }
    }
}