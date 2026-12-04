package com.zepto.order.service;

import org.springframework.stereotype.Service;

import com.zepto.order.response.OrderStatusResponse;

@Service
public class OrderService {
	public OrderStatusResponse getOrderStatus(String orderId) {
		OrderStatusResponse orderStatusResponse = new OrderStatusResponse();

		orderStatusResponse.setMessage("Your Order has been Delivered");
		orderStatusResponse.setOrderId(orderId);
		orderStatusResponse.setOrderNumber(orderId);
		orderStatusResponse.setOrderStatus("DELIVERED");
		orderStatusResponse.setPaymentStatus("PAID");

		return orderStatusResponse;
	}
}
