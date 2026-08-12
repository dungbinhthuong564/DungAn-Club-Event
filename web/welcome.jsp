<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="model.user.UserDTO"%>
<%
    UserDTO user = (session != null) ? (UserDTO) session.getAttribute("loggedUser") : null;
    if (user != null) {
        if ("Admin".equalsIgnoreCase(user.getRole())) {
            response.sendRedirect("MainController?action=AdminDashboard");
        } else {
            response.sendRedirect("MainController?action=UserDashboard");
        }
    } else {
        response.sendRedirect("login.jsp");
    }
%>