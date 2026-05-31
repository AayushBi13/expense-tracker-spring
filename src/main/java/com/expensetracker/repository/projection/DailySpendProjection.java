package com.expensetracker.repository.projection;

import java.math.BigDecimal;
import java.time.LocalDate;

public interface DailySpendProjection {
    LocalDate  getSpendDate();
    BigDecimal getTotalAmount();
}