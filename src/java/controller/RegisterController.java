package controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import model.user.UserDAO;
import model.user.UserDTO;
import utils.PasswordUtils;

public class RegisterController extends HttpServlet {

    private UserDAO userDAO;

    @Override
    public void init() throws ServletException {
        userDAO = new UserDAO();
    }

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String method = request.getMethod();

        if ("GET".equalsIgnoreCase(method)) {
            // Chuyển hướng người dùng sang trang đăng ký
            request.getRequestDispatcher("register.jsp").forward(request, response);
            return;
        }

        // Xử lý POST (Đăng ký tài khoản)
        request.setCharacterEncoding("UTF-8");
        String id = request.getParameter("txtId").trim();
        String username = request.getParameter("txtUsername").trim();
        String password = request.getParameter("txtPassword");
        String confirmPassword = request.getParameter("txtConfirmPassword");
        String fullname = request.getParameter("txtFullname").trim();
        String email = request.getParameter("txtEmail").trim();

        // Lưu giữ giá trị người dùng nhập để render lại nếu lỗi
        request.setAttribute("txtId", id);
        request.setAttribute("txtUsername", username);
        request.setAttribute("txtFullname", fullname);
        request.setAttribute("txtEmail", email);

        // Validation phía Server-side
        String errorMsg = null;
        if (id.isEmpty() || username.isEmpty() || password.isEmpty() || fullname.isEmpty() || email.isEmpty()) {
            errorMsg = "Tất cả các trường bắt buộc phải nhập!";
        } else if (password.length() < 6) {
            errorMsg = "Mật khẩu phải chứa ít nhất 6 ký tự!";
        } else if (!password.equals(confirmPassword)) {
            errorMsg = "Mật khẩu xác nhận không khớp!";
        } else if (!email.matches("^[A-Za-z0-9+_.-]+@(.+)$")) {
            errorMsg = "Địa chỉ email không hợp lệ!";
        } else if (userDAO.searchByID(id) != null) {
            errorMsg = "Mã số người dùng (ID) đã tồn tại!";
        } else if (userDAO.searchByUsername(username) != null) {
            errorMsg = "Tên đăng nhập (Username) đã tồn tại!";
        }

        if (errorMsg != null) {
            request.setAttribute("errorMessage", errorMsg);
            request.getRequestDispatcher("register.jsp").forward(request, response);
            return;
        }

        // Lưu vào CSDL
        // Mã hóa mật khẩu
        String hashedPassword = PasswordUtils.hashPassword(password);
        UserDTO newUser = new UserDTO(id, username, hashedPassword, fullname, email, "User", true);

        boolean success = userDAO.add(newUser);
        if (success) {
            request.setAttribute("successMessage", "Đăng ký tài khoản thành công! Vui lòng đăng nhập.");
            request.getRequestDispatcher("login.jsp").forward(request, response);
        } else {
            request.setAttribute("errorMessage", "Đăng ký thất bại! Lỗi hệ thống cơ sở dữ liệu.");
            request.getRequestDispatcher("register.jsp").forward(request, response);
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
