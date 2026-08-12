<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="model.user.UserDTO"%>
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
    <title>Dashboard Quản trị viên</title>
    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Custom CSS -->
    <link href="../assets/css/style.css" rel="stylesheet">
</head>
    <!-- Top Header -->
    <jsp:include page="../includes/header.jsp" />

    <div class="layout-wrapper">
        <!-- Sidebar -->
        <jsp:include page="../includes/admin_sidebar.jsp">
            <jsp:param name="activePage" value="dashboard" />
        </jsp:include>
        
        <!-- Main Content -->
        <div class="main-content">
                
                <!-- Header Top -->
                <div class="d-flex justify-content-between flex-wrap flex-md-nowrap align-items-center pt-3 pb-2 mb-4 border-bottom border-secondary">
                    <h1 class="h2 text-gradient">Hệ thống Quản trị: <%= user.getFullname() %></h1>
                    <div class="btn-toolbar mb-2 mb-md-0">
                        <span class="badge bg-danger p-2">Quyền quản trị: Admin</span>
                    </div>
                </div>

                <!-- Stats widgets -->
                <div class="row g-4 mb-5 animate-fade-in">
                    <div class="col-md-3">
                        <div class="custom-card p-4 metric-card" style="border-left-color: var(--accent-indigo);">
                            <h6 class="text-muted small uppercase">Tổng Câu lạc bộ</h6>
                            <h2 class="mt-2 mb-0">${totalClubs}</h2>
                        </div>
                    </div>
                    <div class="col-md-3">
                        <div class="custom-card p-4 metric-card" style="border-left-color: var(--accent-blue);">
                            <h6 class="text-muted small uppercase">Tổng Sự kiện</h6>
                            <h2 class="mt-2 mb-0">${totalEvents}</h2>
                        </div>
                    </div>
                    <div class="col-md-3">
                        <div class="custom-card p-4 metric-card success">
                            <h6 class="text-muted small uppercase">Tổng Người dùng</h6>
                            <h2 class="mt-2 mb-0 text-success">${totalUsers}</h2>
                        </div>
                    </div>
                    <div class="col-md-3">
                        <div class="custom-card p-4 metric-card warning">
                            <h6 class="text-muted small uppercase">Đăng ký Chờ duyệt</h6>
                            <h2 class="mt-2 mb-0 text-warning">${pendingRegistrations}</h2>
                        </div>
                    </div>
                </div>

                <!-- Quick Navigation Panel -->
                <div class="row g-4 animate-fade-in">
                    <div class="col-12">
                        <div class="custom-card p-5">
                            <h3 class="mb-4">Phím tắt Thao tác nhanh</h3>
                            <div class="row g-3">
                                <div class="col-md-4">
                                    <a href="AdminController?action=AdminListClubs" class="btn btn-primary w-100 py-3">Quản lý Câu lạc bộ</a>
                                </div>
                                <div class="col-md-4">
                                    <a href="AdminController?action=AdminListEvents" class="btn btn-primary w-100 py-3">Quản lý Sự kiện</a>
                                </div>
                                <div class="col-md-4">
                                    <a href="AdminController?action=AdminListRegistrations" class="btn btn-primary w-100 py-3">Phê duyệt ngay (${pendingRegistrations})</a>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

        </div>
    </div>

    <!-- Bootstrap 5 Bundle JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
