package Controller;

import Dao.RoomDAO;
import Model.Room;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/AddRoom")
public class AddRoomServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;
    private RoomDAO roomDAO;

    @Override
    public void init() {
        roomDAO = new RoomDAO();
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        
        String roomNumber  = request.getParameter("roomNumber");
        String roomType    = request.getParameter("roomType");
        String priceStr    = request.getParameter("price");
        String capacityStr = request.getParameter("capacity");
        String description = request.getParameter("description");

        
        if (roomNumber == null || roomNumber.trim().isEmpty()
                || roomType == null || roomType.trim().isEmpty()
                || priceStr == null || priceStr.trim().isEmpty()
                || capacityStr == null || capacityStr.trim().isEmpty()) {

            response.sendRedirect("roomManagement.jsp?status=failed");
            return;
        }

        try {
            double price    = Double.parseDouble(priceStr.trim());
            int    capacity = Integer.parseInt(capacityStr.trim());


            Room room = new Room(
                roomNumber.trim(),
                roomType.trim(),
                price,
                capacity,
                description != null ? description.trim() : ""
            );

            
            boolean success = roomDAO.addRoom(room);

            if (success) {
                response.sendRedirect("roomManagement.jsp?status=success");
            } else {
                response.sendRedirect("roomManagement.jsp?status=failed");
            }

        } catch (NumberFormatException e) {
            e.printStackTrace();
            response.sendRedirect("roomManagement.jsp?status=failed");
        }
    }
}