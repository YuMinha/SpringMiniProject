package com.mycom.myapp.common;

import org.springframework.stereotype.Component;
import org.springframework.web.servlet.HandlerInterceptor;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@Component
public class LoginInterceptor implements HandlerInterceptor {

	@Override
	public boolean preHandle(HttpServletRequest request, HttpServletResponse response, Object handler) throws Exception {

		System.out.println("LoginInterceptor >> preHandle");
		
		HttpSession session = request.getSession();
		String userEmail = (String) session.getAttribute("userEmail");
		
		if(userEmail == null) {
			System.out.println("LoginInterceptor >> preHandle : 로그인 페이지로 이동");
			response.sendRedirect("/pages/login");
			return false;
		}
		
		return true;
	}
}