package com.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import com.repository.ExamRepository;

@Controller
public class AnalyticsController {

    private final ExamRepository examRepository;

    public AnalyticsController(ExamRepository examRepository) {
        this.examRepository = examRepository;
    }

    @GetMapping("/analytics")
    public String analytics(Model model) {

        long totalExams = examRepository.count();

        model.addAttribute("totalExams", totalExams);

        return "analytics";
    }
}