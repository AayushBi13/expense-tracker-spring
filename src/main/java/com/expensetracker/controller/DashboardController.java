package com.expensetracker.controller;

import com.expensetracker.dto.ForecastResult;
import com.expensetracker.model.User;
import com.expensetracker.service.DashboardService;
import jakarta.servlet.http.HttpSession;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import com.expensetracker.repository.UserRepository;

import java.math.BigDecimal;

@Controller
public class DashboardController {

    private final DashboardService dashboardService;
    private final UserRepository userRepository;

    public DashboardController(
            DashboardService dashboardService,
            UserRepository userRepository) {

        this.dashboardService = dashboardService;
        this.userRepository = userRepository;
    }

    @GetMapping("/")
    public String index() {
        return "redirect:/dashboard";
    }

    @GetMapping("/dashboard")
    public String dashboard(Model model, HttpSession session) {

        BigDecimal monthlyBudget = (BigDecimal) session.getAttribute("monthlyBudget");

        model.addAttribute("totalExpenses",           dashboardService.getTotalExpenses());
        model.addAttribute("expenseCount",            dashboardService.getExpenseCount());
        model.addAttribute("highestExpense",          dashboardService.getHighestExpense());
        model.addAttribute("recentExpenses",          dashboardService.getRecentExpenses());
        model.addAttribute("categoryMap",             dashboardService.getCategoryMap());
        model.addAttribute("dailyTotals",             dashboardService.getDailyTotals());

        ForecastResult fc = dashboardService.getForecast(monthlyBudget);
        model.addAttribute("currentMonthSpend",       fc.getCurrentMonthSpend());
        model.addAttribute("forecastedMonthEndSpend", fc.getForecastedMonthEndSpend());
        model.addAttribute("weightedDailySpend",      fc.getWeightedDailySpend());
        model.addAttribute("remainingDaysInMonth",    fc.getRemainingDaysInMonth());
        model.addAttribute("forecastConfidence",      fc.getConfidence().name());
        model.addAttribute("forecastStatus",          fc.getStatus().name());
        model.addAttribute("avg7Days",                fc.getAvg7Days());
        model.addAttribute("avg14Days",               fc.getAvg14Days());
        model.addAttribute("avg30Days",               fc.getAvg30Days());
        model.addAttribute("monthlyBudget",
                monthlyBudget != null ? monthlyBudget : BigDecimal.ZERO);
        Authentication auth =
                SecurityContextHolder.getContext().getAuthentication();

        String email = auth.getName();

        User user = userRepository
                .findByEmail(email)
                .orElseThrow();

        model.addAttribute("user", user);

        return "dashboard";
    }
}