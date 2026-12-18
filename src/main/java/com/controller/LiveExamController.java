
package com.controller;

import java.time.LocalDateTime;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import com.repository.ExamRepository;

@Controller
public class LiveExamController {

    private final ExamRepository examRepository;

    // Constructor Injection
    public LiveExamController(ExamRepository examRepository) {
        this.examRepository = examRepository;
    }

    // Display Currently Running Exams
    @GetMapping("/exams/live")
    public String liveExams(Model model) {

        LocalDateTime now = LocalDateTime.now();

        model.addAttribute("exams",
            examRepository
                .findByStatusAndStartDateTimeLessThanEqualAndEndDateTimeGreaterThan(
                    "SCHEDULED", now, now
                )
        );

        return "live-exams";
    }
}
