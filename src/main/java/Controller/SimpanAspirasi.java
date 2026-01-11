package Controller;

import dao.AspirasiDao;
import model.Aspirasi;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/SimpanAspirasi")
public class SimpanAspirasi extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // ambil session
        HttpSession session = request.getSession(false);

        // validasi login
        if (session == null || session.getAttribute("id_user") == null) {
            response.sendRedirect("Login.jsp");
            return;
        }

        String kategoriStr = request.getParameter("kategori");
        String isi = request.getParameter("pesan");

        if (isi == null || isi.trim().isEmpty()) {
            response.sendRedirect("index.jsp?halaman=lapor&status=kosong");
            return;
        }

        int idUser = (int) session.getAttribute("id_user");

        int idKat = 1;
        if ("Akademik".equalsIgnoreCase(kategoriStr)) idKat = 1;
        else if ("Fasilitas".equalsIgnoreCase(kategoriStr)) idKat = 2;
        else if ("Organisasi".equalsIgnoreCase(kategoriStr)) idKat = 3;
        else if ("Lainnya".equalsIgnoreCase(kategoriStr)) idKat = 4;

        Aspirasi asp = new Aspirasi();
        asp.setId_user(idUser);
        asp.setId_kategori(idKat);
        asp.setId_status(1); // status baru
        asp.setIsi_aspirasi(isi);

        AspirasiDao dao = new AspirasiDao();
        dao.save(asp);

        // 🔴 INI YANG MENENTUKAN PINDAH HALAMAN
        response.sendRedirect(request.getContextPath() + "/index.jsp?halaman=aspirasi");
    }
}


