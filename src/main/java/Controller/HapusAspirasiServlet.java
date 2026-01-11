package Controller;

import dao.AspirasiDao;
import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;

public class HapusAspirasiServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int id = Integer.parseInt(request.getParameter("id"));

        AspirasiDao dao = new AspirasiDao();
        dao.deleteAspirasi(id);

        response.sendRedirect("dashboard.jsp?msg=deleted");
    }
}
