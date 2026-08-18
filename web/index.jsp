<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="model.ClubDAO, model.ClubDTO, model.EventDAO, model.EventDTO, java.util.ArrayList, java.text.SimpleDateFormat"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%
    // Fetch active clubs and events from database
    ClubDAO clubDAO = new ClubDAO();
    ArrayList<ClubDTO> clubs = clubDAO.listActiveClubs();
    
    EventDAO eventDAO = new EventDAO();
    ArrayList<EventDTO> events = eventDAO.listActiveEvents();
    
    // Find closest upcoming event
    EventDTO nextEvent = null;
    long now = System.currentTimeMillis();
    long minDiff = Long.MAX_VALUE;
    for (EventDTO e : events) {
        if (e.getEventDate() != null) {
            long diff = e.getEventDate().getTime() - now;
            if (diff > 0 && diff < minDiff) {
                minDiff = diff;
                nextEvent = e;
            }
        }
    }
    
    // Set attributes for JSTL
    request.setAttribute("activeClubs", clubs);
    request.setAttribute("activeEvents", events);
    request.setAttribute("nextEvent", nextEvent);
%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>HoaMai Event & Club - Trang chủ</title>
    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Custom CSS -->
    <link href="assets/css/style.css" rel="stylesheet">
    <!-- Dynamic Theme Customizer Script -->
    <script src="${pageContext.request.contextPath}/assets/js/theme.js"></script>
