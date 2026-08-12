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
    <title>Quản lý Câu lạc bộ</title>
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
                        <a class="nav-link active" href="AdminController?action=AdminListClubs">
                            Quản lý Câu lạc bộ
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="AdminController?action=AdminListEvents">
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
                    <h1 class="h2 text-gradient">Quản lý Câu lạc bộ</h1>
                    <button type="button" class="btn btn-primary btn-sm py-2 px-3" data-bs-toggle="modal" data-bs-target="#addClubModal">
                        Thêm câu lạc bộ mới
                    </button>
                </div>

                <!-- Bảng danh sách câu lạc bộ -->
                <div class="custom-card p-4 animate-fade-in">
                    <div class="table-responsive">
                        <table class="table table-custom align-middle mb-0">
                            <thead>
                                <tr>
                                    <th>Mã CLB</th>
                                    <th>Tên CLB</th>
                                    <th>Mô tả</th>
                                    <th>Danh mục</th>
                                    <th>Ngày tạo</th>
                                    <th>Trạng thái</th>
                                    <th class="text-end">Hành động</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:choose>
                                    <c:when test="${not empty clubList}">
                                        <c:forEach var="club" items="${clubList}">
                                            <tr>
                                                <td><code>${club.clubId}</code></td>
                                                <td><strong>${club.clubName}</strong></td>
                                                <td class="text-muted text-truncate" style="max-width: 150px;">${club.description}</td>
                                                <td><span class="badge bg-secondary">${club.categoryName}</span></td>
                                                <td class="text-muted"><fmt:formatDate value="${club.createdDate}" pattern="dd/MM/yyyy"/></td>
                                                <td>
                                                    <c:choose>
                                                        <c:when test="${club.status}">
                                                            <span class="badge-status badge-approved">Hoạt động</span>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <span class="badge-status badge-rejected">Ngừng hoạt động</span>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </td>
                                                <td class="text-end">
                                                    <button type="button" class="btn btn-secondary btn-sm me-2" 
                                                            onclick="editClub('${club.clubId}', '${club.clubName}', '${club.description}', '${club.categoryId}', ${club.status})">
                                                        Sửa
                                                    </button>
                                                    <a href="AdminController?action=AdminDeleteClub&clubId=${club.clubId}&csrfToken=${sessionScope.csrfToken}" 
                                                       onclick="return confirm('Bạn có chắc chắn muốn xóa câu lạc bộ này và toàn bộ sự kiện liên quan?');" 
                                                       class="btn btn-danger btn-sm">
                                                        Xóa
                                                    </a>
                                                </td>
                                            </tr>
                                        </c:forEach>
                                    </c:when>
                                    <c:otherwise>
                                        <tr>
                                            <td colspan="7" class="text-center text-muted py-4">Chưa có câu lạc bộ nào hoạt động.</td>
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

    <!-- Modal Thêm Câu lạc bộ -->
    <div class="modal fade" id="addClubModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content border-secondary" style="background-color: var(--bg-secondary); color: var(--text-main);">
                <div class="modal-header border-secondary">
                    <h5 class="modal-title">Thêm Câu lạc bộ mới</h5>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <form action="AdminController" method="POST">
                    <input type="hidden" name="action" value="AdminAddClub"/>
                    <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}"/>
                    <div class="modal-body">
                        <div class="mb-3">
                            <label for="txtClubId" class="form-label text-muted small">Mã CLB</label>
                            <input type="text" class="form-control" id="txtClubId" name="txtClubId" placeholder="Ví dụ: CLUB04" required>
                        </div>
                        <div class="mb-3">
                            <label for="txtClubName" class="form-label text-muted small">Tên CLB</label>
                            <input type="text" class="form-control" id="txtClubName" name="txtClubName" placeholder="Tên câu lạc bộ" required>
                        </div>
                        <div class="mb-3">
                            <label for="txtDescription" class="form-label text-muted small">Mô tả chi tiết</label>
                            <textarea class="form-control" id="txtDescription" name="txtDescription" rows="3" placeholder="Thông tin giới thiệu về CLB..."></textarea>
                        </div>
                        <div class="mb-3">
                            <label for="txtCategoryId" class="form-label text-muted small">Danh mục phân loại</label>
                            <select class="form-select" id="txtCategoryId" name="txtCategoryId" required>
                                <c:forEach var="cat" items="${categoryList}">
                                    <option value="${cat.categoryId}">${cat.name}</option>
                                </c:forEach>
                            </select>
                        </div>
                        <div class="form-check form-switch mb-3">
                            <input class="form-check-input" type="checkbox" id="txtStatus" name="txtStatus" checked>
                            <label class="form-check-label text-muted small" for="txtStatus">Trạng thái Hoạt động</label>
                        </div>
                    </div>
                    <div class="modal-footer border-secondary">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Hủy</button>
                        <button type="submit" class="btn btn-primary">Thêm mới</button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <!-- Modal Sửa Câu lạc bộ -->
    <div class="modal fade" id="editClubModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content border-secondary" style="background-color: var(--bg-secondary); color: var(--text-main);">
                <div class="modal-header border-secondary">
                    <h5 class="modal-title">Cập nhật Câu lạc bộ</h5>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <form action="AdminController" method="POST">
                    <input type="hidden" name="action" value="AdminUpdateClub"/>
                    <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}"/>
                    <div class="modal-body">
                        <div class="mb-3">
                            <label for="editClubId" class="form-label text-muted small">Mã CLB (Không thể sửa)</label>
                            <input type="text" class="form-control bg-secondary" id="editClubId" name="txtClubId" readonly>
                        </div>
                        <div class="mb-3">
                            <label for="editClubName" class="form-label text-muted small">Tên CLB</label>
                            <input type="text" class="form-control" id="editClubName" name="txtClubName" required>
                        </div>
                        <div class="mb-3">
                            <label for="editDescription" class="form-label text-muted small">Mô tả chi tiết</label>
                            <textarea class="form-control" id="editDescription" name="txtDescription" rows="3"></textarea>
                        </div>
                        <div class="mb-3">
                            <label for="editCategoryId" class="form-label text-muted small">Danh mục phân loại</label>
                            <select class="form-select" id="editCategoryId" name="txtCategoryId" required>
                                <c:forEach var="cat" items="${categoryList}">
                                    <option value="${cat.categoryId}">${cat.name}</option>
                                </c:forEach>
                            </select>
                        </div>
                        <div class="form-check form-switch mb-3">
                            <input class="form-check-input" type="checkbox" id="editStatus" name="txtStatus">
                            <label class="form-check-label text-muted small" for="editStatus">Trạng thái Hoạt động</label>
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
        function editClub(id, name, desc, catId, status) {
            document.getElementById('editClubId').value = id;
            document.getElementById('editClubName').value = name;
            document.getElementById('editDescription').value = desc;
            document.getElementById('editCategoryId').value = catId;
            document.getElementById('editStatus').checked = status;

            var editModal = new bootstrap.Modal(document.getElementById('editClubModal'));
            editModal.show();
        }
    </script>
</body>
</html>
