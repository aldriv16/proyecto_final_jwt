package jwt;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebFilter("/*")
public class JWTFilter implements Filter {

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {
        
        HttpServletRequest httpRequest = (HttpServletRequest) request;
        HttpServletResponse httpResponse = (HttpServletResponse) response;
        HttpSession session = httpRequest.getSession(false);
        
        String requestURI = httpRequest.getRequestURI();
        
        // URLs que no requieren autenticación
        if (requestURI.endsWith("login.jsp") || 
            requestURI.contains("sr_login") || 
            requestURI.contains("/css/") || 
            requestURI.contains("/js/") ||
            requestURI.contains(".ico") ||
            requestURI.endsWith("logout.jsp")) {
            chain.doFilter(request, response);
            return;
        }

        // ✅ VALIDACIÓN CON JWT ACTIVADA
        if (session != null) {
            String token = (String) session.getAttribute("jwtToken");
            
            if (token != null && JWTUtil.validarToken(token) && !JWTUtil.isTokenExpirado(token)) {
                // Token válido, continuar
                chain.doFilter(request, response);
                return;
            } else {
                // Token inválido
                session.invalidate();
            }
        }

        // Redirigir al login
        httpResponse.sendRedirect(httpRequest.getContextPath() + "/login.jsp");
    }

    @Override
    public void init(FilterConfig filterConfig) throws ServletException {}

    @Override
    public void destroy() {}
}