package com.expensetracker.controller;

import jakarta.servlet.http.HttpSession;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.math.BigDecimal;
import java.util.Map;

@RestController
@RequestMapping("/budget")
public class BudgetController {

    @PostMapping
    public ResponseEntity<Map<String, String>> saveBudget(
            @RequestBody Map<String, String> body,
            HttpSession session) {

        String raw = body.get("amount");
        if (raw == null || raw.isBlank()) {
            return ResponseEntity.badRequest()
                    .body(Map.of("error", "amount is required"));
        }
        try {
            BigDecimal amount = new BigDecimal(raw);
            if (amount.compareTo(BigDecimal.ZERO) < 0) {
                return ResponseEntity.badRequest()
                        .body(Map.of("error", "amount must be non-negative"));
            }
            session.setAttribute("monthlyBudget", amount);
            return ResponseEntity.ok(Map.of("status", "saved"));
        } catch (NumberFormatException e) {
            return ResponseEntity.badRequest()
                    .body(Map.of("error", "invalid number"));
        }
    }

    @GetMapping
    public ResponseEntity<Map<String, Object>> getBudget(HttpSession session) {
        BigDecimal budget = (BigDecimal) session.getAttribute("monthlyBudget");
        return ResponseEntity.ok(Map.of(
                "amount",     budget != null ? budget : BigDecimal.ZERO,
                "configured", budget != null
        ));
    }
}