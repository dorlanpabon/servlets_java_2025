<%-- usuarios.jsp --%>
<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>

<%
    // (Opcional) proteger la página:
    HttpSession ses = request.getSession(false);
    if (ses == null || ses.getAttribute("usuarioEmail") == null) {
        response.sendRedirect("index.jsp");
        return;
    }

    String url = "jdbc:mysql://localhost:3306/web_login";
    String dbUser = "root";
    String dbPass = "";

    // ¡No muestres contraseñas reales! (solo correo/id)
%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Usuarios</title>
  <style>
    table { border-collapse: collapse; width: 600px; }
    th, td { border: 1px solid #ccc; padding: 8px; text-align: left; }
    th { background: #f5f5f5; }
  </style>
</head>
<body>
  <h2>Lista de usuarios</h2>

  <table>
    <tr>
      <th>ID</th>
      <th>Correo</th>
      <!-- <th>Clave</th>  Evítalo en producción -->
    </tr>

<%
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        try (Connection con = DriverManager.getConnection(url, dbUser, dbPass);
             PreparedStatement ps = con.prepareStatement("SELECT id, correo FROM usuarios ORDER BY id ASC");
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                int id = rs.getInt("id");
                String correo = rs.getString("correo");
%>
    <tr>
      <td><%= id %></td>
      <td><%= correo %></td>
    </tr>
<%
            }
        }
    } catch (Exception e) {
%>
    <tr><td colspan="2">Error al consultar: <%= e.getMessage() %></td></tr>
<%
    }
%>
  </table>

  <p><a href="home.jsp">Volver</a></p>
</body>
</html>
