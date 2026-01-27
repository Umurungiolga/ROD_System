package com.rods.carcompany.model;

import jakarta.persistence.*;
import lombok.*;
import java.util.List;

@Entity
@Table(name = "cars")
@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class Car {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable = false)
    private String make;

    @Column(nullable = false)
    private String model;

    @Column(nullable = false)
    private Integer year;

    @Column(nullable = false)
    private Double price;

    @Column(nullable = false)
    @Builder.Default
    private String status = "AVAILABLE"; // AVAILABLE, RENTED, SOLD

    @Column(nullable = false)
    @Builder.Default
    private Boolean available = true;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false)
    @Builder.Default
    private CarType type = CarType.SEDAN;

    @Column(nullable = false)
    @Builder.Default
    private Boolean forRent = true;

    @Column(nullable = false)
    @Builder.Default
    private Boolean forSale = true;

    private String color;
    private String fuelType;
    private Integer mileage;
    private String description;
    private String imageUrl;

    @OneToMany(mappedBy = "car", cascade = CascadeType.ALL, fetch = FetchType.LAZY)
    private List<Booking> bookings;

    @OneToMany(mappedBy = "car", cascade = CascadeType.ALL, fetch = FetchType.LAZY)
    private List<Purchase> purchases;

    public enum CarType {
        SEDAN, SUV, HATCHBACK, LUXURY, COUPE, CONVERTIBLE, TRUCK
    }
} 