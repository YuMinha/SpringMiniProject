package com.mycom.myapp.orders.controller;

import java.time.LocalDate;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import com.mycom.myapp.orders.dto.OrdersDto;
import com.mycom.myapp.orders.dto.OrdersParamDto;
import com.mycom.myapp.orders.dto.OrdersResultDto;
import com.mycom.myapp.orders.service.OrdersService;

@RestController
@RequestMapping("/orders")
public class OrdersController {

	private final OrdersService ordersService;
	public OrdersController(OrdersService ordersService) {
		this.ordersService = ordersService;
	}

	@GetMapping("/list")
	public OrdersResultDto listOrders(OrdersParamDto paramDto, String searchOrderDate) {
		if (paramDto.getLimit() == null) paramDto.setLimit(10);
		if (paramDto.getOffset() == null) paramDto.setOffset(0);
		
		if (searchOrderDate != null && !searchOrderDate.isEmpty()) {
			paramDto.setOrderDate(LocalDate.parse(searchOrderDate));
		}
		
		return ordersService.listOrders(paramDto);
	}

	@GetMapping("/detail/{orderId}")
	public OrdersResultDto detailOrders(@PathVariable int orderId) {
		return ordersService.detailOrders(orderId);
	}

	@GetMapping("/next-id")
	public OrdersResultDto nextOrderid() {
		return ordersService.nextOrderid();
	}

	@PostMapping("/insert")
	public OrdersResultDto insertOrders(OrdersDto ordersDto) {
		return ordersService.insertOrders(ordersDto);
	}

	@PostMapping("/update")
	public OrdersResultDto updateOrders(OrdersDto ordersDto) {
		return ordersService.updateOrders(ordersDto);
	}

	@GetMapping("/delete/{orderId}")
	public OrdersResultDto deleteOrders(@PathVariable int orderId) {
		return ordersService.deleteOrders(orderId);
	}
}