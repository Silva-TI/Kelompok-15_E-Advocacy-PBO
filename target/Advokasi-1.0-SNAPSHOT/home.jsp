<%@page contentType="text/html" pageEncoding="UTF-8"%>
<style>
    .super-hero-container {
        width: 100vw;
        min-height: 100vh; 
        margin-left: calc(-50vw + 50%);
        margin-top: -24px;
        position: relative;
        background: #121212;
        overflow: hidden;
        display: flex;
        flex-direction: column;
        align-items: center;
    }
    .hero-wallpaper {
        position: absolute;
        top: 0; left: 0; width: 100%; height: 100%;
        object-fit: cover;
        filter: blur(3px) brightness(0.4) contrast(1.1); 
        transform: scale(1.05); 
        z-index: 1;
    }
    .hero-soft-overlay {
        position: absolute;
        top: 0; left: 0; width: 100%; height: 100%;
        background: linear-gradient(to bottom, rgba(0,0,0,0.2) 0%, rgba(18,18,18,1) 100%);
        z-index: 2;
    }
    .main-hero-content {
        position: relative;
        z-index: 10;
        text-align: center;
        color: white;
        padding-top: 100px;
        width: 100%;
    }
    .glass-student-item {
        background: rgba(255, 255, 255, 0.05);
        backdrop-filter: blur(10px);
        border: 1px solid rgba(13, 110, 253, 0.3);
        border-radius: 20px;
        padding: 40px 20px;
        transition: 0.4s ease;
    }
    .glass-student-item:hover {
        transform: translateY(-12px);
        background: rgba(13, 110, 253, 0.1);
        border-color: #0d6efd;
    }
</style>

<div class="super-hero-container">

    <!-- BACKGROUND -->
    <img src="https://images.pexels.com/photos/207684/pexels-photo-207684.jpeg?auto=compress&cs=tinysrgb&w=1600"
         class="hero-wallpaper">

    <div class="hero-soft-overlay"></div>

    <div class="container main-hero-content" data-aos="fade-down">
        <h1 class="fw-bold display-4">SUARAKAN ASPIRASIMU</h1>
        <p class="lead mb-5 fw-light">Selamat datang di Platform Aspirasi Mahasiswa.</p>
        <p class="lead mb-5 fw-light">Kami hadir sebagai jembatan resmi antara mahasiswa dan pihak kampus untuk menampung kritik, saran, serta keluhan secara transparan. Setiap suara Anda adalah langkah awal menuju perubahan yang nyata</p>
        <a href="index.jsp?halaman=lapor" class="btn btn-primary rounded-pill px-5 py-3 fw-bold shadow-lg mb-5">
            <i class="bi bi-megaphone-fill me-2"></i> MULAI LAPOR SEKARANG
        </a>

        <div class="row g-4 justify-content-center mt-5">
            <div class="col-md-4" data-aos="fade-up" data-aos-delay="100">
                <div class="glass-student-item text-center">
                    <i class="bi bi-shield-lock text-primary display-5 mb-3"></i>
                    <h4 class="fw-bold">Aman & Rahasia</h4>
                    <p class="text-secondary small">Privasi mahasiswa terjamin sepenuhnya dalam setiap pelaporan.</p>
                </div>
            </div>
            <div class="col-md-4" data-aos="fade-up" data-aos-delay="300">
                <div class="glass-student-item text-center">
                    <i class="bi bi-lightning-charge text-primary display-5 mb-3"></i>
                    <h4 class="fw-bold">Respon Cepat</h4>
                    <p class="text-secondary small">Laporan Anda langsung diteruskan ke unit layanan terkait.</p>
                </div>
            </div>
            <div class="col-md-4" data-aos="fade-up" data-aos-delay="500">
                <div class="glass-student-item text-center">
                    <i class="bi bi-mortarboard text-primary display-5 mb-3"></i>
                    <h4 class="fw-bold">Transparan</h4>
                    <p class="text-secondary small">Pantau progres aspirasi mahasiswa secara terbuka dan real-time.</p>
                </div>
            </div>
        </div>
    </div>
</div>