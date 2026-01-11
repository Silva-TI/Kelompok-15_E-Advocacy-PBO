<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <style>
        /* WRAPPER UTAMA UNTUK FORM */
        .lapor-wrapper {
            position: relative !important;
            width: 100% !important;
            min-height: 100vh !important;
            padding: 100px 0 !important;
            display: flex !important;
            align-items: center !important;
            justify-content: center !important;
        }

        /* BACKGROUND KAMPUS TETAP ADA DI BELAKANG */
        .bg-lapor-fixed {
            position: fixed !important;
            top: 0; left: 0; width: 100%; height: 100%;
            object-fit: cover !important;
            z-index: -1 !important;
            filter: brightness(0.3) blur(5px) !important;
        }

        /* CARD FORM TRANSPARAN (GLASSMORPHISM) */
        .glass-card-lapor {
            background: rgba(255, 255, 255, 0.05) !important;
            backdrop-filter: blur(15px) !important;
            -webkit-backdrop-filter: blur(15px) !important;
            border: 1px solid rgba(13, 110, 253, 0.3) !important;
            border-radius: 25px !important;
            padding: 40px !important;
            width: 100%;
            max-width: 600px;
            box-shadow: 0 25px 50px rgba(0,0,0,0.5) !important;
        }

        /* STYLING INPUT AGAR GAK PUTIH KAKU */
        .custom-input {
            background: rgba(255, 255, 255, 0.05) !important;
            border: 1px solid rgba(255, 255, 255, 0.1) !important;
            color: white !important;
            border-radius: 12px !important;
            padding: 12px 15px !important;
            transition: 0.3s !important;
        }

        .custom-input:focus {
            background: rgba(255, 255, 255, 0.1) !important;
            border-color: #0d6efd !important;
            box-shadow: 0 0 15px rgba(13, 110, 253, 0.3) !important;
            color: white !important;
        }

        .custom-input option {
            background: #1a1a1a !important; /* Warna dropdown agar terbaca */
            color: white !important;
        }

        .text-label {
            color: #0d6efd !important;
            font-weight: 600 !important;
            font-size: 0.85rem !important;
            letter-spacing: 1px !important;
            text-transform: uppercase !important;
        }
    </style>
</head>
<body>

<div class="lapor-wrapper">
    <img src="https://images.pexels.com/photos/207684/pexels-photo-207684.jpeg" class="bg-lapor-fixed">

    <div class="glass-card-lapor">
        <div class="text-center mb-4">
            <h2 class="text-white fw-bold">FORM <span class="text-primary">ASPIRASI</span></h2>
            <p class="text-white-50 small">Sampaikan keluhan atau saran Anda untuk kampus yang lebih baik.</p>
            <div style="width: 50px; height: 3px; background: #0d6efd; margin: 15px auto;"></div>
        </div>

        <%-- FORM ACTION MENGARAH KE SERVLET --%>
       <form action="${pageContext.request.contextPath}/SimpanAspirasi" method="POST">
            <input type="hidden" name="id" value="${asp.id_aspirasi}">
            <div class="mb-3">
                <label class="text-label mb-2">Nama Lengkap</label>
                <input type="text" name="nama" class="form-control custom-input" placeholder="Contoh: Muhammad Rafli" required>
            </div>

            <div class="mb-3">
    <label class="text-label mb-2">Kategori Aspirasi</label>
    <select name="kategori" class="form-select custom-input" required>
        <option value="" disabled selected>Pilih Kategori...</option>
        <option value="1">Kemahasiswaan</option>
        <option value="2">Sarana dan Prasarana</option>
        <option value="3">Keuangan</option>
        <option value="4">Akademik</option>
        <option value="5">Administrasi</option>
        <option value="6">Ormawa</option>
    </select>
</div>


            <div class="mb-4">
                <label class="text-label mb-2"> Aspirasi</label>
                <textarea name="pesan" class="form-control custom-input" rows="5" placeholder="Tuliskan detail aspirasi Anda di sini..." required></textarea>
            </div>
<button type="submit" class="btn btn-primary w-100">Kirim</button>
            </form>

        </div>
    </div>
</div>

<!-- ================= POPUP SUCCESS ================= -->
<div id="popupSuccess" class="popup-overlay">
    <div class="popup-box">
        <h4>Aspirasi Terkirim</h4>
        <p>Terima kasih <br>Aspirasi kamu berhasil dikirim.</p>
        <button onclick="closePopup(); history.replaceState({}, '', location.pathname);">OK</button>
    </div>
</div>

<!-- ================= STYLE POPUP ================= -->
<style>

.popup-overlay {
    display: none;
    position: fixed;
    inset: 0;
    background: rgba(0,0,0,0.6);
    justify-content: center;
    align-items: center;
    z-index: 9999;
}


.popup-box {
    background: #fff;
    width: 320px;
    padding: 20px;
    border-radius: 10px;
    text-align: center;
    position: absolute;
    top: 50%;
    left: 50%;
    transform: translate(-50%, -50%);
    color:#28a745;
}

.popup-box button {
    margin-top: 15px;
    padding: 8px 20px;
    border: none;
    border-radius: 6px;
    background: #198754;
    color: white;
    cursor: pointer;
}
</style>

<!-- ================= SCRIPT ================= -->
<script>
function closePopup() {
    document.getElementById("popupSuccess").style.display = "none";
}
</script>
<%
    String success = request.getParameter("success");
    if ("true".equals(success)) {
%>
<script>
    document.getElementById("popupSuccess").style.display = "flex";
</script>
<%
    }
%>

</body>
</html>