package com.mycom.myapp.orders.service;

import java.util.List;

import org.springframework.stereotype.Service;

import com.mycom.myapp.orders.dao.OrdersDao;
import com.mycom.myapp.orders.dto.OrdersDto;

@Service
public class OrdersServiceImpl implements OrdersService {

	private final OrdersDao ordersDao;

	public OrdersServiceImpl(OrdersDao ordersDao) {
		this.ordersDao = ordersDao;
	}

	@Override
	public List<OrdersDto> listOrders() {
		return ordersDao.listOrders();
	}

	@Override
	public OrdersDto detailOrders(int orderid) {
		return ordersDao.detailOrders(orderid);
	}

	@Override
	public int insertOrders(OrdersDto ordersDto) {
		if (ordersDto.getOrderid() <= 0) {
			ordersDto.setOrderid(ordersDao.getNextOrderid());
		}
		return ordersDao.insertOrders(ordersDto);
	}

	@Override
	public int updateOrders(OrdersDto ordersDto) {
		return ordersDao.updateOrders(ordersDto);
	}

	@Override
	public int deleteOrders(int orderid) {
		return ordersDao.deleteOrders(orderid);
	}

	@Override
	public int getNextOrderid() {
		return ordersDao.getNextOrderid();
	}
}
