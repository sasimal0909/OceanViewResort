package Controller;

import Dao.GuestDao;
import Model.Guest;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/AddGuest")
public class AddGuestServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;
    private GuestDao guestDao;

    @Override
    public void init() {
        guestDao = new GuestDao();
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // 1. Read form parameters
        String guestName = request.getParameter("guestName");
        String address   = request.getParameter("address");
        String phone     = request.getParameter("phone");
        String email     = request.getParameter("email");
        String idNumber  = request.getParameter("idNumber");

        // 2. Basic validation
        if (guestName == null || guestName.trim().isEmpty()
                || address  == null || address.trim().isEmpty()
                || phone    == null || phone.trim().isEmpty()
                || email    == null || email.trim().isEmpty()
                || idNumber == null || idNumber.trim().isEmpty()) {

            response.sendRedirect("addGuest.jsp?status=failed");
            return;
        }

        // 3. Build model
        Guest guest = new Guest(
            guestName.trim(),
            address.trim(),
            phone.trim(),
            email.trim(),
            idNumber.trim()
        );

        // 4. Persist via DAO
        boolean success = guestDao.addGuest(guest);

        // 5. Redirect with status
        if (success) {
            response.sendRedirect("addGuest.jsp?status=success");
        } else {
            response.sendRedirect("addGuest.jsp?status=failed");
        }
    }
}