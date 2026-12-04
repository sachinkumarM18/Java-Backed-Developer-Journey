package com.zepto.order.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.ModelAndView;

import com.zepto.order.response.OrderStatusResponse;
import com.zepto.order.service.OrderService;

@Controller
public class OrderController {
//	@Autowired
//	OrderService orderService;

	private final OrderService orderService;

	public OrderController(OrderService orderService) {
		super();
		this.orderService = orderService;
	} 

	@GetMapping("orderStatus")
	public ModelAndView orderStatus(@RequestParam("orderId") String orderId) {
		System.out.println(" Received request for order : " + orderId);
		OrderStatusResponse orderStatusResponse = orderService.getOrderStatus(orderId);
		ModelAndView modelAndView = new ModelAndView();
		modelAndView.setViewName("order-status");
		modelAndView.addObject("orderResponse", orderStatusResponse);
		return modelAndView; // /WEB-INF/views/order-status.jsp
	}
 
}
