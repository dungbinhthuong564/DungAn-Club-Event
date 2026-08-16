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
import model.ClubDAO;
import model.ClubDTO;
import model.ClubMemberDAO;
import model.ClubMemberDTO;
import model.EventDAO;
import model.EventDTO;
import model.RegistrationDAO;
import model.RegistrationDTO;
import model.UserDTO;
import model.UserDAO;
import model.NotificationDAO;
import model.NotificationDTO;

public class UserController extends HttpServlet {

    private ClubDAO clubDAO;
    private EventDAO eventDAO;
    private AnnouncementDAO announcementDAO;
    private RegistrationDAO registrationDAO;
    private NotificationDAO notificationDAO;
    private UserDAO userDAO;
    private ClubMemberDAO clubMemberDAO;

    @Override
    public void init() throws ServletException {
        clubDAO = new ClubDAO();
        eventDAO = new EventDAO();
        announcementDAO = new AnnouncementDAO();
        registrationDAO = new RegistrationDAO();
        notificationDAO = new NotificationDAO();
        userDAO = new UserDAO();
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

        // Lấy thông tin người dùng đang đăng nhập từ Session
        HttpSession session = request.getSession(false);
        UserDTO loggedUser = (session != null) ? (UserDTO) session.getAttribute("loggedUser") : null;

        if (loggedUser == null) {
            response.sendRedirect("../login.jsp");
            return;
        }

        if (action == null || "UserDashboard".equalsIgnoreCase(action)) {
            // Tải thống kê cho trang Dashboard cá nhân
            ArrayList<RegistrationDTO> myRegs = registrationDAO.listByUserId(loggedUser.getId());
            ArrayList<EventDTO> activeEvents = eventDAO.listActiveEvents();

            int approvedCount = 0;
            int pendingCount = 0;
            for (RegistrationDTO r : myRegs) {
                if ("Approved".equalsIgnoreCase(r.getStatus())) {
                    approvedCount++;
                } else if ("Pending".equalsIgnoreCase(r.getStatus())) {
                    pendingCount++;
                }
            }

            request.setAttribute("myTotalRegs", myRegs.size());
            request.setAttribute("myApprovedRegs", approvedCount);
            request.setAttribute("myPendingRegs", pendingCount);
            request.setAttribute("upcomingEventsCount", activeEvents.size());
            url = "dashboard.jsp";

        } else if ("UserListClubs".equalsIgnoreCase(action)) {
            // Lấy danh sách CLB đang hoạt động
            ArrayList<ClubDTO> activeClubs = clubDAO.listActiveClubs();
            
            // Lấy thông tin đăng ký CLB của user hiện tại
            ArrayList<ClubMemberDTO> userMemberships = clubMemberDAO.listByUserId(loggedUser.getId());
            java.util.HashMap<String, String> statusMap = new java.util.HashMap<>();
            for (ClubMemberDTO cm : userMemberships) {
                statusMap.put(cm.getClubId(), cm.getStatus());
            }
            
            for (ClubDTO club : activeClubs) {
                String status = statusMap.get(club.getClubId());
                if (status == null) {
                    club.setMembershipStatus("NotJoined");
                } else {
                    club.setMembershipStatus(status);
                }
            }
            
            request.setAttribute("activeClubs", activeClubs);
            url = "clubs.jsp";

        } else if ("UserJoinClub".equalsIgnoreCase(action)) {
            if (!isCsrfValid(request)) {
                response.sendError(HttpServletResponse.SC_FORBIDDEN, "Invalid CSRF Token");
                return;
            }
            String clubId = request.getParameter("clubId");
            if (clubId == null || clubId.trim().isEmpty()) {
                request.setAttribute("errorMessage", "Mã câu lạc bộ không hợp lệ!");
            } else {
                clubId = clubId.trim();
                ClubDTO club = clubDAO.searchByID(clubId);
                if (club == null) {
                    request.setAttribute("errorMessage", "Câu lạc bộ không tồn tại!");
                } else if (!club.isStatus()) {
                    request.setAttribute("errorMessage", "Câu lạc bộ đã ngừng hoạt động!");
                } else {
                    boolean alreadyMember = clubMemberDAO.checkMembershipExists(loggedUser.getId(), clubId);
                    if (alreadyMember) {
                        request.setAttribute("errorMessage", "Bạn đã đăng ký tham gia câu lạc bộ này rồi!");
                    } else {
                        ClubMemberDTO newMember = new ClubMemberDTO();
                        newMember.setUserId(loggedUser.getId());
                        newMember.setClubId(clubId);
                        newMember.setJoinDate(new Timestamp(System.currentTimeMillis()));
                        newMember.setRoleInClub("Thành viên");
                        newMember.setStatus("Pending"); // Yêu cầu chờ duyệt
                        
                        boolean success = clubMemberDAO.add(newMember);
                        if (success) {
                            request.setAttribute("successMessage", "Gửi yêu cầu đăng ký tham gia câu lạc bộ \"" + club.getClubName() + "\" thành công! Vui lòng đợi Ban quản lý phê duyệt.");
                        } else {
                            request.setAttribute("errorMessage", "Đăng ký thất bại! Lỗi hệ thống cơ sở dữ liệu.");
                        }
                    }
                }
            }
            
            // Tải lại danh sách câu lạc bộ với thông tin trạng thái cập nhật
            ArrayList<ClubDTO> activeClubs = clubDAO.listActiveClubs();
            ArrayList<ClubMemberDTO> userMemberships = clubMemberDAO.listByUserId(loggedUser.getId());
            java.util.HashMap<String, String> statusMap = new java.util.HashMap<>();
            for (ClubMemberDTO cm : userMemberships) {
                statusMap.put(cm.getClubId(), cm.getStatus());
            }
            for (ClubDTO c : activeClubs) {
                String status = statusMap.get(c.getClubId());
                if (status == null) {
                    c.setMembershipStatus("NotJoined");
                } else {
                    c.setMembershipStatus(status);
                }
            }
            request.setAttribute("activeClubs", activeClubs);
            url = "clubs.jsp";

        } else if ("UserViewAnnouncements".equalsIgnoreCase(action)) {
            // Xem thông báo của 1 CLB cụ thể
            String clubId = request.getParameter("clubId");
            ClubDTO club = clubDAO.searchByID(clubId);
            if (club != null) {
                request.setAttribute("selectedClubName", club.getClubName());
                request.setAttribute("announcementList", announcementDAO.listByClubId(clubId));
            }
            url = "announcements.jsp";

        } else if ("UserListEvents".equalsIgnoreCase(action)) {
            // Lấy danh sách các sự kiện đang hoạt động
            request.setAttribute("activeEvents", eventDAO.listActiveEvents());
            url = "events.jsp";

        } else if ("UserRegisterEvent".equalsIgnoreCase(action)) {
            if (!isCsrfValid(request)) {
                response.sendError(HttpServletResponse.SC_FORBIDDEN, "Invalid CSRF Token");
                return;
            }
            String eventId = request.getParameter("eventId");

            EventDTO event = eventDAO.searchByID(eventId);
            if (event == null) {
                request.setAttribute("errorMessage", "Sự kiện không tồn tại!");
            } else if (!event.isStatus()) {
                request.setAttribute("errorMessage", "Sự kiện này đã bị hủy, không thể đăng ký!");
            } else if ("Đã diễn ra".equals(event.getRealTimeStatus())) {
                request.setAttribute("errorMessage", "Sự kiện này đã diễn ra, không thể đăng ký!");
            } else if (event.getMaxParticipants() > 0 && event.getRegisteredCount() >= event.getMaxParticipants()) {
                request.setAttribute("errorMessage", "Sự kiện này đã đạt số lượng đăng ký tối đa (bao gồm các đơn đang chờ duyệt và đã duyệt)!");
            } else {
                // Kiểm tra xem đã đăng ký sự kiện này chưa
                boolean isRegistered = registrationDAO.checkRegistrationExists(loggedUser.getId(), eventId);
                if (isRegistered) {
                    request.setAttribute("errorMessage", "Bạn đã đăng ký tham gia sự kiện này trước đó rồi!");
                } else {
                    RegistrationDTO reg = new RegistrationDTO();
                    reg.setUserId(loggedUser.getId());
                    reg.setEventId(eventId);
                    reg.setRegisterDate(new Timestamp(System.currentTimeMillis()));
                    reg.setStatus("Pending"); // Mặc định là chờ phê duyệt
                    
                    boolean success = registrationDAO.add(reg);
                    if (success) {
                        request.setAttribute("successMessage", "Gửi yêu cầu đăng ký tham gia sự kiện thành công! Vui lòng đợi Ban tổ chức phê duyệt.");
                    } else {
                        request.setAttribute("errorMessage", "Đăng ký thất bại! Lỗi hệ thống cơ sở dữ liệu.");
                    }
                }
            }
            
            // Sau khi đăng ký, chuyển hướng về trang lịch sử đăng ký
            request.setAttribute("registrationList", registrationDAO.listByUserId(loggedUser.getId()));
            url = "history.jsp";

        } else if ("UserRegistrationHistory".equalsIgnoreCase(action)) {
            // Xem lịch sử đăng ký của bản thân
            request.setAttribute("registrationList", registrationDAO.listByUserId(loggedUser.getId()));
            url = "history.jsp";
            
        } else if ("UserListNotifications".equalsIgnoreCase(action)) {
            ArrayList<NotificationDTO> notis = notificationDAO.listByUserId(loggedUser.getId());
            int total = notis.size();
            int unread = 0;
            int read = 0;
            for (NotificationDTO n : notis) {
                if (n.isIsRead()) {
                    read++;
                } else {
                    unread++;
                }
            }
            request.setAttribute("notificationList", notis);
            request.setAttribute("notiTotal", total);
            request.setAttribute("notiUnread", unread);
            request.setAttribute("notiRead", read);
            url = "notifications.jsp";

        } else if ("UserMarkNotificationRead".equalsIgnoreCase(action)) {
            int notiId = Integer.parseInt(request.getParameter("notiId"));
            notificationDAO.markAsRead(notiId);
            response.sendRedirect("UserController?action=UserListNotifications");
            return;

        } else if ("UserMarkAllNotificationsRead".equalsIgnoreCase(action)) {
            notificationDAO.markAllAsRead(loggedUser.getId());
            response.sendRedirect("UserController?action=UserListNotifications");
            return;

        } else if ("UserDeleteNotification".equalsIgnoreCase(action)) {
            int notiId = Integer.parseInt(request.getParameter("notiId"));
            notificationDAO.delete(notiId);
            response.sendRedirect("UserController?action=UserListNotifications");
            return;

        } else if ("UserDeleteAllNotifications".equalsIgnoreCase(action)) {
            notificationDAO.deleteAll(loggedUser.getId());
            response.sendRedirect("UserController?action=UserListNotifications");
            return;
        } else if ("UserUpdateProfile".equalsIgnoreCase(action)) {
            if (!isCsrfValid(request)) {
                response.sendError(HttpServletResponse.SC_FORBIDDEN, "Invalid CSRF Token");
                return;
            }
            String fullname = request.getParameter("fullname");
            String email = request.getParameter("email");

            if (fullname == null || fullname.trim().isEmpty()) {
                request.setAttribute("errorMessage", "Họ và tên không được để trống!");
                url = "profile.jsp";
            } else if (email == null || email.trim().isEmpty() || !email.contains("@")) {
                request.setAttribute("errorMessage", "Email không hợp lệ!");
                url = "profile.jsp";
            } else {
                fullname = fullname.trim();
                email = email.trim();
                
                boolean emailExists = userDAO.checkEmailExists(email, loggedUser.getId());
                if (emailExists) {
                    request.setAttribute("errorMessage", "Email này đã được sử dụng bởi tài khoản khác!");
                    url = "profile.jsp";
                } else {
                    UserDTO updatedUser = new UserDTO(
                        loggedUser.getId(),
                        loggedUser.getUsername(),
                        null,
                        fullname,
                        email,
                        loggedUser.getRole(),
                        loggedUser.isStatus()
                    );
                    boolean success = userDAO.update(updatedUser);
                    if (success) {
                        loggedUser.setFullname(fullname);
                        loggedUser.setEmail(email);
                        session.setAttribute("loggedUser", loggedUser);
                        request.setAttribute("successMessage", "Cập nhật thông tin cá nhân thành công!");
                    } else {
                        request.setAttribute("errorMessage", "Cập nhật thất bại! Lỗi hệ thống cơ sở dữ liệu.");
                    }
                    url = "profile.jsp";
                }
            }
        } else if ("UserEventDetails".equalsIgnoreCase(action)) {
            String eventId = request.getParameter("eventId");
            EventDTO event = eventDAO.searchByID(eventId);
            if (event == null) {
                request.setAttribute("errorMessage", "Sự kiện không tồn tại!");
                url = "UserController?action=UserListEvents";
            } else {
                boolean isRegistered = registrationDAO.checkRegistrationExists(loggedUser.getId(), eventId);
                request.setAttribute("event", event);
                request.setAttribute("isRegistered", isRegistered);
                url = "event_detail.jsp";
            }
        } else if ("UserGlobalSearch".equalsIgnoreCase(action)) {
            String query = request.getParameter("query");
            if (query != null) {
                query = query.trim();
            }
            ArrayList<ClubDTO> searchClubs = clubDAO.searchClubs(query);
            ArrayList<EventDTO> searchEvents = eventDAO.searchEvents(query);
            request.setAttribute("searchQuery", query);
            request.setAttribute("searchClubs", searchClubs);
            request.setAttribute("searchEvents", searchEvents);
            url = "search_results.jsp";
        } else if ("UserSearchAutocomplete".equalsIgnoreCase(action)) {
            String query = request.getParameter("query");
            if (query != null) {
                query = query.trim();
            }
            ArrayList<ClubDTO> searchClubs = clubDAO.searchClubs(query);
            ArrayList<EventDTO> searchEvents = eventDAO.searchEvents(query);

            StringBuilder json = new StringBuilder("[");
            int total = 0;
            for (ClubDTO c : searchClubs) {
                if (total > 0) json.append(",");
                json.append("{");
                json.append("\"title\":\"").append(escapeJson(c.getClubName())).append("\",");
                json.append("\"type\":\"Club\",");
                json.append("\"url\":\"").append(request.getContextPath()).append("/user/UserController?action=UserViewAnnouncements&clubId=").append(c.getClubId()).append("\"");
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
                json.append("\"url\":\"").append(request.getContextPath()).append("/user/UserController?action=UserEventDetails&eventId=").append(e.getEventId()).append("\"");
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

