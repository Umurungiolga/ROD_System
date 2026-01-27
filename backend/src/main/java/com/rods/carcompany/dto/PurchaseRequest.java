package com.rods.carcompany.dto;

import jakarta.validation.constraints.NotNull;
import lombok.Data;

@Data
public class PurchaseRequest {
    @NotNull(message = "Car ID is required")
    private Long carId;

    private String paymentMethod;
    private String notes;
}


