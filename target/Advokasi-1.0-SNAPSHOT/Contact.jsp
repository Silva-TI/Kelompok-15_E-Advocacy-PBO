<%@page contentType="text/html" pageEncoding="UTF-8"%>

<style>
    /* ===== CONTAINER UTAMA ===== */
    .contact-container-fix {
        position: relative;
        width: 100%;
        min-height: 100vh;
        overflow: hidden;
        margin-top: -24px;
        padding: 80px 0;
        display: flex;
        align-items: center;
    }

    /* ===== BACKGROUND ===== */
    .bg-image-contact {
        position: absolute;
        inset: 0;
        width: 100%;
        height: 100%;
        object-fit: cover;
        z-index: -1;
        filter: brightness(0.25) blur(5px);
    }

    /* ===== GLASS CARD ===== */
    .glass-contact {
        background: rgba(255, 255, 255, 0.05);
        backdrop-filter: blur(20px);
        -webkit-backdrop-filter: blur(20px);
        border: 1px solid rgba(13, 110, 253, 0.3);
        border-radius: 30px;
        padding: 50px 40px;
        box-shadow: 0 25px 50px rgba(0,0,0,0.8);
    }

    /* ===== CARD ANGGOTA ===== */
    .contact-card {
        background: rgba(0,0,0,0.75);
        border: 1px solid rgba(255,255,255,0.1);
        border-radius: 20px;
        transition: all .3s ease;
    }

    .contact-card:hover {
        transform: translateY(-8px);
        box-shadow: 0 15px 35px rgba(13,110,253,.4);
    }

    .contact-card img {
        border-radius: 20px 20px 0 0;
        height: 220px;
        object-fit: cover;
    }
</style>

<div class="contact-container-fix">

    <!-- BG -->
    <img src="https://images.pexels.com/photos/207684/pexels-photo-207684.jpeg?auto=compress&cs=tinysrgb&w=1600"
         class="bg-image-contact">

    <div class="container position-relative">
        <div class="glass-contact" data-aos="zoom-in">

            <!-- JUDUL -->
            <div class="text-center mb-5">
                <h2 class="fw-bold text-white display-6">
                    HUBUNGI <span class="text-primary">KAMI</span>
                </h2>
                <div class="mx-auto my-3"
                     style="width:60px;height:5px;background:#0d6efd;"></div>
                <p class="text-white-50">
                    Tim pengembang sistem E-Advocacy Mahasiswa
                </p>
            </div>

            <!-- CARD ANGGOTA -->
            <div class="row g-4 justify-content-center">

                <!-- Anggota 1 -->
                <div class="col-lg-3 col-md-6">
                    <div class="card contact-card text-white text-center h-100">
                        <img src="<%= request.getContextPath() %>/image/silva.jpeg">
                        <div class="card-body">
                            <h6 class="fw-bold mb-1">Silva Nurzanatul Dahmalena</h6>
                            <p class="small text-primary mb-1">Ketua Kelompok</p>
                            <p class="small text-white-50">
                                Backend • Database • Logika Sistem
                            </p>
                        </div>
                    </div>
                </div>

                <!-- Anggota 2 -->
                <div class="col-lg-3 col-md-6">
                    <div class="card contact-card text-white text-center h-100">
                        <img src="<%= request.getContextPath() %>/image/fathi.jpeg">
                        <div class="card-body">
                            <h6 class="fw-bold mb-1">Muhammad Fathi Farhat</h6>
                            <p class="small text-primary mb-1">Anggota</p>
                            <p class="small text-white-50">
                                Frontend Developer • Tampilan Website
                            </p>
                        </div>
                    </div>
                </div>

                <!-- Anggota 3 -->
                <div class="col-lg-3 col-md-6">
                    <div class="card contact-card text-white text-center h-100">
                        <img src="<%= request.getContextPath() %>/image/zaid.jpeg">
                        <div class="card-body">
                            <h6 class="fw-bold mb-1">Zaid Asy Syuhada</h6>
                            <p class="small text-primary mb-1">Anggota</p>
                            <p class="small text-white-50">
                                Penyusunan Laporan
                            </p>
                        </div>
                    </div>
                </div>

               

            </div>

        </div>
    </div>
</div>
