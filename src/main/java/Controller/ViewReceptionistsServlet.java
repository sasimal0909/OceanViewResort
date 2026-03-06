package Controller;

import Dao.ReceptionistDao;
import Model.Receptionist;

import java.io.IOException;
import java.util.List;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/ViewReceptionists")
public class ViewReceptionistsServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;
    private ReceptionistDao receptionistDao;

    public void init() {
        receptionistDao = new ReceptionistDao();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<Receptionist> receptionistList = receptionistDao.getAllReceptionists();

        request.setAttribute("receptionistList", receptionistList);

        request.getRequestDispatcher("viewReceptionists.jsp").forward(request, response);
    }
}