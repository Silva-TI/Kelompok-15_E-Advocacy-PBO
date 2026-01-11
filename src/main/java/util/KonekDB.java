/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Main.java to edit this template
 */
package util;
import java.sql.Connection;
import java.sql.DriverManager;
/**
 *
 * @author LENOVO
 */
public class KonekDB {
    public static Connection getConnection() {
    try {
        Class.forName("org.postgresql.Driver");
        String url = "jdbc:postgresql://localhost:5432/dbaspirasi";
        String user = "postgres";
        String pass = "14";
        return DriverManager.getConnection(url, user, pass);
    } catch (Exception e) {
        System.out.println("Koneksi gagal: " + e.getMessage());
        return null;
    }
}

    /**
     * @param args the command line arguments
     */
    public static void main(String[] args) {
       if (KonekDB.getConnection() != null) {
        System.out.println("Koneksi berhasil");
       } // TODO code application logic here
    }
    
}
