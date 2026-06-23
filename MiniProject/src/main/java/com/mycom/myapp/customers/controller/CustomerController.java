package com.mycom.myapp.customers.controller;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import com.mycom.myapp.customers.dto.CustomerDto;
import com.mycom.myapp.customers.dto.CustomerParamDto;
import com.mycom.myapp.customers.dto.CustomerResultDto;
import com.mycom.myapp.customers.service.CustomerService;

@RestController
@RequestMapping("/customers")
public class CustomerController {

	private final CustomerService customerService;
	public CustomerController(CustomerService customerService) {
		this.customerService = customerService;
	}

	@GetMapping("/list")
	public CustomerResultDto listCustomer(CustomerParamDto paramDto) {
		if (paramDto.getLimit() == null) paramDto.setLimit(10);
		if (paramDto.getOffset() == null) paramDto.setOffset(0);
		
		return customerService.listCustomer(paramDto);
	}

	@GetMapping("/detail/{custId}")
	public CustomerResultDto detailCustomer(@PathVariable int custId) {
		return customerService.detailCustomer(custId);
	}

	@PostMapping("/insert")
	public CustomerResultDto insertCustomer(CustomerDto customerDto) {
		return customerService.insertCustomer(customerDto);
	}

	@PostMapping("/update")
	public CustomerResultDto updateCustomer(CustomerDto customerDto) {
		return customerService.updateCustomer(customerDto);
	}

	@GetMapping("/delete/{custId}")
	public CustomerResultDto deleteCustomer(@PathVariable int custId) {
		return customerService.deleteCustomer(custId);
	}
}