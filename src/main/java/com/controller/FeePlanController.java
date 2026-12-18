
package com.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import com.entity.FeePlan;
import com.service.FeePlanService;

@Controller
public class FeePlanController {

    private final FeePlanService service;

    public FeePlanController(FeePlanService service) {
        this.service = service;
    }

    private void loadData(Model model) {

        model.addAttribute("plans", service.getAllPlans());

        model.addAttribute("totalPlans",
                service.getTotalPlans());

        model.addAttribute("activePlans",
                service.getActivePlans());

        model.addAttribute("inactivePlans",
                service.getInactivePlans());
    }

    @GetMapping("/fee-plans")
    public String feePlans(Model model) {

        loadData(model);

        model.addAttribute("plan", new FeePlan());

        return "fee-plans";
    }

    @PostMapping("/fee-plans/save")
    public String savePlan(
            @ModelAttribute("plan") FeePlan plan,
            Model model) {

        try {

            service.savePlan(plan);

            return "redirect:/fee-plans?success=true";

        } catch (IllegalArgumentException e) {

            loadData(model);

            model.addAttribute("plan", plan);

            model.addAttribute("error", e.getMessage());

            return "fee-plans";
        }
    }

    @GetMapping("/fee-plans/edit/{id}")
    public String editPlan(
            @PathVariable Long id,
            Model model) {

        loadData(model);

        model.addAttribute("plan", service.getPlan(id));

        return "fee-plans";
    }

    @GetMapping("/fee-plans/delete/{id}")
    public String deletePlan(@PathVariable Long id) {

        service.deletePlan(id);

        return "redirect:/fee-plans?deleted=true";
    }

    @GetMapping("/fee-plans/search")
    public String searchPlans(
            @RequestParam String name,
            Model model) {

        loadData(model);

        model.addAttribute(
                "plans",
                service.searchPlans(name)
        );

        model.addAttribute("plan", new FeePlan());

        model.addAttribute("searchName", name);

        return "fee-plans";
    }
}
