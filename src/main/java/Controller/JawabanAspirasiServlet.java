/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package Controller;

import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import dao.AspirasiDao;
import model.Aspirasi;

/**
 *
 * @author LENOVO
 */
public class JawabanAspirasiServlet extends HttpServlet {

  @Override
protected void doPost(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {

    int idAspirasi = Integer.parseInt(request.getParameter("id_aspirasi"));
    String jawaban = request.getParameter("jawaban"); // ← WAJIB HURUF KECIL

    Integer idAdmin = (Integer) request.getSession().getAttribute("id_user");

    // DEBUG (sementara, boleh kamu lihat di console)
    System.out.println("ID Aspirasi: " + idAspirasi);
    System.out.println("Jawaban: " + jawaban);
    System.out.println("ID Admin: " + idAdmin);

    AspirasiDao dao = new AspirasiDao();

    dao.simpanTanggapan(idAspirasi, idAdmin, jawaban);
    dao.updateStatus(idAspirasi, 3);

    response.sendRedirect("Aspirasi_Masuk.jsp");
}



}
