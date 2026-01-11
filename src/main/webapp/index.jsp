<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="id">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>E-Advocacy Mahasiswa</title>
        <link rel="icon" href="${pageContext.request.contextPath}/favicon.png">

        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">
        <link href="https://unpkg.com/aos@2.3.1/dist/aos.css" rel="stylesheet">

        <style>
            body {
                background-color: #121212;
                color: white;
                margin: 0;
                overflow-x: hidden;
            }
            .main-content {
                min-height: 80vh;
            }
            #loader-wrapper {
                position: fixed;
                top: 0;
                left: 0;
                width: 100%;
                height: 100%;
                background: #0a0a0a;
                display: flex;
                justify-content: center;
                align-items: center;
                z-index: 10000;
                transition: opacity 0.6s ease;
            }
            .search-container {
                position: relative;
                width: 150px;
                height: 150px;
            }
            .file-icon {
                font-size: 80px;
                color: rgba(255,255,255,0.2);
                position: absolute;
                top: 50%;
                left: 50%;
                transform: translate(-50%, -50%);
            }
            .scan-line {
                position: absolute;
                top: 0;
                left: 0;
                width: 100%;
                height: 4px;
                background: #0d6efd;
                box-shadow: 0 0 15px #0d6efd;
                animation: scan 2s linear infinite;
            }
            .magnifier-premium {
                position: absolute;
                z-index: 2;
                animation: move-magnifier 3s ease-in-out infinite;
            }
            .magnifier-premium .glass {
                width: 60px;
                height: 60px;
                border: 4px solid #fff;
                border-radius: 50%;
                background: rgba(13, 110, 253, 0.1);
                backdrop-filter: blur(2px);
                position: relative;
                overflow: hidden;
            }
            .glow-effect {
                position: absolute;
                top: -50%;
                left: -50%;
                width: 200%;
                height: 200%;
                background: radial-gradient(circle, rgba(255,255,255,0.4) 0%, transparent 60%);
                animation: flare 3s infinite;
            }
            .magnifier-premium .handle {
                width: 6px;
                height: 25px;
                background: #fff;
                transform: rotate(-45deg);
                margin-left: 50px;
                margin-top: -5px;
                border-radius: 0 0 5px 5px;
            }
            .loading-text-new {
                color: #0d6efd;
                margin-top: 30px;
                letter-spacing: 4px;
                font-weight: 900;
                font-size: 14px;
                text-shadow: 0 0 10px rgba(13,110,253,0.5);
                text-align: center;
            }

            @keyframes scan {
                0%, 100% {
                    top: 10%;
                }
                50% {
                    top: 90%;
                }
            }
            @keyframes move-magnifier {
                0% {
                    transform: translate(0, 0);
                }
                25% {
                    transform: translate(40px, 20px);
                }
                50% {
                    transform: translate(0, 40px);
                }
                75% {
                    transform: translate(-40px, 20px);
                }
                100% {
                    transform: translate(0, 0);
                }
            }
            @keyframes flare {
                0%, 100% {
                    transform: translate(-20%, -20%);
                    opacity: 0.5;
                }
                50% {
                    transform: translate(10%, 10%);
                    opacity: 0.8;
                }
            }

            .fab-container {
                position: fixed;
                bottom: 30px;
                right: 30px;
                z-index: 9999;
            }
            .btn-fab {
                display: flex;
                align-items: center;
                justify-content: center;
                width: 55px;
                height: 55px;
                border-radius: 50%;
                color: white;
                text-decoration: none;
                font-size: 28px;
                margin-top: 15px;
                transition: 0.3s cubic-bezier(.18,.89,.32,1.28);
                box-shadow: 0 10px 25px rgba(0,0,0,0.5);
            }
            .btn-wa {
                background-color: #25d366;
            }
            .btn-tele {
                background-color: #0088cc;
            }
            .btn-fab:hover {
                transform: scale(1.15) rotate(10deg);
                color: white;
            }
        </style>
    </head>
    <body>

        <div id="loader-wrapper">
            <div class="loader-content text-center">
                <div class="search-container mx-auto">
                    <div class="file-icon"><i class="bi bi-file-earmark-text"></i><div class="scan-line"></div></div>
                    <div class="magnifier-premium"><div class="glass"><div class="glow-effect"></div></div><div class="handle"></div></div>
                </div>
                <p class="loading-text-new">MEMINDAI DATA ASPIRASI...</p>
            </div>
        </div>

        <jsp:include page="Menu.jsp" />

        <div class="main-content">
            <%
                String hal = request.getParameter("halaman");
                if (hal == null) {
                    hal = "home";
                }

                switch (hal.toLowerCase()) {
                    case "home":
            %>
            <jsp:include page="home.jsp" />
            <%
                    break;
                case "lapor":
            %>
            <jsp:include page="Form_Aspirasi.jsp" />
            <%
                    break;
                case "about":
            %>
            <jsp:include page="About.jsp" />
            <%
                    break;
                case "aspirasi":
            %>
            <jsp:include page="Aspirasi_Masuk.jsp" />
            <%
                    break;
                case "login":
            %>
            <jsp:include page="Login.jsp" />
            <%
                    break;
                case "register":
            %>
            <jsp:include page="register.jsp" />
            <%
                    break;
                case "contact":
            %>
            <jsp:include page="Contact.jsp" />
            <%
                    break;
                case "gallery":
            %>
            <jsp:include page="Gallery.jsp" />
            <%
                    break;
                default:
            %>
            <jsp:include page="home.jsp" />
            <%
                }
            %>

        </div>

        <div class="fab-container">
            <a href="https://t.me/Silvaa_nd" target="_blank" class="btn-fab btn-tele"><i class="bi bi-telegram"></i></a>
            <a href="https://wa.me/6283813042280" target="_blank" class="btn-fab btn-wa"><i class="bi bi-whatsapp"></i></a>
        </div>

        <jsp:include page="Footer.jsp" />

        <script src="https://unpkg.com/aos@2.3.1/dist/aos.js"></script>
        <script>
            document.addEventListener('DOMContentLoaded', function () {
                AOS.init({duration: 1200, once: true});

                const loader = document.getElementById('loader-wrapper');
                loader.style.opacity = '0';
                setTimeout(() => loader.style.display = 'none', 400);
            });
        </script>


    </script>
</body>
</html>