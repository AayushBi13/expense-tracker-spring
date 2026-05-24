package com.expensetracker.controller;

import com.expensetracker.service.PredictionService;

import org.springframework.beans.factory.annotation.Autowired;

import org.springframework.stereotype.Controller;

import org.springframework.ui.Model;

import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class PredictionController {

    @Autowired
    private PredictionService predictionService;

    @GetMapping("/prediction")
    public String prediction(Model model) {

        model.addAttribute(
                "currentMonthExpenses",
                predictionService.getCurrentMonthExpenses()
        );

        model.addAttribute(
                "predictedExpense",
                predictionService.predictMonthlyExpense()
        );

        model.addAttribute(
                "overspending",
                predictionService.getRiskLevel()
        );

        return "prediction";
    }
}