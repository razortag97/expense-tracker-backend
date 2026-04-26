package com.example.expensetracker.service;

import com.example.expensetracker.dto.ExpenseDTO;
import com.example.expensetracker.model.Category;
import com.example.expensetracker.model.Expense;
import com.example.expensetracker.model.User;
import com.example.expensetracker.repository.CategoryRepository;
import com.example.expensetracker.repository.ExpenseRepository;
import com.example.expensetracker.repository.UserRepository;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.MockitoAnnotations;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageImpl;
import org.springframework.data.domain.PageRequest;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.Optional;

import static org.assertj.core.api.Assertions.assertThat;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.Mockito.when;

public class ExpenseServiceTest {
    @Mock
    private ExpenseRepository expenseRepository;
    @Mock
    private UserRepository userRepository;
    @Mock
    private CategoryRepository categoryRepository;

    @InjectMocks
    private ExpenseService expenseService;

    @BeforeEach
    void setup() { MockitoAnnotations.openMocks(this); }

    @Test
    void createExpense_success() {
        User user = new User("Demo","a@b.com","pass"); user.setId(1L);
        Category cat = new Category("Food", user); cat.setId(2L);

        when(userRepository.findById(1L)).thenReturn(Optional.of(user));
        when(categoryRepository.findById(2L)).thenReturn(Optional.of(cat));

        ExpenseDTO dto = new ExpenseDTO();
        dto.setUserId(1L); dto.setCategoryId(2L);
        dto.setAmount(new BigDecimal("12.50")); dto.setDate(LocalDate.now()); dto.setDescription("Lunch");

        when(expenseRepository.save(any(Expense.class))).thenAnswer(i -> i.getArgument(0));

        Expense created = expenseService.createExpense(dto);
        assertThat(created).isNotNull();
        assertThat(created.getAmount()).isEqualByComparingTo(new BigDecimal("12.50"));
    }

    @Test
    void listExpenses_pageable() {
        Page<Expense> p = new PageImpl<>(java.util.Collections.emptyList());
        when(expenseRepository.findAllByUserIdAndDateBetween(1L, LocalDate.now().minusDays(1), LocalDate.now(), PageRequest.of(0,20)))
                .thenReturn(p);

        Page<Expense> res = expenseService.listExpenses(1L, LocalDate.now().minusDays(1), LocalDate.now(), PageRequest.of(0,20));
        assertThat(res).isSameAs(p);
    }
}
