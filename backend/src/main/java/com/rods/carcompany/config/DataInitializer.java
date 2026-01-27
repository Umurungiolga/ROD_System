package com.rods.carcompany.config;

import com.rods.carcompany.model.Car;
import com.rods.carcompany.model.User;
import com.rods.carcompany.repository.CarRepository;
import com.rods.carcompany.repository.UserRepository;
import org.springframework.boot.CommandLineRunner;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.security.crypto.password.PasswordEncoder;

@Configuration
public class DataInitializer {
    @Bean
    CommandLineRunner initDatabase(
            CarRepository carRepository,
            UserRepository userRepository,
            PasswordEncoder passwordEncoder) {
        return args -> {
            // Create admin user
            if (!userRepository.existsByEmail("admin@rodstcompany.com")) {
                User admin = User.builder()
                        .email("admin@rodstcompany.com")
                        .password(passwordEncoder.encode("admin123"))
                        .firstName("Admin")
                        .lastName("User")
                        .role(User.Role.ADMIN)
                        .build();
                userRepository.save(admin);
            }

            // Create sample cars
            if (carRepository.count() == 0) {
                carRepository.save(Car.builder()
                        .make("Toyota").model("Corolla").year(2020)
                        .price(15000.0).status("AVAILABLE").available(true)
                        .type(Car.CarType.SEDAN).forRent(true).forSale(true)
                        .color("White").fuelType("Gasoline").mileage(25000)
                        .description("Well-maintained Toyota Corolla")
                        .build());

                carRepository.save(Car.builder()
                        .make("Honda").model("Civic").year(2019)
                        .price(14000.0).status("AVAILABLE").available(true)
                        .type(Car.CarType.SEDAN).forRent(true).forSale(true)
                        .color("Black").fuelType("Gasoline").mileage(30000)
                        .description("Reliable Honda Civic")
                        .build());

                carRepository.save(Car.builder()
                        .make("BMW").model("3 Series").year(2021)
                        .price(35000.0).status("AVAILABLE").available(true)
                        .type(Car.CarType.LUXURY).forRent(true).forSale(true)
                        .color("Blue").fuelType("Gasoline").mileage(15000)
                        .description("Luxury BMW 3 Series")
                        .build());

                carRepository.save(Car.builder()
                        .make("Ford").model("Focus").year(2018)
                        .price(12000.0).status("RENTED").available(false)
                        .type(Car.CarType.HATCHBACK).forRent(true).forSale(true)
                        .color("Red").fuelType("Gasoline").mileage(40000)
                        .description("Compact Ford Focus")
                        .build());
            }
        };
    }
} 