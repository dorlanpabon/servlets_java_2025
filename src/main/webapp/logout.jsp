<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    HttpSession ses = request.getSession(false);
    if (ses != null) {
        ses.invalidate(); // destruir la sesión
    }
    response.sendRedirect("index.jsp"); // volver al login
%>
