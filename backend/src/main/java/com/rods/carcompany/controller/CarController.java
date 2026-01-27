package com.rods.carcompany.controller;

import com.rods.carcompany.dto.CarDTO;
import com.rods.carcompany.model.Car;
import com.rods.carcompany.model.User;
import com.rods.carcompany.service.CarService;
import com.rods.carcompany.service.UserService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.stream.Collectors;

@RestController
@RequestMapping("/api/cars")
@RequiredArgsConstructor
public class CarController {
    private final CarService carService;
    private final UserService userService;

    @GetMapping
    public ResponseEntity<List<CarDTO>> getAllCars(
            @RequestParam(required = false) String type,
            @RequestParam(required = false) Boolean forRent,
            @RequestParam(required = false) Boolean forSale) {
        List<Car> cars;
        
        if (forRent != null && forRent) {
            cars = carService.getCarsForRent();
        } else if (forSale != null && forSale) {
            cars = carService.getCarsForSale();
        } else {
            cars = carService.getAllCars();
        }
        
        List<CarDTO> carDTOs = cars.stream()
                .map(CarDTO::fromEntity)
                .collect(Collectors.toList());
        
        return ResponseEntity.ok(carDTOs);
    }

    @GetMapping("/available")
    public ResponseEntity<List<CarDTO>> getAvailableCars() {
        List<CarDTO> carDTOs = carService.getAvailableCars().stream()
                .map(CarDTO::fromEntity)
                .collect(Collectors.toList());
        return ResponseEntity.ok(carDTOs);
    }

    @GetMapping("/{id}")
    public ResponseEntity<CarDTO> getCarById(@PathVariable Long id) {
        return carService.getCarById(id)
                .map(car -> ResponseEntity.ok(CarDTO.fromEntity(car)))
                .orElse(ResponseEntity.notFound().build());
    }

    @PostMapping
    public ResponseEntity<CarDTO> createCar(@RequestBody Car car, Authentication authentication) {
        if (authentication != null) {
            UserDetails userDetails = (UserDetails) authentication.getPrincipal();
            User user = userService.findByEmail(userDetails.getUsername());
            if (user.getRole() != User.Role.ADMIN) {
                return ResponseEntity.status(HttpStatus.FORBIDDEN).build();
            }
        }
        
        Car savedCar = carService.saveCar(car);
        return ResponseEntity.ok(CarDTO.fromEntity(savedCar));
    }

    @PutMapping("/{id}")
    public ResponseEntity<CarDTO> updateCar(@PathVariable Long id, @RequestBody Car car, Authentication authentication) {
        if (authentication != null) {
            UserDetails userDetails = (UserDetails) authentication.getPrincipal();
            User user = userService.findByEmail(userDetails.getUsername());
            if (user.getRole() != User.Role.ADMIN) {
                return ResponseEntity.status(HttpStatus.FORBIDDEN).build();
            }
        }
        
        car.setId(id);
        Car updatedCar = carService.saveCar(car);
        return ResponseEntity.ok(CarDTO.fromEntity(updatedCar));
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<Void> deleteCar(@PathVariable Long id, Authentication authentication) {
        if (authentication != null) {
            UserDetails userDetails = (UserDetails) authentication.getPrincipal();
            User user = userService.findByEmail(userDetails.getUsername());
            if (user.getRole() != User.Role.ADMIN) {
                return ResponseEntity.status(HttpStatus.FORBIDDEN).build();
            }
        }
        
        carService.deleteCar(id);
        return ResponseEntity.ok().build();
    }
} 