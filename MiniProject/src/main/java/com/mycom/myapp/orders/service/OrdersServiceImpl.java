package com.mycom.myapp.orders.service;

import java.util.List;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.transaction.interceptor.TransactionAspectSupport;
import com.mycom.myapp.orders.dao.OrdersDao;
import com.mycom.myapp.orders.dto.OrdersDto;
import com.mycom.myapp.orders.dto.OrdersParamDto;
import com.mycom.myapp.orders.dto.OrdersResultDto;

@Service
public class OrdersServiceImpl implements OrdersService {

	private final OrdersDao ordersDao;
	public OrdersServiceImpl(OrdersDao ordersDao) {
		this.ordersDao = ordersDao;
	}

	@Override
	public OrdersResultDto listOrders(OrdersParamDto paramDto) {
		OrdersResultDto ordersResultDto = new OrdersResultDto();
		try {
			List<OrdersDto> list = ordersDao.listOrders(paramDto);
			int count = ordersDao.listOrdersTotalCount(paramDto);

			ordersResultDto.setList(list);
			ordersResultDto.setCount(count);
			ordersResultDto.setResult("success");
		} catch (Exception e) {
			e.printStackTrace();
			ordersResultDto.setResult("fail");
		}
		return ordersResultDto;
	}

	@Override
	public OrdersResultDto detailOrders(int orderId) {
		OrdersResultDto ordersResultDto = new OrdersResultDto();
		try {
			OrdersDto ordersDto = ordersDao.detailOrders(orderId);
			ordersResultDto.setDto(ordersDto);
			ordersResultDto.setResult("success");
		} catch (Exception e) {
			e.printStackTrace();
			ordersResultDto.setResult("fail");
		}
		return ordersResultDto;
	}

	@Override
	public OrdersResultDto nextOrderid() {
		OrdersResultDto ordersResultDto = new OrdersResultDto();
		try {
			int nextId = ordersDao.nextOrderid();
			ordersResultDto.setOrderid(nextId);
			ordersResultDto.setResult("success");
		} catch (Exception e) {
			e.printStackTrace();
			ordersResultDto.setResult("fail");
		}
		return ordersResultDto;
	}

	@Override
	public OrdersResultDto insertOrders(OrdersDto ordersDto) {
		OrdersResultDto ordersResultDto = new OrdersResultDto();
		try {
			int ret = ordersDao.insertOrders(ordersDto);
			if (ret == 1) ordersResultDto.setResult("success");
			else ordersResultDto.setResult("fail");
		} catch (Exception e) {
			e.printStackTrace();
			ordersResultDto.setResult("fail");
		}
		return ordersResultDto;
	}

	@Override
	public OrdersResultDto updateOrders(OrdersDto ordersDto) {
		OrdersResultDto ordersResultDto = new OrdersResultDto();
		try {
			int ret = ordersDao.updateOrders(ordersDto);
			if (ret == 1) ordersResultDto.setResult("success");
			else ordersResultDto.setResult("fail");
		} catch (Exception e) {
			e.printStackTrace();
			ordersResultDto.setResult("fail");
		}
		return ordersResultDto;
	}

	@Override
	@Transactional
	public OrdersResultDto deleteOrders(int orderId) {
		OrdersResultDto ordersResultDto = new OrdersResultDto();
		try {
			int ret = ordersDao.deleteOrders(orderId);
			if (ret == 1) ordersResultDto.setResult("success");
			else ordersResultDto.setResult("fail");
		} catch (Exception e) {
			e.printStackTrace();
			ordersResultDto.setResult("fail");
			TransactionAspectSupport.currentTransactionStatus().setRollbackOnly();
		}
		return ordersResultDto;
	}
}