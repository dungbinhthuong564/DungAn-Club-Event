<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Có lỗi xảy ra - Hệ thống Câu lạc bộ & Sự kiện</title>
    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Custom CSS -->
    <link href="${pageContext.request.contextPath}/assets/css/style.css" rel="stylesheet">
    <!-- Dynamic Theme Customizer Script -->
    <script>
        (function() {
            let themeColor = localStorage.getItem('theme-color');
            if (!themeColor || !themeColor.startsWith('#') || themeColor.length !== 7) {
                themeColor = '#0ea5e9';
            }
            document.documentElement.style.setProperty('--theme-accent', themeColor);
            document.documentElement.style.setProperty('--theme-accent-gradient', `linear-gradient(135deg, ${themeColor} 0%, #6366f1 100%)`);
        })();
    </script>
</head>
<body class="d-flex align-items-center justify-content-center py-5 login-page">
    <div class="container text-center animate-fade-in" style="max-width: 500px;">
        
        <!-- Logo / Brand Title -->
        <div class="text-center mb-4">
            <img src="${pageContext.request.contextPath}/assets/images/logo.jpg" alt="Logo" class="login-logo mb-3">
            <h2 class="text-gradient d-block mb-1">HoaMai Event & Club</h2>
            <p class="text-muted small">Hệ thống Quản lý Câu lạc bộ & Sự kiện nội bộ</p>
        </div>

        <div class="custom-card p-5">
            
            <!-- Warning Icon -->
            <div class="mb-4 text-danger">
                <svg xmlns="http://www.w3.org/2000/svg" width="64" height="64" fill="currentColor" class="bi bi-exclamation-triangle" viewBox="0 0 16 16">
                  <path d="M7.938 2.016A.13.13 0 0 1 8.002 2a.13.13 0 0 1 .063.016.15.15 0 0 1 .054.057l6.857 11.667c.036.06.035.124.002.183a.2.2 0 0 1-.054.06.1.1 0 0 1-.066.017H1.146a.1.1 0 0 1-.066-.017.2.2 0 0 1-.054-.06.18.18 0 0 1 .002-.183L7.884 2.073a.15.15 0 0 1 .054-.057zm1.044-.45a1.13 1.13 0 0 0-1.96 0L.165 13.233c-.457.778.091 1.767.98 1.767h13.713c.889 0 1.438-.99.98-1.767z"/>
                  <path d="M7.002 12a1 1 0 1 1 2 0 1 1 0 0 1-2 0zM7.1 5.995a.905.905 0 1 1 1.8 0l-.35 3.507a.552.552 0 0 1-1.1 0z"/>
                </svg>
            </div>

            <h3 class="mb-3">Có lỗi xảy ra!</h3>
            
            <p class="text-muted mb-4">
                ${not empty errorMessage ? errorMessage : 'Yêu cầu của bạn không hợp lệ hoặc bạn không có đủ quyền hạn để truy cập trang này.'}
            </p>

            <c:choose>
                <c:when test="${not empty sessionScope.loggedUser}">
                    <c:choose>
                        <c:when test="${sessionScope.loggedUser.role == 'Admin'}">
                            <a href="${pageContext.request.contextPath}/MainController?action=AdminDashboard" class="btn btn-primary w-100">Quay về Dashboard Admin</a>
                        </c:when>
                        <c:otherwise>
                            <a href="${pageContext.request.contextPath}/MainController?action=UserDashboard" class="btn btn-primary w-100">Quay về Dashboard Thành viên</a>
                        </c:otherwise>
                    </c:choose>
                </c:when>
                <c:otherwise>
                    <a href="${pageContext.request.contextPath}/login.jsp" class="btn btn-primary w-100">Quay về trang Đăng nhập</a>
                </c:otherwise>
            </c:choose>
        </div>
    </div>
    
    <!-- Bootstrap 5 Bundle JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>


