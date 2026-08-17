<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Đăng ký thành viên - Hệ thống Câu lạc bộ & Sự kiện</title>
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
    <div class="container animate-fade-in" style="max-width: 520px;">
        
        <div class="text-center mb-4">
            <img src="assets/images/logo.jpg" alt="Logo" class="login-logo mb-3">
            <h2 class="text-gradient d-block mb-1">HoaMai Event & Club</h2>
            <p class="text-muted small">Tạo tài khoản mới gia nhập cộng đồng câu lạc bộ</p>
        </div>

        <div class="custom-card p-5">
            <h3 class="mb-4 text-center">Đăng ký</h3>

            <!-- Thông báo lỗi phía Server-side -->
            <c:if test="${not empty errorMessage}">
                <div class="alert alert-danger border-0 rounded-3 text-center mb-4 py-2" role="alert" style="background-color: rgba(239, 68, 68, 0.15); color: #ef4444; font-size: 0.9rem;">
                    ${errorMessage}
                </div>
            </c:if>

            <form action="RegisterController" method="POST" id="registerForm">
                <!-- Mã số sinh viên (ID) -->
                <div class="mb-3">
                    <label for="txtId" class="form-label text-muted small">Mã số người dùng (ID/MSSV)</label>
                    <input type="text" class="form-control" id="txtId" name="txtId" 
                           placeholder="Ví dụ: SE191688" value="${txtId}" required>
                    <div class="invalid-feedback" id="idFeedback">Vui lòng điền mã số người dùng!</div>
                </div>

                <!-- Tên đăng nhập -->
                <div class="mb-3">
                    <label for="txtUsername" class="form-label text-muted small">Tên đăng nhập (Username)</label>
                    <input type="text" class="form-control" id="txtUsername" name="txtUsername" 
                           placeholder="Ít nhất 3 ký tự" value="${txtUsername}" required>
                    <div class="invalid-feedback" id="usernameFeedback">Tên đăng nhập không được trống!</div>
                </div>

                <!-- Họ và tên -->
                <div class="mb-3">
                    <label for="txtFullname" class="form-label text-muted small">Họ và tên đầy đủ</label>
                    <input type="text" class="form-control" id="txtFullname" name="txtFullname" 
                           placeholder="Nhập họ và tên" value="${txtFullname}" required>
                    <div class="invalid-feedback">Họ tên không được trống!</div>
                </div>

                <!-- Email -->
                <div class="mb-3">
                    <label for="txtEmail" class="form-label text-muted small">Địa chỉ Email</label>
                    <input type="email" class="form-control" id="txtEmail" name="txtEmail" 
                           placeholder="username@fpt.edu.vn" value="${txtEmail}" required>
                    <div class="invalid-feedback" id="emailFeedback">Vui lòng nhập định dạng email hợp lệ!</div>
                </div>

                <!-- Mật khẩu -->
                <div class="row mb-4">
                    <div class="col-md-6 mb-3 mb-md-0">
                        <label for="txtPassword" class="form-label text-muted small">Mật khẩu</label>
                        <input type="password" class="form-control" id="txtPassword" name="txtPassword" 
                               placeholder="Ít nhất 6 ký tự" required>
                        <div class="invalid-feedback" id="passwordFeedback">Yêu cầu ít nhất 6 ký tự!</div>
                    </div>
                    <div class="col-md-6">
                        <label for="txtConfirmPassword" class="form-label text-muted small">Xác nhận mật khẩu</label>
                        <input type="password" class="form-control" id="txtConfirmPassword" name="txtConfirmPassword" 
                               placeholder="Nhập lại mật khẩu" required>
                        <div class="invalid-feedback" id="confirmFeedback">Xác nhận mật khẩu không khớp!</div>
                    </div>
                </div>

                <!-- Nút Đăng ký -->
                <button type="submit" class="btn btn-primary w-100 mb-3">Đăng ký tài khoản</button>

                <!-- Link Đăng nhập -->
                <div class="text-center mb-3">
                    <span class="text-muted small">Đã có tài khoản?</span>
                    <a href="login.jsp" class="text-decoration-none small" style="font-weight: 600; color: var(--theme-accent);">Đăng nhập</a>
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
        document.getElementById('registerForm').addEventListener('submit', function (event) {
            let id = document.getElementById('txtId').value.trim();
            let username = document.getElementById('txtUsername').value.trim();
            let fullname = document.getElementById('txtFullname').value.trim();
            let email = document.getElementById('txtEmail').value.trim();
            let password = document.getElementById('txtPassword').value;
            let confirmPassword = document.getElementById('txtConfirmPassword').value;
            
            let isValid = true;

            // Kiểm tra ID
            if (id === '') {
                document.getElementById('txtId').classList.add('is-invalid');
                isValid = false;
            } else {
                document.getElementById('txtId').classList.remove('is-invalid');
            }

            // Kiểm tra Username
            if (username.length < 3) {
                document.getElementById('txtUsername').classList.add('is-invalid');
                document.getElementById('usernameFeedback').innerText = "Tên đăng nhập phải chứa ít nhất 3 ký tự!";
                isValid = false;
            } else {
                document.getElementById('txtUsername').classList.remove('is-invalid');
            }

            // Kiểm tra Fullname
            if (fullname === '') {
                document.getElementById('txtFullname').classList.add('is-invalid');
                isValid = false;
            } else {
                document.getElementById('txtFullname').classList.remove('is-invalid');
            }

            // Kiểm tra Email
            let emailPattern = /^[A-Za-z0-9+_.-]+@(.+)$/;
            if (!emailPattern.test(email)) {
                document.getElementById('txtEmail').classList.add('is-invalid');
                isValid = false;
            } else {
                document.getElementById('txtEmail').classList.remove('is-invalid');
            }

            // Kiểm tra Mật khẩu
            if (password.length < 6) {
                document.getElementById('txtPassword').classList.add('is-invalid');
                isValid = false;
            } else {
                document.getElementById('txtPassword').classList.remove('is-invalid');
            }

            // Kiểm tra Khớp Mật khẩu
            if (password !== confirmPassword || confirmPassword === '') {
                document.getElementById('txtConfirmPassword').classList.add('is-invalid');
                isValid = false;
            } else {
                document.getElementById('txtConfirmPassword').classList.remove('is-invalid');
            }

            if (!isValid) {
                event.preventDefault(); // Chặn việc submit
            }
        });
    </script>
</body>
</html>


