package Controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import dao.UserDAO;
import model.User;


public class RegisterServlet extends HttpServlet {

    public RegisterServlet() {
        super();
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String nama = request.getParameter("nama");
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        User user = new User();
        user.setNama(nama);
        user.setEmail(email);
        user.setPassword(password);
        user.setIdRole(2); // MAHASISWA

        UserDAO dao = new UserDAO();
        boolean sukses = dao.register(user);

        if (sukses) {
        // ✅ SETELAH REGISTER → KE LOGIN
        response.sendRedirect(
            request.getContextPath() + "/index.jsp?halaman=login&register=success"
        );
    } else {
        response.sendRedirect(
            request.getContextPath() + "/index.jsp?halaman=register&error=true"
        );
    }
    }
}
