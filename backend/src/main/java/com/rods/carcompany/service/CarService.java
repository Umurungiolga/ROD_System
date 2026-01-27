package com.rods.carcompany.service;

import com.rods.carcompany.model.Car;
import com.rods.carcompany.repository.CarRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

@Service
@RequiredArgsConstructor
public class CarService {
    private final CarRepository carRepository;

    public List<Car> getAllCars() {
        return carRepository.findAll();
    }

    public List<Car> getAvailableCars() {
        return carRepository.findByAvailableTrueAndStatus("AVAILABLE");
    }

    public List<Car> getCarsForRent() {
        return carRepository.findByForRentTrueAndAvailableTrue();
    }

    public List<Car> getCarsForSale() {
        return carRepository.findByForSaleTrueAndAvailableTrue();
    }

    public Optional<Car> getCarById(Long id) {
        return carRepository.findById(id);
    }

    public Car saveCar(Car car) {
        return carRepository.save(car);
    }

    public void deleteCar(Long id) {
        carRepository.deleteById(id);
    }

    public Car updateCarStatus(Long id, String status) {
        Car car = carRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Car not found with id: " + id));
        car.setStatus(status);
        car.setAvailable(status.equals("AVAILABLE"));
        return carRepository.save(car);
    }
} 