package com.mycom.myapp.orders.dao;

import java.util.List;
import org.apache.ibatis.annotations.Mapper;
import com.mycom.myapp.orders.dto.OrdersDto;
import com.mycom.myapp.orders.dto.OrdersParamDto;

@Mapper
public interface OrdersDao {
	List<OrdersDto> listOrders(OrdersParamDto paramDto);
	int listOrdersTotalCount(OrdersParamDto paramDto);
	OrdersDto detailOrders(int orderId);
	int nextOrderid();
	int insertOrders(OrdersDto ordersDto);
	int updateOrders(OrdersDto ordersDto);
	int deleteOrders(int orderId);
}