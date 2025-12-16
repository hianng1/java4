package com.example.demo.Config;

import org.springframework.stereotype.Component;
import org.springframework.web.servlet.HandlerInterceptor;
import com.example.demo.Model.User;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@Component
public class AuthInterceptor implements HandlerInterceptor {
    @Override
    public boolean preHandle(HttpServletRequest request, HttpServletResponse response, Object handler) throws Exception {
        User user = (User) request.getSession().getAttribute("user_logged");

        // 1. Kiểm tra đăng nhập chung
        if (user == null) {
            response.sendRedirect("/user/login");
            return false;
        }

        // 2. Kiểm tra phân quyền Admin cho các thao tác thay đổi dữ liệu 
        String uri = request.getRequestURI();
        if (uri.contains("/create") || uri.contains("/edit") || uri.contains("/delete")) {
            if (!user.isAdmin()) { // Nếu không phải admin 
                response.sendRedirect("/user/index?error=NoPermission");
                return false;
            }
        }
        
        return true;
    }
}