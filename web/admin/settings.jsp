<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="model.user.UserDTO"%>
<%
    UserDTO user = (session != null) ? (UserDTO) session.getAttribute("loggedUser") : null;
    if (user == null || !"Admin".equalsIgnoreCase(user.getRole())) {
        response.sendRedirect("../login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Cài đặt hệ thống - HoaMai Event & Club</title>
    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Custom CSS -->
    <link href="../assets/css/style.css" rel="stylesheet">
</head>
<body>
    
    <!-- Top Header Navigation -->
    <jsp:include page="../includes/header.jsp" />

    <div class="layout-wrapper">
        
        <!-- Sidebar -->
        <jsp:include page="../includes/admin_sidebar.jsp">
            <jsp:param name="activePage" value="settings" />
        </jsp:include>

        <!-- Main Content -->
        <div class="main-content">
            
            <div class="d-flex justify-content-between flex-wrap flex-md-nowrap align-items-center pt-3 pb-2 mb-4 border-bottom border-secondary">
                <div>
                    <span class="text-muted small uppercase" style="letter-spacing: 0.05em;">CẤU HÌNH</span>
                    <h1 class="h2 text-gradient mt-1">Cài đặt Tài khoản & Giao diện</h1>
                </div>
            </div>

            <!-- Messages -->
            <% if (request.getAttribute("errorMessage") != null) { %>
                <div class="alert alert-danger border-0 rounded-3 mb-4 py-3 animate-fade-in" role="alert" style="background-color: rgba(239, 68, 68, 0.15); color: #ef4444;">
                    <%= request.getAttribute("errorMessage") %>
                </div>
            <% } %>
            <% if (request.getAttribute("successMessage") != null) { %>
                <div class="alert alert-success border-0 rounded-3 mb-4 py-3 animate-fade-in" role="alert" style="background-color: rgba(16, 185, 129, 0.15); color: #10b981;">
                    <%= request.getAttribute("successMessage") %>
                </div>
            <% } %>

            <div class="row g-4 animate-fade-in">
                <!-- Color customization card -->
                <div class="col-md-6">
                    <div class="custom-card p-5 h-100">
                        <h3 class="mb-3">Màu sắc chủ đề</h3>
                        <p class="text-muted small mb-4">Thay đổi màu sắc chủ đạo của toàn bộ hệ thống (nút bấm, thanh công cụ active, và các đường hiệu ứng phát sáng).</p>
                        
                        <div class="theme-picker-wrapper mb-4">
                            <!-- Sky Blue Option -->
                            <div class="theme-color-circle active" data-color="#0ea5e9" style="background-color: #0ea5e9;" title="Xanh dương"></div>
                            <!-- Purple Option -->
                            <div class="theme-color-circle" data-color="#a855f7" style="background-color: #a855f7;" title="Tím"></div>
                            <!-- Emerald Green Option -->
                            <div class="theme-color-circle" data-color="#10b981" style="background-color: #10b981;" title="Xanh lá"></div>
                            <!-- Sunset Orange Option -->
                            <div class="theme-color-circle" data-color="#f97316" style="background-color: #f97316;" title="Cam"></div>
                            <!-- Crimson Red Option -->
                            <div class="theme-color-circle" data-color="#ef4444" style="background-color: #ef4444;" title="Đỏ"></div>
                        </div>
                        <span class="badge bg-secondary py-2 px-3 text-muted" id="theme-status">Đang áp dụng: Xanh dương</span>
                    </div>
                </div>

                <!-- Password change card -->
                <div class="col-md-6">
                    <div class="custom-card p-5 h-100">
                        <h3 class="mb-3">Thay đổi mật khẩu</h3>
                        <p class="text-muted small mb-4">Để đảm bảo an toàn bảo mật, vui lòng chọn mật khẩu mạnh có ít nhất 6 ký tự.</p>
                        
                        <form action="../PasswordController" method="POST" id="passwordForm">
                            <!-- CSRF token nếu có dùng ở servlet -->
                            <input type="hidden" name="csrfToken" value="<%= session.getAttribute("csrfToken") %>">
                            
                            <div class="mb-3">
                                <label for="txtOldPassword" class="form-label text-muted small">Mật khẩu cũ</label>
                                <input type="password" class="form-control" id="txtOldPassword" name="txtOldPassword" placeholder="Nhập mật khẩu hiện tại" required>
                            </div>
                            
                            <div class="mb-3">
                                <label for="txtNewPassword" class="form-label text-muted small">Mật khẩu mới</label>
                                <input type="password" class="form-control" id="txtNewPassword" name="txtNewPassword" placeholder="Ít nhất 6 ký tự" required>
                            </div>
                            
                            <div class="mb-4">
                                <label for="txtConfirmPassword" class="form-label text-muted small">Xác nhận mật khẩu mới</label>
                                <input type="password" class="form-control" id="txtConfirmPassword" name="txtConfirmPassword" placeholder="Nhập lại mật khẩu mới" required>
                            </div>
                            
                            <button type="submit" class="btn btn-primary w-100 py-3">Cập nhật mật khẩu</button>
                        </form>
                    </div>
                </div>
            </div>

        </div>
    </div>

    <!-- Bootstrap 5 Bundle JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

    <!-- Theme Customization Logic -->
    <script>
        document.addEventListener('DOMContentLoaded', () => {
            const circles = document.querySelectorAll('.theme-color-circle');
            const statusBadge = document.getElementById('theme-status');
            const activeColor = localStorage.getItem('theme-color') || '#0ea5e9';
            
            // Set active class on page load
            circles.forEach(circle => {
                if (circle.getAttribute('data-color') === activeColor) {
                    circle.classList.add('active');
                    statusBadge.innerText = 'Đang áp dụng: ' + circle.getAttribute('title');
                } else {
                    circle.classList.remove('active');
                }
                
                // Add click listener
                circle.addEventListener('click', function() {
                    circles.forEach(c => c.classList.remove('active'));
                    this.classList.add('active');
                    
                    const selectedColor = this.getAttribute('data-color');
                    const colorName = this.getAttribute('title');
                    
                    // Save to local storage
                    localStorage.setItem('theme-color', selectedColor);
                    
                    // Apply to root
                    document.documentElement.style.setProperty('--theme-accent', selectedColor);
                    document.documentElement.style.setProperty('--theme-accent-gradient', `linear-gradient(135deg, ${selectedColor} 0%, #6366f1 100%)`);
                    
                    statusBadge.innerText = 'Đang áp dụng: ' + colorName;
                });
            });
        });
    </script>
</body>
</html>
