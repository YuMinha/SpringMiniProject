package com.mycom.myapp.auth.controller;

import java.util.HashMap;
import java.util.Map;
import java.util.Optional;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.ResponseBody;

import com.mycom.myapp.auth.service.LoginService;
import com.mycom.myapp.customers.dto.CustomerDto;

import jakarta.servlet.http.HttpSession;

@Controller
@ResponseBody
@RequestMapping("/auth")
public class LoginController {

	private final LoginService loginService;
	
	public LoginController(LoginService loginService) {
		this.loginService = loginService;
	}

	@PostMapping("/login")
	public Map<String, String> login(CustomerDto dto, HttpSession session){
		Map<String, String> map = new HashMap<>();
		Optional<CustomerDto> optional = loginService.login(dto);
		
		optional.ifPresentOrElse(
				customerDto -> {
					session.setAttribute("customerDto", customerDto);
					map.put("result", "success");
					System.out.println("-> [성공] 세션에 DTO 저장 완료!");
				},
			() -> {
				map.put("result", "fail");
			}
		);
		
		return map;
	}
}