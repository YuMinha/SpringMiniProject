package com.mycom.myapp.orders.dao;

import java.util.List;

import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import com.mycom.myapp.orders.dto.OrdersDto;

@Mapper
public interface OrdersDao {
	List<OrdersDto> listOrders();
	OrdersDto detailOrders(@Param("orderid") int orderid);
	int insertOrders(OrdersDto ordersDto);
	int updateOrders(OrdersDto ordersDto);
	int deleteOrders(@Param("orderid") int orderid);
	int getNextOrderid();
}
