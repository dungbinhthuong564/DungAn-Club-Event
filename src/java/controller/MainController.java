package controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class MainController extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String action = request.getParameter("action");
        
        String url = "login.jsp"; // Mặc định chuyển hướng về trang đăng nhập

        if (action == null || action.trim().isEmpty()) {
            request.getRequestDispatcher("login.jsp").forward(request, response);
        } else if ("Login".equalsIgnoreCase(action)) {
            request.getRequestDispatcher("LoginController").forward(request, response);
        } else if ("Register".equalsIgnoreCase(action) || "RegisterPage".equalsIgnoreCase(action)) {
            request.getRequestDispatcher("RegisterController").forward(request, response);
        } else if ("Logout".equalsIgnoreCase(action)) {
            request.getRequestDispatcher("LogoutController").forward(request, response);
        } else if (action.startsWith("Admin")) {
            // Chuyển hướng trình duyệt đến đúng thư mục /admin/ để bảo toàn đường dẫn tương đối
            response.sendRedirect("admin/AdminController?action=" + action);
        } else if (action.startsWith("User")) {
            // Chuyển hướng trình duyệt đến đúng thư mục /user/ để bảo toàn đường dẫn tương đối
            response.sendRedirect("user/UserController?action=" + action);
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

