package com.mycom.myapp.orders.service;

import com.mycom.myapp.orders.dto.OrdersDto;
import com.mycom.myapp.orders.dto.OrdersParamDto;
import com.mycom.myapp.orders.dto.OrdersResultDto;

public interface OrdersService {
	OrdersResultDto listOrders(OrdersParamDto paramDto);
	OrdersResultDto detailOrders(int orderId);
	OrdersResultDto nextOrderid();
	OrdersResultDto insertOrders(OrdersDto ordersDto);
	OrdersResultDto updateOrders(OrdersDto ordersDto);
	OrdersResultDto deleteOrders(int orderId);
}