package vn.iotstar.config;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import org.springframework.stereotype.Component;
import org.springframework.web.servlet.HandlerInterceptor;
import vn.iotstar.entity.User;

@Component
public class AuthInterceptor implements HandlerInterceptor {

    @Override
    public boolean preHandle(HttpServletRequest request, HttpServletResponse response, Object handler) throws Exception {
        HttpSession session = request.getSession(false);
        User currentUser = (session != null) ? (User) session.getAttribute("currentUser") : null;

        if (currentUser == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return false;
        }

        String uri = request.getRequestURI();
        String roleName = (currentUser.getRole() != null) ? currentUser.getRole().getName() : "";
        if (uri.startsWith(request.getContextPath() + "/admin") && !"ADMIN".equalsIgnoreCase(roleName)) {
            response.sendRedirect(request.getContextPath() + "/?error=access_denied");
            return false;
        }

        return true;
    }
}
