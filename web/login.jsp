<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Đăng nhập - Hệ thống Câu lạc bộ & Sự kiện</title>
    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Custom CSS -->
    <link href="assets/css/style.css" rel="stylesheet">
    <!-- Dynamic Theme Customizer Script -->
    <script>
        (function() {
            let themeColor = localStorage.getItem('theme-color');
            if (!themeColor || !themeColor.startsWith('#') || themeColor.length !== 7) {
                themeColor = '#0ea5e9';
            }
            document.documentElement.style.setProperty('--theme-accent', themeColor);
            document.documentElement.style.setProperty('--theme-accent-gradient', `linear-gradient(135deg, ${themeColor} 0%, #6366f1 100%)`);
        })();
    </script>
</head>
<body class="d-flex align-items-center justify-content-center py-5 login-page">
    <div class="container animate-fade-in" style="max-width: 480px;">
        
        <!-- Logo / Brand Title -->
        <div class="text-center mb-4">
            <img src="assets/images/logo.jpg" alt="Logo" class="login-logo mb-3">
            <h2 class="text-gradient d-block mb-1">HoaMai Event & Club</h2>
            <p class="text-muted small">Hệ thống Quản lý Câu lạc bộ & Sự kiện nội bộ</p>
        </div>

        <div class="custom-card p-5">
            <h3 class="mb-4 text-center">Đăng nhập</h3>

            <!-- Thông báo Lỗi nếu có -->
            <c:if test="${not empty errorMessage}">
                <div class="alert alert-danger border-0 rounded-3 text-center mb-4 py-2" role="alert" style="background-color: rgba(239, 68, 68, 0.15); color: #ef4444; font-size: 0.9rem;">
                    ${errorMessage}
                </div>
            </c:if>

            <!-- Thông báo Thành công nếu có -->
            <c:if test="${not empty successMessage}">
                <div class="alert alert-success border-0 rounded-3 text-center mb-4 py-2" role="alert" style="background-color: rgba(16, 185, 129, 0.15); color: #10b981; font-size: 0.9rem;">
                    ${successMessage}
                </div>
            </c:if>

            <form action="LoginController" method="POST" id="loginForm">
                <!-- Tên đăng nhập -->
                <div class="mb-3">
                    <label for="txtUsername" class="form-label text-muted small">Tên đăng nhập</label>
                    <input type="text" class="form-control" id="txtUsername" name="txtUsername" 
                           placeholder="Nhập username" value="${txtUsername}" required>
                    <div class="invalid-feedback">Vui lòng điền tên đăng nhập!</div>
                </div>

                <!-- Mật khẩu -->
                <div class="mb-4">
                    <label for="txtPassword" class="form-label text-muted small">Mật khẩu</label>
                    <input type="password" class="form-control" id="txtPassword" name="txtPassword" 
                           placeholder="Nhập mật khẩu" required>
                    <div class="invalid-feedback">Vui lòng điền mật khẩu!</div>
                </div>

                <!-- Nút Submit -->
                <button type="submit" class="btn btn-primary w-100 mb-3">Đăng nhập</button>

                <!-- Link Đăng ký & Đổi mật khẩu -->
                <div class="text-center mb-2">
                    <span class="text-muted small">Chưa có tài khoản?</span>
                    <a href="MainController?action=RegisterPage" class="text-decoration-none small" style="font-weight: 600; color: var(--theme-accent);">Đăng ký ngay</a>
                </div>
                <div class="text-center mb-3">
                    <a href="changePassword.jsp" class="text-decoration-none small" style="font-weight: 600; color: var(--theme-accent);">Quên / Đổi mật khẩu?</a>
                </div>
                <div class="text-center pt-3 border-top border-secondary">
                    <a href="index.jsp" class="text-decoration-none small text-muted">
                        <svg xmlns="http://www.w3.org/2000/svg" width="14" height="14" fill="currentColor" class="bi bi-arrow-left me-1" viewBox="0 0 16 16">
                            <path fill-rule="evenodd" d="M15 8a.5.5 0 0 0-.5-.5H2.707l3.147-3.146a.5.5 0 1 0-.708-.708l-4 4a.5.5 0 0 0 0 .708l4 4a.5.5 0 0 0 .708-.708L2.707 8.5H14.5A.5.5 0 0 0 15 8"/>
                        </svg> Quay lại Trang chủ
                    </a>
                </div>
            </form>
        </div>
    </div>

    <!-- Bootstrap 5 Bundle JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

    <!-- Client-side Validation Script -->
    <script>
        document.getElementById('loginForm').addEventListener('submit', function (event) {
            let username = document.getElementById('txtUsername').value.trim();
            let password = document.getElementById('txtPassword').value;
            let isValid = true;

            if (username === '') {
                document.getElementById('txtUsername').classList.add('is-invalid');
                isValid = false;
            } else {
                document.getElementById('txtUsername').classList.remove('is-invalid');
            }

            if (password === '') {
                document.getElementById('txtPassword').classList.add('is-invalid');
                isValid = false;
            } else {
                document.getElementById('txtPassword').classList.remove('is-invalid');
            }

            if (!isValid) {
                event.preventDefault();
            }
        });
    </script>
</body>
</html>


