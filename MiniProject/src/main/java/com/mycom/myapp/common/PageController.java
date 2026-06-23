package com.mycom.myapp.common;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ExceptionHandler;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;

@Controller
@RequestMapping("/pages")
public class PageController {
	
	@GetMapping("/register")
	public String register() {
		return "register";
	}
	
	@GetMapping("/login")
	public String login() {
		return "login";
	}
	
	@GetMapping("/main")
	public String main() {
		return "main";
	}
	
	@GetMapping("/books")
	public String book() {
		return "books";
	}
	
	@GetMapping("/customers")
	public String customer() {
		return "customers";
	}
	
	@GetMapping("/orders")
	public String order() {
		return "orders";
	}
	
	@GetMapping("/logout")
	public String logout(HttpSession session) {
		// session 정리
		session.invalidate();
		// 추가 백엔드 작업이 필요한 경우, 프론트는 javascript 로, 백엔드는 LoginController 같은 data 요청, 응답 처리하는 구조가 더 낫다.
		return "redirect:/pages/login";
	}
	
	// error 페이지로 이동하는 예외 처리
	@ExceptionHandler(Exception.class) // 이 컨트롤러에서 발생하는 모든 예외는 이곳에서 처리
	public String pageExceptionHandler(Exception ex, Model model, HttpServletRequest request) {
		// 필요한 처리
		System.out.println("pageExceptionHandler : " + ex.getMessage());
		model.addAttribute("exception", ex);
		model.addAttribute("requestURI", request.getRequestURI());
		// 더 많은 작업....
		return "error"; // error.jsp forward
	}
}
