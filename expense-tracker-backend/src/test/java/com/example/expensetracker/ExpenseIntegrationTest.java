package com.example.expensetracker;

import com.example.expensetracker.model.Category;
import com.example.expensetracker.model.Expense;
import com.example.expensetracker.model.User;
import com.example.expensetracker.repository.CategoryRepository;
import com.example.expensetracker.repository.ExpenseRepository;
import com.example.expensetracker.repository.UserRepository;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.orm.jpa.DataJpaTest;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.time.LocalDate;

import static org.assertj.core.api.Assertions.assertThat;

@DataJpaTest
public class ExpenseIntegrationTest {
    @Autowired
    private UserRepository userRepository;
    @Autowired
    private CategoryRepository categoryRepository;
    @Autowired
    private ExpenseRepository expenseRepository;

    @Test
    @Transactional
    void saveAndLoadExpense() {
        User u = new User("IT Test", "it@example.com", "pw");
        userRepository.save(u);

        Category c = new Category("Misc", u);
        categoryRepository.save(c);

        Expense e = new Expense(u, c, new BigDecimal("7.30"), LocalDate.now(), "Test expense");
        expenseRepository.save(e);

        assertThat(expenseRepository.findById(e.getId())).isPresent();
    }
}
