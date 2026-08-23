package controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import model.UserDAO;
import model.UserDTO;
import utils.PasswordUtils;

public class PasswordController extends HttpServlet {

    private UserDAO userDAO;

    @Override
    public void init() throws ServletException {
        userDAO = new UserDAO();
    }

    private void sendRedirectWithMessage(HttpServletRequest request, HttpServletResponse response, String page, String type, String message) throws IOException {
        HttpSession session = request.getSession(true);
        session.setAttribute(type, message);
        response.sendRedirect(page);
    }

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");

        String usernameParam = request.getParameter("txtUsername");
        String oldPassword = request.getParameter("txtOldPassword");
        String newPassword = request.getParameter("txtNewPassword");
        String confirmPassword = request.getParameter("txtConfirmPassword");

        HttpSession session = request.getSession(false);
        UserDTO loggedUser = (session != null) ? (UserDTO) session.getAttribute("loggedUser") : null;

        boolean isLoggedIn = (loggedUser != null);
        String username = isLoggedIn ? loggedUser.getUsername() : (usernameParam != null ? usernameParam.trim() : null);

        // Determine redirect destination depending on login state
        String errorPage = isLoggedIn ? 
                ("Admin".equalsIgnoreCase(loggedUser.getRole()) ? "admin/settings.jsp" : "user/settings.jsp") 
                : "changePassword.jsp";

        if (username == null || username.isEmpty() || oldPassword == null || oldPassword.isEmpty() 
                || newPassword == null || newPassword.isEmpty() || confirmPassword == null || confirmPassword.isEmpty()) {
            sendRedirectWithMessage(request, response, errorPage, "errorMessage", "Vui lòng điền đầy đủ tất cả các trường dữ liệu!");
            return;
        }

        if (!newPassword.equals(confirmPassword)) {
            sendRedirectWithMessage(request, response, errorPage, "errorMessage", "Mật khẩu mới và xác nhận mật khẩu không khớp nhau!");
            return;
        }

        if (newPassword.length() < 6) {
            sendRedirectWithMessage(request, response, errorPage, "errorMessage", "Mật khẩu mới phải có ít nhất 6 ký tự!");
            return;
        }

        // Verify old password
        UserDTO user = userDAO.searchByUsername(username);
        if (user == null) {
            sendRedirectWithMessage(request, response, errorPage, "errorMessage", "Tài khoản không tồn tại trên hệ thống!");
            return;
        }

        // Check if user is locked
        if (!user.isStatus()) {
            sendRedirectWithMessage(request, response, errorPage, "errorMessage", "Tài khoản của bạn đang bị khóa!");
            return;
        }

        String hashedOldInput = PasswordUtils.hashPassword(oldPassword.trim());
        if (!user.getPassword().trim().equals(hashedOldInput)) {
            sendRedirectWithMessage(request, response, errorPage, "errorMessage", "Mật khẩu cũ không chính xác!");
            return;
        }

        // Perform password update
        boolean updateSuccess = userDAO.updatePassword(username, newPassword.trim());
        if (updateSuccess) {
            // Update session DTO password field if logged in
            if (isLoggedIn) {
                loggedUser.setPassword(PasswordUtils.hashPassword(newPassword.trim()));
                session.setAttribute("loggedUser", loggedUser);
                
                sendRedirectWithMessage(request, response, errorPage, "successMessage", "Đổi mật khẩu thành công!");
            } else {
                sendRedirectWithMessage(request, response, "login.jsp", "successMessage", "Thay đổi mật khẩu thành công! Vui lòng đăng nhập lại.");
            }
        } else {
            sendRedirectWithMessage(request, response, errorPage, "errorMessage", "Có lỗi xảy ra trong quá trình cập nhật cơ sở dữ liệu. Vui lòng thử lại!");
        }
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

