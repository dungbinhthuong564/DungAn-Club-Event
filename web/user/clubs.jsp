<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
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
    <title>Danh sách Câu lạc bộ</title>
    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Custom CSS -->
    <link href="../assets/css/style.css" rel="stylesheet">
</head>
<body>
    <!-- Top Header -->
    <jsp:include page="../includes/header.jsp" />

    <div class="layout-wrapper">
        <!-- Sidebar -->
        <jsp:include page="../includes/user_sidebar.jsp">
            <jsp:param name="activePage" value="clubs" />
        </jsp:include>
        
        <!-- Main Content -->
        <div class="main-content">
                
                <div class="d-flex justify-content-between flex-wrap flex-md-nowrap align-items-center pt-3 pb-2 mb-4 border-bottom border-secondary">
                    <h1 class="h2 text-gradient">Các Câu lạc bộ Đang hoạt động</h1>
                    <div class="text-muted small">Khám phá các tổ chức sinh viên</div>
                </div>

                <!-- Thông báo đăng ký thành công / thất bại -->
                <c:if test="${not empty successMessage}">
                    <div class="alert alert-success border-0 rounded-3 mb-4 py-3 text-center animate-fade-in" role="alert" style="background-color: rgba(16, 185, 129, 0.15); color: #10b981;">
                        ${successMessage}
                    </div>
                </c:if>
                <c:if test="${not empty errorMessage}">
                    <div class="alert alert-danger border-0 rounded-3 mb-4 py-3 text-center animate-fade-in" role="alert" style="background-color: rgba(239, 68, 68, 0.15); color: #ef4444;">
                        ${errorMessage}
                    </div>
                </c:if>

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
                                        
                                        <!-- Footer hành động với Trạng thái đăng ký thành viên -->
                                        <div class="border-top border-secondary pt-3 mt-auto">
                                            <div class="d-flex justify-content-between align-items-center mb-3">
                                                <span class="text-muted small">Ngày tạo: <fmt:formatDate value="${club.createdDate}" pattern="dd/MM/yyyy"/></span>
                                                <a href="UserController?action=UserViewAnnouncements&clubId=${club.clubId}" class="btn btn-secondary btn-sm py-1 px-3">Bảng tin CLB</a>
                                            </div>
                                            <div class="d-flex flex-column gap-2">
                                                <c:choose>
                                                    <c:when test="${club.membershipStatus == 'NotJoined'}">
                                                        <form action="UserController" method="POST" class="m-0">
                                                            <input type="hidden" name="action" value="UserJoinClub"/>
                                                            <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}"/>
                                                            <input type="hidden" name="clubId" value="${club.clubId}"/>
                                                            <button type="submit" class="btn btn-primary w-100 py-2">Đăng ký tham gia</button>
                                                        </form>
                                                    </c:when>
                                                    <c:when test="${club.membershipStatus == 'Pending'}">
                                                        <button type="button" class="btn btn-warning w-100 py-2 text-dark" disabled style="background-color: rgba(245, 158, 11, 0.2); border-color: #f59e0b; color: #f59e0b !important; opacity: 0.95;">
                                                            Đang chờ duyệt
                                                        </button>
                                                    </c:when>
                                                    <c:when test="${club.membershipStatus == 'Approved'}">
                                                        <button type="button" class="btn btn-success w-100 py-2 text-white" disabled style="background-color: rgba(16, 185, 129, 0.2); border-color: #10b981; color: #10b981 !important; opacity: 0.95;">
                                                            Đã tham gia CLB
                                                        </button>
                                                    </c:when>
                                                    <c:when test="${club.membershipStatus == 'Rejected'}">
                                                        <button type="button" class="btn btn-danger w-100 py-2 text-white" disabled style="background-color: rgba(239, 68, 68, 0.2); border-color: #ef4444; color: #ef4444 !important; opacity: 0.95;">
                                                            Yêu cầu bị từ chối
                                                        </button>
                                                    </c:when>
                                                </c:choose>
                                            </div>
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

        </div>
    </div>

    <!-- Bootstrap 5 Bundle JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>


