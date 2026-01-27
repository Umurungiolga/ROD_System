package com.rods.carcompany.service;

import com.rods.carcompany.dto.BookingRequest;
import com.rods.carcompany.model.Booking;
import com.rods.carcompany.model.Car;
import com.rods.carcompany.model.User;
import com.rods.carcompany.repository.BookingRepository;
import com.rods.carcompany.repository.CarRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.temporal.ChronoUnit;
import java.util.List;
import java.util.Optional;

@Service
@RequiredArgsConstructor
public class BookingService {
    private final BookingRepository bookingRepository;
    private final CarRepository carRepository;
    private final UserService userService;

    public List<Booking> getAllBookings() {
        return bookingRepository.findAll();
    }

    public List<Booking> getBookingsByUserId(Long userId) {
        return bookingRepository.findByUserId(userId);
    }

    public Optional<Booking> getBookingById(Long id) {
        return bookingRepository.findById(id);
    }

    @Transactional
    public Booking createBooking(BookingRequest request, Long userId) {
        Car car = carRepository.findById(request.getCarId())
                .orElseThrow(() -> new RuntimeException("Car not found with id: " + request.getCarId()));

        if (!car.getAvailable() || !car.getForRent()) {
            throw new RuntimeException("Car is not available for rent");
        }

        User user = userService.findById(userId);

        long days = ChronoUnit.DAYS.between(request.getStartDate(), request.getEndDate());
        if (days <= 0) {
            throw new RuntimeException("End date must be after start date");
        }

        double totalPrice = car.getPrice() * days;

        Booking booking = Booking.builder()
                .car(car)
                .user(user)
                .startDate(request.getStartDate())
                .endDate(request.getEndDate())
                .totalPrice(totalPrice)
                .status("PENDING")
                .notes(request.getNotes())
                .build();

        booking = bookingRepository.save(booking);

        // Update car status
        car.setStatus("RENTED");
        car.setAvailable(false);
        carRepository.save(car);

        return booking;
    }

    public Booking updateBookingStatus(Long id, String status) {
        Booking booking = bookingRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Booking not found with id: " + id));
        booking.setStatus(status);
        return bookingRepository.save(booking);
    }

    public void deleteBooking(Long id) {
        bookingRepository.deleteById(id);
    }
} 