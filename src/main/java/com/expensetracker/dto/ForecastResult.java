package com.expensetracker.dto;

import java.math.BigDecimal;

public final class ForecastResult {

    private final BigDecimal currentMonthSpend;
    private final BigDecimal weightedDailySpend;
    private final BigDecimal forecastedMonthEndSpend;
    private final BigDecimal avg7Days;
    private final BigDecimal avg14Days;
    private final BigDecimal avg30Days;
    private final int remainingDaysInMonth;
    private final int totalDaysInMonth;
    private final int dayOfMonth;
    private final int daysOfDataAvailable;
    private final ForecastConfidence confidence;
    private final ForecastStatus status;
    private final BigDecimal monthlyBudget;

    public enum ForecastConfidence { LOW, MODERATE, HIGH }

    public enum ForecastStatus { LOW, MEDIUM, HIGH, NO_BUDGET }

    private ForecastResult(Builder b) {
        this.currentMonthSpend       = b.currentMonthSpend;
        this.weightedDailySpend      = b.weightedDailySpend;
        this.forecastedMonthEndSpend = b.forecastedMonthEndSpend;
        this.avg7Days                = b.avg7Days;
        this.avg14Days               = b.avg14Days;
        this.avg30Days               = b.avg30Days;
        this.remainingDaysInMonth    = b.remainingDaysInMonth;
        this.totalDaysInMonth        = b.totalDaysInMonth;
        this.dayOfMonth              = b.dayOfMonth;
        this.daysOfDataAvailable     = b.daysOfDataAvailable;
        this.confidence              = b.confidence;
        this.status                  = b.status;
        this.monthlyBudget           = b.monthlyBudget;
    }

    public BigDecimal getCurrentMonthSpend()       { return currentMonthSpend; }
    public BigDecimal getWeightedDailySpend()      { return weightedDailySpend; }
    public BigDecimal getForecastedMonthEndSpend() { return forecastedMonthEndSpend; }
    public BigDecimal getAvg7Days()                { return avg7Days; }
    public BigDecimal getAvg14Days()               { return avg14Days; }
    public BigDecimal getAvg30Days()               { return avg30Days; }
    public int getRemainingDaysInMonth()           { return remainingDaysInMonth; }
    public int getTotalDaysInMonth()               { return totalDaysInMonth; }
    public int getDayOfMonth()                     { return dayOfMonth; }
    public int getDaysOfDataAvailable()            { return daysOfDataAvailable; }
    public ForecastConfidence getConfidence()      { return confidence; }
    public ForecastStatus getStatus()              { return status; }
    public BigDecimal getMonthlyBudget()           { return monthlyBudget; }

    public static Builder builder() { return new Builder(); }

    public static final class Builder {
        private BigDecimal currentMonthSpend       = BigDecimal.ZERO;
        private BigDecimal weightedDailySpend      = BigDecimal.ZERO;
        private BigDecimal forecastedMonthEndSpend = BigDecimal.ZERO;
        private BigDecimal avg7Days                = BigDecimal.ZERO;
        private BigDecimal avg14Days               = BigDecimal.ZERO;
        private BigDecimal avg30Days               = BigDecimal.ZERO;
        private int remainingDaysInMonth           = 0;
        private int totalDaysInMonth               = 0;
        private int dayOfMonth                     = 0;
        private int daysOfDataAvailable            = 0;
        private ForecastConfidence confidence      = ForecastConfidence.LOW;
        private ForecastStatus status              = ForecastStatus.NO_BUDGET;
        private BigDecimal monthlyBudget           = null;

        public Builder currentMonthSpend(BigDecimal v)       { this.currentMonthSpend = v; return this; }
        public Builder weightedDailySpend(BigDecimal v)      { this.weightedDailySpend = v; return this; }
        public Builder forecastedMonthEndSpend(BigDecimal v) { this.forecastedMonthEndSpend = v; return this; }
        public Builder avg7Days(BigDecimal v)                { this.avg7Days = v; return this; }
        public Builder avg14Days(BigDecimal v)               { this.avg14Days = v; return this; }
        public Builder avg30Days(BigDecimal v)               { this.avg30Days = v; return this; }
        public Builder remainingDaysInMonth(int v)           { this.remainingDaysInMonth = v; return this; }
        public Builder totalDaysInMonth(int v)               { this.totalDaysInMonth = v; return this; }
        public Builder dayOfMonth(int v)                     { this.dayOfMonth = v; return this; }
        public Builder daysOfDataAvailable(int v)            { this.daysOfDataAvailable = v; return this; }
        public Builder confidence(ForecastConfidence v)      { this.confidence = v; return this; }
        public Builder status(ForecastStatus v)              { this.status = v; return this; }
        public Builder monthlyBudget(BigDecimal v)           { this.monthlyBudget = v; return this; }

        public ForecastResult build() { return new ForecastResult(this); }
    }
}