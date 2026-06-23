
package com.mycom.myapp.auth.service;

import java.util.Optional;

import org.springframework.stereotype.Service;

import com.mycom.myapp.auth.dao.LoginDao;
import com.mycom.myapp.customers.dto.CustomerDto;

@Service
public class LoginServiceImpl implements LoginService {
	
	private final LoginDao loginDao;
	
	public LoginServiceImpl(LoginDao loginDao) {
		this.loginDao = loginDao;
	}
	
	@Override
	public Optional<CustomerDto> login(CustomerDto customerDto) {
		CustomerDto dto = loginDao.login(customerDto.getEmail());
		
		if( dto != null && customerDto.getPassword().equals(dto.getPassword())) {
			dto.setPassword(null);
			return Optional.of(dto);
		}
		
		return Optional.empty();
	}
}
