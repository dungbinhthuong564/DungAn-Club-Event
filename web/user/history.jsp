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
    <title>Lịch sử Đăng ký</title>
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
                        <a class="nav-link" href="UserController?action=UserListEvents">
                            Sự kiện
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link active" href="UserController?action=UserRegistrationHistory">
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
                    <h1 class="h2 text-gradient">Lịch sử đăng ký tham gia sự kiện</h1>
                    <div class="text-muted small">Kiểm tra trạng thái duyệt sự kiện</div>
                </div>

                <!-- Thống báo đăng ký thành công / thất bại -->
                <c:if test="${not empty successMessage}">
                    <div class="alert alert-success border-0 rounded-3 mb-4 py-3 text-center" role="alert" style="background-color: rgba(16, 185, 129, 0.15); color: #10b981;">
                        ${successMessage}
                    </div>
                </c:if>
                <c:if test="${not empty errorMessage}">
                    <div class="alert alert-danger border-0 rounded-3 mb-4 py-3 text-center" role="alert" style="background-color: rgba(239, 68, 68, 0.15); color: #ef4444;">
                        ${errorMessage}
                    </div>
                </c:if>

                <!-- Bảng lịch sử đăng ký -->
                <div class="custom-card p-4 animate-fade-in">
                    <div class="table-responsive">
                        <table class="table table-custom align-middle mb-0">
                            <thead>
                                <tr>
                                    <th>STT</th>
                                    <th>Tên sự kiện</th>
                                    <th>Ngày đăng ký</th>
                                    <th>Trạng thái</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:choose>
                                    <c:when test="${not empty registrationList}">
                                        <c:forEach var="reg" items="${registrationList}" varStatus="loop">
                                            <tr>
                                                <td class="text-muted">${loop.index + 1}</td>
                                                <td><strong>${reg.eventTitle}</strong></td>
                                                <td class="text-muted"><fmt:formatDate value="${reg.registerDate}" pattern="dd/MM/yyyy HH:mm"/></td>
                                                <td>
                                                    <c:choose>
                                                        <c:when test="${reg.status == 'Approved'}">
                                                            <span class="badge-status badge-approved">Đã phê duyệt</span>
                                                        </c:when>
                                                        <c:when test="${reg.status == 'Pending'}">
                                                            <span class="badge-status badge-pending">Chờ duyệt</span>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <span class="badge-status badge-rejected">Từ chối</span>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </td>
                                            </tr>
                                        </c:forEach>
                                    </c:when>
                                    <c:otherwise>
                                        <tr>
                                            <td colspan="4" class="text-center text-muted py-4">Bạn chưa đăng ký tham gia sự kiện nào.</td>
                                        </tr>
                                    </c:otherwise>
                                </c:choose>
                            </tbody>
                        </table>
                    </div>
                </div>

            </main>
        </div>
    </div>

    <!-- Bootstrap 5 Bundle JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
