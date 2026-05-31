package com.expensetracker.service;

import com.expensetracker.dto.ForecastResult;
import com.expensetracker.dto.ForecastResult.ForecastConfidence;
import com.expensetracker.dto.ForecastResult.ForecastStatus;
import com.expensetracker.repository.ExpenseRepository;
import com.expensetracker.repository.projection.DailySpendProjection;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.time.LocalDate;
import java.time.YearMonth;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

@Service
@Transactional(readOnly = true)
public class ForecastService {

    private static final BigDecimal W7  = new BigDecimal("0.50");
    private static final BigDecimal W14 = new BigDecimal("0.30");
    private static final BigDecimal W30 = new BigDecimal("0.20");
    private static final int SCALE      = 2;
    private static final RoundingMode RM = RoundingMode.HALF_UP;

    private final ExpenseRepository expenseRepository;

    public ForecastService(ExpenseRepository expenseRepository) {
        this.expenseRepository = expenseRepository;
    }

    public ForecastResult calculate(Long userId, BigDecimal monthlyBudget) {
        LocalDate today      = LocalDate.now();
        YearMonth month      = YearMonth.from(today);
        LocalDate monthStart = month.atDay(1);

        int totalDays     = month.lengthOfMonth();
        int dayOfMonth    = today.getDayOfMonth();
        int remainingDays = totalDays - dayOfMonth;

        LocalDate from30 = today.minusDays(29);
        List<DailySpendProjection> raw =
                expenseRepository.getDailyTotals(userId, from30, today);

        Map<LocalDate, BigDecimal> dailyMap = raw.stream()
                .collect(Collectors.toMap(
                        DailySpendProjection::getSpendDate,
                        DailySpendProjection::getTotalAmount
                ));

        int daysWithData = dailyMap.size();

        BigDecimal currentMonthSpend = expenseRepository
                .sumByUserIdAndDateBetween(userId, monthStart, today);
        if (currentMonthSpend == null) currentMonthSpend = BigDecimal.ZERO;

        if (daysWithData == 0) {
            return zeroForecast(currentMonthSpend, remainingDays,
                    totalDays, dayOfMonth, monthlyBudget);
        }

        BigDecimal avg7  = windowAverage(dailyMap, today, 7);
        BigDecimal avg14 = windowAverage(dailyMap, today, 14);
        BigDecimal avg30 = windowAverage(dailyMap, today, 30);

        BigDecimal weightedDaily;
        ForecastConfidence confidence;

        if (daysWithData < 7) {
            weightedDaily = avg7;
            confidence    = ForecastConfidence.LOW;
        } else if (daysWithData < 14) {
            weightedDaily = avg7.multiply(new BigDecimal("0.65"))
                    .add(avg14.multiply(new BigDecimal("0.35")))
                    .setScale(SCALE, RM);
            confidence    = ForecastConfidence.MODERATE;
        } else {
            weightedDaily = W7.multiply(avg7)
                    .add(W14.multiply(avg14))
                    .add(W30.multiply(avg30))
                    .setScale(SCALE, RM);
            confidence    = ForecastConfidence.HIGH;
        }

        BigDecimal projected = currentMonthSpend
                .add(weightedDaily.multiply(BigDecimal.valueOf(remainingDays)))
                .setScale(SCALE, RM);

        return ForecastResult.builder()
                .currentMonthSpend(currentMonthSpend.setScale(SCALE, RM))
                .weightedDailySpend(weightedDaily)
                .forecastedMonthEndSpend(projected)
                .avg7Days(avg7)
                .avg14Days(avg14)
                .avg30Days(avg30)
                .remainingDaysInMonth(remainingDays)
                .totalDaysInMonth(totalDays)
                .dayOfMonth(dayOfMonth)
                .daysOfDataAvailable(daysWithData)
                .confidence(confidence)
                .status(resolveStatus(projected, monthlyBudget))
                .monthlyBudget(monthlyBudget)
                .build();
    }

    private BigDecimal windowAverage(Map<LocalDate, BigDecimal> dailyMap,
                                     LocalDate today, int windowDays) {
        BigDecimal sum = BigDecimal.ZERO;
        for (int i = 0; i < windowDays; i++) {
            sum = sum.add(dailyMap.getOrDefault(today.minusDays(i), BigDecimal.ZERO));
        }
        return sum.divide(BigDecimal.valueOf(windowDays), SCALE, RM);
    }

    private ForecastStatus resolveStatus(BigDecimal forecast, BigDecimal budget) {
        if (budget == null || budget.compareTo(BigDecimal.ZERO) <= 0) {
            return ForecastStatus.NO_BUDGET;
        }
        int cmp = forecast.compareTo(budget);
        if (cmp <= 0) return ForecastStatus.LOW;
        BigDecimal overage = forecast.subtract(budget).divide(budget, 4, RM);
        return overage.compareTo(new BigDecimal("0.10")) <= 0
                ? ForecastStatus.MEDIUM
                : ForecastStatus.HIGH;
    }

    private ForecastResult zeroForecast(BigDecimal currentMonthSpend,
                                        int remainingDays, int totalDays,
                                        int dayOfMonth, BigDecimal monthlyBudget) {
        return ForecastResult.builder()
                .currentMonthSpend(currentMonthSpend.setScale(SCALE, RM))
                .weightedDailySpend(BigDecimal.ZERO.setScale(SCALE, RM))
                .forecastedMonthEndSpend(BigDecimal.ZERO.setScale(SCALE, RM))
                .avg7Days(BigDecimal.ZERO.setScale(SCALE, RM))
                .avg14Days(BigDecimal.ZERO.setScale(SCALE, RM))
                .avg30Days(BigDecimal.ZERO.setScale(SCALE, RM))
                .remainingDaysInMonth(remainingDays)
                .totalDaysInMonth(totalDays)
                .dayOfMonth(dayOfMonth)
                .daysOfDataAvailable(0)
                .confidence(ForecastConfidence.LOW)
                .status(resolveStatus(BigDecimal.ZERO, monthlyBudget))
                .monthlyBudget(monthlyBudget)
                .build();
    }
}