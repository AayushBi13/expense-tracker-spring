package com.expensetracker.repository;

import com.expensetracker.model.Category;

import org.springframework.data.jpa.repository.JpaRepository;

public interface CatagoryRepository
        extends JpaRepository<Category, Long> {
}