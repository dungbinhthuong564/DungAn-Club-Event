package controller;

import java.io.IOException;
import java.util.UUID;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import model.user.UserDAO;
import model.user.UserDTO;
import utils.PasswordUtils;

public class LoginController extends HttpServlet {

    private UserDAO userDAO;

    @Override
    public void init() throws ServletException {
        userDAO = new UserDAO();
    }

    public boolean checkLogin(String username, String password) {
        UserDTO user = userDAO.searchByUsername(username);

        if (user == null) {
            return false;
        }

        // Băm mật khẩu nhập vào để so sánh với mật khẩu băm lưu trong DB
        String hashedInput = PasswordUtils.hashPassword(password);
        return user.getPassword().equals(hashedInput);
    }

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        
        String username = request.getParameter("txtUsername");
        String password = request.getParameter("txtPassword");

        if (username == null || password == null || username.trim().isEmpty() || password.trim().isEmpty()) {
            request.setAttribute("errorMessage", "Tên đăng nhập và mật khẩu không được trống!");
            request.getRequestDispatcher("login.jsp").forward(request, response);
            return;
        }

        username = username.trim();
        password = password.trim();

        boolean loginSuccess = checkLogin(username, password);

        if (loginSuccess) {
            UserDTO user = userDAO.searchByUsername(username);
            if (user != null && !user.isStatus()) {
                request.setAttribute("errorMessage", "Tài khoản của bạn đã bị khóa!");
                request.getRequestDispatcher("login.jsp").forward(request, response);
            } else {
                // Tạo session và lưu trữ thông tin
                HttpSession session = request.getSession(true);
                session.setAttribute("loggedUser", user);

                // Sinh mã CSRF token bảo mật
                String csrfToken = UUID.randomUUID().toString();
                session.setAttribute("csrfToken", csrfToken);

                // Chuyển hướng theo vai trò (Role)
                if ("Admin".equalsIgnoreCase(user.getRole())) {
                    response.sendRedirect("MainController?action=AdminDashboard");
                } else {
                    response.sendRedirect("MainController?action=UserDashboard");
                }
            }
        } else {
            request.setAttribute("errorMessage", "Tên đăng nhập hoặc mật khẩu không chính xác!");
            request.setAttribute("txtUsername", username); // Giữ lại tên đăng nhập vừa điền
            request.getRequestDispatcher("login.jsp").forward(request, response);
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