
package com.controller;

import java.util.List;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import com.entity.Exam;
import com.repository.ExamRepository;

@Controller
public class Draftcontroller {

    private final ExamRepository examRepository;

    // Constructor Injection
    public Draftcontroller(ExamRepository examRepository) {
        this.examRepository = examRepository;
    }

    // Display Draft Exams
    @GetMapping("/exams/drafts")
    public String draftExams(Model model) {

        // Get all draft exams from MySQL
        List<Exam> drafts = examRepository.findByStatus("DRAFT");

        // Draft exam list
        model.addAttribute("exams", drafts);

        // Total draft count
        model.addAttribute("draftCount", drafts.size());

        // Total exams count
        model.addAttribute("totalExams", examRepository.count());

        // Scheduled exam count
        model.addAttribute("scheduledCount",
                examRepository.countByStatus("SCHEDULED"));

        // Completed exam count
        model.addAttribute("completedCount",
                examRepository.countByStatus("COMPLETED"));

        return "draft-exams";
    }
}
