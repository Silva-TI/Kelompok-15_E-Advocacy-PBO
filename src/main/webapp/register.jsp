<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<style>
    /* ===== BACKGROUND ===== */
    .register-container {
        position: relative;
        min-height: 100vh;
        padding: 80px 0;
        margin-top: -24px;
        overflow: hidden;
        display: flex;
        align-items: center;
    }

    .bg-register {
        position: absolute;
        inset: 0;
        width: 100%;
        height: 100%;
        object-fit: cover;
        z-index: -1;
        filter: brightness(0.25) blur(6px);
    }

    /* ===== GLASS REGISTER ===== */
    .register-glass {
        background: rgba(255,255,255,0.08);
        backdrop-filter: blur(18px);
        -webkit-backdrop-filter: blur(18px);
        border-radius: 24px;
        border: 1px solid rgba(13,110,253,0.3);
        box-shadow: 0 25px 50px rgba(0,0,0,0.8);
    }

    .register-glass input {
        background: rgba(255,255,255,0.05);
        border: 1px solid rgba(255,255,255,0.2);
        color: white;
    }

    .register-glass input::placeholder {
        color: rgba(255,255,255,0.6);
    }

    .register-glass input:focus {
        background: rgba(255,255,255,0.08);
        color: white;
        box-shadow: none;
        border-color: #0d6efd;
    }
</style>

<div class="register-container" data-aos="fade-up">

    <!-- BACKGROUND IMAGE -->
   <img src="https://images.pexels.com/photos/207684/pexels-photo-207684.jpeg?auto=compress&cs=tinysrgb&w=1600"
         class="bg-register">

    <div class="container position-relative">
        <div class="row justify-content-center">
            <div class="col-md-5 col-sm-10">

                <div class="register-glass p-4 p-md-5">

                    <h4 class="text-center text-primary fw-bold mb-4">
                        REGISTER MAHASISWA
                    </h4>

                    <form action="<%= request.getContextPath() %>/RegisterServlet"
                          method="post">

                        <div class="mb-3">
                            <input type="text" name="nama"
                                   class="form-control"
                                   placeholder="Nama Lengkap" required>
                        </div>

                        <div class="mb-3">
                            <input type="email" name="email"
                                   class="form-control"
                                   placeholder="Email" required>
                        </div>

                        <div class="mb-4">
                            <input type="password" name="password"
                                   class="form-control"
                                   placeholder="Password" required>
                        </div>

                        <button type="submit"
                                class="btn btn-primary w-100 fw-bold rounded-pill py-2">
                            DAFTAR
                        </button>
                    </form>

                    <div class="text-center mt-3">
                        <small class="text-white-50">
                            Sudah punya akun?
                            <a href="index.jsp?halaman=login"
                               class="text-primary fw-semibold">
                                Login
                            </a>
                        </small>
                    </div>

                    <%
                        if ("email".equals(request.getParameter("error"))) {
                    %>
                        <div class="alert alert-danger mt-4 text-center">
                            Email sudah terdaftar
                        </div>
                    <%
                        }
                    %>

                </div>

            </div>
        </div>
    </div>
</div>
