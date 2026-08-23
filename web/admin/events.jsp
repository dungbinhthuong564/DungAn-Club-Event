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
    <title>Quản lý Sự kiện</title>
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
            <jsp:param name="activePage" value="events" />
        </jsp:include>
        
        <!-- Main Content -->
        <div class="main-content">
                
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
                                    <th>Tham gia / Tối đa</th>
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
                                                    <span class="badge bg-secondary">${event.joinedCount} / ${event.maxParticipants}</span>
                                                </td>
                                                <td>
                                                    <c:choose>
                                                        <c:when test="${event.realTimeStatus == 'Đã hủy'}">
                                                            <span class="badge-status badge-rejected">Đã hủy</span>
                                                        </c:when>
                                                        <c:when test="${event.realTimeStatus == 'Đã diễn ra'}">
                                                            <span class="badge-status bg-secondary text-white" style="padding: 6px 12px; border-radius: 20px;">Đã diễn ra</span>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <span class="badge-status badge-approved">Sắp diễn ra</span>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </td>
                                                <td class="text-end">
                                                    <fmt:formatDate value="${event.eventDate}" pattern="yyyy-MM-dd HH:mm:ss" var="formattedEventDate"/>
                                                    <button type="button" class="btn btn-secondary btn-sm me-2" 
                                                            onclick="editEvent('${event.eventId}', '${event.clubId}', '${event.title}', '${event.description}', '${event.location}', '${formattedEventDate}', ${event.status}, ${event.maxParticipants})">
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
                <form action="AdminController" method="POST" id="addEventForm">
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
                             <label for="txtEventDateVisible" class="form-label text-muted small">Thời gian diễn ra (ngày/tháng/năm giờ:phút)</label>
                             <input type="text" class="form-control" id="txtEventDateVisible" placeholder="Ví dụ: 10/05/2026 18:30" required>
                             <input type="hidden" id="txtEventDate" name="txtEventDate">
                             <div class="invalid-feedback text-danger small mt-1" id="txtEventDateError" style="display: none;">Thời gian không hợp lệ. Vui lòng nhập đúng định dạng ngày/tháng/năm giờ:phút (Ví dụ: 10/05/2026 18:30).</div>
                         </div>
                         <div class="mb-3">
                             <label for="txtMaxParticipants" class="form-label text-muted small">Số lượng yêu cầu (Tối đa)</label>
                             <input type="number" class="form-control" id="txtMaxParticipants" name="txtMaxParticipants" placeholder="Ví dụ: 50" min="1" required>
                         </div>
                         <input type="checkbox" id="txtStatus" name="txtStatus" checked style="display: none;">
                    </div>
                    <div class="modal-footer border-secondary">
                        <button type="button" id="btnAddEventStatus" class="btn btn-outline-success me-auto">Trạng thái: Kích hoạt</button>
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
                <form action="AdminController" method="POST" id="editEventForm">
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
                             <label for="editEventDateVisible" class="form-label text-muted small">Thời gian diễn ra (ngày/tháng/năm giờ:phút)</label>
                             <input type="text" class="form-control" id="editEventDateVisible" placeholder="Ví dụ: 10/05/2026 18:30" required>
                             <input type="hidden" id="editEventDate" name="txtEventDate">
                             <div class="invalid-feedback text-danger small mt-1" id="editEventDateError" style="display: none;">Thời gian không hợp lệ. Vui lòng nhập đúng định dạng ngày/tháng/năm giờ:phút (Ví dụ: 10/05/2026 18:30).</div>
                         </div>
                         <div class="mb-3">
                             <label for="editMaxParticipants" class="form-label text-muted small">Số lượng yêu cầu (Tối đa)</label>
                             <input type="number" class="form-control" id="editMaxParticipants" name="txtMaxParticipants" min="1" required>
                         </div>
                         <input type="checkbox" id="editStatus" name="txtStatus" style="display: none;">
                    </div>
                    <div class="modal-footer border-secondary">
                        <button type="button" id="btnEditEventStatus" class="btn btn-outline-danger me-auto">Hủy sự kiện</button>
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Hủy</button>
                        <button type="submit" class="btn btn-primary">Cập nhật</button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <!-- Bootstrap 5 Bundle JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

    <!-- Script định dạng, kiểm tra nhập liệu ngày giờ và cập nhật trạng thái -->
    <script>
        function formatDatetimeLocal(dateTimeStr) {
            if (!dateTimeStr) return '';
            var parts = dateTimeStr.split(/[- :]/);
            if (parts.length >= 5) {
                return parts[0] + '-' + parts[1] + '-' + parts[2] + 'T' + parts[3] + ':' + parts[4];
            }
            return '';
        }

        function formatDatetimeVisible(dateTimeStr) {
            if (!dateTimeStr) return '';
            var parts = dateTimeStr.split(/[- :]/);
            if (parts.length >= 5) {
                return parts[2] + '/' + parts[1] + '/' + parts[0] + ' ' + parts[3] + ':' + parts[4];
            }
            return '';
        }

        function parseDateTime(str) {
            const parts = str.match(/^(\d{2})\/(\d{2})\/(\d{4}) (\d{2}):(\d{2})$/);
            if (!parts) return null;
            const day = parseInt(parts[1], 10);
            const month = parseInt(parts[2], 10) - 1;
            const year = parseInt(parts[3], 10);
            const hour = parseInt(parts[4], 10);
            const minute = parseInt(parts[5], 10);
            const date = new Date(year, month, day, hour, minute);
            if (date.getFullYear() === year && 
                date.getMonth() === month && 
                date.getDate() === day &&
                date.getHours() === hour &&
                date.getMinutes() === minute) {
                return date;
            }
            return null;
        }

        function formatToBackend(date) {
            const yyyy = date.getFullYear();
            const mm = String(date.getMonth() + 1).padStart(2, '0');
            const dd = String(date.getDate()).padStart(2, '0');
            const hh = String(date.getHours()).padStart(2, '0');
            const min = String(date.getMinutes()).padStart(2, '0');
            return yyyy + '-' + mm + '-' + dd + 'T' + hh + ':' + min;
        }

        function applyDateTimeMask(inputElement) {
            let lastValue = '';
            inputElement.addEventListener('input', function() {
                let value = this.value;
                if (value.length < lastValue.length) {
                    lastValue = value;
                    return;
                }
                let clean = value.replace(/\D/g, '');
                let formatted = '';
                if (clean.length > 0) {
                    formatted += clean.substring(0, 2);
                    if (clean.length > 2) {
                        formatted += '/' + clean.substring(2, 4);
                        if (clean.length > 4) {
                            formatted += '/' + clean.substring(4, 8);
                            if (clean.length > 8) {
                                formatted += ' ' + clean.substring(8, 10);
                                if (clean.length > 10) {
                                    formatted += ':' + clean.substring(10, 12);
                                } else if (clean.length === 10) {
                                    formatted += ':';
                                }
                            } else if (clean.length === 8) {
                                formatted += ' ';
                            }
                        } else if (clean.length === 4) {
                            formatted += '/';
                        }
                    } else if (clean.length === 2) {
                        formatted += '/';
                    }
                }
                this.value = formatted;
                lastValue = formatted;
            });
        }

        // Apply masks
        applyDateTimeMask(document.getElementById('txtEventDateVisible'));
        applyDateTimeMask(document.getElementById('editEventDateVisible'));

        // Toggle Status in Add Modal
        function updateAddEventStatusButton(status) {
            const btn = document.getElementById('btnAddEventStatus');
            if (status) {
                btn.innerText = 'Trạng thái: Sắp diễn ra';
                btn.className = 'btn btn-outline-success me-auto';
            } else {
                btn.innerText = 'Trạng thái: Đã hủy';
                btn.className = 'btn btn-outline-danger me-auto';
            }
        }

        document.getElementById('btnAddEventStatus').addEventListener('click', function() {
            const checkbox = document.getElementById('txtStatus');
            checkbox.checked = !checkbox.checked;
            updateAddEventStatusButton(checkbox.checked);
        });

        // Toggle Status in Edit Modal
        function updateEditEventStatusButton(status) {
            const btn = document.getElementById('btnEditEventStatus');
            if (status) {
                btn.innerText = 'Hủy sự kiện';
                btn.className = 'btn btn-outline-danger me-auto';
            } else {
                btn.innerText = 'Khôi phục sự kiện';
                btn.className = 'btn btn-outline-success me-auto';
            }
        }

        document.getElementById('btnEditEventStatus').addEventListener('click', function() {
            const checkbox = document.getElementById('editStatus');
            checkbox.checked = !checkbox.checked;
            updateEditEventStatusButton(checkbox.checked);
        });

        // Initialize Add Status
        updateAddEventStatusButton(true);

        // Edit Event Modal open
        function editEvent(id, clubId, title, desc, loc, dateStr, status, maxParticipants) {
            document.getElementById('editEventId').value = id;
            document.getElementById('editClubId').value = clubId;
            document.getElementById('editTitle').value = title;
            document.getElementById('editDescription').value = desc;
            document.getElementById('editLocation').value = loc;
            
            // Format dates
            document.getElementById('editEventDateVisible').value = formatDatetimeVisible(dateStr);
            document.getElementById('editEventDate').value = formatDatetimeLocal(dateStr);
            
            // Status checkbox and button
            document.getElementById('editStatus').checked = status;
            updateEditEventStatusButton(status);
            
            document.getElementById('editMaxParticipants').value = maxParticipants;

            var editModal = new bootstrap.Modal(document.getElementById('editEventModal'));
            editModal.show();
        }

        // Form validation on submit
        document.getElementById('addEventForm').addEventListener('submit', function(e) {
            const visibleInput = document.getElementById('txtEventDateVisible');
            const hiddenInput = document.getElementById('txtEventDate');
            const errorDiv = document.getElementById('txtEventDateError');
            
            const parsedDate = parseDateTime(visibleInput.value);
            if (!parsedDate) {
                e.preventDefault();
                visibleInput.classList.add('is-invalid');
                errorDiv.style.display = 'block';
                visibleInput.focus();
            } else {
                visibleInput.classList.remove('is-invalid');
                errorDiv.style.display = 'none';
                hiddenInput.value = formatToBackend(parsedDate);
            }
        });

        document.getElementById('editEventForm').addEventListener('submit', function(e) {
            const visibleInput = document.getElementById('editEventDateVisible');
            const hiddenInput = document.getElementById('editEventDate');
            const errorDiv = document.getElementById('editEventDateError');
            
            const parsedDate = parseDateTime(visibleInput.value);
            if (!parsedDate) {
                e.preventDefault();
                visibleInput.classList.add('is-invalid');
                errorDiv.style.display = 'block';
                visibleInput.focus();
            } else {
                visibleInput.classList.remove('is-invalid');
                errorDiv.style.display = 'none';
                hiddenInput.value = formatToBackend(parsedDate);
            }
        });
    </script>
</body>
</html>


