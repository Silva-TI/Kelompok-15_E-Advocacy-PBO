<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600;800&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">

<style>
    /* 1. SETUP BACKGROUND UTAMA (DIBLUR) */
    body {
        font-family: 'Poppins', sans-serif;
        min-height: 100vh;
        margin: 0;
        overflow-x: hidden;
        background-color: #1a1a1a;
        color: #fff;
    }

    /* Lapisan Belakang */
    body::before {
        content: "";
        position: fixed;
        top: 0; left: 0; width: 100%; height: 100%;
        z-index: -1;
        background-image: url('https://images.unsplash.com/photo-1497366216548-37526070297c?q=80&w=1920&auto=format&fit=crop');
        background-size: cover;
        background-position: center;
        filter: blur(8px); 
        transform: scale(1.1);
    }

    /* 2. STYLE CONTAINER & KOTAK */
    .container, .card, .form-container {
        margin-top: 15px !important;
        background: rgba(0, 0, 0, 0.6) !important;
        border-radius: 20px !important;
        border: 1px solid rgba(255, 255, 255, 0.15) !important;
        box-shadow: 0 15px 35px rgba(0,0,0,0.5) !important;
        padding: 40px !important;
        animation: slideUpFade 0.8s ease-out forwards;
    }

    @keyframes slideUpFade {
        from { transform: translateY(50px); opacity: 0; }
        to { transform: translateY(0); opacity: 1; }
    }

    /* 3. TYPOGRAPHY */
    h1, h2, h3, h4 {
        color: #ffffff !important;
        text-shadow: 2px 2px 5px #000000 !important;
        font-weight: 800 !important;
        text-transform: uppercase;
        letter-spacing: 2px;
        margin-bottom: 25px !important;
    }
    
    label {
        color: #fff !important;
        font-weight: 600;
        margin-bottom: 8px;
        text-shadow: 1px 1px 2px #000;
    }

    /* 4. FORM ELEMENTS */
    .form-control, .form-select {
        background: rgba(255, 255, 255, 0.9) !important;
        border: none !important;
        padding: 12px !important;
        border-radius: 10px !important;
        color: #333 !important;
        font-weight: 600;
    }
    
    .form-control:focus {
        background: #fff !important;
        box-shadow: 0 0 15px rgba(13, 110, 253, 0.6) !important;
    }

    .btn-primary {
        background: linear-gradient(45deg, #0d6efd, #0099ff) !important;
        border: none;
        padding: 12px;
        border-radius: 30px;
        font-weight: 800;
        width: 100%;
        box-shadow: 0 5px 15px rgba(0,0,0,0.3);
        transition: transform 0.2s;
    }
    .btn-primary:hover { transform: translateY(-3px); }

    /* 5. NAVBAR STYLE */
    nav.navbar {
        background: rgba(0, 0, 0, 0.85) !important;
        border-bottom: 1px solid rgba(255,255,255,0.1);
        padding: 12px 0;
    }
    .navbar-brand { font-size: 22px; font-weight: 800; color: #fff !important; }
    .nav-link { color: #bbb !important; font-weight: 500; transition: 0.3s; }
    .nav-link:hover, .nav-link.active { color: #fff !important; }

    /* 6. TABEL STYLE */
    .table {
        color: white !important;
        border-collapse: separate !important; 
        border-spacing: 0 10px !important;
        margin-top: 20px;
        --bs-table-bg: transparent !important;
    }
    .table thead th {
        background: rgba(0, 0, 0, 0.8) !important;
        color: #0d6efd !important;
        border: none !important;
        padding: 15px !important;
        text-transform: uppercase;
        font-size: 0.85rem;
        letter-spacing: 1px;
    }
    .table tbody tr {
        background: rgba(255, 255, 255, 0.1) !important;
        backdrop-filter: blur(5px);
        box-shadow: 0 5px 10px rgba(0,0,0,0.2);
    }
    .table tbody tr:hover {
        background: rgba(255, 255, 255, 0.2) !important;
        transform: scale(1.01);
    }
    .table td {
        border: none !important;
        padding: 15px !important;
        vertical-align: middle;
        color: #fff !important;
    }

    ::-webkit-scrollbar { width: 10px; }
    ::-webkit-scrollbar-track { background: #111; }
    ::-webkit-scrollbar-thumb { background: #444; border-radius: 5px; }
    ::-webkit-scrollbar-thumb:hover { background: #0d6efd; }
</style>

<nav class="navbar navbar-expand-lg navbar-dark sticky-top">
  <div class="container-fluid px-5">
    <a class="navbar-brand" href="#"><i class="bi bi-grid-fill me-2"></i>E-ADVOCACY</a>
    <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarContent">
      <span class="navbar-toggler-icon"></span>
    </button>

    <div class="collapse navbar-collapse" id="navbarContent">
      <ul class="navbar-nav ms-auto mb-2 mb-lg-0">
        <li class="nav-item"><a class="nav-link active" href="index.jsp?halaman=home">BERANDA</a></li>
        <li class="nav-item"><a class="nav-link" href="index.jsp?halaman=about">TENTANG</a></li>
        <li class="nav-item"><a class="nav-link" href="index.jsp?halaman=aspirasi">DATA ASPIRASI</a></li>
      </ul>
      
      </div>
  </div>
</nav>