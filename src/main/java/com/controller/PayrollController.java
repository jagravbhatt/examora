
package com.controller;

import com.entity.Payroll;
import com.service.PayrollService;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
public class PayrollController {

    private final PayrollService service;

    public PayrollController(PayrollService service) {
        this.service = service;
    }

    @GetMapping("/payroll")
    public String payroll(Model model) {
        model.addAttribute("payroll", new Payroll());
        loadDashboard(model, service.getAllPayroll());
        return "payroll";
    }

    @PostMapping("/payroll/save")
    public String savePayroll(@ModelAttribute Payroll payroll, Model model) {
        try {
            service.savePayroll(payroll);
            return "redirect:/payroll?success=true";
        } catch (IllegalArgumentException ex) {
            model.addAttribute("error", ex.getMessage());
            model.addAttribute("payroll", payroll);
            loadDashboard(model, service.getAllPayroll());
            return "payroll";
        }
    }

    @GetMapping("/payroll/edit/{id}")
    public String editPayroll(@PathVariable Long id, Model model) {
        model.addAttribute("payroll", service.getPayrollById(id));
        loadDashboard(model, service.getAllPayroll());
        return "payroll";
    }

    @GetMapping("/payroll/delete/{id}")
    public String deletePayroll(@PathVariable Long id) {
        service.deletePayroll(id);
        return "redirect:/payroll?deleted=true";
    }

    @GetMapping("/payroll/search")
    public String searchPayroll(@RequestParam(defaultValue = "") String keyword,
                                Model model) {
        model.addAttribute("payroll", new Payroll());
        model.addAttribute("searchKeyword", keyword);
        loadDashboard(model, service.searchPayroll(keyword));
        return "payroll";
    }

    private void loadDashboard(Model model, java.util.List<Payroll> records) {
        model.addAttribute("payrollList", records);
        model.addAttribute("totalPayroll", service.getTotalPayroll());
        model.addAttribute("paidCount", service.getPaidCount());
        model.addAttribute("pendingCount", service.getPendingCount());
    }
}
