<%@page contentType="text/html" pageEncoding="UTF-8"%>

<style>
    /* ===== CONTAINER BACKGROUND ===== */
    .gallery-container {
        position: relative;
        min-height: 100vh;
        padding: 80px 0;
        margin-top: -24px;
        overflow: hidden;
    }

    .bg-gallery {
        position: absolute;
        inset: 0;
        width: 100%;
        height: 100%;
        object-fit: cover;
        z-index: -1;
        filter: brightness(0.25) blur(6px);
    }

    /* ===== GLASS CARD ===== */
    .glass-gallery {
        background: rgba(255, 255, 255, 0.05);
        backdrop-filter: blur(20px);
        -webkit-backdrop-filter: blur(20px);
        border: 1px solid rgba(13, 110, 253, 0.3);
        border-radius: 30px;
        padding: 40px;
        box-shadow: 0 25px 50px rgba(0,0,0,0.8);
    }

    pre {
        white-space: pre-wrap;
    }
</style>

<div class="gallery-container">

    <!-- BACKGROUND -->
    <img src="https://images.pexels.com/photos/207684/pexels-photo-207684.jpeg?auto=compress&cs=tinysrgb&w=1600"
         class="bg-gallery">

    <div class="container position-relative">
        <div class="glass-gallery" data-aos="fade-up">

            <!-- ===== JUDUL ===== -->
            <div class="text-center mb-5">
                <h2 class="fw-bold text-primary">Galeri Sistem</h2>
                <p class="text-white small">
                    Dokumentasi ERD dan Query Database Sistem E-Advocacy Mahasiswa
                </p>
            </div>

            <!-- ================= ERD SECTION ================= -->
            <div class="card bg-dark text-white shadow-lg mb-5" data-aos="zoom-in">
                <div class="card-header fw-bold text-primary">
                    <i class="bi bi-diagram-3-fill me-2"></i>
                    Entity Relationship Diagram (ERD)
                </div>
                <div class="card-body text-center">

                    <img src="<%= request.getContextPath()%>/image/erd.png"
                         class="img-fluid rounded border border-secondary shadow-sm"
                         alt="ERD Sistem"
                         style="cursor:pointer; max-width:600px;"
                         data-bs-toggle="modal"
                         data-bs-target="#erdModal">

                    <p class="text-muted mt-3 small">
                        Klik gambar untuk memperbesar ERD
                    </p>
                </div>
            </div>

            <!-- ===== MODAL ZOOM ERD ===== -->
            <div class="modal fade" id="erdModal" tabindex="-1">
                <div class="modal-dialog modal-dialog-centered modal-xl modal-fullscreen-lg-down">
                    <div class="modal-content bg-dark text-white">
                        <div class="modal-header border-secondary">
                            <h5 class="modal-title fw-bold text-primary">
                                Entity Relationship Diagram (ERD)
                            </h5>
                            <button type="button" class="btn-close btn-close-white"
                                    data-bs-dismiss="modal"></button>
                        </div>
                        <div class="modal-body text-center">
                            <img src="<%= request.getContextPath()%>/image/erd.png"
                                 class="img-fluid rounded"
                                 alt="ERD Zoom">
                        </div>
                    </div>
                </div>
            </div>

            <!-- ================= QUERY SECTION ================= -->
            <div>
                <h4 class="fw-bold text-primary mb-4">
                    <i class="bi bi-database-fill me-2"></i>
                    Query Pembuatan Tabel Database
                </h4>

                <!-- USERS -->
                <div class="card bg-dark text-white shadow mb-4">
                    <div class="card-header fw-bold">Tabel Users</div>
                    <div class="card-body">
                        <pre class="bg-black text-success p-3 rounded small">
CREATE TABLE IF NOT EXISTS public.users
(
    id_user integer NOT NULL DEFAULT nextval('users_id_user_seq'::regclass),
    nama character varying(100) COLLATE pg_catalog."default" NOT NULL,
    email character varying(100) COLLATE pg_catalog."default" NOT NULL,
    password text COLLATE pg_catalog."default" NOT NULL,
    id_role integer NOT NULL,
    CONSTRAINT users_pkey PRIMARY KEY (id_user),
    CONSTRAINT users_email_key UNIQUE (email)
);

                        </pre>
                    </div>
                </div>

                <!-- ROLES -->
                <div class="card bg-dark text-white shadow mb-4">
                    <div class="card-header fw-bold">Tabel Roles</div>
                    <div class="card-body">
                        <pre class="bg-black text-success p-3 rounded small">
CREATE TABLE IF NOT EXISTS public.roles
(
    id_role integer NOT NULL DEFAULT nextval('roles_id_role_seq'::regclass),
    nama_role character varying(50) COLLATE pg_catalog."default" NOT NULL,
    CONSTRAINT roles_pkey PRIMARY KEY (id_role),
    CONSTRAINT roles_nama_role_key UNIQUE (nama_role)
);

                        </pre>
                    </div>
                </div>

                <!-- KATEGORI -->
                <div class="card bg-dark text-white shadow mb-4">
                    <div class="card-header fw-bold">Tabel Kategori Aspirasi</div>
                    <div class="card-body">
                        <pre class="bg-black text-success p-3 rounded small">
