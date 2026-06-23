package com.mycom.myapp.customers.dao;

import java.util.List;

import org.apache.ibatis.annotations.Mapper;

import com.mycom.myapp.customers.dto.CustomerDto;

@Mapper
public interface CustomerDao {
	List<CustomerDto> listCustomer();
	CustomerDto detailCustomer(int custid);
	List<CustomerDto> listCustomerLike(String searchWord);
	int registerCustomer(CustomerDto customerDto); // registerCustomer
	int updateCustomer(CustomerDto customerDto);
	int deleteCustomer(int custid);
}
