package com.mycom.myapp.customers.service;

import java.util.List;

import com.mycom.myapp.customers.dto.CustomerDto;
import com.mycom.myapp.customers.dto.CustomerResultDto;

public interface CustomerService {
	List<CustomerDto> listCustomer();
	List<CustomerDto> listCustomerLike(String searchWord);
	CustomerDto detailCustomer(int custid);
	CustomerResultDto registerCustomer(CustomerDto customerDto);
	CustomerResultDto updateCustomer(CustomerDto customerDto);
	int deleteCustomer(int custid);
}
