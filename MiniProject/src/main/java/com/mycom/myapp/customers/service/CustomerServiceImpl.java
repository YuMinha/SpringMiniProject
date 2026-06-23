package com.mycom.myapp.customers.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.mycom.myapp.customers.dao.CustomerDao;
import com.mycom.myapp.customers.dto.CustomerDto;
import com.mycom.myapp.customers.dto.CustomerResultDto;

@Service
public class CustomerServiceImpl implements CustomerService{

	@Autowired
	CustomerDao customerDao;
	
	@Override
	public List<CustomerDto> listCustomer() {
		return customerDao.listCustomer();
	}

	@Override
	public CustomerDto detailCustomer(int custid) {
		return customerDao.detailCustomer(custid);
	}

	@Override
	public CustomerResultDto registerCustomer(CustomerDto customerDto) {
		CustomerResultDto resultDto = new CustomerResultDto();
        
        if (customerDao.registerCustomer(customerDto) == 1) {
            resultDto.setResult("success");
        } else {
            resultDto.setResult("fail");
        }
        return resultDto;
	}

	@Override
	public CustomerResultDto updateCustomer(CustomerDto customerDto) {
		CustomerResultDto resultDto = new CustomerResultDto();
        
        if (customerDao.updateCustomer(customerDto) == 1) {
            resultDto.setResult("success");
        } else {
            resultDto.setResult("fail");
        }
        return resultDto;
	}

	@Override
	public int deleteCustomer(int custid) {
		return customerDao.deleteCustomer(custid);
	}

	@Override
	public List<CustomerDto> listCustomerLike(String searchWord) {
		return customerDao.listCustomerLike(searchWord);
	}

}
