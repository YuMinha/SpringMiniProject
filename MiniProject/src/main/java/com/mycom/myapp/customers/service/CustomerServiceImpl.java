package com.mycom.myapp.customers.service;

import java.util.List;
import org.springframework.stereotype.Service;
import com.mycom.myapp.customers.dao.CustomerDao;
import com.mycom.myapp.customers.dto.CustomerDto;
import com.mycom.myapp.customers.dto.CustomerParamDto;
import com.mycom.myapp.customers.dto.CustomerResultDto;

@Service
public class CustomerServiceImpl implements CustomerService {

	private final CustomerDao customerDao;
	public CustomerServiceImpl(CustomerDao customerDao) {
		this.customerDao = customerDao;
	}

	@Override
	public CustomerResultDto listCustomer(CustomerParamDto paramDto) {
		CustomerResultDto customerResultDto = new CustomerResultDto();
		try {
			List<CustomerDto> list = customerDao.listCustomer(paramDto);
			int count = customerDao.listCustomerTotalCount(paramDto);

			customerResultDto.setList(list);
			customerResultDto.setCount(count);
			customerResultDto.setResult("success");
		} catch (Exception e) {
			e.printStackTrace();
			customerResultDto.setResult("fail");
		}
		return customerResultDto;
	}

	@Override
	public CustomerResultDto detailCustomer(int custId) {
		CustomerResultDto customerResultDto = new CustomerResultDto();
		try {
			CustomerDto customerDto = customerDao.detailCustomer(custId);
			customerResultDto.setDto(customerDto);
			customerResultDto.setResult("success");
		} catch (Exception e) {
			e.printStackTrace();
			customerResultDto.setResult("fail");
		}
		return customerResultDto;
	}

	@Override
	public CustomerResultDto insertCustomer(CustomerDto customerDto) {
		CustomerResultDto customerResultDto = new CustomerResultDto();
		try {
			int ret = customerDao.insertCustomer(customerDto);
			if (ret == 1) customerResultDto.setResult("success");
			else customerResultDto.setResult("fail");
		} catch (Exception e) {
			e.printStackTrace();
			customerResultDto.setResult("fail");
		}
		return customerResultDto;
	}

	@Override
	public CustomerResultDto updateCustomer(CustomerDto customerDto) {
		CustomerResultDto customerResultDto = new CustomerResultDto();
		try {
			int ret = customerDao.updateCustomer(customerDto);
			if (ret == 1) customerResultDto.setResult("success");
			else customerResultDto.setResult("fail");
		} catch (Exception e) {
			e.printStackTrace();
			customerResultDto.setResult("fail");
		}
		return customerResultDto;
	}

	@Override
	public CustomerResultDto deleteCustomer(int custId) {
		CustomerResultDto customerResultDto = new CustomerResultDto();
		try {
			int ret = customerDao.deleteCustomer(custId);
			if (ret == 1) customerResultDto.setResult("success");
			else customerResultDto.setResult("fail");
		} catch (Exception e) {
			e.printStackTrace();
			customerResultDto.setResult("fail");
		}
		return customerResultDto;
	}
}