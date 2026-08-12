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
    <title>Bảng tin Câu lạc bộ</title>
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
                    <h1 class="h2 text-gradient">Bảng tin: ${selectedClubName}</h1>
                    <a href="UserController?action=UserListClubs" class="btn btn-secondary btn-sm py-1 px-3">Quay lại danh sách CLB</a>
                </div>

                <!-- Announcements Stack -->
                <div class="row g-4 animate-fade-in">
                    <c:choose>
                        <c:when test="${not empty announcementList}">
                            <c:forEach var="ann" items="${announcementList}">
                                <div class="col-12">
                                    <div class="custom-card p-4">
                                        <div class="d-flex justify-content-between align-items-center border-bottom border-secondary pb-2 mb-3">
                                            <h5 class="text-gradient mb-0">${ann.title}</h5>
                                            <span class="text-muted small">
                                                Đăng ngày: <fmt:formatDate value="${ann.createdDate}" pattern="dd/MM/yyyy HH:mm"/>
                                            </span>
                                        </div>
                                        <p class="text-muted mb-0 leading-relaxed" style="white-space: pre-wrap;">${ann.content}</p>
                                    </div>
                                </div>
                            </c:forEach>
                        </c:when>
                        <c:otherwise>
                            <div class="col-12 text-center py-5">
                                <p class="text-muted">Chưa có thông báo nào được đăng tải từ câu lạc bộ này.</p>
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
