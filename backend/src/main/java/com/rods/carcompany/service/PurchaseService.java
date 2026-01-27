package com.rods.carcompany.service;

import com.rods.carcompany.dto.PurchaseRequest;
import com.rods.carcompany.model.Car;
import com.rods.carcompany.model.Purchase;
import com.rods.carcompany.model.User;
import com.rods.carcompany.repository.CarRepository;
import com.rods.carcompany.repository.PurchaseRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.Optional;

@Service
@RequiredArgsConstructor
public class PurchaseService {
    private final PurchaseRepository purchaseRepository;
    private final CarRepository carRepository;
    private final UserService userService;

    public List<Purchase> getAllPurchases() {
        return purchaseRepository.findAll();
    }

    public List<Purchase> getPurchasesByUserId(Long userId) {
        return purchaseRepository.findByUserId(userId);
    }

    public Optional<Purchase> getPurchaseById(Long id) {
        return purchaseRepository.findById(id);
    }

    @Transactional
    public Purchase createPurchase(PurchaseRequest request, Long userId) {
        Car car = carRepository.findById(request.getCarId())
                .orElseThrow(() -> new RuntimeException("Car not found with id: " + request.getCarId()));

        if (!car.getAvailable() || !car.getForSale()) {
            throw new RuntimeException("Car is not available for sale");
        }

        User user = userService.findById(userId);

        Purchase purchase = Purchase.builder()
                .car(car)
                .user(user)
                .price(car.getPrice())
                .status("PENDING")
                .paymentMethod(request.getPaymentMethod())
                .notes(request.getNotes())
                .build();

        purchase = purchaseRepository.save(purchase);

        // Update car status
        car.setStatus("SOLD");
        car.setAvailable(false);
        carRepository.save(car);

        return purchase;
    }

    public Purchase updatePurchaseStatus(Long id, String status) {
        Purchase purchase = purchaseRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Purchase not found with id: " + id));
        purchase.setStatus(status);
        return purchaseRepository.save(purchase);
    }

    public void deletePurchase(Long id) {
        purchaseRepository.deleteById(id);
    }
}

