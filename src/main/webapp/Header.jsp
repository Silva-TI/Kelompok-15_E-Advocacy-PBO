<style>
    .carousel-item {
        height: 500px; /* Tinggi slider */
    }
    .carousel-item img {
        height: 100%;
        object-fit: cover;
        filter: brightness(0.6); /* Gelapkan gambar biar tulisan kebaca */
    }
    .carousel-caption {
        bottom: 20%;
    }
    .carousel-caption h5 {
        font-size: 2.5rem;
        font-weight: 700;
        text-shadow: 2px 2px 4px rgba(0,0,0,0.8);
    }
</style>

<div id="carouselExampleCaptions" class="carousel slide" data-bs-ride="carousel">
    
    <div class="carousel-indicators">
        <button type="button" data-bs-target="#carouselExampleCaptions" data-bs-slide-to="0" class="active"></button>
        <button type="button" data-bs-target="#carouselExampleCaptions" data-bs-slide-to="1"></button>
        <button type="button" data-bs-target="#carouselExampleCaptions" data-bs-slide-to="2"></button>
    </div>

    <div class="carousel-inner">
        
        <div class="carousel-item active" data-bs-interval="5000">
            <img src="https://images.unsplash.com/photo-1562774053-701939374585?auto=format&fit=crop&w=1200&q=80" class="d-block w-100" alt="Kampus">
            <div class="carousel-caption d-none d-md-block">
                <h5>Suarakan Aspirasimu</h5>
                <p>Sampaikan saran dan kritik membangun demi kemajuan kampus kita bersama.</p>
                
                <a href="https://wa.me/6282126749545?text=Halo%20Admin,%20saya%20ingin%20menyampaikan%20aspirasi..." 
                   class="btn btn-success mt-3" 
                   target="_blank">
                   <i class="bi bi-whatsapp me-2"></i> Chat Admin Sekarang
                </a>
            </div>
        </div>

        <div class="carousel-item" data-bs-interval="5000">
            <img src="https://images.unsplash.com/photo-1524178232363-1fb2b075b655?auto=format&fit=crop&w=1200&q=80" class="d-block w-100" alt="Diskusi">
            <div class="carousel-caption d-none d-md-block">
                <h5>Transparan & Terpercaya</h5>
                <p>Setiap laporan akan ditindaklanjuti secara profesional.</p>
            </div>
        </div>

        <div class="carousel-item" data-bs-interval="5000">
            <img src="https://images.unsplash.com/photo-1606761568499-6d2451b23c66?auto=format&fit=crop&w=1200&q=80" class="d-block w-100" alt="Perubahan">
            <div class="carousel-caption d-none d-md-block">
                <h5>Wujudkan Perubahan</h5>
                <p>Mari berkolaborasi menciptakan lingkungan akademik yang lebih baik.</p>
            </div>
        </div>
        
    </div>

    <button class="carousel-control-prev" type="button" data-bs-target="#carouselExampleCaptions" data-bs-slide="prev">
        <span class="carousel-control-prev-icon" aria-hidden="true"></span>
        <span class="visually-hidden">Previous</span>
    </button>
    <button class="carousel-control-next" type="button" data-bs-target="#carouselExampleCaptions" data-bs-slide="next">
        <span class="carousel-control-next-icon" aria-hidden="true"></span>
        <span class="visually-hidden">Next</span>
    </button>
</div>