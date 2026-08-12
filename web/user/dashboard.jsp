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
    <title>Dashboard Thành viên</title>
    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Custom CSS -->
    <link href="../assets/css/style.css" rel="stylesheet">
</head>
    <!-- Top Header -->
    <jsp:include page="../includes/header.jsp" />

    <div class="layout-wrapper">
        <!-- Sidebar -->
        <jsp:include page="../includes/user_sidebar.jsp">
            <jsp:param name="activePage" value="dashboard" />
        </jsp:include>
        
        <!-- Main Content -->
        <div class="main-content">
                
                <!-- Header Top -->
                <div class="d-flex justify-content-between flex-wrap flex-md-nowrap align-items-center pt-3 pb-2 mb-4 border-bottom border-secondary">
                    <h1 class="h2 text-gradient">Xin chào, <%= user.getFullname() %>!</h1>
                    <div class="btn-toolbar mb-2 mb-md-0">
                        <span class="badge bg-secondary p-2"><%= user.getEmail() %></span>
                    </div>
                </div>

                <!-- Stats widgets -->
                <div class="row g-4 mb-5 animate-fade-in">
                    <div class="col-md-3">
                        <div class="custom-card p-4 metric-card">
                            <h6 class="text-muted small uppercase">Tổng lượt đăng ký</h6>
                            <h2 class="mt-2 mb-0"><%= request.getAttribute("myTotalRegs") != null ? request.getAttribute("myTotalRegs") : 0 %></h2>
                        </div>
                    </div>
                    <div class="col-md-3">
                        <div class="custom-card p-4 metric-card success">
                            <h6 class="text-muted small uppercase">Đã được phê duyệt</h6>
                            <h2 class="mt-2 mb-0 text-success"><%= request.getAttribute("myApprovedRegs") != null ? request.getAttribute("myApprovedRegs") : 0 %></h2>
                        </div>
                    </div>
                    <div class="col-md-3">
                        <div class="custom-card p-4 metric-card warning">
                            <h6 class="text-muted small uppercase">Đang chờ phê duyệt</h6>
                            <h2 class="mt-2 mb-0 text-warning"><%= request.getAttribute("myPendingRegs") != null ? request.getAttribute("myPendingRegs") : 0 %></h2>
                        </div>
                    </div>
                    <div class="col-md-3">
                        <div class="custom-card p-4 metric-card" style="border-left-color: var(--accent-blue);">
                            <h6 class="text-muted small uppercase">Sự kiện sắp diễn ra</h6>
                            <h2 class="mt-2 mb-0 text-info"><%= request.getAttribute("upcomingEventsCount") != null ? request.getAttribute("upcomingEventsCount") : 0 %></h2>
                        </div>
                    </div>
                </div>

                <!-- Welcome Board Section -->
                <div class="custom-card p-5 animate-fade-in">
                    <h3 class="mb-3">Chào mừng bạn đến với Cổng thông tin Thành viên!</h3>
                    <p class="text-muted leading-relaxed">
                        Tại đây, bạn có thể dễ dàng duyệt danh sách các Câu lạc bộ đang hoạt động trong trường, xem các bảng tin thông báo nội bộ và đăng ký tham gia các sự kiện thú vị sắp diễn ra. Chúc bạn có những trải nghiệm hoạt động sinh viên tuyệt vời nhất!
                    </p>
                    <div class="d-flex gap-3 mt-4">
                        <a href="UserController?action=UserListClubs" class="btn btn-primary">Duyệt câu lạc bộ</a>
                        <a href="UserController?action=UserListEvents" class="btn btn-secondary">Xem các sự kiện</a>
                    </div>
                </div>

        </div>
    </div>

    <!-- Bootstrap 5 Bundle JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
