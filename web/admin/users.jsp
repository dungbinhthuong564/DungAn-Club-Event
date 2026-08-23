<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:if test="${empty sessionScope.loggedUser}">
    <c:redirect url="../login.jsp" />
</c:if>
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
    <!-- Top Header -->
    <jsp:include page="../includes/header.jsp" />

    <div class="layout-wrapper">
        <!-- Sidebar -->
        <jsp:include page="../includes/admin_sidebar.jsp">
            <jsp:param name="activePage" value="users" />
        </jsp:include>
        
        <!-- Main Content -->
        <div class="main-content">
                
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
                <form action="AdminController" method="POST" id="addUserForm">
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
                        <input type="checkbox" id="txtStatus" name="txtStatus" checked style="display: none;">
                    </div>
                    <div class="modal-footer border-secondary">
                        <button type="button" id="btnAddUserStatus" class="btn btn-outline-success me-auto">Trạng thái: Hoạt động</button>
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
                <form action="AdminController" method="POST" id="editUserForm">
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
                            <label for="editFullname" class="form-label text-muted small">Họ và tên (Không thể sửa)</label>
                            <input type="text" class="form-control bg-secondary" id="editFullname" name="txtFullname" readonly>
                        </div>
                        <div class="mb-3">
                            <label for="editEmail" class="form-label text-muted small">Email (Không thể sửa)</label>
                            <input type="email" class="form-control bg-secondary" id="editEmail" name="txtEmail" readonly>
                        </div>
                        <div class="mb-3">
                            <label for="editRole" class="form-label text-muted small">Vai trò / Quyền hạn</label>
                            <select class="form-select" id="editRole" name="txtRole" required>
                                <option value="User">Thành viên (User)</option>
                                <option value="Admin">Quản trị viên (Admin)</option>
                            </select>
                        </div>
                        <input type="checkbox" id="editStatus" name="txtStatus" style="display: none;">
                    </div>
                    <div class="modal-footer border-secondary">
                        <button type="button" id="btnEditUserStatus" class="btn btn-outline-danger me-auto">Khóa tài khoản</button>
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Hủy</button>
                        <button type="submit" class="btn btn-primary">Cập nhật</button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <!-- Bootstrap 5 Bundle JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

    <!-- Script điền thông tin và cập nhật trạng thái -->
    <script>
        // Toggle Status in Add Modal
        function updateAddUserStatusButton(status) {
            const btn = document.getElementById('btnAddUserStatus');
            if (status) {
                btn.innerText = 'Trạng thái: Hoạt động';
                btn.className = 'btn btn-outline-success me-auto';
            } else {
                btn.innerText = 'Trạng thái: Khóa';
                btn.className = 'btn btn-outline-danger me-auto';
            }
        }

        document.getElementById('btnAddUserStatus').addEventListener('click', function() {
            const checkbox = document.getElementById('txtStatus');
            checkbox.checked = !checkbox.checked;
            updateAddUserStatusButton(checkbox.checked);
        });

        // Toggle Status in Edit Modal
        function updateEditUserStatusButton(status) {
            const btn = document.getElementById('btnEditUserStatus');
            if (status) {
                btn.innerText = 'Khóa tài khoản';
                btn.className = 'btn btn-outline-danger me-auto';
            } else {
                btn.innerText = 'Mở khóa tài khoản';
                btn.className = 'btn btn-outline-success me-auto';
            }
        }

        document.getElementById('btnEditUserStatus').addEventListener('click', function() {
            const checkbox = document.getElementById('editStatus');
            checkbox.checked = !checkbox.checked;
            updateEditUserStatusButton(checkbox.checked);
        });

        // Initialize Add Status
        updateAddUserStatusButton(true);

        function editUser(id, username, fullname, email, role, status) {
            document.getElementById('editId').value = id;
            document.getElementById('editUsername').value = username;
            document.getElementById('editFullname').value = fullname;
            document.getElementById('editEmail').value = email;
            document.getElementById('editRole').value = role;
            
            // Status checkbox and button
            document.getElementById('editStatus').checked = status;
            updateEditUserStatusButton(status);

            var editModal = new bootstrap.Modal(document.getElementById('editUserModal'));
            editModal.show();
        }
    </script>
</body>
</html>


