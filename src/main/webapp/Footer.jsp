<%@page contentType="text/html" pageEncoding="UTF-8"%>
<style>
    .footer-dark {
        background-color: #121212; /* Sama dengan background body */
        padding-top: 80px;
        padding-bottom: 30px;
        color: #bbb;
        border-top: 1px solid rgba(255,255,255,0.05);
    }
    .footer-dark h5 { color: #fff; font-weight: 700; margin-bottom: 25px; text-transform: uppercase; letter-spacing: 1px; }
    .footer-dark ul { padding: 0; list-style: none; }
    .footer-dark ul li { margin-bottom: 12px; }
    .footer-dark ul li a { color: #888; text-decoration: none; transition: 0.3s; }
    .footer-dark ul li a:hover { color: #0d6efd; padding-left: 8px; }
    .social-icons a {
        display: inline-block; width: 40px; height: 40px; background: rgba(255,255,255,0.05);
        color: white; text-align: center; line-height: 40px; border-radius: 50%;
        margin-right: 12px; transition: 0.3s;
    }
    .social-icons a:hover { background: #0d6efd; transform: translateY(-5px); }
</style>

<footer class="footer-dark">
    <div class="container">
        <div class="row">
            <div class="col-md-4 mb-5">
                <h5><i class="bi bi-grid-fill text-primary me-2"></i>E-ADVOCACY</h5>
                <p class="small">Platform aspirasi mahasiswa masa kini. Transparan, Aman, dan Terpercaya. Suarakan pendapatmu demi kemajuan kampus bersama.</p>
            </div>
            <div class="col-md-4 mb-5 px-md-5">
                <h5>Menu Cepat</h5>
                <ul class="small">
                    <li><a href="index.jsp?halaman=home">Beranda</a></li>
                    <li><a href="index.jsp?halaman=about">Tentang Kami</a></li>
                    <li><a href="index.jsp?halaman=aspirasi">Data Aspirasi</a></li>
                </ul>
            </div>
            <div class="col-md-4 mb-5">
                <h5>Hubungi Kami</h5>
                <ul class="small text-secondary">
                    <li class="mb-2"><i class="bi bi-geo-alt text-primary me-2"></i> Kampus A (Depok): Jl. Situ Indah No. 116, Tugu, Cimanggis, Depok, Jawa Barat.</li>
                    <li class="mb-2"><i class="bi bi-envelope text-primary me-2"></i> admin@kampus.ac.id</li>
                    <li class="mb-2"><i class="bi bi-whatsapp text-primary me-2"></i> +62 838-1304-2280</li>
                </ul>
                <div class="social-icons mt-4">
                    <a href="https://www.instagram.com/sttnf_official?utm_source=ig_web_button_share_sheet&igsh=ZDNlZDc0MzIxNw==" target="_blank"><i class="bi bi-instagram"></i></a>
                    <a href="https://linktr.ee/sttnf_official?utm_source=ig&utm_medium=social&utm_content=link_in_bio&fbclid=PAZXh0bgNhZW0CMTEAc3J0YwZhcHBfaWQMMjU2MjgxMDQwNTU4AAGnXelu5LROc2LZww5C1aRXxXJf2ExE_o1g2WIoLJgC3qOESDx-JRyLUQOgYUQ_aem_RhFJy0VRlCa49PpIxSJd3A" target="_blank">
                        <i class="bi bi-google"></i>
                    </a>
                </div>
            </div>
        </div>
        <hr style="border-color: rgba(255,255,255,0.05);">
        <div class="text-center pt-3">
            <p class="mb-0 small text-secondary">&copy; 2026 E-Advocacy Mahasiswa. All Rights Reserved.</p>
        </div>
    </div>
</footer>