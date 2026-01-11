package model;

import java.sql.Timestamp;

public class Aspirasi {

    private int id_aspirasi;
    private int id_user;
    private int id_kategori;
    private String nama_kategori;
    private int id_status;
    private String isi_aspirasi;
    private String jawaban;

    public String getIsi_tanggapan() {
        return isi_tanggapan;
    }

    public void setIsi_tanggapan(String isi_tanggapan) {
        this.isi_tanggapan = isi_tanggapan;
    }
    private Timestamp tanggal;
    private String isi_tanggapan;

    public Aspirasi() {
    }

    public String getJawaban() {
        return jawaban;
    }

    public void setJawaban(String jawaban) {
        this.jawaban = jawaban;
    }

    public int getId_aspirasi() {
        return id_aspirasi;
    }

    public void setId_aspirasi(int id_aspirasi) {
        this.id_aspirasi = id_aspirasi;
    }

    public int getId_user() {
        return id_user;
    }

    public void setId_user(int id_user) {
        this.id_user = id_user;
    }

    public int getId_kategori() {
        return id_kategori;
    }

    public void setId_kategori(int id_kategori) {
        this.id_kategori = id_kategori;
    }

    public String getNama_kategori() {
        return nama_kategori;
    }

    public void setNama_kategori(String nama_kategori) {
        this.nama_kategori = nama_kategori;
    }

    public int getId_status() {
        return id_status;
    }

    public void setId_status(int id_status) {
        this.id_status = id_status;
    }

    public String getIsi_aspirasi() {
        return isi_aspirasi;
    }

    public void setIsi_aspirasi(String isi_aspirasi) {
        this.isi_aspirasi = isi_aspirasi;
    }

    public Timestamp getTanggal() {
        return tanggal;
    }

    public void setTanggal(Timestamp tanggal) {
        this.tanggal = tanggal;
    }

    

}
