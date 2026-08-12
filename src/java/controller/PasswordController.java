package controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import model.user.UserDAO;
import model.user.UserDTO;
import utils.PasswordUtils;

public class PasswordController extends HttpServlet {

    private UserDAO userDAO;

    @Override
    public void init() throws ServletException {
        userDAO = new UserDAO();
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

        // Determine redirect/forward destination depending on login state
        String errorPage = isLoggedIn ? 
                ("Admin".equalsIgnoreCase(loggedUser.getRole()) ? "admin/settings.jsp" : "user/settings.jsp") 
                : "changePassword.jsp";

        if (username == null || username.isEmpty() || oldPassword == null || oldPassword.isEmpty() 
                || newPassword == null || newPassword.isEmpty() || confirmPassword == null || confirmPassword.isEmpty()) {
            request.setAttribute("errorMessage", "Vui lòng điền đầy đủ tất cả các trường dữ liệu!");
            request.getRequestDispatcher(errorPage).forward(request, response);
            return;
        }

        if (!newPassword.equals(confirmPassword)) {
            request.setAttribute("errorMessage", "Mật khẩu mới và xác nhận mật khẩu không khớp nhau!");
            request.getRequestDispatcher(errorPage).forward(request, response);
            return;
        }

        if (newPassword.length() < 6) {
            request.setAttribute("errorMessage", "Mật khẩu mới phải có ít nhất 6 ký tự!");
            request.getRequestDispatcher(errorPage).forward(request, response);
            return;
        }

        // Verify old password
        UserDTO user = userDAO.searchByUsername(username);
        if (user == null) {
            request.setAttribute("errorMessage", "Tài khoản không tồn tại trên hệ thống!");
            request.getRequestDispatcher(errorPage).forward(request, response);
            return;
        }

        // Check if user is locked
        if (!user.isStatus()) {
            request.setAttribute("errorMessage", "Tài khoản của bạn đang bị khóa!");
            request.getRequestDispatcher(errorPage).forward(request, response);
            return;
        }

        String hashedOldInput = PasswordUtils.hashPassword(oldPassword.trim());
        if (!user.getPassword().trim().equals(hashedOldInput)) {
            request.setAttribute("errorMessage", "Mật khẩu cũ không chính xác!");
            request.getRequestDispatcher(errorPage).forward(request, response);
            return;
        }

        // Perform password update
        boolean updateSuccess = userDAO.updatePassword(username, newPassword.trim());
        if (updateSuccess) {
            // Update session DTO password field if logged in
            if (isLoggedIn) {
                loggedUser.setPassword(PasswordUtils.hashPassword(newPassword.trim()));
                session.setAttribute("loggedUser", loggedUser);
                
                request.setAttribute("successMessage", "Đổi mật khẩu thành công!");
                request.getRequestDispatcher(errorPage).forward(request, response);
            } else {
                request.setAttribute("successMessage", "Thay đổi mật khẩu thành công! Vui lòng đăng nhập lại.");
                request.getRequestDispatcher("login.jsp").forward(request, response);
            }
        } else {
            request.setAttribute("errorMessage", "Có lỗi xảy ra trong quá trình cập nhật cơ sở dữ liệu. Vui lòng thử lại!");
            request.getRequestDispatcher(errorPage).forward(request, response);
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
