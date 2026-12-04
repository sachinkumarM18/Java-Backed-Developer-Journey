package com.ecom.service;

import java.time.LocalDate;
import java.util.UUID;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.ecom.entity.OrderEntity;
import com.ecom.repository.OrderRepository;
import com.ecom.request.OrderRequest;
import com.ecom.response.OrderResponse;

@Service
public class OrderService {

	@Autowired
	private OrderRepository orderRepository;

	// PLACE ORDER
	public OrderResponse doOrder(OrderRequest request) {

		// Step 1: Create Entity object
		OrderEntity orderEntity = new OrderEntity();

		// Step 2: Generate unique Order ID
		orderEntity.setOrderId("ORD" + UUID.randomUUID().toString().substring(0, 8).toUpperCase());

		// Step 3: Copy request data into Entity
		orderEntity.setCustomerName(request.getCustomerName());
		orderEntity.setMobileNumber(request.getMobileNumber());
		orderEntity.setProductName(request.getProductName());
		orderEntity.setProductQuantity(request.getProductQuantity());
		orderEntity.setDeliveryAddress(request.getDeliveryAddress());

		// Step 4: Set order date and initial status
		orderEntity.setOrderDate(LocalDate.now());
		orderEntity.setOrderStatus("PLACED");

		// Step 5: Save order in database
		OrderEntity savedOrder = orderRepository.save(orderEntity);

		// Step 6: Prepare response object
		OrderResponse response = new OrderResponse();

		response.setOrderId(savedOrder.getOrderId());
		response.setCustomerName(savedOrder.getCustomerName());
		response.setMobileNumber(savedOrder.getMobileNumber());
		response.setProductName(savedOrder.getProductName());
		response.setProductQuantity(savedOrder.getProductQuantity());
		response.setDeliveryAddress(savedOrder.getDeliveryAddress());
		response.setOrderDate(savedOrder.getOrderDate().toString());
		response.setOrderStatus(savedOrder.getOrderStatus());
		response.setMessage("Order placed successfully.");

		return response;
	}

	// GET ORDER STATUS
	public OrderResponse getOrderStatus(String orderId) {

		// Step 1: Find order using Order ID
		OrderEntity orderEntity = orderRepository.findById(orderId).orElse(null);

		// Step 2: Check whether order exists
		if (orderEntity == null) {
			return null;
		}

		// Step 3: Prepare response
		OrderResponse response = new OrderResponse();

		response.setOrderId(orderEntity.getOrderId());
		response.setCustomerName(orderEntity.getCustomerName());
		response.setMobileNumber(orderEntity.getMobileNumber());
		response.setProductName(orderEntity.getProductName());
		response.setProductQuantity(orderEntity.getProductQuantity());
		response.setDeliveryAddress(orderEntity.getDeliveryAddress());
		response.setOrderDate(orderEntity.getOrderDate().toString());
		response.setOrderStatus(orderEntity.getOrderStatus());

		return response;
	}
}