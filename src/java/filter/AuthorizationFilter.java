package filter;

import java.io.IOException;
import javax.servlet.Filter;
import javax.servlet.FilterChain;
import javax.servlet.FilterConfig;
import javax.servlet.ServletException;
import javax.servlet.ServletRequest;
import javax.servlet.ServletResponse;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import model.user.UserDTO;

public class AuthorizationFilter implements Filter {

    @Override
    public void init(FilterConfig filterConfig) throws ServletException {
    }

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {
        HttpServletRequest httpRequest = (HttpServletRequest) request;
        HttpServletResponse httpResponse = (HttpServletResponse) response;
        HttpSession session = httpRequest.getSession(false);

        UserDTO user = (session != null) ? (UserDTO) session.getAttribute("loggedUser") : null;

        // Nếu là Admin thì cho phép đi qua
        if (user != null && "Admin".equalsIgnoreCase(user.getRole())) {
            chain.doFilter(request, response);
        } else {
            // Không đủ quyền quản trị (ví dụ: User thường cố tình vào admin)
            httpRequest.setAttribute("errorMessage", "Từ chối truy cập: Bạn không có quyền truy cập khu vực quản trị viên!");
            httpRequest.getRequestDispatcher("/error.jsp").forward(request, response);
        }
    }

    @Override
    public void destroy() {
    }
}
