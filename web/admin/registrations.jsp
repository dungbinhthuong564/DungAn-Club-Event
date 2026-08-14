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
    <title>Phê duyệt Đăng ký</title>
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
            <jsp:param name="activePage" value="registrations" />
        </jsp:include>
        
        <!-- Main Content -->
        <div class="main-content">
                
                <div class="d-flex justify-content-between flex-wrap flex-md-nowrap align-items-center pt-3 pb-2 mb-4 border-bottom border-secondary">
                    <h1 class="h2 text-gradient">Phê duyệt Đăng ký tham gia Sự kiện</h1>
                    <div class="text-muted small">Xem xét các yêu cầu từ thành viên</div>
                </div>

                <!-- Thông báo phê duyệt thành công / thất bại -->
                <c:if test="${not empty sessionScope.successMessage}">
                    <div class="alert alert-success border-0 rounded-3 mb-4 py-3 text-center" role="alert" style="background-color: rgba(16, 185, 129, 0.15); color: #10b981;">
                        ${sessionScope.successMessage}
                    </div>
                    <c:remove var="successMessage" scope="session" />
                </c:if>
                <c:if test="${not empty sessionScope.errorMessage}">
                    <div class="alert alert-danger border-0 rounded-3 mb-4 py-3 text-center" role="alert" style="background-color: rgba(239, 68, 68, 0.15); color: #ef4444;">
                        ${sessionScope.errorMessage}
                    </div>
                    <c:remove var="errorMessage" scope="session" />
                </c:if>

                <!-- Bảng danh sách đăng ký sự kiện -->
                <div class="custom-card p-4 animate-fade-in">
                    <div class="table-responsive">
                        <table class="table table-custom align-middle mb-0">
                            <thead>
                                <tr>
                                    <th>Mã đăng ký</th>
                                    <th>Tên thành viên</th>
                                    <th>Tên sự kiện</th>
                                    <th>Ngày đăng ký</th>
                                    <th>Trạng thái</th>
                                    <th class="text-end">Hành động</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:choose>
                                    <c:when test="${not empty registrationList}">
                                        <c:forEach var="reg" items="${registrationList}">
                                            <tr>
                                                <td><code>#${reg.registrationId}</code></td>
                                                <td><strong>${reg.userFullname}</strong> <span class="text-muted small">(${reg.userId})</span></td>
                                                <td>${reg.eventTitle}</td>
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
                                                <td class="text-end">
                                                    <c:choose>
                                                        <c:when test="${reg.status == 'Pending'}">
                                                            <a href="AdminController?action=AdminApproveRegistration&registrationId=${reg.registrationId}" 
                                                               class="btn btn-success btn-sm me-2 py-1 px-3" style="font-size: 0.8rem; font-weight: 600;">
                                                                Duyệt
                                                            </a>
                                                            <a href="AdminController?action=AdminRejectRegistration&registrationId=${reg.registrationId}" 
                                                               class="btn btn-danger btn-sm py-1 px-3" style="font-size: 0.8rem; font-weight: 600;">
                                                                Từ chối
                                                            </a>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <span class="text-muted small">Đã xử lý</span>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </td>
                                            </tr>
                                        </c:forEach>
                                    </c:when>
                                    <c:otherwise>
                                        <tr>
                                            <td colspan="6" class="text-center text-muted py-4">Chưa có lượt đăng ký sự kiện nào.</td>
                                        </tr>
                                    </c:otherwise>
                                </c:choose>
                            </tbody>
                        </table>
                    </div>
                </div>

        </div>
    </div>

    <!-- Bootstrap 5 Bundle JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>


