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
    <title>Thông báo - HoaMai Event & Club</title>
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
            <jsp:param name="activePage" value="notifications" />
        </jsp:include>
        
        <!-- Main Content -->
        <div class="main-content">
            
            <div class="d-flex justify-content-between flex-wrap flex-md-nowrap align-items-center pt-3 pb-2 mb-4 border-bottom border-secondary">
                <div>
                    <h1 class="h2 text-gradient mb-1" style="font-weight: 800; font-family: 'Plus Jakarta Sans', sans-serif;">Thông báo (Notifications)</h1>
                    <p class="text-muted small mb-0">Cập nhật các hoạt động tài khoản và sự kiện mới nhất.</p>
                </div>
                
                <div class="d-flex gap-2">
                    <a href="UserController?action=UserMarkAllNotificationsRead" class="btn btn-secondary py-2 px-3 d-flex align-items-center gap-2" style="font-size: 0.85rem;">
                        <svg xmlns="http://www.w3.org/2000/svg" width="14" height="14" fill="currentColor" viewBox="0 0 16 16">
                            <path d="M12.354 4.354a.5.5 0 0 0-.708-.708L5 10.293 1.854 7.146a.5.5 0 1 0-.708.708l3.5 3.5a.5.5 0 0 0 .708 0l7-7zm-4.208 7-.708-.708L5 13.293l-1.854-1.853a.5.5 0 1 0-.708.708l2.5 2.5a.5.5 0 0 0 .708 0l2.5-2.5z"/>
                        </svg>
                        Đánh dấu tất cả đã đọc
                    </a>
                    <a href="UserController?action=UserDeleteAllNotifications" 
                       onclick="return confirm('Bạn có chắc chắn muốn xóa toàn bộ thông báo không?');"
                       class="btn btn-danger py-2 px-3 d-flex align-items-center gap-2" 
                       style="font-size: 0.85rem; font-weight: 600; box-shadow: none; border-radius: 10px;">
                        <svg xmlns="http://www.w3.org/2000/svg" width="14" height="14" fill="currentColor" viewBox="0 0 16 16">
                            <path d="M5.5 5.5A.5.5 0 0 1 6 6v6a.5.5 0 0 1-1 0V6a.5.5 0 0 1 .5-.5Zm2.5 0a.5.5 0 0 1 .5.5v6a.5.5 0 0 1-1 0V6a.5.5 0 0 1 .5-.5Zm3 .5a.5.5 0 0 0-1 0v6a.5.5 0 0 0 1 0V6Z"/>
                            <path d="M14.5 3a1 1 0 0 1-1 1H13v9a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2V4h-.5a1 1 0 0 1-1-1V2a1 1 0 0 1 1-1H6a1 1 0 0 1 1-1h2a1 1 0 0 1 1 1h3.5a1 1 0 0 1 1 1v1ZM4.118 4 4 4.059V13a1 1 0 0 0 1 1h6a1 1 0 0 0 1-1V4.059L11.882 4H4.118ZM2.5 3h11V2h-11v1Z"/>
                        </svg>
                        Xóa tất cả
                    </a>
                </div>
            </div>

            <div class="row g-4 animate-fade-in">
                <!-- Notifications List Section -->
                <div class="col-lg-8">
                    <!-- Custom Tabs for Filter -->
                    <div class="custom-card p-2 mb-4 d-flex gap-2" style="border-radius: 12px; background: rgba(17, 24, 39, 0.4);">
                        <button class="btn btn-secondary border-0 py-2 flex-grow-1 text-center tab-btn active" id="tab-all" onclick="filterNotifications('all')">
                            Tất cả <span class="badge bg-secondary ms-2">${notiTotal}</span>
                        </button>
                        <button class="btn btn-secondary border-0 py-2 flex-grow-1 text-center tab-btn" id="tab-unread" onclick="filterNotifications('unread')">
                            Chưa đọc <span class="badge bg-secondary ms-2">${notiUnread}</span>
                        </button>
                        <button class="btn btn-secondary border-0 py-2 flex-grow-1 text-center tab-btn" id="tab-read" onclick="filterNotifications('read')">
                            Đã đọc <span class="badge bg-secondary ms-2">${notiRead}</span>
                        </button>
                    </div>

                    <!-- List Stack -->
                    <div class="d-flex flex-column gap-3" id="notifications-container">
                        <c:choose>
                            <c:when test="${not empty notificationList}">
                                <c:forEach var="noti" items="${notificationList}">
                                    <div class="custom-card p-4 notification-item ${noti.isRead ? 'read-item' : 'unread-item'}" 
                                         data-status="${noti.isRead ? 'read' : 'unread'}" 
                                         style="transition: all 0.2s ease;">
                                        
                                        <div class="d-flex align-items-start gap-3">
                                            <!-- Indicator Dot -->
                                            <div class="mt-2" style="width: 8px; height: 8px; border-radius: 50%; background-color: ${noti.isRead ? '#4b5563' : 'var(--theme-accent)'}; flex-shrink: 0; box-shadow: ${noti.isRead ? 'none' : '0 0 10px var(--theme-accent)'};"></div>
                                            
                                            <!-- Text Contents -->
                                            <div class="flex-grow-1">
                                                <div class="d-flex justify-content-between align-items-start gap-2 mb-1">
                                                    <h5 class="mb-0 text-white" style="font-size: 1rem; font-weight: 600; line-height: 1.4;">${noti.title}</h5>
                                                    <span class="text-muted small" style="font-size: 0.75rem; white-space: nowrap;">
                                                        <fmt:formatDate value="${noti.createdDate}" pattern="dd/MM/yyyy HH:mm"/>
                                                    </span>
                                                </div>
                                                <p class="text-muted small mb-0 leading-relaxed" style="font-size: 0.85rem;">${noti.content}</p>
                                            </div>

                                            <!-- Actions on Right -->
                                            <div class="d-flex gap-1 align-self-center">
                                                <c:if test="${not noti.isRead}">
                                                    <a href="UserController?action=UserMarkNotificationRead&notiId=${noti.notificationId}" 
                                                       class="btn btn-secondary border-0 p-2" 
                                                       title="Đánh dấu đã đọc" 
                                                       style="background: transparent; color: var(--accent-success);">
                                                        <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" fill="currentColor" viewBox="0 0 16 16">
                                                            <path d="M12.736 3.97a.733.733 0 0 1 1.047 0c.286.289.29.756.01 1.05L7.88 12.01a.733.733 0 0 1-1.065.02L3.217 8.384a.757.757 0 0 1 0-1.06.733.733 0 0 1 1.047 0l3.052 3.093 5.4-5.446z"/>
                                                        </svg>
                                                    </a>
                                                </c:if>
                                                <a href="UserController?action=UserDeleteNotification&notiId=${noti.notificationId}" 
                                                   class="btn btn-secondary border-0 p-2" 
                                                   title="Xóa thông báo" 
                                                   style="background: transparent; color: var(--accent-danger);">
                                                    <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" fill="currentColor" viewBox="0 0 16 16">
                                                        <path d="M11 1.5v1h3.5a.5.5 0 0 1 0 1h-.538l-.853 10.66A2 2 0 0 1 11.115 16h-6.23a2 2 0 0 1-1.994-1.84L2.038 3.5H1.5a.5.5 0 0 1 0-1H5v-1A1.5 1.5 0 0 1 6.5 0h3A1.5 1.5 0 0 1 11 1.5Zm-5 0v1h4v-1a.5.5 0 0 0-.5-.5h-3a.5.5 0 0 0-.5.5ZM4.5 5.029l.5 8.5a.5.5 0 1 0 .998-.06l-.5-8.5a.5.5 0 1 0-.998.06Zm6.53-.528a.5.5 0 0 0-.528.47l-.5 8.5a.5.5 0 0 0 .998.058l.5-8.5a.5.5 0 0 0-.47-.528ZM8 4.5a.5.5 0 0 0-.5.5v8.5a.5.5 0 0 0 1 0V5a.5.5 0 0 0-.5-.5Z"/>
                                                    </svg>
                                                </a>
                                            </div>
                                        </div>
                                        
                                    </div>
                                </c:forEach>
                            </c:when>
                            <c:otherwise>
                                <!-- Default Empty State card -->
                                <div class="custom-card p-5 text-center text-muted" id="empty-state-card">
                                    <svg xmlns="http://www.w3.org/2000/svg" width="48" height="48" fill="currentColor" class="bi bi-chat-left-dots mb-3" viewBox="0 0 16 16" style="color: var(--text-muted);">
                                        <path d="M14 1a1 1 0 0 1 1 1v8a1 1 0 0 1-1 1H4.414A2 2 0 0 0 3 11.586l-2 2V2a1 1 0 0 1 1-1h12zM2 0a2 2 0 0 0-2 2v12.793a.5.5 0 0 0 .854.353l2.853-2.853A1 1 0 0 1 4.414 12H14a2 2 0 0 0 2-2V2a2 2 0 0 0-2-2H2z"/>
                                        <path d="M5 6a1 1 0 1 1-2 0 1 1 0 0 1 2 0zm4 0a1 1 0 1 1-2 0 1 1 0 0 1 2 0zm4 0a1 1 0 1 1-2 0 1 1 0 0 1 2 0z"/>
                                    </svg>
                                    <p class="mb-0 small text-muted">Không có thông báo nào ở đây.</p>
                                </div>
                            </c:otherwise>
                        </c:choose>
                        
                        <!-- Client-side filtered Empty State (initially hidden) -->
                        <div class="custom-card p-5 text-center text-muted d-none" id="filtered-empty-state-card">
                            <svg xmlns="http://www.w3.org/2000/svg" width="48" height="48" fill="currentColor" class="bi bi-chat-left-dots mb-3" viewBox="0 0 16 16" style="color: var(--text-muted);">
                                <path d="M14 1a1 1 0 0 1 1 1v8a1 1 0 0 1-1 1H4.414A2 2 0 0 0 3 11.586l-2 2V2a1 1 0 0 1 1-1h12zM2 0a2 2 0 0 0-2 2v12.793a.5.5 0 0 0 .854.353l2.853-2.853A1 1 0 0 1 4.414 12H14a2 2 0 0 0 2-2V2a2 2 0 0 0-2-2H2z"/>
                                <path d="M5 6a1 1 0 1 1-2 0 1 1 0 0 1 2 0zm4 0a1 1 0 1 1-2 0 1 1 0 0 1 2 0zm4 0a1 1 0 1 1-2 0 1 1 0 0 1 2 0z"/>
                            </svg>
                            <p class="mb-0 small text-muted">Không có thông báo nào thuộc bộ lọc này.</p>
                        </div>
                    </div>
                </div>

                <!-- Right Column: Summary Card -->
                <div class="col-lg-4">
                    <div class="custom-card p-4">
                        <h3 class="h5 mb-3" style="font-weight: 700; font-family: 'Plus Jakarta Sans', sans-serif;">Báo cáo Tóm tắt</h3>
                        <p class="text-muted small mb-4">Tổng hợp trạng thái các hoạt động thông báo của tài khoản bạn.</p>
                        
                        <div class="d-flex flex-column gap-3">
                            <div class="d-flex justify-content-between align-items-center p-3 rounded-3" style="background: rgba(255, 255, 255, 0.02); border: 1px solid var(--border-color);">
                                <span class="text-muted small">Tổng số thông báo</span>
                                <span class="badge bg-secondary font-weight-bold" style="font-size: 0.9rem; padding: 0.4em 0.8em; border-radius: 6px;">${notiTotal}</span>
                            </div>
                            
                            <div class="d-flex justify-content-between align-items-center p-3 rounded-3" style="background: rgba(255, 255, 255, 0.02); border: 1px solid var(--border-color);">
                                <span class="text-muted small">Chưa đọc</span>
                                <span class="badge bg-danger font-weight-bold" style="font-size: 0.9rem; padding: 0.4em 0.8em; border-radius: 6px; background-color: var(--accent-danger) !important;">${notiUnread}</span>
                            </div>
                            
                            <div class="d-flex justify-content-between align-items-center p-3 rounded-3" style="background: rgba(255, 255, 255, 0.02); border: 1px solid var(--border-color);">
                                <span class="text-muted small">Đã đọc</span>
                                <span class="badge bg-success font-weight-bold" style="font-size: 0.9rem; padding: 0.4em 0.8em; border-radius: 6px; background-color: var(--accent-success) !important;">${notiRead}</span>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

        </div>
    </div>

    <!-- Bootstrap 5 Bundle JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

    <!-- Client-side filter handler -->
    <script>
        function filterNotifications(status) {
            // Update tabs active state
            const buttons = document.querySelectorAll('.tab-btn');
            buttons.forEach(btn => btn.classList.remove('active'));
            
            if (status === 'all') {
                document.getElementById('tab-all').classList.add('active');
            } else if (status === 'unread') {
                document.getElementById('tab-unread').classList.add('active');
            } else if (status === 'read') {
                document.getElementById('tab-read').classList.add('active');
            }

            // Filter items
            const items = document.querySelectorAll('.notification-item');
            let visibleCount = 0;

            items.forEach(item => {
                const itemStatus = item.getAttribute('data-status');
                if (status === 'all' || itemStatus === status) {
                    item.classList.remove('d-none');
                    visibleCount++;
                } else {
                    item.classList.add('d-none');
                }
            });

            // Handle empty states
            const generalEmpty = document.getElementById('empty-state-card');
            const filteredEmpty = document.getElementById('filtered-empty-state-card');

            if (generalEmpty) {
                // If there are no notifications at all in database
                filteredEmpty.classList.add('d-none');
            } else {
                // If notifications exist, but none match the select filter
                if (visibleCount === 0) {
                    filteredEmpty.classList.remove('d-none');
                } else {
                    filteredEmpty.classList.add('d-none');
                }
            }
        }
    </script>
</body>
</html>
