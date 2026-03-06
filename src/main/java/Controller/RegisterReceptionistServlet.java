package Controller;

import Dao.ReceptionistDao;
import Model.Receptionist;
import java.io.IOException;

// Updated imports from javax to jakarta
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/RegisterReceptionist")
public class RegisterReceptionistServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private ReceptionistDao receptionistDao;

    @Override
    public void init() {
        receptionistDao = new ReceptionistDao();
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        
        String fullName = request.getParameter("fullName");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        String address = request.getParameter("address");
        String username = request.getParameter("username");
        String password = request.getParameter("password");

        
        Receptionist newStaff = new Receptionist(fullName, email, phone, address, username, password);

        
        boolean success = receptionistDao.registerReceptionist(newStaff);

        
        if (success) {
            response.sendRedirect("receptionReg.jsp?status=success");
        } else {
            response.sendRedirect("receptionReg.jsp?status=failed");
        }
    }
}