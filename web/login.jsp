<%-- 
    Document   : login
    Created on : 25/10/2024, 8:56:05 p. m.
    Author     : 
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Login - Sistema</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        .login-container {
            max-width: 400px;
            margin: 100px auto;
            padding: 20px;
            border: 1px solid #ddd;
            border-radius: 10px;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="login-container">
            <h2 class="text-center mb-4">Iniciar Sesión</h2>
            
            <!-- Mostrar mensaje de error -->
            <% if ("1".equals(request.getParameter("error"))) { %>
                <div class="alert alert-danger alert-dismissible fade show" role="alert">
                    ❌ Usuario o contraseña incorrectos
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
            <% } %>
            
            <form action="sr_login" method="post">
                <div class="mb-3">
                    <label for="tf_usuario" class="form-label">Usuario:</label>
                    <input type="text" class="form-control" id="tf_usuario" name="tf_usuario" 
                           placeholder="Ingrese su usuario" required autofocus>
                </div>
                <div class="mb-3">
                    <label for="tf_password" class="form-label">Contraseña:</label>
                    <input type="password" class="form-control" id="tf_password" name="tf_password" 
                           placeholder="Ingrese su contraseña" required>
                </div>
                <button type="submit" class="btn btn-primary w-100">Ingresar al Sistema</button>
            </form>
            
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>