package dao;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import model.Aspirasi;
import util.KonekDB;

public class AspirasiDao {

    // INSERT DATA
    public void save(Aspirasi asp) {

        String sql
                = "INSERT INTO aspirasi (id_user, id_kategori, id_status, isi_aspirasi) "
                + "VALUES (?, ?, ?, ?)";

        try (Connection conn = KonekDB.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, asp.getId_user());
            ps.setInt(2, asp.getId_kategori());
            ps.setInt(3, asp.getId_status());
            ps.setString(4, asp.getIsi_aspirasi());

            ps.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public void updateStatus(int idAspirasi, int idStatus) {
        String sql = "UPDATE aspirasi SET id_status = ? WHERE id_aspirasi = ?";
        try (Connection conn = KonekDB.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, idStatus);
            ps.setInt(2, idAspirasi);
            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public void jawab(Aspirasi a) {

        String sql = "UPDATE aspirasi SET jawaban=?, id_status=? WHERE id_aspirasi=?";

        try (PreparedStatement ps = KonekDB.getConnection().prepareStatement(sql)) {

            ps.setString(1, a.getJawaban());

            // status dijawab / selesai → silakan sesuaikan angkanya
            ps.setInt(2, a.getId_status());

            ps.setInt(3, a.getId_aspirasi());

            ps.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

public void simpanTanggapan(int idAspirasi, int idAdmin, String isi) {

    String sql = "INSERT INTO tanggapan (id_aspirasi, id_admin, isi_tanggapan, tanggal) " +
             "VALUES (?, ?, ?, NOW())";


    try (Connection conn = KonekDB.getConnection();
         PreparedStatement ps = conn.prepareStatement(sql)) {

        ps.setInt(1, idAspirasi);
        ps.setInt(2, idAdmin); 
        ps.setString(3, isi);

        ps.executeUpdate();

    } catch (Exception e) {
        e.printStackTrace();
    }
}

public void deleteAspirasi(int idAspirasi) {

    String sqlTanggapan = "DELETE FROM tanggapan WHERE id_aspirasi = ?";
    String sqlAspirasi  = "DELETE FROM aspirasi WHERE id_aspirasi = ?";

    try (Connection conn = KonekDB.getConnection()) {

        // 1️⃣ hapus semua tanggapan dulu
        PreparedStatement ps1 = conn.prepareStatement(sqlTanggapan);
        ps1.setInt(1, idAspirasi);
        ps1.executeUpdate();

        // 2️⃣ baru hapus aspirasi
        PreparedStatement ps2 = conn.prepareStatement(sqlAspirasi);
        ps2.setInt(1, idAspirasi);
        ps2.executeUpdate();

    } catch (Exception e) {
        e.printStackTrace();
    }
}



    // AMBIL SEMUA DATA (INI YANG KAMU BUTUH)
    public List<Aspirasi> getAll() {
        List<Aspirasi> list = new ArrayList<>();
        String sql =
    "SELECT a.id_aspirasi, a.id_user, a.isi_aspirasi, a.id_kategori, " +
    "a.id_status, a.tanggal, k.nama_kategori, " +
    "t.isi_tanggapan AS jawaban " +
    "FROM aspirasi a " +
    "LEFT JOIN kategori_aspirasi k ON a.id_kategori = k.id_kategori " +
    "LEFT JOIN tanggapan t ON a.id_aspirasi = t.id_aspirasi " +
    "ORDER BY a.tanggal DESC";


        Connection c = KonekDB.getConnection();
        if (c == null) {
            System.out.println("Koneksi NULL, query dibatalkan");
            return list;
        }

        try (Statement st = c.createStatement(); ResultSet rs = st.executeQuery(sql)) {

            while (rs.next()) {
                Aspirasi a = new Aspirasi();
                a.setId_aspirasi(rs.getInt("id_aspirasi"));
                a.setId_user(rs.getInt("id_user"));
                a.setIsi_aspirasi(rs.getString("isi_aspirasi"));
                a.setId_kategori(rs.getInt("id_kategori"));
                a.setId_status(rs.getInt("id_status"));
                a.setTanggal(rs.getTimestamp("tanggal"));
                a.setNama_kategori(rs.getString("nama_kategori"));
                a.setJawaban(rs.getString("jawaban"));

                list.add(a);

            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    private static class User {

        public User() {
        }

        private String getNama() {
            throw new UnsupportedOperationException("Not supported yet."); // Generated from nbfs://nbhost/SystemFileSystem/Templates/Classes/Code/GeneratedMethodBody
        }

        private String getEmail() {
            throw new UnsupportedOperationException("Not supported yet."); // Generated from nbfs://nbhost/SystemFileSystem/Templates/Classes/Code/GeneratedMethodBody
        }

        private String getPassword() {
            throw new UnsupportedOperationException("Not supported yet."); // Generated from nbfs://nbhost/SystemFileSystem/Templates/Classes/Code/GeneratedMethodBody
        }

        private int getIdRole() {
            throw new UnsupportedOperationException("Not supported yet."); // Generated from nbfs://nbhost/SystemFileSystem/Templates/Classes/Code/GeneratedMethodBody
        }
    }

}
