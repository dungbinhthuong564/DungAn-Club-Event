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
    <title>Kết quả tìm kiếm (Admin) - HoaMai Event & Club</title>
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
        <jsp:include page="../includes/admin_sidebar.jsp">
            <jsp:param name="activePage" value="" />
        </jsp:include>
        
        <!-- Main Content -->
        <div class="main-content">
                
                <div class="d-flex justify-content-between flex-wrap flex-md-nowrap align-items-center pt-3 pb-2 mb-4 border-bottom border-secondary">
                    <div>
                        <span class="text-muted small uppercase" style="letter-spacing: 0.05em;">BẢNG ĐIỀU KHIỂN QUẢN TRỊ</span>
                        <h1 class="h2 text-gradient mt-1">Kết quả tìm kiếm</h1>
                    </div>
                    <div class="text-muted small">Từ khóa: <strong class="text-white">"${searchQuery}"</strong></div>
                </div>

                <!-- CLUBS SECTION -->
                <div class="mb-5">
                    <h3 class="text-gradient mb-3 pb-2 border-bottom border-secondary" style="font-size: 1.5rem;">
                        Câu lạc bộ (${searchClubs != null ? searchClubs.size() : 0})
                    </h3>
                    
                    <div class="row g-4">
                        <c:choose>
                            <c:when test="${not empty searchClubs}">
                                <c:forEach var="club" items="${searchClubs}">
                                    <div class="col-md-6 col-lg-4 animate-fade-in">
                                        <div class="custom-card p-4 d-flex flex-column h-100 justify-content-between">
                                            <div>
                                                <div class="d-flex justify-content-between align-items-start mb-3">
                                                    <h5 class="card-title text-gradient text-truncate" style="max-width: 80%; font-weight: 700;">${club.clubName}</h5>
                                                    <span class="badge bg-secondary py-1 px-2 small">${club.categoryName}</span>
                                                </div>
                                                <p class="text-muted small text-clamp-3 mb-4 leading-relaxed" style="display: -webkit-box; -webkit-line-clamp: 3; -webkit-box-orient: vertical; overflow: hidden; min-height: 4.5em;">
                                                    ${club.description}
                                                </p>
                                            </div>
                                            <div class="border-top border-secondary pt-3 d-flex justify-content-between align-items-center">
                                                <span class="text-muted small">Ngày tạo: <fmt:formatDate value="${club.createdDate}" pattern="dd/MM/yyyy"/></span>
                                                <a href="AdminController?action=AdminListClubs" class="btn btn-secondary btn-sm py-1 px-3">Quản lý CLB</a>
                                            </div>
                                        </div>
                                    </div>
                                </c:forEach>
                            </c:when>
                            <c:otherwise>
                                <div class="col-12 text-muted small py-3 italic">
                                    Không tìm thấy câu lạc bộ nào phù hợp với từ khóa.
                                </div>
                            </c:otherwise>
                        </c:choose>
                    </div>
                </div>

                <!-- EVENTS SECTION -->
                <div class="mb-5">
                    <h3 class="text-gradient mb-3 pb-2 border-bottom border-secondary" style="font-size: 1.5rem;">
                        Sự kiện (${searchEvents != null ? searchEvents.size() : 0})
                    </h3>
                    
                    <div class="row g-4">
                        <c:choose>
                            <c:when test="${not empty searchEvents}">
                                <c:forEach var="event" items="${searchEvents}">
                                    <div class="col-md-6 col-lg-4 animate-fade-in">
                                        <div class="custom-card p-4 d-flex flex-column h-100 justify-content-between">
                                            <div>
                                                <div class="d-flex justify-content-between align-items-start mb-2">
                                                    <span class="badge bg-primary py-1 px-2 mb-2 small">${event.clubName}</span>
                                                </div>
                                                <h5 class="card-title text-gradient mb-3 text-truncate" style="max-width: 100%; font-weight: 700;">${event.title}</h5>
                                                <p class="text-muted small leading-relaxed text-clamp-3 mb-4" style="display: -webkit-box; -webkit-line-clamp: 3; -webkit-box-orient: vertical; overflow: hidden; min-height: 4.5em;">
                                                    ${event.description}
                                                </p>
                                                
                                                <div class="text-muted small mb-3">
                                                    <div class="mb-1">
                                                        <strong>Thời gian:</strong> <fmt:formatDate value="${event.eventDate}" pattern="dd/MM/yyyy HH:mm"/>
                                                    </div>
                                                    <div class="mb-1">
                                                        <strong>Địa điểm:</strong> ${event.location}
                                                    </div>
                                                </div>
                                            </div>
                                            
                                            <div class="border-top border-secondary pt-3 mt-auto text-end">
                                                <a href="AdminController?action=AdminListEvents" class="btn btn-secondary btn-sm py-1 px-3">Quản lý sự kiện</a>
                                            </div>
                                        </div>
                                    </div>
                                </c:forEach>
                            </c:when>
                            <c:otherwise>
                                <div class="col-12 text-muted small py-3 italic">
                                    Không tìm thấy sự kiện nào phù hợp với từ khóa.
                                </div>
                            </c:otherwise>
                        </c:choose>
                    </div>
                </div>

                <!-- USERS SECTION -->
                <div class="mb-5">
                    <h3 class="text-gradient mb-3 pb-2 border-bottom border-secondary" style="font-size: 1.5rem;">
                        Người dùng (${searchUsers != null ? searchUsers.size() : 0})
                    </h3>
                    
                    <c:choose>
                        <c:when test="${not empty searchUsers}">
                            <div class="custom-card p-4 animate-fade-in">
                                <div class="table-responsive">
                                    <table class="table table-custom align-middle mb-0">
                                        <thead>
                                            <tr>
                                                <th>Mã ID</th>
                                                <th>Tên đăng nhập</th>
                                                <th>Họ và tên</th>
                                                <th>Email</th>
                                                <th>Vai trò</th>
                                                <th>Trạng thái</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <c:forEach var="u" items="${searchUsers}">
                                                <tr>
                                                    <td><code>${u.id}</code></td>
                                                    <td><strong>${u.username}</strong></td>
                                                    <td>${u.fullname}</td>
                                                    <td class="text-muted small">${u.email}</td>
                                                    <td>
                                                        <c:choose>
                                                            <c:when test="${u.role == 'Admin'}">
                                                                <span class="badge bg-danger">Quản trị viên</span>
                                                            </c:when>
                                                            <c:otherwise>
                                                                <span class="badge bg-primary">Thành viên</span>
                                                            </c:otherwise>
                                                        </c:choose>
                                                    </td>
                                                    <td>
                                                        <c:choose>
                                                            <c:when test="${u.status}">
                                                                <span class="badge-status badge-approved">Hoạt động</span>
                                                            </c:when>
                                                            <c:otherwise>
                                                                <span class="badge-status badge-rejected">Đã khóa</span>
                                                            </c:otherwise>
                                                        </c:choose>
                                                    </td>
                                                </tr>
                                            </c:forEach>
                                        </tbody>
                                    </table>
                                </div>
                            </div>
                        </c:when>
                        <c:otherwise>
                            <div class="text-muted small py-3 italic">
                                Không tìm thấy người dùng nào phù hợp với từ khóa.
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
