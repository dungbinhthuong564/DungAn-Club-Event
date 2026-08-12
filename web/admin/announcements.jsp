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
    <title>Quản lý Thông báo</title>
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
                        <a class="nav-link" href="AdminController?action=AdminListEvents">
                            Quản lý Sự kiện
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link active" href="AdminController?action=AdminListAnnouncements">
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
                    <h1 class="h2 text-gradient">Quản lý Thông báo</h1>
                    <button type="button" class="btn btn-primary btn-sm py-2 px-3" data-bs-toggle="modal" data-bs-target="#addAnnouncementModal">
                        Tạo thông báo mới
                    </button>
                </div>

                <!-- Bảng danh sách thông báo -->
                <div class="custom-card p-4 animate-fade-in">
                    <div class="table-responsive">
                        <table class="table table-custom align-middle mb-0">
                            <thead>
                                <tr>
                                    <th>Mã thông báo</th>
                                    <th>Tiêu đề</th>
                                    <th>Nội dung</th>
                                    <th>Câu lạc bộ</th>
                                    <th>Ngày đăng</th>
                                    <th class="text-end">Hành động</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:choose>
                                    <c:when test="${not empty announcementList}">
                                        <c:forEach var="ann" items="${announcementList}">
                                            <tr>
                                                <td><code>${ann.announcementId}</code></td>
                                                <td><strong>${ann.title}</strong></td>
                                                <td class="text-muted text-truncate" style="max-width: 250px;">${ann.content}</td>
                                                <td><span class="badge bg-secondary">${ann.clubName}</span></td>
                                                <td class="text-muted"><fmt:formatDate value="${ann.createdDate}" pattern="dd/MM/yyyy HH:mm"/></td>
                                                <td class="text-end">
                                                    <button type="button" class="btn btn-secondary btn-sm me-2" 
                                                            onclick="editAnnouncement('${ann.announcementId}', '${ann.clubId}', '${ann.title}', `${ann.content}`)">
                                                        Sửa
                                                    </button>
                                                    <a href="AdminController?action=AdminDeleteAnnouncement&announcementId=${ann.announcementId}&csrfToken=${sessionScope.csrfToken}" 
                                                       onclick="return confirm('Bạn có chắc chắn muốn xóa thông báo này?');" 
                                                       class="btn btn-danger btn-sm">
                                                        Xóa
                                                    </a>
                                                </td>
                                            </tr>
                                        </c:forEach>
                                    </c:when>
                                    <c:otherwise>
                                        <tr>
                                            <td colspan="6" class="text-center text-muted py-4">Chưa có thông báo nào được đăng tải.</td>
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

    <!-- Modal Thêm Thông báo -->
    <div class="modal fade" id="addAnnouncementModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content border-secondary" style="background-color: var(--bg-secondary); color: var(--text-main);">
                <div class="modal-header border-secondary">
                    <h5 class="modal-title">Tạo Thông báo mới</h5>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <form action="AdminController" method="POST">
                    <input type="hidden" name="action" value="AdminAddAnnouncement"/>
                    <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}"/>
                    <div class="modal-body">
                        <div class="mb-3">
                            <label for="txtAnnouncementId" class="form-label text-muted small">Mã thông báo</label>
                            <input type="text" class="form-control" id="txtAnnouncementId" name="txtAnnouncementId" placeholder="Ví dụ: AN003" required>
                        </div>
                        <div class="mb-3">
                            <label for="txtClubId" class="form-label text-muted small">Câu lạc bộ phát hành</label>
                            <select class="form-select" id="txtClubId" name="txtClubId" required>
                                <c:forEach var="club" items="${clubList}">
                                    <option value="${club.clubId}">${club.clubName}</option>
                                </c:forEach>
                            </select>
                        </div>
                        <div class="mb-3">
                            <label for="txtTitle" class="form-label text-muted small">Tiêu đề thông báo</label>
                            <input type="text" class="form-control" id="txtTitle" name="txtTitle" placeholder="Tiêu đề chính" required>
                        </div>
                        <div class="mb-3">
                            <label for="txtContent" class="form-label text-muted small">Nội dung chi tiết</label>
                            <textarea class="form-control" id="txtContent" name="txtContent" rows="5" placeholder="Viết nội dung thông báo tại đây..." required></textarea>
                        </div>
                    </div>
                    <div class="modal-footer border-secondary">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Hủy</button>
                        <button type="submit" class="btn btn-primary">Phát hành</button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <!-- Modal Sửa Thông báo -->
    <div class="modal fade" id="editAnnouncementModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content border-secondary" style="background-color: var(--bg-secondary); color: var(--text-main);">
                <div class="modal-header border-secondary">
                    <h5 class="modal-title">Cập nhật Thông báo</h5>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <form action="AdminController" method="POST">
                    <input type="hidden" name="action" value="AdminUpdateAnnouncement"/>
                    <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}"/>
                    <div class="modal-body">
                        <div class="mb-3">
                            <label for="editAnnouncementId" class="form-label text-muted small">Mã thông báo (Không thể sửa)</label>
                            <input type="text" class="form-control bg-secondary" id="editAnnouncementId" name="txtAnnouncementId" readonly>
                        </div>
                        <div class="mb-3">
                            <label for="editClubId" class="form-label text-muted small">Câu lạc bộ phát hành</label>
                            <select class="form-select" id="editClubId" name="txtClubId" required>
                                <c:forEach var="club" items="${clubList}">
                                    <option value="${club.clubId}">${club.clubName}</option>
                                </c:forEach>
                            </select>
                        </div>
                        <div class="mb-3">
                            <label for="editTitle" class="form-label text-muted small">Tiêu đề thông báo</label>
                            <input type="text" class="form-control" id="editTitle" name="txtTitle" required>
                        </div>
                        <div class="mb-3">
                            <label for="editContent" class="form-label text-muted small">Nội dung chi tiết</label>
                            <textarea class="form-control" id="editContent" name="txtContent" rows="5" required></textarea>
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

    <!-- Script điền thông tin khi sửa -->
    <script>
        function editAnnouncement(id, clubId, title, content) {
            document.getElementById('editAnnouncementId').value = id;
            document.getElementById('editClubId').value = clubId;
            document.getElementById('editTitle').value = title;
            document.getElementById('editContent').value = content;

            var editModal = new bootstrap.Modal(document.getElementById('editAnnouncementModal'));
            editModal.show();
        }
    </script>
</body>
</html>
