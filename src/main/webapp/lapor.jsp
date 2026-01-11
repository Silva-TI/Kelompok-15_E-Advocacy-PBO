<%@page contentType="text/html" pageEncoding="UTF-8"%>
<style>
    .lapor-section {
        width: 100vw; min-height: 100vh; margin-left: calc(-50vw + 50%);
        position: relative; overflow: hidden; padding: 100px 0; display: flex; align-items: center;
        background: #121212;
    }
    .lapor-bg {
        position: absolute; top: 0; left: 0; width: 100%; height: 100%;
        object-fit: cover; filter: blur(4px) brightness(0.3); z-index: 1;
    }
    .glass-form-container {
        position: relative; z-index: 10; background: rgba(255, 255, 255, 0.05);
        backdrop-filter: blur(15px); border: 1px solid rgba(13, 110, 253, 0.3);
        border-radius: 25px; padding: 40px; color: white; box-shadow: 0 20px 50px rgba(0,0,0,0.5);
    }
    .form-control, .form-select { 
        background: rgba(255,255,255,0.1) !important; 
        border: 1px solid rgba(255,255,255,0.2) !important; 
        color: white !important; 
    }
    .form-select option { background: #121212; color: white; }
</style>

<div class="lapor-section">
    <img src="https://images.pexels.com/photos/207684/pexels-photo-207684.jpeg?auto=compress&cs=tinysrgb&w=1200" class="lapor-bg">
    <div class="container">
        <div class="row justify-content-center">
            <div class="col-md-7">
                <div class="glass-form-container text-center">
                    <h2 class="fw-bold mb-4 text-uppercase">
                        <i class="bi bi-megaphone-fill text-primary me-2"></i>Buat Laporan
                    </h2>
                    
                    <form action="${pageContext.request.contextPath}/SimpanAspirasi" method="POST">
                        <div class="mb-3 text-start">
                            <label class="form-label small fw-bold">SUBJEK ASPIRASI</label>
                            <input type="text" name="subjek" class="form-control rounded-pill px-4" placeholder="Contoh: Fasilitas Gedung C" required>
                        </div>

                        <div class="mb-3 text-start">
                            <label class="form-label small fw-bold">KATEGORI ASPIRASI</label>
                            <select name="kategori" class="form-select rounded-pill px-4" required>
                                <option value="" disabled selected>Pilih Kategori...</option>
                                <option value="Fasilitas">Fasilitas</option>
                                <option value="Akademik">Akademik</option>
                                <option value="Pelayanan">Pelayanan</option>
                                <option value="Lainnya">Lainnya</option>
                            </select>
                        </div>

                        <div class="mb-3 text-start">
                            <label class="form-label small fw-bold">ISI LAPORAN</label>
                            <textarea name="isi_aspirasi" class="form-control" rows="5" style="border-radius: 20px;" placeholder="Tuliskan keluhan atau aspirasi Anda..." required></textarea>
                        </div>

                        <button type="submit" class="btn btn-primary w-100 rounded-pill py-3 fw-bold shadow">KIRIM ASPIRASI</button>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>