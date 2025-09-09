<%-- 
    Document   : home
    Created on : 8/09/2025, 8:41:56 p. m.
    Author     : -
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>
    <body>
        <% 
            HttpSession ses = request.getSession(false);
            if (ses == null || ses.getAttribute("usuarioEmail") == null) {
                response.sendRedirect("index.jsp"); // vuelve al login
                return; // MUY importante: detener el JSP
            }
            String email = (String) ses.getAttribute("usuarioEmail");
        %>
        
        Bienvenido <%= email %>
        
        <a href="usuarios.jsp">Ver usuarios</a>
        <a href="logout.jsp">Cerrar sesión</a>

        
        
    </body>
</html>
