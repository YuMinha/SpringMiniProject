package com.mycom.myapp.customers.controller;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;

import com.mycom.myapp.customers.dto.CustomerDto;
import com.mycom.myapp.customers.dto.CustomerResultDto;
import com.mycom.myapp.customers.service.CustomerService;

@Controller
@ResponseBody
@RequestMapping("/customers")
public class CustomerController {
	
	private final CustomerService customerService;
	
	public CustomerController(CustomerService customerService) {
		this.customerService = customerService;
	}
	
	@GetMapping("/list")
	public List<CustomerDto> listCustomer() {
		List<CustomerDto> customerList = customerService.listCustomer();
		return customerList;
	}
	
	@GetMapping("/search")
	public List<CustomerDto> listCustomerLike(@RequestParam("searchWord") String searchWord) {
		List<CustomerDto> customerList = customerService.listCustomerLike(searchWord);
		return customerList;
	}
	
	@GetMapping("/detail/{custId}")
	public CustomerDto detailCustomer(@PathVariable Integer custId) {
		CustomerDto customerDto = customerService.detailCustomer(custId); // 만약 서비스에 없다면 추가 구현 필요
		return customerDto;
	}
	
	@PostMapping("/register")
	public CustomerResultDto registerCustomer(CustomerDto customerDto) {
		return customerService.registerCustomer(customerDto);
	}
	
	@PostMapping("/update")
	public CustomerResultDto updateCustomer(CustomerDto customerDto) {
		return customerService.updateCustomer(customerDto);
	}
	
	@GetMapping("/delete/{custId}")
	public Map<String, String> deleteCustomer(@PathVariable Integer custId) {
		int ret = customerService.deleteCustomer(custId); // 만약 서비스에 없다면 추가 구현 필요
		Map<String, String> map = new HashMap<>();
		if(ret == 1) {
			map.put("result", "success");
		} else {
			map.put("result", "fail");
		}
		return map;
	}
}