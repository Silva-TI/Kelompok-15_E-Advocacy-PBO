package Controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/UpdateAspirasiServlet")
public class UpdateAspirasiServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int idAspirasi = Integer.parseInt(request.getParameter("id_aspirasi"));
        int idStatus = Integer.parseInt(request.getParameter("id_status"));
        String jawaban = request.getParameter("jawaban");

        try {
            Class.forName("org.postgresql.Driver");
            Connection conn = DriverManager.getConnection(
                "jdbc:postgresql://localhost:5432/dbaspirasi",
                "postgres",
                "PASSWORD_KAMU"
            );

            String sql = "UPDATE aspirasi SET id_status=?, jawaban=? WHERE id_aspirasi=?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, idStatus);
            ps.setString(2, jawaban);
            ps.setInt(3, idAspirasi);

            ps.executeUpdate();

            ps.close();
            conn.close();

            // 🔥 BALIK KE ASPIRASI MASUK
            response.sendRedirect(request.getContextPath() + "/index.jsp?halaman=aspirasi");


        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error: " + e.getMessage());
        }
    }
}

