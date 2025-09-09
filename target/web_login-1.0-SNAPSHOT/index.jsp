<%-- 
    Document   : index
    Created on : 8/09/2025, 8:32:50 p. m.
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
        <h2>Ingreso</h2>  
        <form name="login" action="login" method="POST">
            <input type="email" name="email" placeholder="Ingresa tu correo"/>
            <input type="password" name="password" placeholder="Ingresa tu contraseña"/>
            <input type="submit" value="Ingresar" name="login" />
        </form>
        
        <hr>
        <h2>Registro</h2>
        <form name="register" action="register" method="POST">
            <input type="email" name="email" placeholder="Ingresa tu correo" required /><br><br>
            <input type="password" name="password" placeholder="Crea una contraseña" required /><br><br>
            <input type="submit" value="Registrarse" />
        </form>
    </body>
</html>
