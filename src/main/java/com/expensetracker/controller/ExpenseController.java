package com.expensetracker.controller;

import com.expensetracker.model.Expense;
import com.expensetracker.service.ExpenseService;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
@RequestMapping("/expenses")
public class ExpenseController {

    @Autowired
    private ExpenseService expenseService;

    @GetMapping
    public String getAllExpenses(Model model) {

        model.addAttribute(
                "expenses",
                expenseService.getAllExpenses()
        );

        return "expenses";
    }

    @GetMapping("/add")
    public String addExpenseForm(Model model) {

        model.addAttribute(
                "expense",
                new Expense()
        );

        return "add-expense";
    }

    @PostMapping("/save")
    public String saveExpense(
            @ModelAttribute Expense expense) {

        expenseService.saveExpense(expense);

        return "redirect:/expenses";
    }

    @GetMapping("/delete/{id}")
    public String deleteExpense(
            @PathVariable Long id) {

        expenseService.deleteExpense(id);

        return "redirect:/expenses";
    }
}