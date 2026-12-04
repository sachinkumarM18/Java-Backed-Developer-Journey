package com.rapido.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.rapido.entity.BookingEntity;
import com.rapido.repository.BookingRepository;
import com.rapido.request.BookingRequest;
import com.rapido.response.BookingResponse;

@Service
public class BookingService {

	@Autowired
	BookingRepository bookingRepository;

	public BookingResponse doRideBooking(BookingRequest bookingRequest) {
		System.out.println("Booking Request =============== ");
		BookingEntity bookingEntity = new BookingEntity();
		bookingEntity.setCustomerName(bookingRequest.getCustomerName());
		bookingEntity.setPickupLocation(bookingRequest.getPickupLocation());
		bookingEntity.setDropLocation(bookingRequest.getDropLocation());
		bookingEntity.setVehicleType(bookingRequest.getVehicleType());
		bookingEntity.setEstimatedFare(bookingRequest.getEstimatedFare());

		BookingEntity bookingEntityResponse = bookingRepository.save(bookingEntity);
		if (bookingEntityResponse.getId() > 0) {
			System.out.println("Booking done... and Booking id is : " + bookingEntityResponse.getId());
		}
		BookingResponse response = new BookingResponse();
		response.setBookingId(bookingEntityResponse.getId() + " ");
		response.setDriverName("Abhay Babu");
		response.setCustomerName(bookingEntityResponse.getCustomerName());
		response.setBookingStatus("CONFIRMED");
		response.setMessage("Your Ride has Been Book Successfully....");

		return response;
	}
}
