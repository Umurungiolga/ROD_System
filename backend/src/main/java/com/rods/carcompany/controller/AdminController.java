package com.rods.carcompany.controller;

import com.rods.carcompany.model.Booking;
import com.rods.carcompany.model.Car;
import com.rods.carcompany.model.Purchase;
import com.rods.carcompany.repository.BookingRepository;
import com.rods.carcompany.repository.CarRepository;
import com.rods.carcompany.repository.PurchaseRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.HashMap;
import java.util.Map;

@RestController
@RequestMapping("/api/admin")
@RequiredArgsConstructor
@PreAuthorize("hasRole('ADMIN')")
public class AdminController {
    private final CarRepository carRepository;
    private final BookingRepository bookingRepository;
    private final PurchaseRepository purchaseRepository;

    @GetMapping("/stats")
    public ResponseEntity<Map<String, Object>> getStats() {
        Map<String, Object> stats = new HashMap<>();
        
        long totalCars = carRepository.count();
        long availableCars = carRepository.findByAvailableTrueAndStatus("AVAILABLE").size();
        long rentedCars = carRepository.findByAvailableTrueAndStatus("RENTED").size();
        long soldCars = carRepository.findByAvailableTrueAndStatus("SOLD").size();
        
        long totalBookings = bookingRepository.count();
        long activeBookings = bookingRepository.findAll().stream()
                .filter(b -> b.getStatus().equals("ACTIVE") || b.getStatus().equals("CONFIRMED"))
                .count();
        
        long totalPurchases = purchaseRepository.count();
        long completedPurchases = purchaseRepository.findAll().stream()
                .filter(p -> p.getStatus().equals("COMPLETED"))
                .count();
        
        double totalRevenue = purchaseRepository.findAll().stream()
                .filter(p -> p.getStatus().equals("COMPLETED"))
                .mapToDouble(Purchase::getPrice)
                .sum();
        
        double totalRentalRevenue = bookingRepository.findAll().stream()
                .filter(b -> b.getStatus().equals("COMPLETED"))
                .mapToDouble(Booking::getTotalPrice)
                .sum();
        
        stats.put("totalCars", totalCars);
        stats.put("availableCars", availableCars);
        stats.put("rentedCars", rentedCars);
        stats.put("soldCars", soldCars);
        stats.put("totalBookings", totalBookings);
        stats.put("activeBookings", activeBookings);
        stats.put("totalPurchases", totalPurchases);
        stats.put("completedPurchases", completedPurchases);
        stats.put("totalRevenue", totalRevenue);
        stats.put("totalRentalRevenue", totalRentalRevenue);
        stats.put("totalRevenueCombined", totalRevenue + totalRentalRevenue);
        
        return ResponseEntity.ok(stats);
    }
}
