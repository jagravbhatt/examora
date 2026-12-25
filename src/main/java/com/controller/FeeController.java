package com.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.entity.Fee;
import com.service.FeeService;

@Controller
public class FeeController {

    private final FeeService feeService;

    public FeeController(FeeService feeService) {
        this.feeService = feeService;
    }

    @GetMapping("/fees")
    public String fees(Model model) {
        loadFeeData(model);
        model.addAttribute("fee", new Fee());
        return "fees";
    }

    @PostMapping("/fees/save")
    public String saveFee(
            @ModelAttribute("fee") Fee fee,
            RedirectAttributes redirectAttributes) {

        try {
            feeService.saveFee(fee);
            redirectAttributes.addFlashAttribute(
                    "successMessage", "Fee record saved successfully!");

        } catch (IllegalArgumentException e) {
            redirectAttributes.addFlashAttribute(
                    "errorMessage", e.getMessage());
        }

        return "redirect:/fees";
    }

    @GetMapping("/fees/edit/{id}")
    public String editFee(
            @PathVariable Long id,
            Model model,
            RedirectAttributes redirectAttributes) {

        try {
            loadFeeData(model);
            model.addAttribute("fee", feeService.getFeeById(id));
            return "fees";

        } catch (IllegalArgumentException e) {
            redirectAttributes.addFlashAttribute(
                    "errorMessage", e.getMessage());
            return "redirect:/fees";
        }
    }

    @PostMapping("/fees/delete/{id}")
    public String deleteFee(
            @PathVariable Long id,
            RedirectAttributes redirectAttributes) {

        try {
            feeService.deleteFee(id);
            redirectAttributes.addFlashAttribute(
                    "successMessage", "Fee record deleted successfully!");

        } catch (IllegalArgumentException e) {
            redirectAttributes.addFlashAttribute(
                    "errorMessage", e.getMessage());
        }

        return "redirect:/fees";
    }

    @GetMapping("/fees/search")
    public String searchFees(
            @RequestParam(required = false) String keyword,
            Model model) {

        loadFeeData(model);
        model.addAttribute("fees", feeService.searchFees(keyword));
        model.addAttribute("keyword", keyword);
        model.addAttribute("fee", new Fee());

        return "fees";
    }

    private void loadFeeData(Model model) {

        model.addAttribute("fees", feeService.getAllFees());

        model.addAttribute("totalFees", feeService.getTotalFees());

        model.addAttribute("totalCollection",
                feeService.getTotalCollection());

        model.addAttribute("pendingCollection",
                feeService.getPendingCollection());

        model.addAttribute("totalRecords",
                feeService.getTotalRecords());

        model.addAttribute("paidRecords",
                feeService.getPaidRecords());

        model.addAttribute("pendingRecords",
                feeService.getPendingRecords());
    }
}