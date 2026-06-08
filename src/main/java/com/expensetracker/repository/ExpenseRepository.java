package com.expensetracker.repository;

import com.expensetracker.model.Expense;
import com.expensetracker.repository.projection.DailySpendProjection;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.List;

@Repository
public interface ExpenseRepository extends JpaRepository<Expense, Long> {

    // your original method — kept
    List<Expense> findByCategory_Name(String name);

    List<Expense> findTop5ByUserIdOrderByDateDesc(Long userId);

    List<Expense> findByUserIdOrderByDateDesc(Long userId);

    @Query("SELECT COALESCE(SUM(e.amount), 0) FROM Expense e WHERE e.user.id = :userId")
    BigDecimal sumAllByUserId(@Param("userId") Long userId);

    @Query("SELECT COUNT(e) FROM Expense e WHERE e.user.id = :userId")
    long countByUserId(@Param("userId") Long userId);

    @Query("SELECT COALESCE(MAX(e.amount), 0) FROM Expense e WHERE e.user.id = :userId")
    BigDecimal maxAmountByUserId(@Param("userId") Long userId);

    @Query("""
           SELECT e.category.name AS category, SUM(e.amount) AS total
           FROM Expense e
           WHERE e.user.id = :userId
           GROUP BY e.category.name
           """)
    List<Object[]> sumByCategoryForUser(@Param("userId") Long userId);

    @Query("""
           SELECT CAST(e.date AS date) AS spendDate,
                  SUM(e.amount)        AS totalAmount
           FROM   Expense e
           WHERE  e.user.id = :userId
             AND  e.date   >= :from
             AND  e.date   <= :to
           GROUP  BY CAST(e.date AS date)
           ORDER  BY CAST(e.date AS date) ASC
           """)
    List<DailySpendProjection> getDailyTotals(
            @Param("userId") Long userId,
            @Param("from")   LocalDate from,
            @Param("to")     LocalDate to
    );

    @Query("""
           SELECT COALESCE(SUM(e.amount), 0)
           FROM   Expense e
           WHERE  e.user.id = :userId
             AND  e.date   >= :from
             AND  e.date   <= :to
           """)
    BigDecimal sumByUserIdAndDateBetween(
            @Param("userId") Long userId,
            @Param("from")   LocalDate from,
            @Param("to")     LocalDate to
    );

    @Query("""
           SELECT CAST(e.date AS date) AS spendDate,
                  SUM(e.amount)        AS totalAmount
           FROM   Expense e
           WHERE  e.user.id = :userId
             AND  e.date   >= :from
             AND  e.date   <= :to
           GROUP  BY CAST(e.date AS date)
           ORDER  BY CAST(e.date AS date) ASC
           """)
    List<DailySpendProjection> getDailyTotalsForChart(
            @Param("userId") Long userId,
            @Param("from")   LocalDate from,
            @Param("to")     LocalDate to
    );
}