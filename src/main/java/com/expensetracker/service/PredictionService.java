package com.expensetracker.service;

import com.expensetracker.model.Expense;
import com.expensetracker.repository.ExpenseRepository;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.time.LocalDate;
import java.util.List;

@Service
public class PredictionService {

    @Autowired
    private ExpenseRepository expenseRepository;

    public double getCurrentMonthExpenses() {

        return expenseRepository.findAll()
                .stream()
                .filter(expense ->
                        expense.getDate() != null &&
                                expense.getDate().getMonth()
                                        == LocalDate.now().getMonth()
                )
                .mapToDouble(Expense::getAmount)
                .sum();
    }

    public double getRecent7DayExpenses() {

        LocalDate today = LocalDate.now();

        return expenseRepository.findAll()
                .stream()
                .filter(expense ->
                        expense.getDate() != null &&
                                expense.getDate()
                                        .isAfter(today.minusDays(7))
                )
                .mapToDouble(Expense::getAmount)
                .sum();
    }

    public double getPrevious7DayExpenses() {

        LocalDate today = LocalDate.now();

        return expenseRepository.findAll()
                .stream()
                .filter(expense ->
                        expense.getDate() != null &&

                                expense.getDate()
                                        .isAfter(today.minusDays(14))

                                &&

                                expense.getDate()
                                        .isBefore(today.minusDays(7))
                )
                .mapToDouble(Expense::getAmount)
                .sum();
    }

    public double getTrendMultiplier() {

        double recent =
                getRecent7DayExpenses();

        double previous =
                getPrevious7DayExpenses();

        if (previous == 0) {
            return 1;
        }

        return recent / previous;
    }

    public double predictMonthlyExpense() {

        double currentExpenses =
                getCurrentMonthExpenses();

        int currentDay =
                LocalDate.now().getDayOfMonth();

        int totalDays =
                LocalDate.now().lengthOfMonth();

        double basePrediction =
                (currentExpenses / currentDay)
                        * totalDays;

        double trendMultiplier =
                getTrendMultiplier();

        return basePrediction
                * trendMultiplier;
    }

    public String getRiskLevel() {

        double predicted =
                predictMonthlyExpense();

        if (predicted < 10000) {
            return "LOW";
        }

        if (predicted < 20000) {
            return "MEDIUM";
        }

        return "HIGH";
    }
}