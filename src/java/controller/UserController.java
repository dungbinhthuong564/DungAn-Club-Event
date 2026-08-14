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
import model.EventDAO;
import model.EventDTO;
import model.RegistrationDAO;
import model.RegistrationDTO;
import model.UserDTO;
import model.NotificationDAO;
import model.NotificationDTO;

public class UserController extends HttpServlet {

    private ClubDAO clubDAO;
    private EventDAO eventDAO;
    private AnnouncementDAO announcementDAO;
    private RegistrationDAO registrationDAO;
    private NotificationDAO notificationDAO;

    @Override
    public void init() throws ServletException {
        clubDAO = new ClubDAO();
        eventDAO = new EventDAO();
        announcementDAO = new AnnouncementDAO();
        registrationDAO = new RegistrationDAO();
        notificationDAO = new NotificationDAO();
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
            request.setAttribute("activeClubs", clubDAO.listActiveClubs());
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
}

