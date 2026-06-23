package com.mycom.myapp.customers.dao;

import java.util.List;
import org.apache.ibatis.annotations.Mapper;
import com.mycom.myapp.customers.dto.CustomerDto;
import com.mycom.myapp.customers.dto.CustomerParamDto;

@Mapper
public interface CustomerDao {
	List<CustomerDto> listCustomer(CustomerParamDto paramDto);
	int listCustomerTotalCount(CustomerParamDto paramDto);
	CustomerDto detailCustomer(int custId);
	int insertCustomer(CustomerDto customerDto);
	int updateCustomer(CustomerDto customerDto);
	int deleteCustomer(int custId);
}