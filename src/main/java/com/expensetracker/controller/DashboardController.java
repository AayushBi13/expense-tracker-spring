package com.expensetracker.controller;

import com.expensetracker.service.DashboardService;
import com.expensetracker.service.PredictionService;

import org.springframework.beans.factory.annotation.Autowired;

import org.springframework.stereotype.Controller;

import org.springframework.ui.Model;

import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class DashboardController {

    @Autowired
    private DashboardService dashboardService;

    @Autowired
    private PredictionService predictionService;

    @GetMapping("/")
    public String dashboard(Model model) {

        model.addAttribute(
                "totalExpenses",
                dashboardService.getTotalExpenses()
        );

        model.addAttribute(
                "expenseCount",
                dashboardService.getExpenseCount()
        );

        model.addAttribute(
                "highestExpense",
                dashboardService.getHighestExpense()
        );

        model.addAttribute(
                "recentExpenses",
                dashboardService.getRecentExpenses()
        );

        model.addAttribute(
                "predictedExpense",
                predictionService.predictMonthlyExpense()
        );

        model.addAttribute(
                "riskLevel",
                predictionService.getRiskLevel()
        );

        model.addAttribute(
                "trendMultiplier",
                predictionService.getTrendMultiplier()
        );

        model.addAttribute(
                "dailyTotals",
                dashboardService.getDailyTotals()
        );

        return "dashboard";
    }
}