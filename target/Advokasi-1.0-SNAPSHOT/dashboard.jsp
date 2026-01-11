<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="dao.AspirasiDao"%>
<%@page import="model.Aspirasi"%>

<%
    AspirasiDao dao = new AspirasiDao();
    List<Aspirasi> list = dao.getAll();

    int total = list.size();
    int baru = 0, proses = 0, selesai = 0;

    for (Aspirasi a : list) {
        if (a.getId_status() == 1) {
            baru++;
        } else if (a.getId_status() == 2) {
            proses++;
        } else if (a.getId_status() == 3) {
            selesai++;
        }
    }
%>

<!DOCTYPE html>
<html>
    <head>
        <title>Dashboard Admin</title>
        <style>
            body {
                margin: 0;
                padding: 0;
                background: #0f172a;
                font-family: 'Segoe UI', sans-serif;
                color: white;
            }
            .header-bar {
                display: flex;
                justify-content: space-between;
                align-items: center;
                margin-bottom: 10px;
            }

            .logout-btn {
                background: #ef4444;
                color: white;
                padding: 8px 16px;
                border-radius: 12px;
                text-decoration: none;
                font-weight: bold;
                transition: 0.2s;
            }

            .logout-btn:hover {
                background: #dc2626;
            }
            .container {
                max-width: 1100px;
                margin: auto;
            }

            h1 {
                margin-bottom: 5px;
            }
            .subtitle {
                color: #94a3b8;
                margin-bottom: 30px;
            }
            .cards {
                display: grid;
                grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
                gap: 20px;
                margin-bottom: 40px;
            }
            .card {
                background: rgba(255,255,255,0.05);
                border-radius: 20px;
                padding: 25px;
                box-shadow: 0 20px 40px rgba(0,0,0,0.5);
            }
            .card small {
                color: #94a3b8;
                text-transform: uppercase;
                font-size: 12px;
            }
            .card h2 {
                margin: 10px 0 0;
                font-size: 36px;
            }
            table {
                width: 100%;
                border-collapse: collapse;
            }
            th, td {
                padding: 14px;
                text-align: left;
            }
            th {
                background: rgba(255,255,255,0.1);
            }
            tr {
                background: rgba(255,255,255,0.03);
            }
            .badge {
                padding: 6px 14px;
                border-radius: 14px;
                font-size: 12px;
                font-weight: bold;
                margin-right: 4px;
                color: white !important;       /* 🔥 paksa font jadi putih */
                text-decoration: none;
            }
            .baru {
                background: #2563eb;
            }
            .proses {
                background: #facc15;
                color: black;
            }
            .selesai {
                background: #22c55e;
            }
            .hapus {
                background: #dc2626; /* merah */
            }
            .aksi {
                display: flex;
                gap: 12px;      /* jarak antar tombol */
            }

        </style>
    </head>

    <body>

        <div class="header-bar">
            <h1>Dashboard Admin</h1>

            <a href="LogoutServlet" class="logout-btn">
                Logout
            </a>
        </div>
        <p class="subtitle">Monitoring Aspirasi Mahasiswa</p>


        <!-- INFO BOX -->
        <div class="cards">
            <div class="card">
                <small>Total Aspirasi</small>
                <h2><%= total%></h2>
            </div>
            <div class="card">
                <small>Aspirasi Baru</small>
                <h2><%= baru%></h2>
            </div>
            <div class="card">
                <small>Diproses</small>
                <h2><%= proses%></h2>
            </div>
            <div class="card">
                <small>Selesai</small>
                <h2><%= selesai%></h2>
            </div>
        </div>

        <!-- TABEL DATA -->
        <table>
            <thead>
                <tr>
                    <th>No</th>
                    <th>Isi Aspirasi</th>
                    <th>Status</th>
                    <th>Tanggal</th>
                    <th>Aksi</th>
                </tr>
            </thead>
            <tbody>
                <%
                    int no = 1;
                    for (Aspirasi a : list) {
                        String statusText = "Baru";
                        String statusClass = "baru";

                        if (a.getId_status() == 2) {
                            statusText = "Diproses";
                            statusClass = "proses";
                        } else if (a.getId_status() == 3) {
                            statusText = "Selesai";
                            statusClass = "selesai";
                        }
                %>
                <tr>
                    <td><%= no++%></td>
                    <td><%= a.getIsi_aspirasi()%></td>
                    <td><span class="badge <%= statusClass%>"><%= statusText%></span></td>
                    <td><%= a.getTanggal()%></td>

                    <td>
                        <a href="jawab_aspirasi.jsp?id=<%= a.getId_aspirasi()%>"
                           class="badge proses"
                           style="text-decoration:none;">
                            Jawab
                        </a>

                        <a href="HapusAspirasiServlet?id=<%= a.getId_aspirasi()%>"
                           class="badge hapus"
                           style="text-decoration:none;"
                           onclick="return confirm('Yakin ingin menghapus aspirasi ini beserta tanggapannya?');">
                            Hapus
                        </a>
                    </td>



                </tr>
                <% }%>
            </tbody>
        </table>

    </div>
</body>

</html>
