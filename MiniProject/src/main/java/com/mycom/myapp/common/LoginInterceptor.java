package com.mycom.myapp.common;

import org.springframework.stereotype.Component;
import org.springframework.web.servlet.HandlerInterceptor;

import com.mycom.myapp.customers.dto.CustomerDto;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@Component
public class LoginInterceptor implements HandlerInterceptor {
	private final String jsonStr = "{\"result\":\"login\"}";
	@Override
	public boolean preHandle(HttpServletRequest request, HttpServletResponse response, Object handler) throws Exception {

		System.out.println("LoginInterceptor >> preHandle");
		
		HttpSession session = request.getSession();
		CustomerDto customerDto = (CustomerDto) session.getAttribute("customerDto");
		
		if(customerDto == null) {
			if( "true".equals(request.getHeader("ajax")) ){
				System.out.println("LoginInterceptor >> Ajax Request : 로그인 페이지로 이동");
				response.getWriter().write(jsonStr);
			} else {
				System.out.println("LoginInterceptor >> preHandle : 로그인 페이지로 이동");
				response.sendRedirect("/pages/login");
			}
			return false;
		}
		
		return true;
	}
}