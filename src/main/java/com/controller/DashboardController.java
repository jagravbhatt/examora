
package com.controller;

import com.entity.Exam;
import com.repository.ExamRepository;

import java.time.LocalDate;
import java.util.List;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class DashboardController {

    private final ExamRepository examRepository;

    public DashboardController(ExamRepository examRepository) {
        this.examRepository = examRepository;
    }

    // Main Dashboard
    @GetMapping("/dashboard")
    public String dashboard(Model model) {

        // All exams
        List<Exam> allExams = examRepository.findAll();

        // Upcoming scheduled exams
        List<Exam> upcomingExams =
                examRepository.findByStatusAndExamDateGreaterThanEqualOrderByExamDateAsc(
                        "SCHEDULED", LocalDate.now());

        // Counts
        long totalExams = examRepository.count();
        long scheduledCount = upcomingExams.size();
        long draftCount = examRepository.countByStatus("DRAFT");
        long completedCount = examRepository.countByStatus("COMPLETED");

        model.addAttribute("upcomingExams", upcomingExams);
        model.addAttribute("totalExams", totalExams);
        model.addAttribute("scheduledCount", scheduledCount);
        model.addAttribute("draftCount", draftCount);
        model.addAttribute("completedCount", completedCount);
        model.addAttribute("liveExams", 0);

        model.addAttribute("totalStudents", 0);
        model.addAttribute("averageMarks", 0);
        model.addAttribute("highestMarks", 0);
        model.addAttribute("passPercentage", 0);

        return "dashboard";
    }

    // Alternative Dashboard URL
    @GetMapping("/dashboard1")
    public String dashboard1(Model model) {

        return dashboard(model);
    }

}
