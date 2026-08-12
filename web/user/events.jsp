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
    <title>Danh sách Sự kiện</title>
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
                        <a class="nav-link" href="UserController?action=UserListClubs">
                            Câu lạc bộ
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link active" href="UserController?action=UserListEvents">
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
                    <h1 class="h2 text-gradient">Sự kiện sắp diễn ra</h1>
                    <div class="text-muted small">Tìm kiếm và tham gia sự kiện mới</div>
                </div>

                <!-- Event Grid Cards -->
                <div class="row g-4 animate-fade-in">
                    <c:choose>
                        <c:when test="${not empty activeEvents}">
                            <c:forEach var="event" items="${activeEvents}">
                                <div class="col-md-6 col-lg-4">
                                    <div class="custom-card p-4 d-flex flex-column h-100 justify-content-between">
                                        <div>
                                            <div class="d-flex justify-content-between align-items-start mb-2">
                                                <span class="badge bg-primary py-1 px-2 mb-2 small">${event.clubName}</span>
                                            </div>
                                            <h5 class="card-title text-gradient mb-3 text-truncate" style="max-width: 100%;">${event.title}</h5>
                                            <p class="text-muted small leading-relaxed text-clamp-3 mb-4" style="display: -webkit-box; -webkit-line-clamp: 3; -webkit-box-orient: vertical; overflow: hidden; min-height: 4.5em;">
                                                ${event.description}
                                            </p>
                                            
                                            <!-- Chi tiết sự kiện -->
                                            <div class="text-muted small mb-3">
                                                <div class="mb-1">
                                                    <strong>Thời gian:</strong> <fmt:formatDate value="${event.eventDate}" pattern="dd/MM/yyyy HH:mm"/>
                                                </div>
                                                <div>
                                                    <strong>Địa điểm:</strong> ${event.location}
                                                </div>
                                            </div>
                                        </div>
                                        
                                        <!-- Form Đăng ký có chứa CSRF Token -->
                                        <div class="border-top border-secondary pt-3 mt-auto">
                                            <form action="UserController" method="POST">
                                                <input type="hidden" name="action" value="UserRegisterEvent"/>
                                                <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}"/>
                                                <input type="hidden" name="eventId" value="${event.eventId}"/>
                                                <button type="submit" class="btn btn-primary w-100 py-2">Đăng ký tham gia</button>
                                            </form>
                                        </div>
                                    </div>
                                </div>
                            </c:forEach>
                        </c:when>
                        <c:otherwise>
                            <div class="col-12 text-center py-5">
                                <p class="text-muted">Không có sự kiện nào sắp diễn ra.</p>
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
