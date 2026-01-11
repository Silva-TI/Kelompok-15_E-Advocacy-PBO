<%@page import="dao.AspirasiDao"%>
<%@page import="model.Aspirasi"%>
<%@page import="java.util.List"%>

<%
    String sid = request.getParameter("id");

    // kalau halaman dibuka tanpa id
    if (sid == null || sid.isEmpty()) {
        response.sendRedirect("aspirasiMasuk.jsp");
        return;
    }

    int id = Integer.parseInt(sid);

    AspirasiDao dao = new AspirasiDao();
    List<Aspirasi> list = dao.getAll();

    Aspirasi target = null;

    for (Aspirasi a : list) {
        if (a.getId_aspirasi() == id) {
            target = a;
            break;
        }
    }

    // kalau id tidak ditemukan di database
    if (target == null) {
        out.println("Aspirasi tidak ditemukan");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Jawab Aspirasi</title>
</head>

<body style="background:#0f172a;color:white;font-family:Segoe UI">

<h2>Jawab Aspirasi Mahasiswa</h2>

<form method="POST" action="JawabanAspirasiServlet">

    <input type="hidden" name="id_aspirasi" value="<%= target.getId_aspirasi() %>">

    <p><b>Isi Aspirasi:</b></p>
    <textarea readonly style="width:400px;height:120px"><%= target.getIsi_aspirasi() %></textarea>

    <p><b>Jawaban:</b></p>
    <textarea name="jawaban" style="width:400px;height:120px" required>
      <%= target.getJawaban() == null ? "Belum ada tanggapan" : target.getJawaban() %>
    </textarea>

    <br><br>
    <button type="submit">Kirim Jawaban</button>
</form>

<br>
<a href="dashboard.jsp" style="color:#38bdf8">Kembali ke Dashboard</a>

</body>
</html>
