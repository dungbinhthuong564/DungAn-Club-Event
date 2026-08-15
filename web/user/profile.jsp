<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="model.UserDTO"%>
<%
    UserDTO user = (session != null) ? (UserDTO) session.getAttribute("loggedUser") : null;
    if (user == null) {
        response.sendRedirect("../login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Hồ sơ cá nhân - HoaMai Event & Club</title>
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
        <jsp:include page="../includes/user_sidebar.jsp">
            <jsp:param name="activePage" value="profile" />
        </jsp:include>

        <!-- Main Content -->
        <div class="main-content">
            
            <div class="d-flex justify-content-between flex-wrap flex-md-nowrap align-items-center pt-3 pb-2 mb-4 border-bottom border-secondary">
                <div>
                    <span class="text-muted small uppercase" style="letter-spacing: 0.05em;">TÀI KHOẢN</span>
                    <h1 class="h2 text-gradient mt-1">Thông tin cá nhân</h1>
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
                <!-- Avatar & Overview Card -->
                <div class="col-lg-4">
                    <div class="custom-card p-4 text-center h-100 d-flex flex-column justify-content-center align-items-center">
                        <div class="position-relative mb-3">
                            <img src="${pageContext.request.contextPath}/assets/images/default_avatar.jpg" alt="Avatar" class="rounded-circle border border-3" style="width: 120px; height: 120px; object-fit: cover; border-color: var(--theme-accent, #0ea5e9) !important;">
                        </div>
                        <h4 class="text-gradient mb-1" style="font-weight: 750;"><%= user.getFullname() %></h4>
                        <p class="text-muted small mb-3">@<%= user.getUsername() %></p>
                        
                        <div class="w-100 border-top border-secondary pt-3 mt-2 text-start">
                            <div class="d-flex justify-content-between mb-2">
                                <span class="text-muted small">Vai trò:</span>
                                <span class="badge bg-secondary py-1 px-2 text-muted" style="font-size: 0.8rem;">
                                    <%= "Admin".equalsIgnoreCase(user.getRole()) ? "Quản trị viên" : "Thành viên" %>
                                </span>
                            </div>
                            <div class="d-flex justify-content-between">
                                <span class="text-muted small">Trạng thái:</span>
                                <span class="badge bg-success py-1 px-2" style="font-size: 0.8rem; background-color: rgba(16, 185, 129, 0.15) !important; color: #10b981;">
                                    <%= user.isStatus() ? "Đang hoạt động" : "Bị khóa" %>
                                </span>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Edit Profile Card -->
                <div class="col-lg-8">
                    <div class="custom-card p-5 h-100">
                        <h3 class="mb-3" style="font-weight: 700;">Chỉnh sửa thông tin</h3>
                        <p class="text-muted small mb-4">Cập nhật họ tên hiển thị và địa chỉ email liên hệ để nhận được các thông báo mới nhất từ Ban tổ chức.</p>
                        
                        <form action="UserController" method="POST">
                            <!-- CSRF Token -->
                            <input type="hidden" name="action" value="UserUpdateProfile">
                            <input type="hidden" name="csrfToken" value="<%= session.getAttribute("csrfToken") %>">
                            
                            <div class="mb-3">
                                <label for="txtUsername" class="form-label text-muted small">Tên tài khoản (Không thể thay đổi)</label>
                                <input type="text" class="form-control" id="txtUsername" value="<%= user.getUsername() %>" style="background-color: rgba(255, 255, 255, 0.02); border-color: var(--border-color); color: var(--text-muted);" readonly disabled>
                            </div>
                            
                            <div class="mb-3">
                                <label for="fullname" class="form-label text-muted small">Họ và tên</label>
                                <input type="text" class="form-control" id="fullname" name="fullname" value="<%= user.getFullname() %>" placeholder="Nhập họ và tên của bạn" required minlength="2" maxlength="100">
                            </div>
                            
                            <div class="mb-4">
                                <label for="email" class="form-label text-muted small">Email liên hệ</label>
                                <input type="email" class="form-control" id="email" name="email" value="<%= user.getEmail() %>" placeholder="Nhập email mới" required maxlength="100">
                            </div>
                            
                            <div class="d-flex gap-3">
                                <button type="submit" class="btn btn-primary flex-grow-1 py-3">Lưu thay đổi</button>
                                <a href="UserController?action=UserDashboard" class="btn btn-secondary py-3 px-4">Hủy bỏ</a>
                            </div>
                        </form>
                    </div>
                </div>
            </div>

        </div>
    </div>

    <!-- Bootstrap 5 Bundle JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
