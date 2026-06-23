package com.mycom.myapp.orders.controller;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.ResponseBody;

import com.mycom.myapp.orders.dto.OrdersDto;
import com.mycom.myapp.orders.service.OrdersService;

@Controller
@ResponseBody
@RequestMapping("/orders")
public class OrdersController {

	private final OrdersService ordersService;

	public OrdersController(OrdersService ordersService) {
		this.ordersService = ordersService;
	}

	@GetMapping("/list")
	public List<OrdersDto> listOrders() {
		return ordersService.listOrders();
	}

	@GetMapping("/detail/{orderid}")
	public OrdersDto detailOrders(@PathVariable Integer orderid) {
		return ordersService.detailOrders(orderid);
	}

	@GetMapping("/next-id")
	public Map<String, Integer> nextOrderid() {
		Map<String, Integer> map = new HashMap<>();
		map.put("orderid", ordersService.getNextOrderid());
		return map;
	}

	@PostMapping("/insert")
	public Map<String, String> insertOrders(OrdersDto ordersDto) {
		return resultMap(ordersService.insertOrders(ordersDto));
	}

	@PostMapping("/update")
	public Map<String, String> updateOrders(OrdersDto ordersDto) {
		return resultMap(ordersService.updateOrders(ordersDto));
	}

	@GetMapping("/delete/{orderid}")
	public Map<String, String> deleteOrders(@PathVariable Integer orderid) {
		return resultMap(ordersService.deleteOrders(orderid));
	}

	private Map<String, String> resultMap(int affectedRows) {
		Map<String, String> map = new HashMap<>();
		map.put("result", affectedRows == 1 ? "success" : "fail");
		return map;
	}
}
