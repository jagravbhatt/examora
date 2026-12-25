package com.controller;

import java.io.File;
import java.nio.file.Files;

import org.springframework.core.io.InputStreamResource;
import org.springframework.http.HttpHeaders;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.entity.Expense;
import com.service.ExpenseService;

@Controller
@RequestMapping("/expenses")
public class ExpenseController {

    private final ExpenseService expenseService;

    public ExpenseController(ExpenseService expenseService) {
        this.expenseService = expenseService;
    }

    // Show expense form and all saved records.
    @GetMapping({"", "/", "/new"})
    public String showExpensePage(Model model) {

        model.addAttribute("expense", new Expense());
        model.addAttribute("expenses", expenseService.getAllExpenses());

        return "expenses";
    }

    // Save expense and return to the same page.
    @PostMapping("/save")
    public String saveExpense(
            @ModelAttribute Expense expense,
            Model model) {

        try {
            expenseService.saveExpense(expense);

            model.addAttribute("success",
                    "Expense saved successfully and PDF receipt generated!");

            model.addAttribute("expense", new Expense());
            model.addAttribute("expenses", expenseService.getAllExpenses());

        } catch (Exception e) {

            model.addAttribute("error",
                    "Unable to save expense: " + e.getMessage());

            model.addAttribute("expense", expense);
            model.addAttribute("expenses", expenseService.getAllExpenses());
        }

        return "expenses";
    }

    // Download generated PDF receipt.
    @GetMapping("/receipt/pdf/{id}")
    public ResponseEntity<InputStreamResource> downloadReceipt(
            @PathVariable Long id) {

        try {
            Expense expense = expenseService.getExpenseById(id);

            String path = expense.getReceiptPath();

            if (path == null || path.isBlank()) {
                return ResponseEntity.notFound().build();
            }

            File file = new File(path);

            if (!file.exists()) {
                return ResponseEntity.notFound().build();
            }

            InputStreamResource resource =
                    new InputStreamResource(Files.newInputStream(file.toPath()));

            return ResponseEntity.ok()
                    .header(HttpHeaders.CONTENT_DISPOSITION,
                            "attachment; filename=ExamOra_Receipt_" + id + ".pdf")
                    .contentType(MediaType.APPLICATION_PDF)
                    .contentLength(file.length())
                    .body(resource);

        } catch (Exception e) {
            return ResponseEntity.internalServerError().build();
        }
    }

    // Delete an expense.
    @PostMapping("/delete/{id}")
    public String deleteExpense(
            @PathVariable Long id,
            RedirectAttributes redirectAttributes) {

        expenseService.deleteExpense(id);

        redirectAttributes.addFlashAttribute(
                "success", "Expense deleted successfully!");

        return "redirect:/expenses";
    }
}