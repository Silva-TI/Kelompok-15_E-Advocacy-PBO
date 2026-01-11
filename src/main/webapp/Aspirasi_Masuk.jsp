<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="dao.AspirasiDao"%>
<%@page import="model.Aspirasi"%>

<!DOCTYPE html>
<html>
<head>
    <title>Aspirasi Masuk</title>

    <style>
        .aspirasi-container {
            position: relative;
            min-height: 100vh;
            padding: 80px 0;
            overflow: hidden;
            margin-top: -24px;
        }

        .bg-aspirasi {
            position: absolute;
            inset: 0;
            width: 100%;
            height: 100%;
            object-fit: cover;
            z-index: -1;
            filter: brightness(0.25) blur(6px);
        }

        .glass-aspirasi {
            background: rgba(255,255,255,0.05);
            backdrop-filter: blur(20px);
            -webkit-backdrop-filter: blur(20px);
            border: 1px solid rgba(13,110,253,0.3);
            border-radius: 25px;
            padding: 40px;
            box-shadow: 0 25px 50px rgba(0,0,0,.8);
        }

        .table thead th {
            background: rgba(0,0,0,.8) !important;
            color: #fff;
            border: none;
        }

        .table tbody tr {
            background: rgba(0,0,0,.6);
            color: #fff;
        }

        .table tbody tr:hover {
            background: rgba(13,110,253,.2);
        }

        .table td, .table th {
            vertical-align: middle;
            border-color: rgba(255,255,255,.1);
        }
    </style>
</head>

<body>

<div class="aspirasi-container">

    <!-- BACKGROUND -->
     <img src="https://images.pexels.com/photos/207684/pexels-photo-207684.jpeg?auto=compress&cs=tinysrgb&w=1600"
         class="bg-aspirasi">

    <div class="container position-relative">
        <div class="glass-aspirasi" data-aos="fade-up">

            <!-- JUDUL -->
            <div class="text-center mb-4">
                <h3 class="fw-bold text-white">
                    DATA <span class="text-primary">ASPIRASI MAHASISWA</span>
                </h3>
                <div class="mx-auto my-3"
                     style="width:60px;height:5px;background:#0d6efd;"></div>
            </div>

            <%
                AspirasiDao dao = new AspirasiDao();
                List<Aspirasi> daftarAspirasi = dao.getAll();
                int no = 1;
            %>

            <!-- TABEL -->
            <div class="table-responsive">
                <table class="table table-hover table-bordered align-middle">
                    <thead>
                        <tr class="text-center">
                            <th>No</th>
                            <th>ID Aspirasi</th>
                            <th>ID User</th>
                            <th>Isi Aspirasi</th>
                            <th>ID Kategori</th>
                            <th>ID Status</th>
                            <th>Tanggal</th>
                            <th>Jawaban</th>
                        </tr>
                    </thead>

                    <tbody>
                        <%
                            if (daftarAspirasi != null && !daftarAspirasi.isEmpty()) {
                                for (Aspirasi a : daftarAspirasi) {
                        %>
                        <tr>
                            <td class="text-center"><%= no++ %></td>
                            <td><%= a.getId_aspirasi() %></td>
                            <td><%= a.getId_user() %></td>
                            <td style="max-width:250px"><%= a.getIsi_aspirasi() %></td>
                            <td><%= a.getId_kategori() %></td>
                            <td><%= a.getId_status() %></td>
                            <td><%= a.getTanggal() %></td>
                            <td><%= a.getJawaban() %></td>
                        </tr>
                        <%
                                }
                            } else {
                        %>
                        <tr>
                            <td colspan="8" class="text-center text-white-50">
                                Belum ada data aspirasi.
                            </td>
                        </tr>
                        <%
                            }
                        %>
                    </tbody>
                </table>
            </div>

        </div>
    </div>
</div>

</body>
</html>
