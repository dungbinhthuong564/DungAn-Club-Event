<%@page pageEncoding="UTF-8"%>
<%@page import="model.UserDTO"%>
<%@page import="model.NotificationDAO"%>
<%
    UserDTO headerUser = (session != null) ? (UserDTO) session.getAttribute("loggedUser") : null;
    String headerUsername = (headerUser != null) ? headerUser.getFullname() : "Khách";
    int unreadNotificationsCount = 0;
    if (headerUser != null && "User".equalsIgnoreCase(headerUser.getRole())) {
        NotificationDAO notiDAO = new NotificationDAO();
        unreadNotificationsCount = notiDAO.getUnreadCount(headerUser.getId());
    }
%>
<header class="top-navbar">
    <div class="brand-section">
        <img src="${pageContext.request.contextPath}/assets/images/logo.jpg" alt="Logo" class="brand-logo-img" style="width: 36px; height: 36px; object-fit: cover; border-radius: 8px; border: 1.5px solid var(--border-color, #1f2937);">
        <h5 class="text-gradient mb-0" style="font-weight: 800; font-family: 'Plus Jakarta Sans', sans-serif; font-size: 1.4rem;">HoaMai Event & Club</h5>
    </div>
    
    <% if (headerUser != null) { %>
    <div class="search-section d-none d-lg-block" style="flex: 0 1 450px; margin: 0 2rem; position: relative;">
        <form action="<%= "Admin".equalsIgnoreCase(headerUser.getRole()) ? (request.getContextPath() + "/admin/AdminController") : (request.getContextPath() + "/user/UserController") %>" method="GET" class="position-relative m-0">
            <input type="hidden" name="action" value="<%= "Admin".equalsIgnoreCase(headerUser.getRole()) ? "AdminGlobalSearch" : "UserGlobalSearch" %>">
            <input type="text" id="global-search-input" name="query" class="form-control premium-search-input" placeholder="Tìm kiếm câu lạc bộ, sự kiện..." autocomplete="off" required value="<%= request.getAttribute("searchQuery") != null ? request.getAttribute("searchQuery") : "" %>">
            <button type="submit" class="position-absolute end-0 top-50 translate-middle-y btn border-0 text-muted" style="padding-right: 1.25rem; background: transparent; height: 100%;">
                <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" fill="currentColor" class="bi bi-search" viewBox="0 0 16 16">
                    <path d="M11.742 10.344a6.5 6.5 0 1 0-1.397 1.398h-.001q.044.06.098.115l3.85 3.85a1 1 0 0 0 1.415-1.414l-3.85-3.85a1 1 0 0 0-.115-.1zM12 6.5a5.5 5.5 0 1 1-11 0 5.5 5.5 0 0 1 11 0"/>
                </svg>
            </button>
        </form>
        <!-- Dropdown gợi ý Autocomplete -->
        <div id="search-autocomplete-dropdown" class="position-absolute start-0 end-0 mt-2 d-none" style="z-index: 1050; max-height: 350px; overflow-y: auto; background-color: #0b1329; border: 2px solid #1f2937; border-radius: 12px; box-shadow: 0 10px 30px rgba(0,0,0,0.6); padding: 0.5rem 0;">
        </div>
    </div>
    <% } %>
    
    <div class="user-profile-section">
        <button class="bell-icon-btn position-relative" aria-label="Thông báo" 
                onclick="window.location.href='<%= (headerUser != null && "User".equalsIgnoreCase(headerUser.getRole())) ? "UserController?action=UserListNotifications" : "#" %>'">
            <svg xmlns="http://www.w3.org/2000/svg" width="18" height="18" fill="currentColor" viewBox="0 0 16 16">
                <path d="M8 16a2 2 0 0 0 2-2H6a2 2 0 0 0 2 2m.995-14.901a1 1 0 1 0-1.99 0A5.002 5.002 0 0 0 3 6c0 1.098-.5 6-2 7h14c-1.5-1-2-5.902-2-7 0-2.42-1.72-4.44-4.005-4.901z"/>
            </svg>
            <% if (unreadNotificationsCount > 0) { %>
                <span class="position-absolute top-0 start-100 translate-middle badge rounded-pill bg-danger" 
                      style="font-size: 0.65rem; padding: 0.25em 0.5em; border: 2px solid var(--bg-secondary); z-index: 5;">
                    <%= unreadNotificationsCount %>
                </span>
            <% } %>
        </button>
        
        <div class="avatar-wrapper">
            <img src="${pageContext.request.contextPath}/assets/images/default_avatar.jpg" alt="Avatar" class="avatar-img" style="width: 28px; height: 28px; border-radius: 50%; object-fit: cover; border: 1.5px solid var(--theme-accent, #0ea5e9);">
            <span class="text-white d-none d-md-inline" style="font-family: 'Plus Jakarta Sans', sans-serif; font-size: 1.05rem; font-weight: 700;"><%= headerUsername %></span>
        </div>
    </div>
</header>

