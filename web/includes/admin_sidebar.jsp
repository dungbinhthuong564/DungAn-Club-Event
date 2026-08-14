<%@page pageEncoding="UTF-8"%>
<%
    String activePage = request.getParameter("activePage");
%>
<nav class="sidebar">
    <div class="sidebar-menu-wrapper">
        <ul class="nav flex-column gap-2">
            <li class="nav-item">
                <a class="nav-link <%= "dashboard".equals(activePage) ? "active" : "" %>" href="AdminController?action=AdminDashboard">
                    <!-- Icon Dashboard SVG -->
                    <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" fill="currentColor" class="bi bi-grid-1x2" viewBox="0 0 16 16">
                        <path d="M6 1v14H5V1zm4 0v14H9V1zm4 0v14h-1V1zM2 1v14H1V1z"/>
                    </svg>
                    Tổng quan
                </a>
            </li>
            <li class="nav-item">
                <a class="nav-link <%= "categories".equals(activePage) ? "active" : "" %>" href="AdminController?action=AdminListCategories">
                    <!-- Icon Category SVG -->
                    <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" fill="currentColor" class="bi bi-tags" viewBox="0 0 16 16">
                        <path d="M3 2v4.586l7 7L14.586 9l-7-7zM2 2a1 1 0 0 1 1-1h4.586a1 1 0 0 1 .707.293l7 7a1 1 0 0 1 0 1.414l-4.586 4.586a1 1 0 0 1-1.414 0l-7-7A1 1 0 0 1 2 6.586z"/>
                        <path d="M4.5 5a.5.5 0 1 1 0-1 .5.5 0 0 1 0 1"/>
                    </svg>
                    Quản lý Danh mục
                </a>
            </li>
            <li class="nav-item">
                <a class="nav-link <%= "clubs".equals(activePage) ? "active" : "" %>" href="AdminController?action=AdminListClubs">
                    <!-- Icon Clubs SVG -->
                    <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" fill="currentColor" class="bi bi-shield-shaded" viewBox="0 0 16 16">
                        <path d="M8 14.933a1 1 0 0 0 .1-.025V1.066a1 1 0 0 0-.1-.025zm0 .676C8.2 15.6 16 12 16 7V3c0-1-1-2-2-2H2C1 1 0 0 0 2v4c0 5 7.8 14.6 8 14.6"/>
                    </svg>
                    Quản lý Câu lạc bộ
                </a>
            </li>
            <li class="nav-item">
                <a class="nav-link <%= "events".equals(activePage) ? "active" : "" %>" href="AdminController?action=AdminListEvents">
                    <!-- Icon Events SVG -->
                    <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" fill="currentColor" class="bi bi-calendar-event" viewBox="0 0 16 16">
                        <path d="M11 6.5a.5.5 0 0 1 .5-.5h1a.5.5 0 0 1 .5.5v1a.5.5 0 0 1-.5.5h-1a.5.5 0 0 1-.5-.5z"/>
                        <path d="M3.5 0a.5.5 0 0 1 .5.5V1h8V.5a.5.5 0 0 1 1 0V1h1a2 2 0 0 1 2 2v11a2 2 0 0 1-2 2H2a2 2 0 0 1-2-2V3a2 2 0 0 1 2-2h1V.5a.5.5 0 0 1 .5-.5M1 4v10a1 1 0 0 0 1 1h12a1 1 0 0 0 1-1V4z"/>
                    </svg>
                    Quản lý Sự kiện
                </a>
            </li>
            <li class="nav-item">
                <a class="nav-link <%= "announcements".equals(activePage) ? "active" : "" %>" href="AdminController?action=AdminListAnnouncements">
                    <!-- Icon Megaphone SVG -->
                    <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" fill="currentColor" class="bi bi-megaphone" viewBox="0 0 16 16">
                        <path d="M13 2.5a1.5 1.5 0 0 1 3 0v11a1.5 1.5 0 0 1-3 0v-11zm-1 .75v9.5a.5.5 0 0 1-.5.5H9v-10.5h1.5a.5.5 0 0 1 .5.5zm-4 0v10.5H5.5A1.5 1.5 0 0 1 4 11.75v-7.5A1.5 1.5 0 0 1 5.5 2.75H8z"/>
                    </svg>
                    Quản lý Thông báo
                </a>
            </li>
            <li class="nav-item">
                <a class="nav-link <%= "registrations".equals(activePage) ? "active" : "" %>" href="AdminController?action=AdminListRegistrations">
                    <!-- Icon Check SVG -->
                    <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" fill="currentColor" class="bi bi-check2-circle" viewBox="0 0 16 16">
                        <path d="M2.5 8a5.5 5.5 0 0 1 8.25-4.764.5.5 0 0 0 .5-.866A6.5 6.5 0 1 0 14.5 8a.5.5 0 0 0-1 0 5.5 5.5 0 1 1-11 0"/>
                        <path d="M15.354 3.354a.5.5 0 0 0-.708-.708L8 9.293 5.354 6.646a.5.5 0 1 0-.708.708l3 3a.5.5 0 0 0 .708 0z"/>
                    </svg>
                    Phê duyệt Đăng ký
                </a>
            </li>
            <li class="nav-item">
                <a class="nav-link <%= "users".equals(activePage) ? "active" : "" %>" href="AdminController?action=AdminListUsers">
                    <!-- Icon People SVG -->
                    <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" fill="currentColor" class="bi bi-people" viewBox="0 0 16 16">
                        <path d="M15 14s1 0 1-1-1-4-5-4-5 3-5 4 1 1 1 1zm-7.978-1L7 12.996c.001-.264.167-1.03.76-1.72C8.312 10.629 9.282 10 11 10c1.717 0 2.687.63 3.24 1.276.593.69.758 1.457.76 1.72l-.008.002zM11 7a2 2 0 1 0 0-4 2 2 0 0 0 0 4m3-2a3 3 0 1 1-6 0 3 3 0 0 1 6 0M6.936 9.28a6 6 0 0 0-1.23-.247A7 7 0 0 0 5 9c-4 0-5 3-5 4q0 1 1 1h4.216A2.24 2.24 0 0 1 5 13c0-1.01.377-2.047 1.09-2.904.243-.294.526-.569.846-.816M5 7a2 2 0 1 1-3.999-.001A2 2 0 0 1 5 7M1.5 5.5a3 3 0 1 0 0 6 3 3 0 0 0 0-6"/>
                    </svg>
                    Quản lý Người dùng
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


