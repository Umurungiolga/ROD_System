package com.rods.carcompany.repository;

import com.rods.carcompany.model.Car;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface CarRepository extends JpaRepository<Car, Long> {
    List<Car> findByAvailableTrueAndStatus(String status);
    List<Car> findByForRentTrueAndAvailableTrue();
    List<Car> findByForSaleTrueAndAvailableTrue();
} 