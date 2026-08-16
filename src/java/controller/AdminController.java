package controller;

import java.io.IOException;
import java.sql.Timestamp;
import java.util.ArrayList;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import model.AnnouncementDAO;
import model.AnnouncementDTO;
import model.CategoryDAO;
import model.CategoryDTO;
import model.ClubDAO;
import model.ClubDTO;
import model.EventDAO;
import model.EventDTO;
import model.RegistrationDAO;
import model.RegistrationDTO;
import model.UserDAO;
import model.UserDTO;
import model.NotificationDAO;
import model.NotificationDTO;
import model.ClubMemberDAO;
import model.ClubMemberDTO;

public class AdminController extends HttpServlet {

    private ClubDAO clubDAO;
    private EventDAO eventDAO;
    private CategoryDAO categoryDAO;
    private AnnouncementDAO announcementDAO;
    private RegistrationDAO registrationDAO;
    private UserDAO userDAO;
    private NotificationDAO notificationDAO;
    private ClubMemberDAO clubMemberDAO;

    @Override
    public void init() throws ServletException {
        clubDAO = new ClubDAO();
        eventDAO = new EventDAO();
        categoryDAO = new CategoryDAO();
        announcementDAO = new AnnouncementDAO();
        registrationDAO = new RegistrationDAO();
        userDAO = new UserDAO();
        notificationDAO = new NotificationDAO();
        clubMemberDAO = new ClubMemberDAO();
    }

    private boolean isCsrfValid(HttpServletRequest request) {
        String sessionToken = (String) request.getSession().getAttribute("csrfToken");
        String requestToken = request.getParameter("csrfToken");
        return sessionToken != null && sessionToken.equals(requestToken);
    }

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String action = request.getParameter("action");
        String url = "dashboard.jsp";

