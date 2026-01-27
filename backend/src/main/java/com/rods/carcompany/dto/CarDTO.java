package com.rods.carcompany.dto;

import com.rods.carcompany.model.Car;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class CarDTO {
    private Long id;
    private String make;
    private String model;
    private Integer year;
    private Double price;
    private String status;
    private Boolean available;
    private String type;
    private Boolean forRent;
    private Boolean forSale;
    private String color;
    private String fuelType;
    private Integer mileage;
    private String description;
    private String imageUrl;

    public static CarDTO fromEntity(Car car) {
        return CarDTO.builder()
                .id(car.getId())
                .make(car.getMake())
                .model(car.getModel())
                .year(car.getYear())
                .price(car.getPrice())
                .status(car.getStatus())
                .available(car.getAvailable())
                .type(car.getType() != null ? car.getType().name() : null)
                .forRent(car.getForRent())
                .forSale(car.getForSale())
                .color(car.getColor())
                .fuelType(car.getFuelType())
                .mileage(car.getMileage())
                .description(car.getDescription())
                .imageUrl(car.getImageUrl())
                .build();
    }
}


