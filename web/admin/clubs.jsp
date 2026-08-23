<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<c:if test="${empty sessionScope.loggedUser}">
    <c:redirect url="../login.jsp" />
</c:if>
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
    <!-- Top Header -->
    <jsp:include page="../includes/header.jsp" />

    <div class="layout-wrapper">
        <!-- Sidebar -->
        <jsp:include page="../includes/admin_sidebar.jsp">
            <jsp:param name="activePage" value="clubs" />
        </jsp:include>
        
        <!-- Main Content -->
        <div class="main-content">
                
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
                <form action="AdminController" method="POST" id="addClubForm">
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
                         <input type="checkbox" id="txtStatus" name="txtStatus" checked style="display: none;">
                    </div>
                    <div class="modal-footer border-secondary">
                        <button type="button" id="btnAddClubStatus" class="btn btn-outline-success me-auto">Trạng thái: Hoạt động</button>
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
                <form action="AdminController" method="POST" id="editClubForm">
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
                         <input type="checkbox" id="editStatus" name="txtStatus" style="display: none;">
                    </div>
                    <div class="modal-footer border-secondary">
                        <button type="button" id="btnEditClubStatus" class="btn btn-outline-danger me-auto">Ngừng hoạt động</button>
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
        function updateAddClubStatusButton(status) {
            const btn = document.getElementById('btnAddClubStatus');
            if (status) {
                btn.innerText = 'Trạng thái: Hoạt động';
                btn.className = 'btn btn-outline-success me-auto';
            } else {
                btn.innerText = 'Trạng thái: Ngừng hoạt động';
                btn.className = 'btn btn-outline-danger me-auto';
            }
        }

        document.getElementById('btnAddClubStatus').addEventListener('click', function() {
            const checkbox = document.getElementById('txtStatus');
            checkbox.checked = !checkbox.checked;
            updateAddClubStatusButton(checkbox.checked);
        });

        // Toggle Status in Edit Modal
        function updateEditClubStatusButton(status) {
            const btn = document.getElementById('btnEditClubStatus');
            if (status) {
                btn.innerText = 'Ngừng hoạt động';
                btn.className = 'btn btn-outline-danger me-auto';
            } else {
                btn.innerText = 'Kích hoạt hoạt động';
                btn.className = 'btn btn-outline-success me-auto';
            }
        }

        document.getElementById('btnEditClubStatus').addEventListener('click', function() {
            const checkbox = document.getElementById('editStatus');
            checkbox.checked = !checkbox.checked;
            updateEditClubStatusButton(checkbox.checked);
        });

        // Initialize Add Status
        updateAddClubStatusButton(true);

        function editClub(id, name, desc, catId, status) {
            document.getElementById('editClubId').value = id;
            document.getElementById('editClubName').value = name;
            document.getElementById('editDescription').value = desc;
            document.getElementById('editCategoryId').value = catId;
            
            // Status checkbox and button
            document.getElementById('editStatus').checked = status;
            updateEditClubStatusButton(status);

            var editModal = new bootstrap.Modal(document.getElementById('editClubModal'));
            editModal.show();
        }
    </script>
</body>
</html>


