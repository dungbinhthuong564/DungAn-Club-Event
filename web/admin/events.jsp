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
    <title>Quản lý Sự kiện</title>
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
                    <p class="text-muted small">Quản trị viên</p>
                </div>
                <hr class="text-muted">
                <ul class="nav flex-column gap-2">
                    <li class="nav-item">
                        <a class="nav-link" href="AdminController?action=AdminDashboard">
                            Tổng quan
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="AdminController?action=AdminListCategories">
                            Quản lý Danh mục
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="AdminController?action=AdminListClubs">
                            Quản lý Câu lạc bộ
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link active" href="AdminController?action=AdminListEvents">
                            Quản lý Sự kiện
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="AdminController?action=AdminListAnnouncements">
                            Quản lý Thông báo
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="AdminController?action=AdminListRegistrations">
                            Phê duyệt Đăng ký
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="AdminController?action=AdminListUsers">
                            Quản lý Người dùng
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
                    <h1 class="h2 text-gradient">Quản lý Sự kiện</h1>
                    <button type="button" class="btn btn-primary btn-sm py-2 px-3" data-bs-toggle="modal" data-bs-target="#addEventModal">
                        Tạo sự kiện mới
                    </button>
                </div>

                <!-- Bảng danh sách sự kiện -->
                <div class="custom-card p-4 animate-fade-in">
                    <div class="table-responsive">
                        <table class="table table-custom align-middle mb-0">
                            <thead>
                                <tr>
                                    <th>Mã sự kiện</th>
                                    <th>Tiêu đề</th>
                                    <th>Câu lạc bộ</th>
                                    <th>Thời gian diễn ra</th>
                                    <th>Địa điểm</th>
                                    <th>Trạng thái</th>
                                    <th class="text-end">Hành động</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:choose>
                                    <c:when test="${not empty eventList}">
                                        <c:forEach var="event" items="${eventList}">
                                            <tr>
                                                <td><code>${event.eventId}</code></td>
                                                <td><strong>${event.title}</strong></td>
                                                <td><span class="badge bg-secondary">${event.clubName}</span></td>
                                                <td class="text-muted"><fmt:formatDate value="${event.eventDate}" pattern="dd/MM/yyyy HH:mm"/></td>
                                                <td class="text-muted">${event.location}</td>
                                                <td>
                                                    <c:choose>
                                                        <c:when test="${event.status}">
                                                            <span class="badge-status badge-approved">Sắp diễn ra</span>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <span class="badge-status badge-rejected">Đã hủy</span>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </td>
                                                <td class="text-end">
                                                    <!-- Ta truyền ngày dưới dạng String để JS parse dễ dàng -->
                                                    <button type="button" class="btn btn-secondary btn-sm me-2" 
                                                            onclick="editEvent('${event.eventId}', '${event.clubId}', '${event.title}', '${event.description}', '${event.location}', '${event.eventDate}', ${event.status})">
                                                        Sửa
                                                    </button>
                                                    <a href="AdminController?action=AdminDeleteEvent&eventId=${event.eventId}&csrfToken=${sessionScope.csrfToken}" 
                                                       onclick="return confirm('Bạn có chắc chắn muốn xóa sự kiện này? Thao tác này sẽ hủy đăng ký của tất cả thành viên.');" 
                                                       class="btn btn-danger btn-sm">
                                                        Xóa
                                                    </a>
                                                </td>
                                            </tr>
                                        </c:forEach>
                                    </c:when>
                                    <c:otherwise>
                                        <tr>
                                            <td colspan="7" class="text-center text-muted py-4">Chưa có sự kiện nào được tạo.</td>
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

    <!-- Modal Thêm Sự kiện -->
    <div class="modal fade" id="addEventModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content border-secondary" style="background-color: var(--bg-secondary); color: var(--text-main);">
                <div class="modal-header border-secondary">
                    <h5 class="modal-title">Tạo Sự kiện mới</h5>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <form action="AdminController" method="POST">
                    <input type="hidden" name="action" value="AdminAddEvent"/>
                    <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}"/>
                    <div class="modal-body">
                        <div class="mb-3">
                            <label for="txtEventId" class="form-label text-muted small">Mã sự kiện</label>
                            <input type="text" class="form-control" id="txtEventId" name="txtEventId" placeholder="Ví dụ: EV004" required>
                        </div>
                        <div class="mb-3">
                            <label for="txtClubId" class="form-label text-muted small">Câu lạc bộ tổ chức</label>
                            <select class="form-select" id="txtClubId" name="txtClubId" required>
                                <c:forEach var="club" items="${clubList}">
                                    <option value="${club.clubId}">${club.clubName}</option>
                                </c:forEach>
                            </select>
                        </div>
                        <div class="mb-3">
                            <label for="txtTitle" class="form-label text-muted small">Tiêu đề sự kiện</label>
                            <input type="text" class="form-control" id="txtTitle" name="txtTitle" placeholder="Tên sự kiện" required>
                        </div>
                        <div class="mb-3">
                            <label for="txtDescription" class="form-label text-muted small">Nội dung / Mô tả</label>
                            <textarea class="form-control" id="txtDescription" name="txtDescription" rows="3" placeholder="Chi tiết sự kiện..."></textarea>
                        </div>
                        <div class="mb-3">
                            <label for="txtLocation" class="form-label text-muted small">Địa điểm tổ chức</label>
                            <input type="text" class="form-control" id="txtLocation" name="txtLocation" placeholder="Ví dụ: Phòng 202 Alpha" required>
                        </div>
                        <div class="mb-3">
                            <label for="txtEventDate" class="form-label text-muted small">Thời gian diễn ra</label>
                            <input type="datetime-local" class="form-control" id="txtEventDate" name="txtEventDate" required>
                        </div>
                        <div class="form-check form-switch mb-3">
                            <input class="form-check-input" type="checkbox" id="txtStatus" name="txtStatus" checked>
                            <label class="form-check-label text-muted small" for="txtStatus">Trạng thái Kích hoạt (Sắp diễn ra)</label>
                        </div>
                    </div>
                    <div class="modal-footer border-secondary">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Hủy</button>
                        <button type="submit" class="btn btn-primary">Tạo sự kiện</button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <!-- Modal Sửa Sự kiện -->
    <div class="modal fade" id="editEventModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content border-secondary" style="background-color: var(--bg-secondary); color: var(--text-main);">
                <div class="modal-header border-secondary">
                    <h5 class="modal-title">Cập nhật Sự kiện</h5>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <form action="AdminController" method="POST">
                    <input type="hidden" name="action" value="AdminUpdateEvent"/>
                    <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}"/>
                    <div class="modal-body">
                        <div class="mb-3">
                            <label for="editEventId" class="form-label text-muted small">Mã sự kiện (Không thể sửa)</label>
                            <input type="text" class="form-control bg-secondary" id="editEventId" name="txtEventId" readonly>
                        </div>
                        <div class="mb-3">
                            <label for="editClubId" class="form-label text-muted small">Câu lạc bộ tổ chức</label>
                            <select class="form-select" id="editClubId" name="txtClubId" required>
                                <c:forEach var="club" items="${clubList}">
                                    <option value="${club.clubId}">${club.clubName}</option>
                                </c:forEach>
                            </select>
                        </div>
                        <div class="mb-3">
                            <label for="editTitle" class="form-label text-muted small">Tiêu đề sự kiện</label>
                            <input type="text" class="form-control" id="editTitle" name="txtTitle" required>
                        </div>
                        <div class="mb-3">
                            <label for="editDescription" class="form-label text-muted small">Nội dung / Mô tả</label>
                            <textarea class="form-control" id="editDescription" name="txtDescription" rows="3"></textarea>
                        </div>
                        <div class="mb-3">
                            <label for="editLocation" class="form-label text-muted small">Địa điểm tổ chức</label>
                            <input type="text" class="form-control" id="editLocation" name="txtLocation" required>
                        </div>
                        <div class="mb-3">
                            <label for="editEventDate" class="form-label text-muted small">Thời gian diễn ra</label>
                            <input type="datetime-local" class="form-control" id="editEventDate" name="txtEventDate" required>
                        </div>
                        <div class="form-check form-switch mb-3">
                            <input class="form-check-input" type="checkbox" id="editStatus" name="txtStatus">
                            <label class="form-check-label text-muted small" for="editStatus">Trạng thái Kích hoạt (Sắp diễn ra)</label>
                        </div>
                    </div>
                    <div class="modal-footer border-secondary">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Hủy</button>
                        <button type="submit" class="btn btn-primary">Cập nhật</button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <!-- Bootstrap 5 Bundle JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

    <!-- Script định dạng và điền thông tin khi sửa -->
    <script>
        function formatDatetimeLocal(dateTimeStr) {
            if (!dateTimeStr) return '';
            // sql format: 'yyyy-MM-dd HH:mm:ss.S' hoặc 'yyyy-MM-dd HH:mm:ss'
            // output format yêu cầu: 'yyyy-MM-ddTHH:mm'
            var parts = dateTimeStr.split(/[- :]/);
            if (parts.length >= 5) {
                return parts[0] + '-' + parts[1] + '-' + parts[2] + 'T' + parts[3] + ':' + parts[4];
            }
            return '';
        }

        function editEvent(id, clubId, title, desc, loc, dateStr, status) {
            document.getElementById('editEventId').value = id;
            document.getElementById('editClubId').value = clubId;
            document.getElementById('editTitle').value = title;
            document.getElementById('editDescription').value = desc;
            document.getElementById('editLocation').value = loc;
            document.getElementById('editEventDate').value = formatDatetimeLocal(dateStr);
            document.getElementById('editStatus').checked = status;

            var editModal = new bootstrap.Modal(document.getElementById('editEventModal'));
            editModal.show();
        }
    </script>
</body>
</html>
