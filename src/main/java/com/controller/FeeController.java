
package com.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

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

        model.addAttribute("fees", feeService.getAllFees());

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

        model.addAttribute("fee", new Fee());

        return "fees";
    }

    @PostMapping("/fees/save")
    public String saveFee(@ModelAttribute("fee") Fee fee) {

        feeService.saveFee(fee);

        return "redirect:/fees?success=true";
    }

    @GetMapping("/fees/edit/{id}")
    public String editFee(@PathVariable Long id, Model model) {

        model.addAttribute("fee", feeService.getFeeById(id));

        model.addAttribute("fees", feeService.getAllFees());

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

        return "fees";
    }

    @GetMapping("/fees/delete/{id}")
    public String deleteFee(@PathVariable Long id) {

        feeService.deleteFee(id);

        return "redirect:/fees?deleted=true";
    }

    @GetMapping("/fees/search")
    public String searchFees(
            @RequestParam String name,
            Model model) {

        model.addAttribute("fees",
                feeService.searchFees(name));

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

        model.addAttribute("fee", new Fee());

        return "fees";
    }
}
