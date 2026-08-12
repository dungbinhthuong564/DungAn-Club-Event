<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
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
    <title>Quản lý Người dùng</title>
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
                        <a class="nav-link active" href="AdminController?action=AdminListUsers">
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
                    <h1 class="h2 text-gradient">Quản lý Người dùng hệ thống</h1>
                    <button type="button" class="btn btn-primary btn-sm py-2 px-3" data-bs-toggle="modal" data-bs-target="#addUserModal">
                        Thêm người dùng mới
                    </button>
                </div>

                <!-- Bảng danh sách người dùng -->
                <div class="custom-card p-4 animate-fade-in">
                    <div class="table-responsive">
                        <table class="table table-custom align-middle mb-0">
                            <thead>
                                <tr>
                                    <th>Mã ID</th>
                                    <th>Tên đăng nhập</th>
                                    <th>Họ và tên</th>
                                    <th>Email</th>
                                    <th>Vai trò</th>
                                    <th>Trạng thái</th>
                                    <th class="text-end">Hành động</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:choose>
                                    <c:when test="${not empty userList}">
                                        <c:forEach var="u" items="${userList}">
                                            <tr>
                                                <td><code>${u.id}</code></td>
                                                <td><strong>${u.username}</strong></td>
                                                <td>${u.fullname}</td>
                                                <td class="text-muted small">${u.email}</td>
                                                <td>
                                                    <c:choose>
                                                        <c:when test="${u.role == 'Admin'}">
                                                            <span class="badge bg-danger">Quản trị viên</span>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <span class="badge bg-primary">Thành viên</span>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </td>
                                                <td>
                                                    <c:choose>
                                                        <c:when test="${u.status}">
                                                            <span class="badge-status badge-approved">Hoạt động</span>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <span class="badge-status badge-rejected">Đã khóa</span>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </td>
                                                <td class="text-end">
                                                    <button type="button" class="btn btn-secondary btn-sm me-2" 
                                                            onclick="editUser('${u.id}', '${u.username}', '${u.fullname}', '${u.email}', '${u.role}', ${u.status})">
                                                        Sửa
                                                    </button>
                                                    <c:choose>
                                                        <c:when test="${sessionScope.loggedUser.id != u.id}">
                                                            <a href="AdminController?action=AdminDeleteUser&userId=${u.id}&csrfToken=${sessionScope.csrfToken}" 
                                                               onclick="return confirm('Bạn có chắc chắn muốn xóa tài khoản này?');" 
                                                               class="btn btn-danger btn-sm">
                                                                Xóa
                                                            </a>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <span class="text-muted small">Đang đăng nhập</span>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </td>
                                            </tr>
                                        </c:forEach>
                                    </c:when>
                                    <c:otherwise>
                                        <tr>
                                            <td colspan="7" class="text-center text-muted py-4">Chưa có người dùng nào.</td>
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

    <!-- Modal Thêm Người dùng -->
    <div class="modal fade" id="addUserModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content border-secondary" style="background-color: var(--bg-secondary); color: var(--text-main);">
                <div class="modal-header border-secondary">
                    <h5 class="modal-title">Thêm Người dùng mới</h5>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <form action="AdminController" method="POST">
                    <input type="hidden" name="action" value="AdminAddUser"/>
                    <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}"/>
                    <div class="modal-body">
                        <div class="mb-3">
                            <label for="txtId" class="form-label text-muted small">Mã ID / MSSV</label>
                            <input type="text" class="form-control" id="txtId" name="txtId" placeholder="Ví dụ: US004" required>
                        </div>
                        <div class="mb-3">
                            <label for="txtUsername" class="form-label text-muted small">Tên đăng nhập</label>
                            <input type="text" class="form-control" id="txtUsername" name="txtUsername" placeholder="Nhập username" required>
                        </div>
                        <div class="mb-3">
                            <label for="txtPassword" class="form-label text-muted small">Mật khẩu</label>
                            <input type="password" class="form-control" id="txtPassword" name="txtPassword" placeholder="Nhập mật khẩu" required>
                        </div>
                        <div class="mb-3">
                            <label for="txtFullname" class="form-label text-muted small">Họ và tên</label>
                            <input type="text" class="form-control" id="txtFullname" name="txtFullname" placeholder="Nhập họ tên đầy đủ" required>
                        </div>
                        <div class="mb-3">
                            <label for="txtEmail" class="form-label text-muted small">Email</label>
                            <input type="email" class="form-control" id="txtEmail" name="txtEmail" placeholder="username@fpt.edu.vn" required>
                        </div>
                        <div class="mb-3">
                            <label for="txtRole" class="form-label text-muted small">Vai trò / Quyền hạn</label>
                            <select class="form-select" id="txtRole" name="txtRole" required>
                                <option value="User">Thành viên (User)</option>
                                <option value="Admin">Quản trị viên (Admin)</option>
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

    <!-- Modal Sửa Người dùng -->
    <div class="modal fade" id="editUserModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content border-secondary" style="background-color: var(--bg-secondary); color: var(--text-main);">
                <div class="modal-header border-secondary">
                    <h5 class="modal-title">Cập nhật Người dùng</h5>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <form action="AdminController" method="POST">
                    <input type="hidden" name="action" value="AdminUpdateUser"/>
                    <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}"/>
                    <div class="modal-body">
                        <div class="mb-3">
                            <label for="editId" class="form-label text-muted small">Mã ID (Không thể sửa)</label>
                            <input type="text" class="form-control bg-secondary" id="editId" name="txtId" readonly>
                        </div>
                        <div class="mb-3">
                            <label for="editUsername" class="form-label text-muted small">Tên đăng nhập (Không thể sửa)</label>
                            <input type="text" class="form-control bg-secondary" id="editUsername" name="txtUsername" readonly>
                        </div>
                        <div class="mb-3">
                            <label for="editPassword" class="form-label text-muted small">Mật khẩu mới (Để trống nếu giữ nguyên)</label>
                            <input type="password" class="form-control" id="editPassword" name="txtPassword" placeholder="Thay đổi mật khẩu">
                        </div>
                        <div class="mb-3">
                            <label for="editFullname" class="form-label text-muted small">Họ và tên</label>
                            <input type="text" class="form-control" id="editFullname" name="txtFullname" required>
                        </div>
                        <div class="mb-3">
                            <label for="editEmail" class="form-label text-muted small">Email</label>
                            <input type="email" class="form-control" id="editEmail" name="txtEmail" required>
                        </div>
                        <div class="mb-3">
                            <label for="editRole" class="form-label text-muted small">Vai trò / Quyền hạn</label>
                            <select class="form-select" id="editRole" name="txtRole" required>
                                <option value="User">Thành viên (User)</option>
                                <option value="Admin">Quản trị viên (Admin)</option>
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
        function editUser(id, username, fullname, email, role, status) {
            document.getElementById('editId').value = id;
            document.getElementById('editUsername').value = username;
            document.getElementById('editPassword').value = ""; // Luôn xóa trắng mật khẩu khi mở modal sửa
            document.getElementById('editFullname').value = fullname;
            document.getElementById('editEmail').value = email;
            document.getElementById('editRole').value = role;
            document.getElementById('editStatus').checked = status;

            var editModal = new bootstrap.Modal(document.getElementById('editUserModal'));
            editModal.show();
        }
    </script>
</body>
</html>
