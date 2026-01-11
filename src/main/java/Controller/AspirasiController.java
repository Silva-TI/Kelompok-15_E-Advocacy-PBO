package Controller;

import dao.AspirasiDao;
import model.Aspirasi;
import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/AspirasiController")
public class AspirasiController extends HttpServlet {
    private AspirasiDao aspirasiDao;

    @Override
    public void init() {
        aspirasiDao = new AspirasiDao();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Mengambil list aspirasi dari database PostgreSQL
        List<Aspirasi> listAspirasi = aspirasiDao.getAll();
        
        // Mengirim data ke JSP
        request.setAttribute("listAspirasi", listAspirasi);
        request.getRequestDispatcher("daftar_aspirasi.jsp").forward(request, response);
    }
}