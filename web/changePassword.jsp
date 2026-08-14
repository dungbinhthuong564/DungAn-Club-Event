<%@page contentType="text/html" pageEncoding="UTF-8"%>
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
            <h3 class="mb-4 text-center">Đổi mật khẩu</h3>

            <!-- Messages -->
            <% if (request.getAttribute("errorMessage") != null) { %>
                <div class="alert alert-danger border-0 rounded-3 text-center mb-4 py-2" role="alert" style="background-color: rgba(239, 68, 68, 0.15); color: #ef4444; font-size: 0.9rem;">
                    <%= request.getAttribute("errorMessage") %>
                </div>
            <% } %>
            
            <form action="PasswordController" method="POST" id="changePasswordForm">
                <!-- Username -->
                <div class="mb-3">
                    <label for="txtUsername" class="form-label text-muted small">Tên đăng nhập</label>
                    <input type="text" class="form-control" id="txtUsername" name="txtUsername" 
                           placeholder="Nhập username của bạn" value="<%= request.getAttribute("txtUsername") != null ? request.getAttribute("txtUsername") : "" %>" required>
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
                <div class="text-center">
                    <a href="login.jsp" class="text-decoration-none small text-gradient" style="font-weight: 600;">Quay lại trang Đăng nhập</a>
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
                themeColor = '#0ea5e9';
            }
            document.documentElement.style.setProperty('--theme-accent', themeColor);
            document.documentElement.style.setProperty('--theme-accent-gradient', `linear-gradient(135deg, ${themeColor} 0%, #6366f1 100%)`);
        })();
    </script>
</body>
</html>


