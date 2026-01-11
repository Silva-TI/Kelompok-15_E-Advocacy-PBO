package dao;

import model.User;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import util.KonekDB;

public class UserDAO {

    // LOGIN
    public User login(String email, String password) {
        User user = null;
        String sql = "SELECT * FROM users WHERE email=? AND password=?";

        try {
            Connection conn = KonekDB.getConnection();
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, email);
            ps.setString(2, password);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                user = new User();
                user.setIdUser(rs.getInt("id_user"));
                user.setNama(rs.getString("nama"));
                user.setEmail(rs.getString("email"));
                user.setIdRole(rs.getInt("id_role"));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return user;
    }

    // REGISTER MAHASISWA
    public boolean register(User user) {
        boolean sukses = false;

        String sql = "INSERT INTO users (nama, email, password, id_role) VALUES (?, ?, ?, ?)";

        try (Connection conn = KonekDB.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            if (conn == null) {
                System.out.println("KONEKSI DATABASE NULL");
                return false;
            }

            ps.setString(1, user.getNama());
            ps.setString(2, user.getEmail());
            ps.setString(3, user.getPassword());
            ps.setInt(4, user.getIdRole());

            int hasil = ps.executeUpdate();
            sukses = hasil > 0;

            System.out.println("HASIL INSERT USER: " + hasil);

        } catch (Exception e) {
            e.printStackTrace();
        }

        return sukses;
    }


}
