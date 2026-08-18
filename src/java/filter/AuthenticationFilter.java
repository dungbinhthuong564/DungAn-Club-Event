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

public class AuthenticationFilter implements Filter {

    @Override
    public void init(FilterConfig filterConfig) throws ServletException {
    }

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {
        HttpServletRequest httpRequest = (HttpServletRequest) request;
        HttpServletResponse httpResponse = (HttpServletResponse) response;
        HttpSession session = httpRequest.getSession(false);

        boolean isLoggedIn = (session != null && session.getAttribute("loggedUser") != null);

        if (isLoggedIn) {
            chain.doFilter(request, response);
        } else {
            httpResponse.setContentType("text/html;charset=UTF-8");
            String loginUrl = httpRequest.getContextPath() + "/login.jsp";
            
            java.io.PrintWriter out = httpResponse.getWriter();
            out.println("<!DOCTYPE html>");
            out.println("<html lang=\"vi\">");
            out.println("<head>");
            out.println("    <meta charset=\"UTF-8\">");
            out.println("    <title>Yêu cầu Đăng nhập - HoaMai Event & Club</title>");
            out.println("    <link href=\"https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css\" rel=\"stylesheet\">");
            out.println("</head>");
            out.println("<body class=\"bg-dark text-light d-flex align-items-center justify-content-center min-vh-100\">");
            out.println("    <div class=\"card p-4 text-center border-secondary shadow-lg\" style=\"background-color: #0b1329; max-width: 420px; border-radius: 16px;\">");
            out.println("        <h3 class=\"text-danger mb-3\">Yêu cầu Đăng nhập</h3>");
            out.println("        <p class=\"text-muted mb-4\">Bạn chưa đăng nhập hoặc phiên làm việc đã hết hạn. Vui lòng đăng nhập để tiếp tục.</p>");
            out.println("        <a href=\"" + loginUrl + "\" class=\"btn btn-primary w-100 py-2\" style=\"font-weight: 600;\">Đi đến trang Đăng nhập</a>");
            out.println("    </div>");
            out.println("</body>");
            out.println("</html>");
            out.close();
        }
    }

    @Override
    public void destroy() {
    }
}

