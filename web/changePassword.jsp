<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Đổi mật khẩu tài khoản - HoaMai Event & Club</title>
    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Custom CSS -->
    <link href="assets/css/style.css" rel="stylesheet">
    <!-- Dynamic Theme Customizer Script -->
    <script>
        (function() {
            let themeColor = localStorage.getItem('theme-color');
            if (!themeColor || !themeColor.startsWith('#') || themeColor.length !== 7) {
                themeColor = '#df42b1';
            }
            document.documentElement.style.setProperty('--theme-accent', themeColor);
            document.documentElement.style.setProperty('--theme-accent-gradient', `linear-gradient(90deg, ${themeColor} 0%, #a012e2 50%, #00f2fe 100%)`);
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
            <h3 class="mb-4 text-center">Đổi mật khẩu</h3>

            <!-- Messages -->
            <c:if test="${not empty errorMessage}">
                <div class="alert alert-danger border-0 rounded-3 text-center mb-4 py-2" role="alert" style="background-color: rgba(239, 68, 68, 0.15); color: #ef4444; font-size: 0.9rem;">
                    ${errorMessage}
                </div>
            </c:if>
            
            <form action="PasswordController" method="POST" id="changePasswordForm">
                <!-- Username -->
                <div class="mb-3">
                    <label for="txtUsername" class="form-label text-muted small">Tên đăng nhập</label>
                    <input type="text" class="form-control" id="txtUsername" name="txtUsername" 
                           placeholder="Nhập username của bạn" value="${txtUsername}" required>
                </div>

                <!-- Old Password -->
                <div class="mb-3">
                    <label for="txtOldPassword" class="form-label text-muted small">Mật khẩu cũ</label>
                    <input type="password" class="form-control" id="txtOldPassword" name="txtOldPassword" 
                           placeholder="Nhập mật khẩu cũ" required>
                </div>

                <!-- New Password -->
                <div class="mb-3">
                    <label for="txtNewPassword" class="form-label text-muted small">Mật khẩu mới</label>
                    <input type="password" class="form-control" id="txtNewPassword" name="txtNewPassword" 
                           placeholder="Ít nhất 6 ký tự" required>
                </div>

                <!-- Confirm Password -->
                <div class="mb-4">
                    <label for="txtConfirmPassword" class="form-label text-muted small">Xác nhận mật khẩu mới</label>
                    <input type="password" class="form-control" id="txtConfirmPassword" name="txtConfirmPassword" 
                           placeholder="Nhập lại mật khẩu mới" required>
                </div>

                <!-- Submit Button -->
                <button type="submit" class="btn btn-primary w-100 mb-3">Cập nhật mật khẩu</button>

                <!-- Link to Login -->
                <div class="text-center mb-3">
                    <a href="login.jsp" class="text-decoration-none small" style="font-weight: 600; color: var(--theme-accent);">Quay lại trang Đăng nhập</a>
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

    <!-- Theme Customization Loader -->
    <script>
        (function() {
            let themeColor = localStorage.getItem('theme-color');
            if (!themeColor || !themeColor.startsWith('#') || themeColor.length !== 7) {
                themeColor = '#df42b1';
            }
            document.documentElement.style.setProperty('--theme-accent', themeColor);
            document.documentElement.style.setProperty('--theme-accent-gradient', `linear-gradient(90deg, ${themeColor} 0%, #a012e2 50%, #00f2fe 100%)`);
        })();
    </script>
</body>
</html>


