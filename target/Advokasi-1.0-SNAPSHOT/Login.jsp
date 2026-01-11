<%@page contentType="text/html" pageEncoding="UTF-8"%>

<style>
    /* ===== BACKGROUND ===== */
    .login-container {
        position: relative;
        min-height: 100vh;
        padding: 80px 0;
        margin-top: -24px;
        overflow: hidden;
        display: flex;
        align-items: center;
    }

    .bg-login {
        position: absolute;
        inset: 0;
        width: 100%;
        height: 100%;
        object-fit: cover;
        z-index: -1;
        filter: brightness(0.25) blur(6px);
    }

    /* ===== GLASS CARD LOGIN ===== */
    .login-glass {
        background: rgba(255,255,255,0.08);
        backdrop-filter: blur(18px);
        -webkit-backdrop-filter: blur(18px);
        border-radius: 24px;
        border: 1px solid rgba(13,110,253,0.3);
        box-shadow: 0 25px 50px rgba(0,0,0,0.8);
    }

    .login-glass input {
        background: rgba(255,255,255,0.05);
        border: 1px solid rgba(255,255,255,0.2);
        color: white;
    }

    .login-glass input::placeholder {
        color: rgba(255,255,255,0.6);
    }

    .login-glass input:focus {
        background: rgba(255,255,255,0.08);
        color: white;
        box-shadow: none;
        border-color: #0d6efd;
    }
</style>

<div class="login-container" data-aos="fade-up">

    <!-- BACKGROUND IMAGE -->
  <img src="https://images.pexels.com/photos/207684/pexels-photo-207684.jpeg?auto=compress&cs=tinysrgb&w=1600"
         class="bg-login">

    <div class="container position-relative">
        <div class="row justify-content-center">
            <div class="col-md-4 col-sm-10">

                <div class="login-glass p-4 p-md-5">

                    <h4 class="text-center text-primary fw-bold mb-4">
                        LOGIN
                    </h4>

                    <form action="LoginServlet" method="post">
                        <input type="email" name="email"
                               class="form-control mb-3"
                               placeholder="Email" required>

                        <input type="password" name="password"
                               class="form-control mb-4"
                               placeholder="Password" required>

                        <button class="btn btn-primary w-100 fw-bold rounded-pill py-2">
                            MASUK
                        </button>
                    </form>

                    <div class="text-center mt-3">
                        <small class="text-white-50">
                            Belum punya akun?
                            <a href="index.jsp?halaman=register" class="text-primary fw-semibold">
                                Daftar
                            </a>
                        </small>
                    </div>

                    <%
                        if ("true".equals(request.getParameter("error"))) {
                    %>
                        <div class="alert alert-danger mt-4 text-center">
                            Email atau password salah
                        </div>
                    <%
                        }
                    %>

                </div>

            </div>
        </div>
    </div>
</div>
