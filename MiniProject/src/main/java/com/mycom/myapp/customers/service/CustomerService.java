package com.mycom.myapp.customers.service;

import com.mycom.myapp.customers.dto.CustomerDto;
import com.mycom.myapp.customers.dto.CustomerParamDto;
import com.mycom.myapp.customers.dto.CustomerResultDto;

public interface CustomerService {
	CustomerResultDto listCustomer(CustomerParamDto paramDto);
	CustomerResultDto detailCustomer(int custId);
	CustomerResultDto insertCustomer(CustomerDto customerDto);
	CustomerResultDto updateCustomer(CustomerDto customerDto);
	CustomerResultDto deleteCustomer(int custId);
}