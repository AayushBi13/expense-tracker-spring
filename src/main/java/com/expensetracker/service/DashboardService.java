package com.expensetracker.service;

import com.expensetracker.model.Expense;
import com.expensetracker.repository.ExpenseRepository;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;

@Service
public class DashboardService {

    @Autowired
    private ExpenseRepository expenseRepository;

    public double getTotalExpenses() {

        return expenseRepository.findAll()
                .stream()
                .mapToDouble(Expense::getAmount)
                .sum();
    }

    public long getExpenseCount() {

        return expenseRepository.count();
    }

    public double getHighestExpense() {

        return expenseRepository.findAll()
                .stream()
                .mapToDouble(Expense::getAmount)
                .max()
                .orElse(0);
    }

    public List<Expense> getRecentExpenses() {

        return expenseRepository.findAll();
    }

    public List<Double> getDailyTotals() {

        LocalDate today = LocalDate.now();
        int currentDay = today.getDayOfMonth();

        List<Expense> allExpenses = expenseRepository.findAll();
        List<Double> dailyTotals = new ArrayList<>();

        for (int day = 1; day <= currentDay; day++) {

            final int d = day;

            double cumulative = allExpenses.stream()
                    .filter(e ->
                            e.getDate() != null &&
                            e.getDate().getMonth() == today.getMonth() &&
                            e.getDate().getYear() == today.getYear() &&
                            e.getDate().getDayOfMonth() <= d
                    )
                    .mapToDouble(Expense::getAmount)
                    .sum();

            dailyTotals.add(cumulative);
        }

        return dailyTotals;
    }
}