CREATE TABLE IF NOT EXISTS public.kategori_aspirasi
(
    id_kategori integer NOT NULL DEFAULT nextval('kategori_aspirasi_id_kategori_seq'::regclass),
    nama_kategori character varying(100) COLLATE pg_catalog."default" NOT NULL,
    CONSTRAINT kategori_aspirasi_pkey PRIMARY KEY (id_kategori)
);

                        </pre>
                    </div>
                </div>

                <!-- STATUS -->
                <div class="card bg-dark text-white shadow mb-4">
                    <div class="card-header fw-bold">Tabel Status Aspirasi</div>
                    <div class="card-body">
                        <pre class="bg-black text-success p-3 rounded small">
CREATE TABLE IF NOT EXISTS public.status_aspirasi
(
    id_status integer NOT NULL DEFAULT nextval('status_aspirasi_id_status_seq'::regclass),
    nama_status character varying(50) COLLATE pg_catalog."default" NOT NULL,
    CONSTRAINT status_aspirasi_pkey PRIMARY KEY (id_status)
);

                        </pre>
                    </div>
                </div>

                <!-- ASPIRASI -->
                <div class="card bg-dark text-white shadow mb-4">
                    <div class="card-header fw-bold">Tabel Aspirasi</div>
                    <div class="card-body">
                        <pre class="bg-black text-success p-3 rounded small">
CREATE TABLE IF NOT EXISTS public.aspirasi
(
    id_aspirasi integer NOT NULL DEFAULT nextval('aspirasi_id_aspirasi_seq'::regclass),
    id_user integer,
    id_kategori integer NOT NULL,
    id_status integer NOT NULL,
    isi_aspirasi text COLLATE pg_catalog."default" NOT NULL,
    tanggal timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    jawaban text COLLATE pg_catalog."default",
    CONSTRAINT aspirasi_pkey PRIMARY KEY (id_aspirasi)
);


                        </pre>
                    </div>
                </div>

                <!-- TANGGAPAN -->
                <div class="card bg-dark text-white shadow mb-4">
                    <div class="card-header fw-bold">Tabel Tanggapan</div>
                    <div class="card-body">
                        <pre class="bg-black text-success p-3 rounded small">
CREATE TABLE IF NOT EXISTS public.tanggapan
(
    id_tanggapan integer NOT NULL DEFAULT nextval('tanggapan_id_tanggapan_seq'::regclass),
    id_aspirasi integer NOT NULL,
    id_admin integer NOT NULL,
    isi_tanggapan text COLLATE pg_catalog."default" NOT NULL,
    tanggal timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT tanggapan_pkey PRIMARY KEY (id_tanggapan)
);


                        </pre>
                    </div>
                </div>

                <!-- RELASI -->
                <div class="card bg-dark text-white shadow mb-0">
                    <div class="card-header fw-bold text-warning">
                        Relasi Antar Tabel (Foreign Key)
                    </div>
                    <div class="card-body">
                        <pre class="bg-black text-success p-3 rounded small">
ALTER TABLE IF EXISTS public.aspirasi
    ADD FOREIGN KEY (id_kategori)
    REFERENCES public.kategori_aspirasi (id_kategori) MATCH SIMPLE
    ON UPDATE NO ACTION
    ON DELETE NO ACTION
    NOT VALID;


ALTER TABLE IF EXISTS public.aspirasi
    ADD FOREIGN KEY (id_user)
    REFERENCES public.users (id_user) MATCH SIMPLE
    ON UPDATE NO ACTION
    ON DELETE NO ACTION
    NOT VALID;


ALTER TABLE IF EXISTS public.aspirasi
    ADD FOREIGN KEY (id_status)
    REFERENCES public.status_aspirasi (id_status) MATCH SIMPLE
    ON UPDATE NO ACTION
    ON DELETE NO ACTION
    NOT VALID;


ALTER TABLE IF EXISTS public.tanggapan
    ADD FOREIGN KEY (id_aspirasi)
    REFERENCES public.aspirasi (id_aspirasi) MATCH SIMPLE
    ON UPDATE NO ACTION
    ON DELETE NO ACTION
    NOT VALID;


ALTER TABLE IF EXISTS public.tanggapan
    ADD FOREIGN KEY (id_admin)
    REFERENCES public.users (id_user) MATCH SIMPLE
    ON UPDATE NO ACTION
    ON DELETE NO ACTION
    NOT VALID;


ALTER TABLE IF EXISTS public.users
    ADD FOREIGN KEY (id_role)
    REFERENCES public.roles (id_role) MATCH SIMPLE
    ON UPDATE NO ACTION
    ON DELETE NO ACTION
    NOT VALID;


                        </pre>
                    </div>
                </div>

            </div>

        </div>
    </div>
</div>
