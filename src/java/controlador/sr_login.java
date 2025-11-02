package controlador;

import jwt.JWTUtil;
import modelo.Conexion;
import java.io.IOException;
import java.sql.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet(name = "sr_login", urlPatterns = {"/sr_login"})
public class sr_login extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String username = request.getParameter("tf_usuario");
        String password = request.getParameter("tf_password");
        
        System.out.println("=== LOGIN ATTEMPT ===");
        System.out.println("Usuario: " + username);
        System.out.println("Password: " + password);
        
        // Primero intenta con BD
        boolean credencialesValidas = validarCredencialesBD(username, password);
        
        if (!credencialesValidas) {
            // Si falla BD, intenta con validación local
            System.out.println("⚠️ Falló BD, intentando validación local");
            credencialesValidas = validarCredencialesLocal(username, password);
        }
        
        if (credencialesValidas) {
            try {
                // Generar token JWT
                String jwtToken = JWTUtil.generarToken(username);
                System.out.println("✅ Token JWT generado exitosamente");
                
                // Crear sesión con JWT
                HttpSession session = request.getSession();
                session.setAttribute("username", username);
                session.setAttribute("jwtToken", jwtToken);
                session.setMaxInactiveInterval(24 * 60 * 60);
                
                System.out.println("✅ Login EXITOSO - Redirigiendo a index.jsp");
                response.sendRedirect("index.jsp");
                
            } catch (Exception e) {
                System.out.println("❌ Error con JWT: " + e.getMessage());
                // Fallback sin JWT
                HttpSession session = request.getSession();
                session.setAttribute("username", username);
                response.sendRedirect("index.jsp");
            }
        } else {
            System.out.println("❌ Login FALLIDO - Credenciales incorrectas");
            response.sendRedirect("login.jsp?error=1");
        }
    }

    private boolean validarCredencialesBD(String username, String password) {
        Connection con = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        
        try {
            // Obtener conexión
            con = Conexion.getConnection();
            if (con == null) {
                System.out.println("❌ No se pudo establecer conexión con BD");
                return false;
            }
            
            // Query con tu estructura exacta
            String sql = "SELECT * FROM login WHERE username = ? AND pass = ?";
            ps = con.prepareStatement(sql);
            ps.setString(1, username);
            ps.setString(2, password);
            
            System.out.println("🔍 Ejecutando query: " + sql);
            System.out.println("🔍 Parámetros - Usuario: " + username + ", Pass: " + password);
            
            rs = ps.executeQuery();
            
            boolean resultado = rs.next();
            System.out.println("🔍 Resultado BD: " + resultado);
            
            if (resultado) {
                String usuarioBD = rs.getString("username");
                System.out.println("🔍 Usuario encontrado en BD: " + usuarioBD);
            }
            
            return resultado;
            
        } catch (SQLException e) {
            System.out.println("❌ Error en BD: " + e.getMessage());
            e.printStackTrace();
            return false;
        } finally {
            // Cerrar recursos
            try {
                if (rs != null) rs.close();
                if (ps != null) ps.close();
                if (con != null) con.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }

    private boolean validarCredencialesLocal(String username, String password) {
        // Validación local de respaldo
        boolean resultado = ("carlos".equals(username) && "carlos123".equals(password)) ||
                           ("alex".equals(username) && "alex1234".equals(password)) ||
                           ("admin".equals(username) && "admin".equals(password));
        
        System.out.println("🔍 Validación local: " + resultado);
        return resultado;
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect("login.jsp");
    }
}