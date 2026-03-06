package Controller;

import Dao.ReceptionistDao;
import Model.Receptionist;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/Login")
public class LoginServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;
    private ReceptionistDao receptionistDao;

    
    private static final String ADMIN_USERNAME = "admin";
    private static final String ADMIN_PASSWORD = "admin123";

    @Override
    public void init() {
        receptionistDao = new ReceptionistDao();
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String userType = request.getParameter("userType");
        String username = request.getParameter("username");
        String password = request.getParameter("password");

        
        if (userType == null || username == null || password == null
                || userType.trim().isEmpty()
                || username.trim().isEmpty()
                || password.trim().isEmpty()) {
            response.sendRedirect("login.jsp?status=failed");
            return;
        }

        HttpSession session = request.getSession();

        
        if ("ADMIN".equals(userType)) {
            if (ADMIN_USERNAME.equals(username.trim()) && ADMIN_PASSWORD.equals(password.trim())) {
                session.setAttribute("adminUser", username.trim());
                session.setAttribute("userType", "ADMIN");
                response.sendRedirect("admindashboard.jsp");
            } else {
                response.sendRedirect("login.jsp?status=failed&type=ADMIN");
            }

        
        } else if ("RECEPTIONIST".equals(userType)) {
            Receptionist receptionist = receptionistDao.loginReceptionist(username.trim(), password.trim());

            if (receptionist != null) {
                session.setAttribute("receptionist", receptionist);
                session.setAttribute("userType", "RECEPTIONIST");
                response.sendRedirect("receptionistDashboard.jsp");
            } else {
                response.sendRedirect("login.jsp?status=failed&type=RECEPTIONIST");
            }

        } else {
            response.sendRedirect("login.jsp?status=failed");
        }
    }
}