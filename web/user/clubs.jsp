<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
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
    <title>Danh sách Câu lạc bộ</title>
    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Custom CSS -->
    <link href="../assets/css/style.css" rel="stylesheet">
</head>
<body>
    <div class="container-fluid">
        <div class="row">
            
            <!-- Sidebar -->
            <nav class="col-md-3 col-lg-2 d-md-block sidebar collapse p-3">
                <div class="text-center my-3">
                    <h5 class="text-gradient">FPT Club & Event</h5>
                    <p class="text-muted small">Thành viên</p>
                </div>
                <hr class="text-muted">
                <ul class="nav flex-column gap-2">
                    <li class="nav-item">
                        <a class="nav-link" href="UserController?action=UserDashboard">
                            Trang chủ
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link active" href="UserController?action=UserListClubs">
                            Câu lạc bộ
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="UserController?action=UserListEvents">
                            Sự kiện
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="UserController?action=UserRegistrationHistory">
                            Lịch sử đăng ký
                        </a>
                    </li>
                    <li class="nav-item mt-4">
                        <a class="nav-link text-danger" href="../MainController?action=Logout">
                            Đăng xuất
                        </a>
                    </li>
                </ul>
            </nav>

            <!-- Main Content -->
            <main class="col-md-9 ms-sm-auto col-lg-10 px-md-4 py-4">
                
                <div class="d-flex justify-content-between flex-wrap flex-md-nowrap align-items-center pt-3 pb-2 mb-4 border-bottom border-secondary">
                    <h1 class="h2 text-gradient">Các Câu lạc bộ Đang hoạt động</h1>
                    <div class="text-muted small">Khám phá các tổ chức sinh viên</div>
                </div>

                <!-- Danh sách Câu lạc bộ dưới dạng Grid Cards -->
                <div class="row g-4 animate-fade-in">
                    <c:choose>
                        <c:when test="${not empty activeClubs}">
                            <c:forEach var="club" items="${activeClubs}">
                                <div class="col-md-6 col-lg-4">
                                    <div class="custom-card p-4 d-flex flex-column h-100 justify-content-between">
                                        <div>
                                            <div class="d-flex justify-content-between align-items-start mb-3">
                                                <h5 class="card-title text-gradient text-truncate" style="max-width: 80%;">${club.clubName}</h5>
                                                <span class="badge bg-secondary py-1 px-2 small">${club.categoryName}</span>
                                            </div>
                                            <p class="text-muted small text-clamp-3 mb-4 leading-relaxed" style="display: -webkit-box; -webkit-line-clamp: 3; -webkit-box-orient: vertical; overflow: hidden; min-height: 4.5em;">
                                                ${club.description}
                                            </p>
                                        </div>
                                        <div class="border-top border-secondary pt-3 d-flex justify-content-between align-items-center">
                                            <span class="text-muted small">Ngày tạo: <fmt:formatDate value="${club.createdDate}" pattern="dd/MM/yyyy"/></span>
                                            <a href="UserController?action=UserViewAnnouncements&clubId=${club.clubId}" class="btn btn-primary btn-sm py-1 px-3">Bảng tin CLB</a>
                                        </div>
                                    </div>
                                </div>
                            </c:forEach>
                        </c:when>
                        <c:otherwise>
                            <div class="col-12 text-center py-5">
                                <p class="text-muted">Hiện tại chưa có câu lạc bộ nào hoạt động.</p>
                            </div>
                        </c:otherwise>
                    </c:choose>
                </div>

            </main>
        </div>
    </div>

    <!-- Bootstrap 5 Bundle JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