<!-- Script khởi tạo màu chủ đề ngay lập tức từ localStorage trước khi render trang -->
<script>
    (function() {
        let themeColor = localStorage.getItem('theme-color');
        if (!themeColor || !themeColor.startsWith('#') || themeColor.length !== 7) {
            themeColor = '#0ea5e9';
        }
        document.documentElement.style.setProperty('--theme-accent', themeColor);
        document.documentElement.style.setProperty('--theme-accent-gradient', `linear-gradient(135deg, ${themeColor} 0%, #6366f1 100%)`);
    })();
</script>

<!-- CSS cho thanh tìm kiếm cao cấp và gợi ý tự động -->
<style>
    .premium-search-input {
        height: 46px !important;
        font-size: 1rem !important;
        font-weight: 600 !important;
        border: 2px solid var(--border-color, #1f2937) !important;
        border-radius: 999px !important;
        background-color: var(--bg-primary, #030712) !important;
        color: var(--text-main, #f9fafb) !important;
        padding-left: 1.5rem !important;
        padding-right: 3rem !important;
        transition: all 0.25s ease !important;
    }
    .premium-search-input:focus {
        border-color: var(--theme-accent, #0ea5e9) !important;
        box-shadow: 0 0 0 4px rgba(14, 165, 233, 0.25) !important;
        background-color: var(--bg-secondary, #0b1329) !important;
    }
    .autocomplete-item {
        transition: background-color 0.2s;
        border-bottom: 1px solid rgba(255, 255, 255, 0.05);
    }
    .autocomplete-item:last-child {
        border-bottom: none;
    }
    .autocomplete-item:hover {
        background-color: rgba(255, 255, 255, 0.05) !important;
    }
</style>

<!-- Script Autocomplete Dropdown JS -->
<% if (headerUser != null) { %>
<script>
    document.addEventListener('DOMContentLoaded', () => {
        let debounceTimer;
        const searchInput = document.getElementById('global-search-input');
        const dropdown = document.getElementById('search-autocomplete-dropdown');
        const autocompleteAction = '<%= "Admin".equalsIgnoreCase(headerUser.getRole()) ? "AdminSearchAutocomplete" : "UserSearchAutocomplete" %>';
        const autocompleteUrl = '<%= "Admin".equalsIgnoreCase(headerUser.getRole()) ? (request.getContextPath() + "/admin/AdminController") : (request.getContextPath() + "/user/UserController") %>';

        if (searchInput && dropdown) {
            searchInput.addEventListener('input', function() {
                clearTimeout(debounceTimer);
                const query = this.value.trim();
                if (query.length < 2) {
                    dropdown.innerHTML = '';
                    dropdown.classList.add('d-none');
                    return;
                }

                debounceTimer = setTimeout(() => {
                    fetch(`\${autocompleteUrl}?action=\${autocompleteAction}&query=\${encodeURIComponent(query)}`)
                        .then(response => response.json())
                        .then(data => {
                            dropdown.innerHTML = '';
                            if (data.length === 0) {
                                dropdown.innerHTML = '<div class="px-4 py-3 text-muted text-center small italic">Không tìm thấy kết quả phù hợp</div>';
                                dropdown.classList.remove('d-none');
                                return;
                            }

                            data.forEach(item => {
                                const div = document.createElement('div');
                                div.className = 'autocomplete-item d-flex justify-content-between align-items-center px-4 py-3';
                                div.style.cursor = 'pointer';
                                
                                let badgeClass = 'bg-primary-subtle text-primary';
                                let typeName = 'CLB';
                                if (item.type === 'Event') {
                                    badgeClass = 'bg-success-subtle text-success';
                                    typeName = 'Sự kiện';
                                } else if (item.type === 'User') {
                                    badgeClass = 'bg-danger-subtle text-danger';
                                    typeName = 'Người dùng';
                                }

                                div.innerHTML = `
                                    <div class="text-truncate me-2" style="font-weight: 650; font-size: 0.95rem; color: #f9fafb;">\${item.title}</div>
                                    <span class="badge \${badgeClass} px-2 py-1" style="font-size: 0.75rem;">\${typeName}</span>
                                `;
                                div.addEventListener('click', () => {
                                    window.location.href = item.url;
                                });
                                dropdown.appendChild(div);
                            });
                            dropdown.classList.remove('d-none');
                        })
                        .catch(err => {
                            console.error('Lỗi gợi ý tìm kiếm:', err);
                        });
                }, 300);
            });

            // Đóng dropdown khi click bên ngoài
            document.addEventListener('click', function(e) {
                if (!searchInput.contains(e.target) && !dropdown.contains(e.target)) {
                    dropdown.classList.add('d-none');
                }
            });

            // Hiển thị lại dropdown khi focus vào ô tìm kiếm (nếu đã có kết quả gợi ý)
            searchInput.addEventListener('focus', function() {
                if (dropdown.children.length > 0) {
                    dropdown.classList.remove('d-none');
                }
            });
        }
    });
</script>
<% } %>


