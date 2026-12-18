
package com.controller;

import com.entity.Expense;
import com.service.ExpenseService;

import org.springframework.core.io.Resource;
import org.springframework.core.io.UrlResource;
import org.springframework.http.HttpHeaders;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import java.io.IOException;
import java.math.BigDecimal;
import java.net.MalformedURLException;
import java.nio.file.*;
import java.util.List;
import java.util.UUID;

@Controller
public class ExpenseController {

    private final ExpenseService service;

    private final Path uploadDirectory =
        Paths.get("uploads", "expenses").toAbsolutePath().normalize();

    public ExpenseController(ExpenseService service) {
        this.service = service;
    }

    @GetMapping("/expenses")
    public String expenses(Model model) {
        model.addAttribute("expense", new Expense());
        loadPage(model, service.getAllExpenses());
        return "expenses";
    }

    @PostMapping("/expenses/save")
    public String save(
            @ModelAttribute Expense expense,
            @RequestParam(value = "receipt", required = false)
            MultipartFile receipt,
            Model model) {

        try {
            if (expense.getId() != null) {
                Expense old = service.getById(expense.getId());
                expense.setReceiptPath(old.getReceiptPath());
            }

            if (receipt != null && !receipt.isEmpty()) {
                expense.setReceiptPath(saveReceipt(receipt));
            }

            // New expenses must go through approval.
            if (expense.getId() == null) {
                expense.setApprovalStatus("PENDING");
                expense.setApprovedBy(null);
            }

            service.save(expense);
            return "redirect:/expenses?success=true";

        } catch (IllegalArgumentException | IOException ex) {
            model.addAttribute("error", ex.getMessage());
            model.addAttribute("expense", expense);
            loadPage(model, service.getAllExpenses());
            return "expenses";
        }
    }

    private String saveReceipt(MultipartFile file) throws IOException {

        String original = file.getOriginalFilename();
        String extension = "";

        if (original != null && original.contains(".")) {
            extension = original.substring(original.lastIndexOf("."))
                .toLowerCase();
        }

        if (!List.of(".pdf", ".jpg", ".jpeg", ".png").contains(extension)) {
            throw new IllegalArgumentException(
                "Only PDF, JPG and PNG receipts are allowed"
            );
        }

        if (file.getSize() > 5 * 1024 * 1024) {
            throw new IllegalArgumentException("Receipt must be 5 MB or smaller");
        }

        Files.createDirectories(uploadDirectory);

        String fileName = UUID.randomUUID() + extension;
        Path destination = uploadDirectory.resolve(fileName).normalize();

        if (!destination.startsWith(uploadDirectory)) {
            throw new IllegalArgumentException("Invalid receipt filename");
        }

        file.transferTo(destination);
        return fileName;
    }

    @GetMapping("/expenses/edit/{id}")
    public String edit(@PathVariable Long id, Model model) {
        model.addAttribute("expense", service.getById(id));
        loadPage(model, service.getAllExpenses());
        return "expenses";
    }

    @PostMapping("/expenses/delete/{id}")
    public String delete(@PathVariable Long id) {
        service.delete(id);
        return "redirect:/expenses?deleted=true";
    }

    @GetMapping("/expenses/search")
    public String search(@RequestParam(defaultValue = "") String keyword,
                         Model model) {
        model.addAttribute("expense", new Expense());
        model.addAttribute("searchKeyword", keyword);
        loadPage(model, service.search(keyword));
        return "expenses";
    }

    @PostMapping("/expenses/approve/{id}")
    public String approve(@PathVariable Long id,
                          @RequestParam String approvedBy) {

        Expense expense = service.getById(id);
        expense.setApprovalStatus("APPROVED");
        expense.setApprovedBy(approvedBy);
        service.save(expense);

        return "redirect:/expenses?approved=true";
    }

    @PostMapping("/expenses/reject/{id}")
    public String reject(@PathVariable Long id,
                         @RequestParam String approvedBy) {

        Expense expense = service.getById(id);
        expense.setApprovalStatus("REJECTED");
        expense.setApprovedBy(approvedBy);
        service.save(expense);

        return "redirect:/expenses?rejected=true";
    }

    @GetMapping("/expenses/receipt/{id}")
    public ResponseEntity<Resource> receipt(@PathVariable Long id)
            throws MalformedURLException {

        Expense expense = service.getById(id);

        if (expense.getReceiptPath() == null ||
            expense.getReceiptPath().isBlank()) {
            return ResponseEntity.notFound().build();
        }

        Path file = uploadDirectory.resolve(expense.getReceiptPath()).normalize();

        if (!file.startsWith(uploadDirectory) || !Files.exists(file)) {
            return ResponseEntity.notFound().build();
        }

        Resource resource = new UrlResource(file.toUri());

        return ResponseEntity.ok()
            .header(HttpHeaders.CONTENT_DISPOSITION,
                    "inline; filename=\"" + file.getFileName() + "\"")
            .contentType(MediaType.APPLICATION_OCTET_STREAM)
            .body(resource);
    }

    @GetMapping("/expenses/reports")
    public String reports(
            @RequestParam(required = false) String month,
            @RequestParam(required = false) String category,
            Model model) {

        List<Expense> records;

        if (month != null && !month.isBlank()) {
            records = service.getMonthlyExpenses(month);
        } else {
            records = service.getAllExpenses();
        }

        if (category != null && !category.isBlank()) {
            records = records.stream()
                .filter(e -> category.equals(e.getCategory()))
                .toList();
        }

        model.addAttribute("expenseList", records);
        model.addAttribute("selectedMonth", month);
        model.addAttribute("selectedCategory", category);
        model.addAttribute("paidAmount", service.getPaidAmount(records));
        model.addAttribute("pendingAmount", service.getPendingAmount(records));
        model.addAttribute("recordCount", records.size());

        return "expense-reports";
    }

    private void loadPage(Model model, List<Expense> list) {
        model.addAttribute("expenseList", list);
        model.addAttribute("totalExpenses", service.getTotalRecords());
        model.addAttribute("paidCount", service.getPaidCount());
        model.addAttribute("pendingCount", service.getPendingCount());
        model.addAttribute("approvalCount", service.getApprovalCount());
        model.addAttribute("totalAmount", service.getPaidAmount(list));
        model.addAttribute("pendingAmount", service.getPendingAmount(list));
        model.addAttribute("recurringExpenses", service.getRecurringExpenses());
    }
}