</head>
<body>

    <!-- NAV BAR -->
    <nav class="navbar navbar-expand-lg navbar-dark fixed-top landing-nav py-3">
        <div class="container">
            <a class="navbar-brand d-flex align-items-center gap-2" href="#">
                <img src="assets/images/logo.jpg" alt="Logo" class="brand-logo-img" style="width: 38px; height: 38px; object-fit: cover; border-radius: 8px;">
                <span class="text-gradient font-weight-800" style="font-size: 1.4rem; font-family: 'Montserrat', sans-serif;">HoaMai Club & Event</span>
            </a>
            <button class="navbar-toggler border-0" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav ms-auto align-items-center gap-2">
                    <li class="nav-item"><a class="nav-link" href="#">Trang chủ</a></li>
                    <li class="nav-item"><a class="nav-link" href="#about">Giới thiệu</a></li>
                    <li class="nav-item"><a class="nav-link" href="#clubs">Câu lạc bộ</a></li>
                    <li class="nav-item"><a class="nav-link" href="#events">Sự kiện</a></li>
                    <li class="nav-item"><a class="nav-link" href="#membership">Thành viên</a></li>
                    
                    <c:choose>
                        <c:when test="${not empty sessionScope.loggedUser}">
                            <li class="nav-item ms-lg-3">
                                <a href="${sessionScope.loggedUser.role == 'Admin' ? 'admin/AdminController?action=AdminDashboard' : 'user/UserController?action=UserDashboard'}" 
                                   class="btn btn-primary btn-sm px-4 py-2 text-white">
                                    Chào, ${sessionScope.loggedUser.fullname}
                                </a>
                            </li>
                        </c:when>
                        <c:otherwise>
                            <li class="nav-item ms-lg-3">
                                <a href="login.jsp" class="btn btn-secondary px-4 py-2 border-0 bg-transparent" style="font-weight: 700; color: #fff;">Đăng nhập</a>
                            </li>
                            <li class="nav-item">
                                <a href="MainController?action=RegisterPage" class="btn btn-primary px-4 py-2 text-white">Đăng ký</a>
                            </li>
                        </c:otherwise>
                    </c:choose>
                </ul>
            </div>
        </div>
    </nav>

    <!-- HERO AREA -->
    <section class="hero-area text-center d-flex align-items-center">
        <div class="container hero-content animate-fade-in">
            <span class="badge bg-secondary px-3 py-2 mb-3 text-uppercase font-weight-700" style="letter-spacing: 2px; background-color: rgba(223, 66, 177, 0.15) !important; color: var(--theme-accent); border: 1.5px solid rgba(223, 66, 177, 0.3);">
                Đại hội Câu lạc bộ & Sự kiện 2026
            </span>
            <h1 class="hero-title">Hội tụ <span class="text-gradient">Đam mê</span><br>& <span class="text-gradient-secondary">Sáng tạo</span></h1>
            <p class="hero-subtitle mx-auto">
                Chào mừng bạn đến với HoaMai Event & Club - Hệ thống quản trị câu lạc bộ và tổ chức sự kiện sinh viên. Nơi giao lưu học hỏi, chia sẻ đam mê và kết nối cộng đồng năng động.
            </p>
            
            <!-- Countdown Timer Area -->
            <div class="d-flex flex-column align-items-center mb-5">
                <c:if test="${not empty nextEvent}">
                    <span class="text-muted small text-uppercase font-weight-700 mb-3" style="letter-spacing: 1.5px;">
                        Sự kiện tiếp theo: <strong class="text-white">${nextEvent.title}</strong>
                    </span>
                </c:if>
                <div class="countdown-box">
                    <div class="countdown-item">
                        <div id="days" class="countdown-num">00</div>
                        <div class="countdown-label">Ngày</div>
                    </div>
                    <div class="countdown-divider">:</div>
                    <div class="countdown-item">
                        <div id="hours" class="countdown-num">00</div>
                        <div class="countdown-label">Giờ</div>
                    </div>
                    <div class="countdown-divider">:</div>
                    <div class="countdown-item">
                        <div id="minutes" class="countdown-num">00</div>
                        <div class="countdown-label">Phút</div>
                    </div>
                    <div class="countdown-divider">:</div>
                    <div class="countdown-item">
                        <div id="seconds" class="countdown-num">00</div>
                        <div class="countdown-label">Giây</div>
                    </div>
                </div>
            </div>

            <div class="d-flex gap-3 justify-content-center">
                <a href="#clubs" class="btn btn-primary">Khám phá CLB</a>
                <a href="#events" class="btn btn-secondary">Xem lịch sự kiện</a>
            </div>
        </div>
    </section>

    <!-- ABOUT SECTION -->
    <section id="about" class="section-padding">
        <div class="container">
            <div class="row align-items-center g-5">
                <div class="col-lg-6">
                    <div class="section-heading text-start mb-4">
                        <h2>Về chúng tôi</h2>
                        <h4 class="text-gradient mt-3">Kiến tạo sân chơi sinh viên toàn diện</h4>
                    </div>
                    <p class="text-muted leading-relaxed" style="font-size: 1.05rem;">
                        HoaMai Event & Club ra đời với sứ mệnh xây dựng một hệ sinh thái năng động cho các hoạt động ngoại khóa của sinh viên. Chúng tôi đơn giản hóa quy trình đăng ký câu lạc bộ, theo dõi các workshop học thuật, giải thi đấu thể thao cũng như các đêm nhạc hoành tráng.
                    </p>
                    <p class="text-muted leading-relaxed">
                        Tất cả các thông báo mới nhất, lịch trình chi tiết sự kiện và tình trạng duyệt thành viên câu lạc bộ đều được số hóa hoàn toàn, mang lại trải nghiệm tiện lợi và kết nối trực quan nhất cho từng thành viên.
                    </p>
                    <div class="mt-4">
                        <a href="MainController?action=RegisterPage" class="btn btn-primary">Đăng ký tham gia ngay</a>
                    </div>
                </div>
                <div class="col-lg-6">
                    <div class="row g-4">
                        <div class="col-sm-6">
                            <div class="custom-card p-4 text-center">
                                <h2 class="text-gradient display-5 font-weight-800">10+</h2>
                                <h6 class="text-white mt-2">Câu lạc bộ hoạt động</h6>
                                <p class="text-muted small mb-0">Học thuật, Thể thao & Nghệ thuật</p>
                            </div>
                        </div>
                        <div class="col-sm-6">
                            <div class="custom-card p-4 text-center">
                                <h2 class="text-gradient display-5 font-weight-800">50+</h2>
                                <h6 class="text-white mt-2">Sự kiện hàng năm</h6>
                                <p class="text-muted small mb-0">Workshop, Đêm nhạc, Giải đấu</p>
                            </div>
                        </div>
                        <div class="col-sm-6">
                            <div class="custom-card p-4 text-center" style="border-bottom: 3.5px solid var(--accent-blue);">
                                <h2 class="text-gradient-secondary display-5 font-weight-800">1000+</h2>
                                <h6 class="text-white mt-2">Thành viên tham gia</h6>
                                <p class="text-muted small mb-0">Cộng đồng sinh viên nhiệt huyết</p>
                            </div>
                        </div>
                        <div class="col-sm-6">
                            <div class="custom-card p-4 text-center" style="border-bottom: 3.5px solid var(--accent-success);">
                                <h2 class="text-gradient display-5 font-weight-800">100%</h2>
                                <h6 class="text-white mt-2">Hỗ trợ số hóa</h6>
                                <p class="text-muted small mb-0">Đăng ký trực tuyến nhanh chóng</p>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- CLUBS SECTION -->
    <section id="clubs" class="section-padding" style="background-color: rgba(18, 9, 46, 0.3);">
        <div class="container">
            <div class="section-heading text-center">
                <h2>Các Câu lạc bộ nổi bật</h2>
                <p>Khám phá các tổ chức và câu lạc bộ sinh viên đang hoạt động sôi nổi trong trường</p>
            </div>
            
            <div class="row g-4">
                <c:choose>
                    <c:when test="${not empty activeClubs}">
                        <c:forEach var="club" items="${activeClubs}" varStatus="status">
                            <!-- Loop colors/images for mock designs -->
                            <c:set var="mockImg" value="assets/images/default_club.jpg" />
                            <c:if test="${club.clubId == 'CLUB01'}">
                                <c:set var="mockImg" value="https://images.unsplash.com/photo-1517694712202-14dd9538aa97?q=80&w=800" />
                            </c:if>
                            <c:if test="${club.clubId == 'CLUB02'}">
                                <c:set var="mockImg" value="https://images.unsplash.com/photo-1508098682722-e99c43a406b2?q=80&w=800" />
                            </c:if>
                            <c:if test="${club.clubId == 'CLUB03'}">
                                <c:set var="mockImg" value="https://images.unsplash.com/photo-1511671782779-c97d3d27a1d4?q=80&w=800" />
                            </c:if>
                            
                            <div class="col-md-6 col-lg-4">
                                <div class="club-hover-card">
                                    <div class="club-img-wrapper">
                                        <img src="${mockImg}" alt="${club.clubName}" class="club-img" onerror="this.src='https://images.unsplash.com/photo-1511671782779-c97d3d27a1d4?q=80&w=800'">
                                        <div class="club-overlay">
                                            <span class="club-category">${club.categoryName}</span>
                                            <h4 class="club-title">${club.clubName}</h4>
                                            <p class="club-desc">
                                                ${club.description}
                                            </p>
                                            <div class="mt-3">
                                                <a href="${not empty sessionScope.loggedUser ? 'user/UserController?action=UserListClubs' : 'login.jsp'}" class="btn btn-primary btn-sm px-3">
                                                    Tham gia CLB
                                                </a>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </c:forEach>
                    </c:when>
                    <c:otherwise>
                        <div class="col-12 text-center py-5">
                            <p class="text-muted">Không tìm thấy câu lạc bộ nào hoạt động.</p>
                        </div>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </section>

    <!-- EVENTS SCHEDULE SECTION -->
    <section id="events" class="section-padding">
        <div class="container">
            <div class="section-heading text-center">
                <h2>Lịch trình Sự kiện sắp diễn ra</h2>
                <p>Lên lịch trình tham gia các workshop, sự kiện và đêm hội bùng nổ của chúng tôi</p>
            </div>

            <div class="row">
                <div class="col-12">
                    <div class="schedule-table-wrap">
                        <c:choose>
                            <c:when test="${not empty activeEvents}">
                                <c:forEach var="event" items="${activeEvents}">
                                    <div class="schedule-row">
                                        <!-- Time Column -->
                                        <div class="schedule-time">
                                            <div class="time-box">
                                                <fmt:formatDate value="${event.eventDate}" pattern="dd/MM/yyyy HH:mm"/>
                                            </div>
                                        </div>
                                        
                                        <!-- Info Column -->
                                        <div class="schedule-info">
                                            <h4 class="schedule-title">${event.title}</h4>
                                            <div class="schedule-meta">
                                                <span>
                                                    <svg xmlns="http://www.w3.org/2000/svg" width="14" height="14" fill="currentColor" class="bi bi-geo-alt" viewBox="0 0 16 16">
                                                        <path d="M12.166 8.94c-.524 1.062-1.234 2.12-1.96 3.07A32 32 0 0 1 8 14.58a32 32 0 0 1-2.206-2.57c-.726-.95-1.436-2.008-1.96-3.07C3.304 7.867 3 6.862 3 6a5 5 0 0 1 10 0c0 .862-.305 1.867-.834 2.94M8 16s6-5.686 6-10A6 6 0 0 0 2 6c0 4.314 6 10 6 10"/>
                                                        <path d="M8 8a2 2 0 1 1 0-4 2 2 0 0 1 0 4m0 1a3 3 0 1 0 0-6 3 3 0 0 0 0 6"/>
                                                    </svg>
                                                    ${event.location}
                                                </span>
                                                <span>
                                                    <svg xmlns="http://www.w3.org/2000/svg" width="14" height="14" fill="currentColor" class="bi bi-tag" viewBox="0 0 16 16">
                                                        <path d="M6 4.5a1.5 1.5 0 1 1-3 0 1.5 1.5 0 0 1 3 0m-1 0a.5.5 0 1 0-1 0 .5.5 0 0 0 1 0"/>
                                                        <path d="M2 1a1 1 0 0 0-1 1v4.586a1 1 0 0 0 .293.707l7 7a1 1 0 0 0 1.414 0l4.585-4.585a1 1 0 0 0 0-1.414l-7-7A1 1 0 0 0 6.586 1zM1.293 7.293A1 1 0 0 1 1 6.586V2a1 1 0 0 1 1-1h4.586a1 1 0 0 1 .707.293l7 7a1 1 0 0 1 0 1.414l-4.586 4.586a1 1 0 0 1-1.414 0z"/>
                                                    </svg>
                                                    CLB Tổ chức: ${event.clubName}
                                                </span>
                                                <span>
                                                    <svg xmlns="http://www.w3.org/2000/svg" width="14" height="14" fill="currentColor" class="bi bi-people" viewBox="0 0 16 16">
                                                        <path d="M15 14s1 0 1-1-1-4-5-4-5 3-5 4 1 1 1 1zm-7.978-1L7 12.996c.001-.264.167-1.03.76-1.72C8.312 10.629 9.282 10 11 10c1.717 0 2.687.63 3.24 1.276.593.69.758 1.457.76 1.72l-.008.002-.014.002zM11 7a2 2 0 1 0 0-4 2 2 0 0 0 0 4m3-2a3 3 0 1 1-6 0 3 3 0 0 1 6 0M6.936 9.28a6 6 0 0 0-1.23-.247A7 7 0 0 0 5 9c-4 0-5 3-5 4q0 1 1 1h4.216A2.24 2.24 0 0 1 5 13c0-1.01.377-2.042 1.09-2.904.243-.294.526-.569.846-.816M4.92 10A5.5 5.5 0 0 0 4 13H1c0-.26.164-1.03.76-1.724C2.3 10.634 3.268 10 5 10q.396 0 .76.04c-.33.224-.63.475-.84.721M5 8a2 2 0 1 0 0-4 2 2 0 0 0 0 4m3-2a3 3 0 1 1-6 0 3 3 0 0 1 6 0"/>
                                                    </svg>
                                                    Sức chứa: 
                                                    <c:choose>
                                                        <c:when test="${event.maxParticipants > 0}">
                                                            ${event.joinedCount} / ${event.maxParticipants}
                                                        </c:when>
                                                        <c:otherwise>Không giới hạn</c:otherwise>
                                                    </c:choose>
                                                </span>
                                            </div>
                                        </div>
                                        
                                        <!-- Action Column -->
                                        <div class="schedule-action">
                                            <a href="${not empty sessionScope.loggedUser ? 'user/UserController?action=UserEventDetails&eventId='.concat(event.eventId) : 'login.jsp'}" 
                                               class="btn btn-primary btn-sm px-4">
                                                Đăng ký Vé
                                            </a>
                                        </div>
                                    </div>
                                </c:forEach>
                            </c:when>
                            <c:otherwise>
                                <div class="text-center py-5">
                                    <p class="text-muted mb-0">Không có sự kiện nào sắp diễn ra.</p>
                                </div>
                            </c:otherwise>
                        </c:choose>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- MEMBERSHIP SECTION -->
    <section id="membership" class="section-padding" style="background-color: rgba(18, 9, 46, 0.3);">
        <div class="container">
            <div class="section-heading text-center">
                <h2>Gói thành viên & Quyền lợi</h2>
                <p>Lựa chọn cấp độ thành viên phù hợp nhất với tần suất hoạt động của bạn</p>
            </div>

            <div class="row g-4 justify-content-center">
                <!-- Free Tier -->
                <div class="col-md-4">
                    <div class="price-card">
                        <h4 class="price-title">Khách tự do</h4>
                        <div class="price-value">
                            <span class="amount">0</span><span class="currency">đ</span>
                            <span class="period">/ Vĩnh viễn</span>
                        </div>
                        <ul class="price-features">
                            <li>
                                <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" fill="currentColor" class="bi bi-check-circle-fill" viewBox="0 0 16 16">
                                    <path d="M16 8A8 8 0 1 1 0 8a8 8 0 0 1 16 0m-3.97-3.03a.75.75 0 0 0-1.08.022L7.477 9.417 5.384 7.323a.75.75 0 0 0-1.06 1.06L6.97 11.03a.75.75 0 0 0 1.079-.02l3.992-4.99a.75.75 0 0 0-.01-1.05z"/>
                                </svg>
                                Xem tin tức & sự kiện công khai
                            </li>
                            <li>
                                <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" fill="currentColor" class="bi bi-check-circle-fill" viewBox="0 0 16 16">
                                    <path d="M16 8A8 8 0 1 1 0 8a8 8 0 0 1 16 0m-3.97-3.03a.75.75 0 0 0-1.08.022L7.477 9.417 5.384 7.323a.75.75 0 0 0-1.06 1.06L6.97 11.03a.75.75 0 0 0 1.079-.02l3.992-4.99a.75.75 0 0 0-.01-1.05z"/>
                                </svg>
                                Đăng ký vé sự kiện mở rộng
                            </li>
                            <li class="text-muted">
                                <del>Gia nhập Câu lạc bộ chính thức</del>
                            </li>
                            <li class="text-muted">
                                <del>Phê duyệt hay quản lý sự kiện</del>
                            </li>
                        </ul>
                        <div class="mt-4">
                            <a href="MainController?action=RegisterPage" class="btn btn-secondary w-100">Đăng ký tài khoản</a>
                        </div>
                    </div>
                </div>

                <!-- Official Active Member Tier -->
                <div class="col-md-4">
                    <div class="price-card featured">
                        <span class="price-badge">Phổ biến</span>
                        <h4 class="price-title">Thành viên CLB</h4>
                        <div class="price-value">
                            <span class="amount">0</span><span class="currency">đ</span>
                            <span class="period">/ Miễn phí học sinh</span>
                        </div>
                        <ul class="price-features">
                            <li>
                                <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" fill="currentColor" class="bi bi-check-circle-fill" viewBox="0 0 16 16">
                                    <path d="M16 8A8 8 0 1 1 0 8a8 8 0 0 1 16 0m-3.97-3.03a.75.75 0 0 0-1.08.022L7.477 9.417 5.384 7.323a.75.75 0 0 0-1.06 1.06L6.97 11.03a.75.75 0 0 0 1.079-.02l3.992-4.99a.75.75 0 0 0-.01-1.05z"/>
                                </svg>
                                Gia nhập các CLB không giới hạn
                            </li>
                            <li>
                                <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" fill="currentColor" class="bi bi-check-circle-fill" viewBox="0 0 16 16">
                                    <path d="M16 8A8 8 0 1 1 0 8a8 8 0 0 1 16 0m-3.97-3.03a.75.75 0 0 0-1.08.022L7.477 9.417 5.384 7.323a.75.75 0 0 0-1.06 1.06L6.97 11.03a.75.75 0 0 0 1.079-.02l3.992-4.99a.75.75 0 0 0-.01-1.05z"/>
                                </svg>
                                Đăng ký mọi sự kiện có giới hạn vé
                            </li>
                            <li>
                                <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" fill="currentColor" class="bi bi-check-circle-fill" viewBox="0 0 16 16">
                                    <path d="M16 8A8 8 0 1 1 0 8a8 8 0 0 1 16 0m-3.97-3.03a.75.75 0 0 0-1.08.022L7.477 9.417 5.384 7.323a.75.75 0 0 0-1.06 1.06L6.97 11.03a.75.75 0 0 0 1.079-.02l3.992-4.99a.75.75 0 0 0-.01-1.05z"/>
                                </svg>
                                Nhận thông báo thông tin nội bộ
                            </li>
                            <li class="text-muted">
                                <del>Phê duyệt hay quản lý sự kiện</del>
                            </li>
                        </ul>
                        <div class="mt-4">
                            <a href="MainController?action=RegisterPage" class="btn btn-primary w-100">Đăng ký tham gia</a>
                        </div>
                    </div>
                </div>

                <!-- Executive / Admin Tier -->
                <div class="col-md-4">
                    <div class="price-card">
                        <h4 class="price-title">Ban điều hành</h4>
                        <div class="price-value">
                            <span class="amount">0</span><span class="currency">đ</span>
                            <span class="period">/ Được bầu cử</span>
                        </div>
                        <ul class="price-features">
                            <li>
                                <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" fill="currentColor" class="bi bi-check-circle-fill" viewBox="0 0 16 16">
                                    <path d="M16 8A8 8 0 1 1 0 8a8 8 0 0 1 16 0m-3.97-3.03a.75.75 0 0 0-1.08.022L7.477 9.417 5.384 7.323a.75.75 0 0 0-1.06 1.06L6.97 11.03a.75.75 0 0 0 1.079-.02l3.992-4.99a.75.75 0 0 0-.01-1.05z"/>
                                </svg>
                                Quản trị câu lạc bộ & danh mục
                            </li>
                            <li>
                                <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" fill="currentColor" class="bi bi-check-circle-fill" viewBox="0 0 16 16">
                                    <path d="M16 8A8 8 0 1 1 0 8a8 8 0 0 1 16 0m-3.97-3.03a.75.75 0 0 0-1.08.022L7.477 9.417 5.384 7.323a.75.75 0 0 0-1.06 1.06L6.97 11.03a.75.75 0 0 0 1.079-.02l3.992-4.99a.75.75 0 0 0-.01-1.05z"/>
                                </svg>
                                Tạo, hủy, sửa thông tin sự kiện
                            </li>
                            <li>
                                <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" fill="currentColor" class="bi bi-check-circle-fill" viewBox="0 0 16 16">
                                    <path d="M16 8A8 8 0 1 1 0 8a8 8 0 0 1 16 0m-3.97-3.03a.75.75 0 0 0-1.08.022L7.477 9.417 5.384 7.323a.75.75 0 0 0-1.06 1.06L6.97 11.03a.75.75 0 0 0 1.079-.02l3.992-4.99a.75.75 0 0 0-.01-1.05z"/>
                                </svg>
                                Phê duyệt đăng ký tham gia sự kiện
                            </li>
                            <li>
                                <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" fill="currentColor" class="bi bi-check-circle-fill" viewBox="0 0 16 16">
                                    <path d="M16 8A8 8 0 1 1 0 8a8 8 0 0 1 16 0m-3.97-3.03a.75.75 0 0 0-1.08.022L7.477 9.417 5.384 7.323a.75.75 0 0 0-1.06 1.06L6.97 11.03a.75.75 0 0 0 1.079-.02l3.992-4.99a.75.75 0 0 0-.01-1.05z"/>
                                </svg>
                                Phê duyệt & phân quyền thành viên CLB
                            </li>
                        </ul>
                        <div class="mt-4">
                            <a href="login.jsp" class="btn btn-secondary w-100">Đăng nhập Admin</a>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- SPONSORS AREA -->
    <section class="section-padding py-5" style="border-top: 1px solid rgba(255, 255, 255, 0.05); border-bottom: 1px solid rgba(255, 255, 255, 0.05);">
        <div class="container">
            <div class="row align-items-center justify-content-center text-center g-4">
                <div class="col-6 col-md-2">
                    <img src="https://preview.colorlib.com/theme/confer/img/core-img/p-1.png" alt="Sponsor" class="sponsor-logo-img">
                </div>
                <div class="col-6 col-md-2">
                    <img src="https://preview.colorlib.com/theme/confer/img/core-img/p-2.png" alt="Sponsor" class="sponsor-logo-img">
                </div>
                <div class="col-6 col-md-2">
                    <img src="https://preview.colorlib.com/theme/confer/img/core-img/p-3.png" alt="Sponsor" class="sponsor-logo-img">
                </div>
                <div class="col-6 col-md-2">
                    <img src="https://preview.colorlib.com/theme/confer/img/core-img/p-4.png" alt="Sponsor" class="sponsor-logo-img">
                </div>
                <div class="col-6 col-md-2">
                    <img src="https://preview.colorlib.com/theme/confer/img/core-img/p-5.png" alt="Sponsor" class="sponsor-logo-img">
                </div>
            </div>
        </div>
    </section>

    <!-- FOOTER AREA -->
    <footer class="landing-footer">
        <div class="container">
            <div class="row g-4">
                <div class="col-md-4">
                    <div class="d-flex align-items-center gap-2 mb-3">
                        <img src="assets/images/logo.jpg" alt="Logo" class="brand-logo-img" style="width: 36px; height: 36px;">
                        <span class="text-gradient font-weight-800" style="font-size: 1.25rem;">HoaMai Club & Event</span>
                    </div>
                    <p class="text-muted">
                        Hệ thống kết nối và chuyển đổi số các hoạt động sinh viên, giúp quản lý và đăng ký các câu lạc bộ & sự kiện khoa học nghệ thuật học đường toàn diện.
                    </p>
                </div>
                <div class="col-md-3 offset-md-1">
                    <h5>Liên kết nhanh</h5>
                    <ul class="landing-footer-links">
                        <li><a href="#">Trang chủ</a></li>
                        <li><a href="#about">Về chúng tôi</a></li>
                        <li><a href="#clubs">Danh sách Câu lạc bộ</a></li>
                        <li><a href="#events">Lịch trình Sự kiện</a></li>
                    </ul>
                </div>
                <div class="col-md-4">
                    <h5>Thông tin liên hệ</h5>
                    <ul class="list-unstyled text-muted">
                        <li class="mb-2"><strong>Địa chỉ:</strong> Khu Công nghệ cao Hòa Lạc, Thạch Thất, Hà Nội</li>
                        <li class="mb-2"><strong>Điện thoại:</strong> +84 (024) 7300 1866</li>
                        <li class="mb-2"><strong>Email:</strong> support@hoamai.edu.vn</li>
                    </ul>
                </div>
            </div>
            <hr class="border-secondary mt-5 mb-4">
            <div class="row align-items-center">
                <div class="col-md-6 text-center text-md-start">
                    <p class="mb-0">&copy; 2026 HoaMai Event & Club. Bảo lưu mọi quyền.</p>
                </div>
                <div class="col-md-6 text-center text-md-end mt-2 mt-md-0 text-muted small">
                    Thiết kế dựa trên phong cách Colorlib Confer
                </div>
            </div>
        </div>
    </footer>

    <!-- Bootstrap 5 Bundle JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

    <!-- COUNTDOWN TIMER SCRIPT -->
    <script>
        <c:choose>
            <c:when test="${not empty nextEvent}">
                // Date formatting: yyyy-MM-ddTHH:mm:ss
                <fmt:formatDate value="${nextEvent.eventDate}" pattern="yyyy-MM-dd'T'HH:mm:ss" var="formattedDate" />
                const targetDateStr = "${formattedDate}";
                const targetDate = new Date(targetDateStr).getTime();
            </c:when>
            <c:otherwise>
                // Default: 7 days, 12 hours from now if no events scheduled
                const targetDate = new Date().getTime() + (7 * 24 + 12) * 60 * 60 * 1000;
            </c:otherwise>
        </c:choose>

        function updateCountdown() {
            const now = new Date().getTime();
            const difference = targetDate - now;

            if (difference < 0) {
                document.getElementById("days").innerText = "00";
                document.getElementById("hours").innerText = "00";
                document.getElementById("minutes").innerText = "00";
                document.getElementById("seconds").innerText = "00";
                return;
            }

            const days = Math.floor(difference / (1000 * 60 * 60 * 24));
            const hours = Math.floor((difference % (1000 * 60 * 60 * 24)) / (1000 * 60 * 60));
            const minutes = Math.floor((difference % (1000 * 60 * 60)) / (1000 * 60));
            const seconds = Math.floor((difference % (1000 * 60)) / 1000);

            document.getElementById("days").innerText = String(days).padStart(2, '0');
            document.getElementById("hours").innerText = String(hours).padStart(2, '0');
            document.getElementById("minutes").innerText = String(minutes).padStart(2, '0');
            document.getElementById("seconds").innerText = String(seconds).padStart(2, '0');
        }

        // Run countdown timer
        setInterval(updateCountdown, 1000);
        updateCountdown();
    </script>
</body>
</html>
