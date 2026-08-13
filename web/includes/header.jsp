<%@page pageEncoding="UTF-8"%>
<%@page import="model.user.UserDTO"%>
<%@page import="model.notification.NotificationDAO"%>
<%
    UserDTO headerUser = (session != null) ? (UserDTO) session.getAttribute("loggedUser") : null;
    String headerUsername = (headerUser != null) ? headerUser.getFullname() : "Khách";
    int unreadNotificationsCount = 0;
    if (headerUser != null && "User".equalsIgnoreCase(headerUser.getRole())) {
        NotificationDAO notiDAO = new NotificationDAO();
        unreadNotificationsCount = notiDAO.getUnreadCount(headerUser.getId());
    }
%>
<header class="top-navbar">
    <div class="brand-section">
        <img src="${pageContext.request.contextPath}/assets/images/logo.jpg" alt="Logo" class="brand-logo-img" style="width: 36px; height: 36px; object-fit: cover; border-radius: 8px; border: 1.5px solid var(--border-color, #1f2937);">
        <h5 class="text-gradient mb-0" style="font-weight: 800; font-family: 'Plus Jakarta Sans', sans-serif; font-size: 1.4rem;">HoaMai Event & Club</h5>
    </div>
    
    <div class="user-profile-section">
        <button class="bell-icon-btn position-relative" aria-label="Thông báo" 
                onclick="window.location.href='<%= (headerUser != null && "User".equalsIgnoreCase(headerUser.getRole())) ? "UserController?action=UserListNotifications" : "#" %>'">
            <svg xmlns="http://www.w3.org/2000/svg" width="18" height="18" fill="currentColor" viewBox="0 0 16 16">
                <path d="M8 16a2 2 0 0 0 2-2H6a2 2 0 0 0 2 2m.995-14.901a1 1 0 1 0-1.99 0A5.002 5.002 0 0 0 3 6c0 1.098-.5 6-2 7h14c-1.5-1-2-5.902-2-7 0-2.42-1.72-4.44-4.005-4.901z"/>
            </svg>
            <% if (unreadNotificationsCount > 0) { %>
                <span class="position-absolute top-0 start-100 translate-middle badge rounded-pill bg-danger" 
                      style="font-size: 0.65rem; padding: 0.25em 0.5em; border: 2px solid var(--bg-secondary); z-index: 5;">
                    <%= unreadNotificationsCount %>
                </span>
            <% } %>
        </button>
        
        <div class="avatar-wrapper">
            <img src="${pageContext.request.contextPath}/assets/images/default_avatar.jpg" alt="Avatar" class="avatar-img" style="width: 28px; height: 28px; border-radius: 50%; object-fit: cover; border: 1.5px solid var(--theme-accent, #0ea5e9);">
            <span class="text-white d-none d-md-inline" style="font-family: 'Plus Jakarta Sans', sans-serif; font-size: 1.05rem; font-weight: 700;"><%= headerUsername %></span>
        </div>
    </div>
</header>

<!-- Script khởi tạo màu chủ đề ngay lập tức từ localStorage trước khi render trang -->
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
