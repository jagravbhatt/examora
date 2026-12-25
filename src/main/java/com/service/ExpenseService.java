package com.service;

import java.util.List;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.entity.Expense;
import com.repository.ExpenseRepository;

@Service
public class ExpenseService {

    private final ExpenseRepository expenseRepository;
    private final ExpensePdfService expensePdfService;

    public ExpenseService(
            ExpenseRepository expenseRepository,
            ExpensePdfService expensePdfService) {

        this.expenseRepository = expenseRepository;
        this.expensePdfService = expensePdfService;
    }

    public List<Expense> getAllExpenses() {
        return expenseRepository.findAll();
    }

    public Expense getExpenseById(Long id) {
        return expenseRepository.findById(id)
                .orElseThrow(() ->
                    new RuntimeException("Expense not found: " + id));
    }

    @Transactional
    public Expense saveExpense(Expense expense) {

        // Save first to generate the database ID.
        Expense savedExpense = expenseRepository.saveAndFlush(expense);

        // Generate PDF using the generated ID.
        String pdfPath = expensePdfService.generateReceipt(savedExpense);

        // Store the receipt path in the database.
        savedExpense.setReceiptPath(pdfPath);

        return expenseRepository.save(savedExpense);
    }

    public void deleteExpense(Long id) {
        expenseRepository.deleteById(id);
    }
}