        if (action == null || "AdminDashboard".equalsIgnoreCase(action)) {
            // Tải dữ liệu thống kê cho Dashboard
            ArrayList<ClubDTO> clubs = clubDAO.listAll();
            ArrayList<EventDTO> events = eventDAO.listAll();
            ArrayList<UserDTO> users = userDAO.listAll();
            ArrayList<RegistrationDTO> regs = registrationDAO.listAll();

            int pendingRegs = 0;
            for (RegistrationDTO r : regs) {
                if ("Pending".equalsIgnoreCase(r.getStatus())) {
                    pendingRegs++;
                }
            }

            request.setAttribute("totalClubs", clubs.size());
            request.setAttribute("totalEvents", events.size());
            request.setAttribute("totalUsers", users.size());
            request.setAttribute("pendingRegistrations", pendingRegs);
            url = "dashboard.jsp";
            
        } else if ("AdminListClubs".equalsIgnoreCase(action)) {
            request.setAttribute("clubList", clubDAO.listAll());
            request.setAttribute("categoryList", categoryDAO.listAll());
            url = "clubs.jsp";
            
        } else if ("AdminAddClub".equalsIgnoreCase(action)) {
            if (!isCsrfValid(request)) {
                response.sendError(HttpServletResponse.SC_FORBIDDEN, "Invalid CSRF Token");
                return;
            }
            String clubId = request.getParameter("txtClubId").trim();
            String clubName = request.getParameter("txtClubName").trim();
            String description = request.getParameter("txtDescription").trim();
            String categoryId = request.getParameter("txtCategoryId");
            boolean status = request.getParameter("txtStatus") != null;

            ClubDTO club = new ClubDTO(clubId, clubName, description, categoryId, null, status);
            clubDAO.add(club);
            response.sendRedirect("AdminController?action=AdminListClubs");
            return;
            
        } else if ("AdminUpdateClub".equalsIgnoreCase(action)) {
            if (!isCsrfValid(request)) {
                response.sendError(HttpServletResponse.SC_FORBIDDEN, "Invalid CSRF Token");
                return;
            }
            String clubId = request.getParameter("txtClubId").trim();
            String clubName = request.getParameter("txtClubName").trim();
            String description = request.getParameter("txtDescription").trim();
            String categoryId = request.getParameter("txtCategoryId");
            boolean status = request.getParameter("txtStatus") != null;

            ClubDTO club = new ClubDTO(clubId, clubName, description, categoryId, null, status);
            clubDAO.update(club);
            response.sendRedirect("AdminController?action=AdminListClubs");
            return;
            
        } else if ("AdminDeleteClub".equalsIgnoreCase(action)) {
            if (!isCsrfValid(request)) {
                response.sendError(HttpServletResponse.SC_FORBIDDEN, "Invalid CSRF Token");
                return;
            }
            String clubId = request.getParameter("clubId");
            ClubDTO club = new ClubDTO();
            club.setClubId(clubId);
            clubDAO.remove(club);
            response.sendRedirect("AdminController?action=AdminListClubs");
            return;

        } else if ("AdminListEvents".equalsIgnoreCase(action)) {
            request.setAttribute("eventList", eventDAO.listAll());
            request.setAttribute("clubList", clubDAO.listAll());
            url = "events.jsp";
            
        } else if ("AdminAddEvent".equalsIgnoreCase(action)) {
            if (!isCsrfValid(request)) {
                response.sendError(HttpServletResponse.SC_FORBIDDEN, "Invalid CSRF Token");
                return;
            }
            String eventId = request.getParameter("txtEventId").trim();
            String clubId = request.getParameter("txtClubId");
            String title = request.getParameter("txtTitle").trim();
            String description = request.getParameter("txtDescription").trim();
            String location = request.getParameter("txtLocation").trim();
            String dateStr = request.getParameter("txtEventDate"); // Dạng yyyy-MM-ddThh:mm
            boolean status = request.getParameter("txtStatus") != null;
            int maxParticipants = 0;
            try {
                maxParticipants = Integer.parseInt(request.getParameter("txtMaxParticipants"));
            } catch (Exception e) {}

            Timestamp eventDate = null;
            if (dateStr != null && !dateStr.isEmpty()) {
                // Chuyển đổi định dạng datetime-local của html5
                dateStr = dateStr.replace("T", " ") + ":00";
                eventDate = Timestamp.valueOf(dateStr);
            }

            EventDTO event = new EventDTO(eventId, clubId, title, description, location, eventDate, status, maxParticipants);
            boolean success = eventDAO.add(event);
            if (success) {
                ArrayList<UserDTO> allUsers = userDAO.listAll();
                for (UserDTO u : allUsers) {
                    if ("User".equalsIgnoreCase(u.getRole())) {
                        notificationDAO.add(new NotificationDTO(
                            u.getId(),
                            "Sự kiện mới: " + title,
                            "Một sự kiện mới '" + title + "' vừa được tạo tại địa điểm: " + location + ". Hãy đăng ký tham gia ngay!"
                        ));
                    }
                }
            }
            response.sendRedirect("AdminController?action=AdminListEvents");
            return;
            
        } else if ("AdminUpdateEvent".equalsIgnoreCase(action)) {
            if (!isCsrfValid(request)) {
                response.sendError(HttpServletResponse.SC_FORBIDDEN, "Invalid CSRF Token");
                return;
            }
            String eventId = request.getParameter("txtEventId").trim();
            String clubId = request.getParameter("txtClubId");
            String title = request.getParameter("txtTitle").trim();
            String description = request.getParameter("txtDescription").trim();
            String location = request.getParameter("txtLocation").trim();
            String dateStr = request.getParameter("txtEventDate");
            boolean status = request.getParameter("txtStatus") != null;
            int maxParticipants = 0;
            try {
                maxParticipants = Integer.parseInt(request.getParameter("txtMaxParticipants"));
            } catch (Exception e) {}

            Timestamp eventDate = null;
            if (dateStr != null && !dateStr.isEmpty()) {
                if (dateStr.contains("T")) {
                    dateStr = dateStr.replace("T", " ") + ":00";
                }
                eventDate = Timestamp.valueOf(dateStr);
            }

            EventDTO event = new EventDTO(eventId, clubId, title, description, location, eventDate, status, maxParticipants);
            boolean success = eventDAO.update(event);
            if (success) {
                ArrayList<RegistrationDTO> allRegs = registrationDAO.listAll();
                for (RegistrationDTO r : allRegs) {
                    if (eventId.equals(r.getEventId())) {
                        notificationDAO.add(new NotificationDTO(
                            r.getUserId(),
                            "Cập nhật Sự kiện: " + title,
                            "Sự kiện '" + title + "' mà bạn đăng ký tham gia đã có thay đổi thông tin mới. Vui lòng kiểm tra lại!"
                        ));
                    }
                }
            }
            response.sendRedirect("AdminController?action=AdminListEvents");
            return;
            
        } else if ("AdminDeleteEvent".equalsIgnoreCase(action)) {
            if (!isCsrfValid(request)) {
                response.sendError(HttpServletResponse.SC_FORBIDDEN, "Invalid CSRF Token");
                return;
            }
            String eventId = request.getParameter("eventId");
            EventDTO event = new EventDTO();
            event.setEventId(eventId);
            eventDAO.remove(event);
            response.sendRedirect("AdminController?action=AdminListEvents");
            return;

        } else if ("AdminListCategories".equalsIgnoreCase(action)) {
            request.setAttribute("categoryList", categoryDAO.listAll());
            url = "categories.jsp";
            
        } else if ("AdminAddCategory".equalsIgnoreCase(action)) {
            if (!isCsrfValid(request)) {
                response.sendError(HttpServletResponse.SC_FORBIDDEN, "Invalid CSRF Token");
                return;
            }
            String categoryId = request.getParameter("txtCategoryId").trim();
            String name = request.getParameter("txtName").trim();
            CategoryDTO category = new CategoryDTO(categoryId, name);
            categoryDAO.add(category);
            response.sendRedirect("AdminController?action=AdminListCategories");
            return;
            
        } else if ("AdminUpdateCategory".equalsIgnoreCase(action)) {
            if (!isCsrfValid(request)) {
                response.sendError(HttpServletResponse.SC_FORBIDDEN, "Invalid CSRF Token");
                return;
            }
            String categoryId = request.getParameter("txtCategoryId").trim();
            String name = request.getParameter("txtName").trim();
            CategoryDTO category = new CategoryDTO(categoryId, name);
            categoryDAO.update(category);
            response.sendRedirect("AdminController?action=AdminListCategories");
            return;
            
        } else if ("AdminDeleteCategory".equalsIgnoreCase(action)) {
            if (!isCsrfValid(request)) {
                response.sendError(HttpServletResponse.SC_FORBIDDEN, "Invalid CSRF Token");
                return;
            }
            String categoryId = request.getParameter("categoryId");
            CategoryDTO category = new CategoryDTO();
            category.setCategoryId(categoryId);
            categoryDAO.remove(category);
            response.sendRedirect("AdminController?action=AdminListCategories");
            return;

        } else if ("AdminListAnnouncements".equalsIgnoreCase(action)) {
            request.setAttribute("announcementList", announcementDAO.listAll());
            request.setAttribute("clubList", clubDAO.listAll());
            url = "announcements.jsp";
            
        } else if ("AdminAddAnnouncement".equalsIgnoreCase(action)) {
            if (!isCsrfValid(request)) {
                response.sendError(HttpServletResponse.SC_FORBIDDEN, "Invalid CSRF Token");
                return;
            }
            String announcementId = request.getParameter("txtAnnouncementId").trim();
            String clubId = request.getParameter("txtClubId");
            String title = request.getParameter("txtTitle").trim();
            String content = request.getParameter("txtContent").trim();

            AnnouncementDTO ann = new AnnouncementDTO(announcementId, clubId, title, content, null);
            announcementDAO.add(ann);
            response.sendRedirect("AdminController?action=AdminListAnnouncements");
            return;
            
        } else if ("AdminUpdateAnnouncement".equalsIgnoreCase(action)) {
            if (!isCsrfValid(request)) {
                response.sendError(HttpServletResponse.SC_FORBIDDEN, "Invalid CSRF Token");
                return;
            }
            String announcementId = request.getParameter("txtAnnouncementId").trim();
            String clubId = request.getParameter("txtClubId");
            String title = request.getParameter("txtTitle").trim();
            String content = request.getParameter("txtContent").trim();

            AnnouncementDTO ann = new AnnouncementDTO(announcementId, clubId, title, content, null);
            announcementDAO.update(ann);
            response.sendRedirect("AdminController?action=AdminListAnnouncements");
            return;
            
        } else if ("AdminDeleteAnnouncement".equalsIgnoreCase(action)) {
            if (!isCsrfValid(request)) {
                response.sendError(HttpServletResponse.SC_FORBIDDEN, "Invalid CSRF Token");
                return;
            }
            String announcementId = request.getParameter("announcementId");
            AnnouncementDTO ann = new AnnouncementDTO();
            ann.setAnnouncementId(announcementId);
            announcementDAO.remove(ann);
            response.sendRedirect("AdminController?action=AdminListAnnouncements");
            return;

        } else if ("AdminListRegistrations".equalsIgnoreCase(action)) {
            request.setAttribute("registrationList", registrationDAO.listAll());
            request.setAttribute("clubMemberList", clubMemberDAO.listAll());
            url = "registrations.jsp";
            
        } else if ("AdminApproveRegistration".equalsIgnoreCase(action)) {
            int registrationId = Integer.parseInt(request.getParameter("registrationId"));
            RegistrationDTO reg = registrationDAO.searchByID(registrationId);
            if (reg != null) {
                HttpSession session = request.getSession();
                EventDTO ev = eventDAO.searchByID(reg.getEventId());
                if (ev == null) {
                    session.setAttribute("errorMessage", "Sự kiện không tồn tại!");
                } else if (!ev.isStatus()) {
                    session.setAttribute("errorMessage", "Sự kiện đã bị hủy, không thể phê duyệt!");
                } else if ("Đã diễn ra".equals(ev.getRealTimeStatus())) {
                    session.setAttribute("errorMessage", "Sự kiện đã diễn ra, không thể phê duyệt!");
                } else if (ev.getMaxParticipants() > 0 && ev.getJoinedCount() >= ev.getMaxParticipants()) {
                    session.setAttribute("errorMessage", "Sự kiện đã đạt số lượng người tham gia tối đa!");
                } else {
                    reg.setStatus("Approved");
                    boolean success = registrationDAO.update(reg);
                    if (success) {
                        session.setAttribute("successMessage", "Phê duyệt đăng ký tham gia sự kiện thành công!");
                        String evTitle = ev.getTitle();
                        notificationDAO.add(new NotificationDTO(
                            reg.getUserId(),
                            "Đăng ký Sự kiện được Phê duyệt",
                            "Yêu cầu tham gia sự kiện '" + evTitle + "' của bạn đã được ban tổ chức PHÊ DUYỆT thành công!"
                        ));
                    } else {
                        session.setAttribute("errorMessage", "Phê duyệt thất bại do lỗi hệ thống.");
                    }
                }
            }
            response.sendRedirect("AdminController?action=AdminListRegistrations");
            return;
            
        } else if ("AdminRejectRegistration".equalsIgnoreCase(action)) {
            int registrationId = Integer.parseInt(request.getParameter("registrationId"));
            RegistrationDTO reg = registrationDAO.searchByID(registrationId);
            if (reg != null) {
                reg.setStatus("Rejected");
                boolean success = registrationDAO.update(reg);
                if (success) {
                    EventDTO ev = eventDAO.searchByID(reg.getEventId());
                    String evTitle = (ev != null) ? ev.getTitle() : "sự kiện";
                    notificationDAO.add(new NotificationDTO(
                        reg.getUserId(),
                        "Đăng ký Sự kiện bị Từ chối",
                        "Rất tiếc, yêu cầu tham gia sự kiện '" + evTitle + "' của bạn đã bị ban tổ chức TỪ CHỐI."
                    ));
                }
            }
            response.sendRedirect("AdminController?action=AdminListRegistrations");
            return;

        } else if ("AdminApproveClubMember".equalsIgnoreCase(action)) {
            int memberId = Integer.parseInt(request.getParameter("memberId"));
            ClubMemberDTO cm = clubMemberDAO.searchByID(memberId);
            if (cm != null) {
                HttpSession session = request.getSession();
                cm.setStatus("Approved");
                boolean success = clubMemberDAO.update(cm);
                if (success) {
                    session.setAttribute("successMessage", "Phê duyệt yêu cầu tham gia Câu lạc bộ thành công!");
                    notificationDAO.add(new NotificationDTO(
                        cm.getUserId(),
                        "Đăng ký Câu lạc bộ được Phê duyệt",
                        "Yêu cầu gia nhập Câu lạc bộ '" + cm.getClubName() + "' của bạn đã được quản trị viên PHÊ DUYỆT thành công!"
                    ));
                } else {
                    session.setAttribute("errorMessage", "Phê duyệt thất bại do lỗi hệ thống.");
                }
            }
            response.sendRedirect("AdminController?action=AdminListRegistrations");
            return;
            
        } else if ("AdminRejectClubMember".equalsIgnoreCase(action)) {
            int memberId = Integer.parseInt(request.getParameter("memberId"));
            ClubMemberDTO cm = clubMemberDAO.searchByID(memberId);
            if (cm != null) {
                HttpSession session = request.getSession();
                cm.setStatus("Rejected");
                boolean success = clubMemberDAO.update(cm);
                if (success) {
                    session.setAttribute("successMessage", "Từ chối yêu cầu tham gia Câu lạc bộ thành công!");
                    notificationDAO.add(new NotificationDTO(
                        cm.getUserId(),
                        "Đăng ký Câu lạc bộ bị Từ chối",
                        "Rất tiếc, yêu cầu gia nhập Câu lạc bộ '" + cm.getClubName() + "' của bạn đã bị từ chối."
                    ));
                } else {
                    session.setAttribute("errorMessage", "Từ chối thất bại do lỗi hệ thống.");
                }
            }
            response.sendRedirect("AdminController?action=AdminListRegistrations");
            return;

        } else if ("AdminListUsers".equalsIgnoreCase(action)) {
            request.setAttribute("userList", userDAO.listAll());
            url = "users.jsp";
            
        } else if ("AdminAddUser".equalsIgnoreCase(action)) {
            if (!isCsrfValid(request)) {
                response.sendError(HttpServletResponse.SC_FORBIDDEN, "Invalid CSRF Token");
                return;
            }
            String id = request.getParameter("txtId").trim();
            String username = request.getParameter("txtUsername").trim();
            String password = request.getParameter("txtPassword");
            String fullname = request.getParameter("txtFullname").trim();
            String email = request.getParameter("txtEmail").trim();
            String role = request.getParameter("txtRole");
            boolean status = request.getParameter("txtStatus") != null;

            UserDTO user = new UserDTO(id, username, password, fullname, email, role, status);
            userDAO.add(user);
            response.sendRedirect("AdminController?action=AdminListUsers");
            return;
            
        } else if ("AdminUpdateUser".equalsIgnoreCase(action)) {
            if (!isCsrfValid(request)) {
                response.sendError(HttpServletResponse.SC_FORBIDDEN, "Invalid CSRF Token");
                return;
            }
            String id = request.getParameter("txtId").trim();
            String username = request.getParameter("txtUsername").trim();
            String password = request.getParameter("txtPassword"); // Để trống nếu không thay đổi
            String fullname = request.getParameter("txtFullname").trim();
            String email = request.getParameter("txtEmail").trim();
            String role = request.getParameter("txtRole");
            boolean status = request.getParameter("txtStatus") != null;

            UserDTO user = new UserDTO(id, username, password, fullname, email, role, status);
            userDAO.update(user);
            response.sendRedirect("AdminController?action=AdminListUsers");
            return;
            
        } else if ("AdminDeleteUser".equalsIgnoreCase(action)) {
            if (!isCsrfValid(request)) {
                response.sendError(HttpServletResponse.SC_FORBIDDEN, "Invalid CSRF Token");
                return;
            }
            String id = request.getParameter("userId");
            UserDTO user = new UserDTO();
            user.setId(id);
            userDAO.remove(user);
            response.sendRedirect("AdminController?action=AdminListUsers");
            return;
        } else if ("AdminGlobalSearch".equalsIgnoreCase(action)) {
            String query = request.getParameter("query");
            if (query != null) {
                query = query.trim();
            }
            ArrayList<ClubDTO> searchClubs = clubDAO.searchClubs(query);
            ArrayList<EventDTO> searchEvents = eventDAO.searchEvents(query);
            ArrayList<UserDTO> searchUsers = userDAO.searchUsers(query);
            request.setAttribute("searchQuery", query);
            request.setAttribute("searchClubs", searchClubs);
            request.setAttribute("searchEvents", searchEvents);
            request.setAttribute("searchUsers", searchUsers);
            url = "search_results.jsp";
        } else if ("AdminSearchAutocomplete".equalsIgnoreCase(action)) {
            String query = request.getParameter("query");
            if (query != null) {
                query = query.trim();
            }
            ArrayList<ClubDTO> searchClubs = clubDAO.searchClubs(query);
            ArrayList<EventDTO> searchEvents = eventDAO.searchEvents(query);
            ArrayList<UserDTO> searchUsers = userDAO.searchUsers(query);

            StringBuilder json = new StringBuilder("[");
            int total = 0;
            for (ClubDTO c : searchClubs) {
                if (total > 0) json.append(",");
                json.append("{");
                json.append("\"title\":\"").append(escapeJson(c.getClubName())).append("\",");
                json.append("\"type\":\"Club\",");
                json.append("\"url\":\"").append(request.getContextPath()).append("/admin/AdminController?action=AdminListClubs\"");
                json.append("}");
                total++;
                if (total >= 10) break;
            }
            for (EventDTO e : searchEvents) {
                if (total >= 10) break;
                if (total > 0) json.append(",");
                json.append("{");
                json.append("\"title\":\"").append(escapeJson(e.getTitle())).append("\",");
                json.append("\"type\":\"Event\",");
                json.append("\"url\":\"").append(request.getContextPath()).append("/admin/AdminController?action=AdminListEvents\"");
                json.append("}");
                total++;
            }
            for (UserDTO u : searchUsers) {
                if (total >= 10) break;
                if (total > 0) json.append(",");
                json.append("{");
                json.append("\"title\":\"").append(escapeJson(u.getFullname() + " (" + u.getUsername() + ")")).append("\",");
                json.append("\"type\":\"User\",");
                json.append("\"url\":\"").append(request.getContextPath()).append("/admin/AdminController?action=AdminListUsers\"");
                json.append("}");
                total++;
            }
            json.append("]");

            response.setContentType("application/json");
            response.setCharacterEncoding("UTF-8");
            response.getWriter().write(json.toString());
            return;
        }

        request.getRequestDispatcher(url).forward(request, response);
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    private String escapeJson(String value) {
        if (value == null) return "";
        return value.replace("\\", "\\\\")
                    .replace("\"", "\\\"")
                    .replace("\b", "\\b")
                    .replace("\f", "\\f")
                    .replace("\n", "\\n")
                    .replace("\r", "\\r")
                    .replace("\t", "\\t");
    }
}

