package com.expensetracker.service;

import com.expensetracker.model.Expense;
import com.expensetracker.repository.ExpenseRepository;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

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
}