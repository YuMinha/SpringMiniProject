package com.mycom.myapp.orders.service;

import java.util.List;

import com.mycom.myapp.orders.dto.OrdersDto;

public interface OrdersService {
	List<OrdersDto> listOrders();
	OrdersDto detailOrders(int orderid);
	int insertOrders(OrdersDto ordersDto);
	int updateOrders(OrdersDto ordersDto);
	int deleteOrders(int orderid);
	int getNextOrderid();
}
