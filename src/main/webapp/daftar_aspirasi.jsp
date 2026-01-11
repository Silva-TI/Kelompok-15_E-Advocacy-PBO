<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Daftar Aspirasi Mahasiswa</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { background-color: #f4f7f6; padding-top: 50px; }
        .main-card { background: white; padding: 30px; border-radius: 15px; box-shadow: 0 4px 15px rgba(0,0,0,0.05); }
        .header-title { color: #2c3e50; font-weight: bold; border-left: 5px solid #0d6efd; padding-left: 15px; }
    </style>
</head>
<body>

<div class="container">
    <div class="main-card">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <h2 class="header-title">Aspirasi Masuk (PostgreSQL)</h2>
            <a href="index.jsp" class="btn btn-outline-secondary btn-sm">Kembali ke Home</a>
        </div>

        <div class="table-responsive">
            <table class="table table-hover align-middle">
                <thead class="table-light">
                    <tr>
                        <th>ID</th>
                        <th>Isi Laporan</th>
                        <th>Waktu Pengiriman</th>
                        <th class="text-center">Aksi</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="asp" items="${listAspirasi}">
                        <tr>
                            <td class="fw-bold text-muted">${asp.id_aspirasi} [cite: 5, 54]</td>
                            <td style="max-width: 400px;">${asp.isi_aspirasi} [cite: 5, 54]</td>
                            <td><small class="text-muted">${asp.tanggal} [cite: 5, 54]</small></td>
                            <td class="text-center">
                                <button class="btn btn-sm btn-info text-white">Detail</button>
                            </td>
                        </tr>
                    </c:forEach>
                    
                    <c:if test="${empty listAspirasi}">
                        <tr>
                            <td colspan="4" class="text-center py-4 text-muted italic">
                                Belum ada aspirasi yang tercatat di database.
                            </td>
                        </tr>
                    </c:if>
                </tbody>
            </table>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>