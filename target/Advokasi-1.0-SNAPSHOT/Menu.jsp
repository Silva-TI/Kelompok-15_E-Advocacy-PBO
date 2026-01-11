<%@page contentType="text/html" pageEncoding="UTF-8"%>

<nav class="navbar navbar-expand-lg navbar-dark sticky-top"
     style="background: rgba(26, 26, 26, 0.95); border-bottom: 2px solid #0d6efd; backdrop-filter: blur(10px);">

    <div class="container">

        <a class="navbar-brand fw-bold d-flex align-items-center"
           href="index.jsp?halaman=home">
            <i class="bi bi-mortarboard-fill text-primary me-2" style="font-size: 1.6rem;"></i>
            <span><span style="color:#0d6efd">E-</span>ADVOCACY</span>
        </a>

        <!-- 🔥 TOGGLER WAJIB -->
        <button class="navbar-toggler" type="button"
                data-bs-toggle="collapse"
                data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>

        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav ms-auto text-uppercase small fw-bold">
                <li class="nav-item"><a class="nav-link" href="index.jsp?halaman=home">BERANDA</a></li>
                <li class="nav-item"><a class="nav-link" href="index.jsp?halaman=about">TENTANG</a></li>
                <li class="nav-item"><a class="nav-link" href="index.jsp?halaman=contact">KONTAK</a></li>
                <li class="nav-item"><a class="nav-link" href="index.jsp?halaman=gallery">GALERI</a></li>
                <li class="nav-item"><a class="nav-link" href="index.jsp?halaman=lapor">LAPOR</a></li>
                <li class="nav-item"><a class="nav-link" href="index.jsp?halaman=aspirasi">DATA</a></li>
            </ul> 
            <%
                Object nama = session.getAttribute("nama");
                if (nama == null) {
            %>
            <a class="btn btn-outline-primary px-4 ms-3"
               href="index.jsp?halaman=login">Login</a>
            <%
            } else {
            %>
            <span class="text-white ms-3 me-2">Hi, <%= nama%></span>
            <a href="<%= request.getContextPath()%>/LogoutServlet"
               class="btn btn-danger btn-sm">Logout</a>
            <%
                }
            %>

        </div>
    </div>
</nav>
