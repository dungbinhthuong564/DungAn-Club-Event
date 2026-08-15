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
    <title>Chi tiết Sự kiện - HoaMai Event & Club</title>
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
            <jsp:param name="activePage" value="events" />
        </jsp:include>
        
        <!-- Main Content -->
        <div class="main-content">
                
                <!-- Back Link -->
                <div class="mb-4">
                    <a href="UserController?action=UserListEvents" class="btn btn-secondary py-2 px-3 d-inline-flex align-items-center gap-2">
                        <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" fill="currentColor" class="bi fill-current" viewBox="0 0 16 16">
                            <path fill-rule="evenodd" d="M15 8a.5.5 0 0 0-.5-.5H2.707l3.147-3.146a.5.5 0 1 0-.708-.708l-4 4a.5.5 0 0 0 0 .708l4 4a.5.5 0 0 0 .708-.708L2.707 8.5H14.5A.5.5 0 0 0 15 8"/>
                        </svg>
                        Quay lại danh sách sự kiện
                    </a>
                </div>

                <!-- Main Event Detail Card -->
                <div class="custom-card p-5 animate-fade-in">
                    
                    <div class="d-flex justify-content-between align-items-center flex-wrap gap-2 mb-3">
                        <span class="badge bg-primary px-3 py-2 fs-6">${event.clubName}</span>
                        
                        <c:choose>
                            <c:when test="${event.realTimeStatus == 'Đã diễn ra'}">
                                <span class="badge bg-secondary px-3 py-2 fs-6">Đã diễn ra</span>
                            </c:when>
                            <c:when test="${!event.status}">
                                <span class="badge bg-danger px-3 py-2 fs-6">Đã hủy</span>
                            </c:when>
                            <c:otherwise>
                                <span class="badge bg-success px-3 py-2 fs-6" style="background-color: rgba(16, 185, 129, 0.15) !important; color: #10b981;">Sắp diễn ra</span>
                            </c:otherwise>
                        </c:choose>
                    </div>
                    
                    <h1 class="text-gradient mb-4" style="font-weight: 800; font-size: 2.5rem;">${event.title}</h1>
                    
                    <!-- Event Info Badges Grid -->
                    <div class="row g-4 mb-4">
                        <div class="col-md-6">
                            <div class="p-3 border border-secondary rounded-3" style="background-color: rgba(255, 255, 255, 0.01);">
                                <span class="text-muted small uppercase d-block mb-1">Thời gian diễn ra</span>
                                <strong class="fs-5 text-white">
                                    <fmt:formatDate value="${event.eventDate}" pattern="dd/MM/yyyy HH:mm"/>
                                </strong>
                            </div>
                        </div>
                        <div class="col-md-6">
                            <div class="p-3 border border-secondary rounded-3" style="background-color: rgba(255, 255, 255, 0.01);">
                                <span class="text-muted small uppercase d-block mb-1">Địa điểm tổ chức</span>
                                <strong class="fs-5 text-white">${event.location}</strong>
                            </div>
                        </div>
                    </div>

                    <!-- Description Section -->
                    <div class="mb-5">
                        <h5 class="text-gradient border-bottom border-secondary pb-2 mb-3">Mô tả sự kiện</h5>
                        <p class="text-muted fs-5 leading-relaxed" style="white-space: pre-wrap; font-size: 1.05rem !important;">${event.description}</p>
                    </div>

                    <!-- Participant Stats -->
                    <div class="mb-5">
                        <h5 class="text-gradient border-bottom border-secondary pb-2 mb-3">Thông tin đăng ký & Tham gia</h5>
                        <div class="row g-3">
                            <div class="col-6 col-md-4">
                                <div class="p-3 border border-secondary rounded-3 text-center" style="background-color: rgba(255, 255, 255, 0.01);">
                                    <span class="text-muted small d-block mb-1">Số lượng giới hạn</span>
                                    <span class="fs-4 text-white" style="font-weight: 700;">
                                        <c:choose>
                                            <c:when test="${event.maxParticipants > 0}">
                                                ${event.maxParticipants} người
                                            </c:when>
                                            <c:otherwise>
                                                Không giới hạn
                                            </c:otherwise>
                                        </c:choose>
                                    </span>
                                </div>
                            </div>
                            <div class="col-6 col-md-4">
                                <div class="p-3 border border-secondary rounded-3 text-center" style="background-color: rgba(255, 255, 255, 0.01);">
                                    <span class="text-muted small d-block mb-1">Đã được duyệt</span>
                                    <span class="fs-4 text-success" style="font-weight: 700;">${event.joinedCount} người</span>
                                </div>
                            </div>
                            <c:if test="${event.maxParticipants > 0}">
                                <div class="col-12 col-md-4">
                                    <div class="p-3 border border-secondary rounded-3 text-center" style="background-color: rgba(255, 255, 255, 0.01);">
                                        <span class="text-muted small d-block mb-1">Đang chờ phê duyệt</span>
                                        <span class="fs-4 text-warning" style="font-weight: 700;">${event.registeredCount - event.joinedCount} người</span>
                                    </div>
                                </div>
                            </c:if>
                        </div>
                    </div>

                    <!-- Registration Action Area -->
                    <div class="border-top border-secondary pt-4 mt-5">
                        <c:choose>
                            <c:when test="${event.realTimeStatus == 'Đã diễn ra'}">
                                <div class="alert alert-secondary border-0 py-3 text-center text-muted" role="alert" style="background-color: rgba(255, 255, 255, 0.05); font-size: 1.1rem;">
                                    Sự kiện này đã diễn ra. Bạn không thể đăng ký tham gia nữa.
                                </div>
                            </c:when>
                            <c:when test="${event.maxParticipants > 0 && event.registeredCount >= event.maxParticipants}">
                                <div class="alert alert-warning border-0 py-3 text-center text-warning" role="alert" style="background-color: rgba(245, 158, 11, 0.15); font-size: 1.1rem;">
                                    Sự kiện đã đạt số lượng đăng ký tối đa (bao gồm các đơn đang chờ duyệt và đã duyệt).
                                </div>
                            </c:when>
                            <c:otherwise>
                                <c:choose>
                                    <c:when test="${isRegistered}">
                                        <div class="alert alert-info border-0 py-3 text-center text-info" role="alert" style="background-color: rgba(14, 165, 233, 0.15); font-size: 1.1rem;">
                                            Bạn đã đăng ký tham gia sự kiện này trước đó rồi! Vui lòng theo dõi kết quả phê duyệt tại <a href="UserController?action=UserRegistrationHistory" class="text-gradient" style="font-weight: 700; text-decoration: underline;">Lịch sử đăng ký</a>.
                                        </div>
                                    </c:when>
                                    <c:otherwise>
                                        <form action="UserController" method="POST" class="text-center m-0">
                                            <!-- CSRF & Action parameters -->
                                            <input type="hidden" name="action" value="UserRegisterEvent"/>
                                            <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}"/>
                                            <input type="hidden" name="eventId" value="${event.eventId}"/>
                                            
                                            <button type="submit" class="btn btn-primary btn-lg w-100 py-3 fs-5" style="box-shadow: 0 4px 20px rgba(14, 165, 233, 0.35);">Đăng ký tham gia ngay</button>
                                        </form>
                                    </c:otherwise>
                                </c:choose>
                            </c:otherwise>
                        </c:choose>
                    </div>

                </div>

        </div>
    </div>

    <!-- Bootstrap 5 Bundle JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
