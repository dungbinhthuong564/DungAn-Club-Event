<%@page pageEncoding="UTF-8"%>
<%@page import="model.UserDTO"%>
<%@page import="model.NotificationDAO"%>
<%
    String activePage = request.getParameter("activePage");
    UserDTO sidebarUser = (session != null) ? (UserDTO) session.getAttribute("loggedUser") : null;
    int sidebarUnreadCount = 0;
    if (sidebarUser != null && "User".equalsIgnoreCase(sidebarUser.getRole())) {
        NotificationDAO notiDAO = new NotificationDAO();
        sidebarUnreadCount = notiDAO.getUnreadCount(sidebarUser.getId());
    }
%>
<nav class="sidebar">
    <div class="sidebar-menu-wrapper">
        <ul class="nav flex-column gap-2">
            <li class="nav-item">
                <a class="nav-link <%= "dashboard".equals(activePage) ? "active" : "" %>" href="UserController?action=UserDashboard">
                    <!-- Icon Home SVG -->
                    <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" fill="currentColor" class="bi bi-house" viewBox="0 0 16 16">
                        <path d="M8.707 1.5a1 1 0 0 0-1.414 0L.646 8.146a.5.5 0 0 0 .708.708L2 8.207V13.5A1.5 1.5 0 0 0 3.5 15h9a1.5 1.5 0 0 0 1.5-1.5V8.207l.646.647a.5.5 0 0 0 .708-.708L13 5.793V2.5a.5.5 0 0 0-.5-.5h-1a.5.5 0 0 0-.5.5v1.293zM13 7.207V13.5a.5.5 0 0 1-.5.5h-9a.5.5 0 0 1-.5-.5V7.207l5-5z"/>
                    </svg>
                    Trang chủ
                </a>
            </li>
            <li class="nav-item">
                <a class="nav-link <%= "clubs".equals(activePage) ? "active" : "" %>" href="UserController?action=UserListClubs">
                    <!-- Icon Shield SVG -->
                    <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" fill="currentColor" class="bi bi-shield-shaded" viewBox="0 0 16 16">
                        <path d="M8 14.933a1 1 0 0 0 .1-.025V1.066a1 1 0 0 0-.1-.025zm0 .676C8.2 15.6 16 12 16 7V3c0-1-1-2-2-2H2C1 1 0 0 0 2v4c0 5 7.8 14.6 8 14.6"/>
                    </svg>
                    Câu lạc bộ
                </a>
            </li>
            <li class="nav-item">
                <a class="nav-link <%= "events".equals(activePage) ? "active" : "" %>" href="UserController?action=UserListEvents">
                    <!-- Icon Calendar SVG -->
                    <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" fill="currentColor" class="bi bi-calendar-event" viewBox="0 0 16 16">
                        <path d="M11 6.5a.5.5 0 0 1 .5-.5h1a.5.5 0 0 1 .5.5v1a.5.5 0 0 1-.5.5h-1a.5.5 0 0 1-.5-.5z"/>
                        <path d="M3.5 0a.5.5 0 0 1 .5.5V1h8V.5a.5.5 0 0 1 1 0V1h1a2 2 0 0 1 2 2v11a2 2 0 0 1-2 2H2a2 2 0 0 1-2-2V3a2 2 0 0 1 2-2h1V.5a.5.5 0 0 1 .5-.5M1 4v10a1 1 0 0 0 1 1h12a1 1 0 0 0 1-1V4z"/>
                    </svg>
                    Sự kiện
                </a>
            </li>
            <li class="nav-item">
                <a class="nav-link <%= "history".equals(activePage) ? "active" : "" %>" href="UserController?action=UserRegistrationHistory">
                    <!-- Icon Clipboard History SVG -->
                    <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" fill="currentColor" class="bi bi-clock-history" viewBox="0 0 16 16">
                        <path d="M8.515 1.019A7 7 0 0 0 8 1V0a8 8 0 0 1 .589.022zm2.004.45a7 7 0 0 0-.985-.299l.219-.976c.383.086.76.2 1.126.342zm1.37.71a7 7 0 0 0-.439-.27l.493-.87a8 8 0 0 1 .979.654l-.61.78a6 6 0 0 0-.423-.294M15.89 8.5H16a8 8 0 0 1-.022.588h-1a7 7 0 0 0 .299-.985zM8.5 15.89v1a8 8 0 0 1-.588-.022v-1a7 7 0 0 0 .985-.299zM1.019 8.5H1a8 8 0 0 1 .022-.588h1a7 7 0 0 0-.299.985zm0 1.019a7 7 0 0 0-.45.985l-.976-.219a8 8 0 0 1 .342-1.126l.87.493zM15 8a7 7 0 1 0-14 0 7 7 0 0 0 14 0m-8-5a.5.5 0 0 0-.5.5v3.793L4.854 8.646a.5.5 0 1 0 .708.708l3-3a.5.5 0 0 0 .146-.354V3.5a.5.5 0 0 0-.5-.5"/>
                    </svg>
                    Lịch sử đăng ký
                </a>
            </li>
            <li class="nav-item">
                <a class="nav-link <%= "notifications".equals(activePage) ? "active" : "" %>" href="UserController?action=UserListNotifications">
                    <!-- Icon Bell SVG -->
                    <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" fill="currentColor" class="bi bi-bell" viewBox="0 0 16 16">
                        <path d="M8 16a2 2 0 0 0 2-2H6a2 2 0 0 0 2 2M8 1.918l-.797.161A4.002 4.002 0 0 0 4 6c0 .628-.134 2.197-.459 3.742-.16.767-.376 1.566-.663 2.258h10.244c-.287-.692-.502-1.49-.663-2.258C12.134 8.197 12 6.628 12 6a4.002 4.002 0 0 0-3.203-3.92zM14.22 12c.223.447.481.801.78 1H1c.299-.199.557-.553.78-1C2.68 10.2 3 6.88 3 6c0-2.42 1.72-4.44 4.005-4.901a1 1 0 1 1 1.99 0A5.002 5.002 0 0 1 13 6c0 .88.32 4.2 1.22 6z"/>
                    </svg>
                    Thông báo
                    <% if (sidebarUnreadCount > 0) { %>
                        <span class="badge rounded-pill bg-danger ms-auto" style="font-size: 0.7rem; padding: 0.25em 0.5em; z-index: 5;">
                            <%= sidebarUnreadCount %>
                        </span>
                    <% } %>
                </a>
            </li>
            <li class="nav-item">
                <a class="nav-link <%= "profile".equals(activePage) ? "active" : "" %>" href="profile.jsp">
                    <!-- Icon User SVG -->
                    <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" fill="currentColor" class="bi bi-person" viewBox="0 0 16 16">
                        <path d="M8 8a3 3 0 1 0 0-6 3 3 0 0 0 0 6m2-3a2 2 0 1 1-4 0 2 2 0 0 1 4 0m4 8c0 1-1 1-1 1H3s-1 0-1-1 1-4 6-4 6 3 6 4m-1-.004c-.001-.246-.154-.986-.832-1.664C11.516 10.68 10.289 10 8 10s-3.516.68-4.168 1.332c-.678.678-.83 1.418-.832 1.664z"/>
                    </svg>
                    Hồ sơ cá nhân
                </a>
            </li>
            <li class="nav-item">
                <a class="nav-link <%= "settings".equals(activePage) ? "active" : "" %>" href="settings.jsp">
                    <!-- Icon Settings SVG -->
                    <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" fill="currentColor" class="bi bi-gear" viewBox="0 0 16 16">
                        <path d="M8 4.754a3.246 3.246 0 1 0 0 6.492 3.246 3.246 0 0 0 0-6.492M5.754 8a2.246 2.246 0 1 1 4.492 0 2.246 2.246 0 0 1-4.492 0"/>
                        <path d="M9.796 1.343c-.527-1.79-3.065-1.79-3.592 0l-.094.319a.873.873 0 0 1-1.255.52l-.292-.16c-1.64-.892-3.433.902-2.54 2.541l.159.292a.873.873 0 0 1-.52 1.255l-.319.094c-1.79.527-1.79 3.065 0 3.592l.319.094a.873.873 0 0 1 .52 1.255l-.16.292c-.893 1.64.902 3.434 2.541 2.54l.292-.159a.873.873 0 0 1 1.255.52l.094.319c.527 1.79 3.065 1.79 3.592 0l.094-.319a.873.873 0 0 1 1.255-.52l.292.16c1.64.893 3.434-.902 2.54-2.541l-.159-.292a.873.873 0 0 1 .52-1.255l.319-.094c1.79-.527 1.79-3.065 0-3.592l-.319-.094a.873.873 0 0 1-.52-1.255l.16-.292c.893-1.64-.902-3.433-2.541-2.54l-.292.159a.873.873 0 0 1-1.255-.52zm-2.633.283c.246-.835 1.428-.835 1.674 0l.094.319a1.873 1.873 0 0 0 2.693 1.115l.291-.16c.764-.415 1.6.42 1.185 1.185l-.16.291a1.873 1.873 0 0 0 1.115 2.693l.319.094c.835.246.835 1.428 0 1.674l-.319.094a1.873 1.873 0 0 0-1.115 2.693l.16.291c.415.764-.42 1.6-1.185 1.185l-.291-.16a1.873 1.873 0 0 0-2.693 1.115l-.094.319c-.246.835-1.428.835-1.674 0l-.094-.319a1.873 1.873 0 0 0-2.693-1.115l-.291.16c-.764.415-1.6-.42-1.185-1.185l.16-.291a1.873 1.873 0 0 0-1.115-2.693l-.319-.094c-.835-.246-.835-1.428 0-1.674l.319-.094a1.873 1.873 0 0 0 1.115-2.693l-.16-.291c-.415-.764.42-1.6 1.185-1.185l.291.16a1.873 1.873 0 0 0 2.693-1.115z"/>
                    </svg>
                    Cài đặt
                </a>
            </li>
        </ul>
    </div>
    
    <div>
        <a class="nav-link sidebar-logout-btn" href="../MainController?action=Logout">
            <!-- Icon Logout SVG -->
            <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" fill="currentColor" class="bi bi-box-arrow-right" viewBox="0 0 16 16">
                <path fill-rule="evenodd" d="M10 12.5a.5.5 0 0 1-.5.5h-8a.5.5 0 0 1-.5-.5v-9a.5.5 0 0 1 .5-.5h8a.5.5 0 0 1 .5.5v2a.5.5 0 0 0 1 0v-2A1.5 1.5 0 0 0 9.5 2h-8A1.5 1.5 0 0 0 0 3.5v9A1.5 1.5 0 0 0 1.5 14h8a1.5 1.5 0 0 0 1.5-1.5v-2a.5.5 0 0 0-1 0z"/>
                <path fill-rule="evenodd" d="M15.854 8.354a.5.5 0 0 0 0-.708l-3-3a.5.5 0 0 0-.708.708L14.293 7.5H5.5a.5.5 0 0 0 0 1h8.793l-2.147 2.146a.5.5 0 0 0 .708.708z"/>
            </svg>
            Đăng xuất
        </a>
    </div>
</nav>


