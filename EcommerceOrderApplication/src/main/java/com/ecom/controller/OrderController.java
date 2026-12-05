package com.ecom.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.ecom.request.OrderRequest;
import com.ecom.response.OrderResponse;
import com.ecom.service.OrderService;

@Controller
public class OrderController {
	@Autowired
	private OrderService orderService;

	// Open Place Order Page
	@GetMapping("/place-order")
	public String showOrderPage(Model model) {
		model.addAttribute("orderRequest", new OrderRequest());
		return "place-order";
	}

	// Submit Order
	@PostMapping("/place-order")
	public String placeOrder(@ModelAttribute("orderRequest") OrderRequest orderRequest, Model model) {
		OrderResponse response = orderService.doOrder(orderRequest);
		model.addAttribute("order", response);
		return "order-success";
	}

	// Open Track Order Page
	@GetMapping("/track-order")
	public String showTrackOrderPage() {
		return "track-order";
	}

	// Track Order
	@PostMapping("/track-order")
	public String trackOrder(@RequestParam("orderId") String orderId, Model model) {
		OrderResponse response = orderService.getOrderStatus(orderId);
		model.addAttribute("order", response);
		return "order-details";
	}
}