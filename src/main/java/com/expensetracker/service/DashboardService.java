package com.expensetracker.service;

import com.expensetracker.dto.ForecastResult;
import com.expensetracker.model.Expense;
import com.expensetracker.model.User;
import com.expensetracker.repository.ExpenseRepository;
import com.expensetracker.repository.UserRepository;
import com.expensetracker.repository.projection.DailySpendProjection;

import org.springframework.beans.factory.annotation.Autowired;

import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.YearMonth;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

@Service
@Transactional(readOnly = true)
public class DashboardService {

    @Autowired
    private ExpenseRepository expenseRepository;

    @Autowired
    private ForecastService forecastService;



    @Autowired
    private UserRepository userRepository;

    private Long getCurrentUserId() {

        Authentication auth =
                SecurityContextHolder.getContext().getAuthentication();

        String email = auth.getName();

        User user = userRepository
                .findByEmail(email)
                .orElseThrow();

        return user.getId();
    }

    public double getTotalExpenses() {
        BigDecimal total =
                expenseRepository.sumAllByUserId(getCurrentUserId());

        return total != null
                ? total.doubleValue()
                : 0.0;
    }

    public long getExpenseCount() {
        return expenseRepository.countByUserId(
                getCurrentUserId()
        );
    }

    public double getHighestExpense() {
        BigDecimal max =
                expenseRepository.maxAmountByUserId(
                        getCurrentUserId()
                );

        return max != null
                ? max.doubleValue()
                : 0.0;
    }

    public List<Expense> getRecentExpenses() {
        return expenseRepository
                .findTop5ByUserIdOrderByDateDesc(
                        getCurrentUserId()
                );
    }

    public Map<String, Double> getCategoryMap() {

        Map<String, Double> map =
                new LinkedHashMap<>();

        expenseRepository
                .sumByCategoryForUser(
                        getCurrentUserId()
                )
                .forEach(row ->
                        map.put(
                                (String) row[0],
                                ((Number) row[1]).doubleValue()
                        )
                );

        return map;
    }

    public List<Double> getDailyTotals() {

        YearMonth month =
                YearMonth.now();

        LocalDate monthStart =
                month.atDay(1);

        LocalDate today =
                LocalDate.now();

        List<DailySpendProjection> raw =
                expenseRepository.getDailyTotalsForChart(
                        getCurrentUserId(),
                        monthStart,
                        today
                );

        Map<LocalDate, Double> dailyMap =
                new LinkedHashMap<>();

        raw.forEach(p ->
                dailyMap.put(
                        p.getSpendDate(),
                        p.getTotalAmount().doubleValue()
                )
        );

        return monthStart
                .datesUntil(today.plusDays(1))
                .map(d ->
                        dailyMap.getOrDefault(
                                d,
                                0.0
                        )
                )
                .toList();
    }

    public ForecastResult getForecast(
            BigDecimal monthlyBudget) {

        return forecastService.calculate(
                getCurrentUserId(),
                monthlyBudget
        );
    }
}