<%@page contentType="text/html" pageEncoding="UTF-8"%>
<style>
    /* Reset paksa buat About */
    .about-container-fix {
        position: relative !important;
        width: 100% !important;
        min-height: 100vh !important;
        overflow: hidden !important;
        margin-top: -24px !important;
        padding: 60px 0 !important;
        display: flex !important;
        align-items: center !important;
    }

    /* Paksa Gambar Muncul di Belakang */
    .bg-image-pasti-muncul {
        position: absolute !important;
        top: 0 !important;
        left: 0 !important;
        width: 100% !important;
        height: 100% !important;
        object-fit: cover !important;
        z-index: -1 !important; /* Di belakang konten */
        filter: brightness(0.2) blur(5px) !important;
    }

    .glass-about-final {
        background: rgba(255, 255, 255, 0.05) !important;
        backdrop-filter: blur(20px) !important;
        -webkit-backdrop-filter: blur(20px) !important;
        border: 1px solid rgba(13, 110, 253, 0.3) !important;
        border-radius: 30px !important;
        padding: 40px !important;
        box-shadow: 0 25px 50px rgba(0,0,0,0.8) !important;
    }

    .img-content-simetris {
        width: 100% !important;
        border-radius: 20px !important;
        border: 1px solid rgba(255, 255, 255, 0.1) !important;
        box-shadow: 0 10px 30px rgba(0,0,0,0.5) !important;
    }
</style>

<div class="about-container-fix">
    <img src="https://images.pexels.com/photos/207684/pexels-photo-207684.jpeg?auto=compress&cs=tinysrgb&w=1600" 
         class="bg-image-pasti-muncul">

    <div class="container" style="position: relative; z-index: 10;">
        <div class="glass-about-final" data-aos="zoom-in">
            <div class="row align-items-center g-5">
                
                <div class="col-lg-7">
                    <h1 class="fw-bold display-5 text-white mb-2">TENTANG <span class="text-primary">KAMI</span></h1>
                    <div style="width: 60px; height: 5px; background: #0d6efd; margin-bottom: 25px;"></div>
                    
                    <div style="text-align: justify; line-height: 1.8; color: #eee;">
                        <p>
                            <strong>E-Advocacy</strong> merupakan sebuah platform digital yang berperan sebagai jembatan komunikasi antara mahasiswa dan pihak kampus.
                            Platform ini dibangun untuk menampung, mengelola, dan menyalurkan aspirasi mahasiswa secara terstruktur, transparan, dan bertanggung jawab.
                        </p>
                        <p>
                            Kami hadir sebagai solusi atas kebutuhan ruang penyampaian pendapat yang aman dan mudah diakses,
                            sehingga setiap mahasiswa dapat menyuarakan gagasan, kritik, maupun saran tanpa rasa takut.
                        </p>
                        <p class="mb-0">
                            Melalui E-Advocacy, kami mendorong terciptanya budaya dialog yang sehat antara mahasiswa dan pengambil kebijakan kampus.
                            Setiap aspirasi yang disampaikan diharapkan dapat menjadi bahan evaluasi dan pertimbangan dalam pengambilan keputusan.
                        </p>
                    </div>
                </div>

                <div class="col-lg-5">
                    <img src="https://images.pexels.com/photos/1438072/pexels-photo-1438072.jpeg?auto=compress&cs=tinysrgb&w=1260" 
                         class="img-content-simetris" alt="Team Work">
                </div>

            </div>
        </div>
    </div>
</div>