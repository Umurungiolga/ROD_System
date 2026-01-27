package com.rods.carcompany.controller;

import com.rods.carcompany.dto.PurchaseRequest;
import com.rods.carcompany.model.Purchase;
import com.rods.carcompany.model.User;
import com.rods.carcompany.service.PurchaseService;
import com.rods.carcompany.service.UserService;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Optional;

@RestController
@RequestMapping("/api/purchases")
@RequiredArgsConstructor
public class PurchaseController {
    private final PurchaseService purchaseService;
    private final UserService userService;

    private Long getCurrentUserId() {
        Authentication auth = SecurityContextHolder.getContext().getAuthentication();
        String email = auth.getName();
        User user = userService.findByEmail(email);
        return user.getId();
    }

    @GetMapping
    public ResponseEntity<List<Purchase>> getAllPurchases() {
        return ResponseEntity.ok(purchaseService.getAllPurchases());
    }

    @GetMapping("/my-purchases")
    public ResponseEntity<List<Purchase>> getMyPurchases() {
        Long userId = getCurrentUserId();
        return ResponseEntity.ok(purchaseService.getPurchasesByUserId(userId));
    }

    @GetMapping("/{id}")
    public ResponseEntity<Purchase> getPurchaseById(@PathVariable Long id) {
        Optional<Purchase> purchase = purchaseService.getPurchaseById(id);
        return purchase.map(ResponseEntity::ok)
                .orElse(ResponseEntity.notFound().build());
    }

    @PostMapping
    public ResponseEntity<Purchase> createPurchase(@Valid @RequestBody PurchaseRequest request) {
        Long userId = getCurrentUserId();
        return ResponseEntity.ok(purchaseService.createPurchase(request, userId));
    }

    @PutMapping("/{id}/status")
    public ResponseEntity<Purchase> updatePurchaseStatus(
            @PathVariable Long id,
            @RequestBody String status) {
        return ResponseEntity.ok(purchaseService.updatePurchaseStatus(id, status));
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<Void> deletePurchase(@PathVariable Long id) {
        purchaseService.deletePurchase(id);
        return ResponseEntity.noContent().build();
    }
}
