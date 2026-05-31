package com.expensetracker.controller;

import com.expensetracker.dto.ForecastResult;
import com.expensetracker.service.DashboardService;
import jakarta.servlet.http.HttpSession;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;

import java.math.BigDecimal;

@Controller
public class DashboardController {

    private final DashboardService dashboardService;

    public DashboardController(DashboardService dashboardService) {
        this.dashboardService = dashboardService;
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

        return "dashboard";
    }
}