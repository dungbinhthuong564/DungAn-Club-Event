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
            // Chưa đăng nhập, hiển thị trang yêu cầu đăng nhập với nút điều hướng chính xác
            httpResponse.setContentType("text/html;charset=UTF-8");
            String loginUrl = httpRequest.getContextPath() + "/login.jsp";
            
            java.io.PrintWriter out = httpResponse.getWriter();
            out.println("<!DOCTYPE html>");
            out.println("<html lang=\"vi\">");
            out.println("<head>");
            out.println("    <meta charset=\"UTF-8\">");
            out.println("    <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">");
            out.println("    <title>Yêu cầu Đăng nhập - HoaMai Event & Club</title>");
            out.println("    <link href=\"https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css\" rel=\"stylesheet\">");
            out.println("    <style>");
            out.println("        body {");
            out.println("            background-color: #030712;");
            out.println("            color: #f9fafb;");
            out.println("            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;");
            out.println("            min-height: 100vh;");
            out.println("            display: flex;");
            out.println("            align-items: center;");
            out.println("            justify-content: center;");
            out.println("            margin: 0;");
            out.println("        }");
            out.println("        .warning-card {");
            out.println("            background-color: #0b1329;");
            out.println("            border: 1px solid #1f2937;");
            out.println("            border-radius: 16px;");
            out.println("            padding: 2.5rem;");
            out.println("            max-width: 450px;");
            out.println("            text-align: center;");
            out.println("            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.5);");
            out.println("        }");
            out.println("        .btn-login {");
            out.println("            background: linear-gradient(135deg, #0ea5e9 0%, #6366f1 100%);");
            out.println("            color: #030712 !important;");
            out.println("            font-weight: 600;");
            out.println("            border: none;");
            out.println("            padding: 12px 24px;");
            out.println("            border-radius: 10px;");
            out.println("            transition: all 0.2s;");
            out.println("            text-decoration: none;");
            out.println("            display: inline-block;");
            out.println("        }");
            out.println("        .btn-login:hover {");
            out.println("            transform: translateY(-2px);");
            out.println("            opacity: 0.95;");
            out.println("        }");
            out.println("    </style>");
            out.println("</head>");
            out.println("<body>");
            out.println("    <div class=\"warning-card\">");
            out.println("        <h3 class=\"text-danger mb-3\">Yêu cầu Đăng nhập</h3>");
            out.println("        <p class=\"mb-4\" style=\"color: #cbd5e1;\">Bạn chưa đăng nhập hoặc phiên làm việc đã hết hạn. Vui lòng đăng nhập để tiếp tục truy cập khu vực này.</p>");
            out.println("        <a href=\"" + loginUrl + "\" class=\"btn btn-login w-100\">Đi đến trang Đăng nhập</a>");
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

