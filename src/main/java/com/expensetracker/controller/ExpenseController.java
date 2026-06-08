package com.expensetracker.controller;

import com.expensetracker.model.Expense;
import com.expensetracker.model.User;
import com.expensetracker.service.ExpenseService;
import com.expensetracker.repository.UserRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
@RequestMapping("/expenses")
public class ExpenseController {

    @Autowired
    private ExpenseService expenseService;
    @Autowired
    private UserRepository userRepository;

    @GetMapping
    public String getAllExpenses(Model model) {

        Authentication auth =
                SecurityContextHolder.getContext().getAuthentication();

        String email = auth.getName();

        User user = userRepository
                .findByEmail(email)
                .orElseThrow();

        model.addAttribute(
                "expenses",
                expenseService.getAllExpenses(user.getId())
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

        Authentication auth =
                SecurityContextHolder.getContext().getAuthentication();

        String email = auth.getName();

        User user = userRepository
                .findByEmail(email)
                .orElseThrow();

        expense.setUser(user);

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