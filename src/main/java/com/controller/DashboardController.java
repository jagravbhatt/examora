
package com.controller;

import java.time.LocalDate;
import java.util.List;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import com.entity.Exam;
import com.repository.ExamRepository;

import jakarta.servlet.http.HttpSession;

@Controller
public class DashboardController {

    private final ExamRepository examRepository;

    public DashboardController(ExamRepository examRepository) {
        this.examRepository = examRepository;
    }

    // Faculty Dashboard
    @GetMapping({"/dashboard", "/dashboard1"})
    public String dashboard(Model model, HttpSession session) {

        String role = (String) session.getAttribute("role");

        if (role == null || !role.equalsIgnoreCase("FACULTY")) {
            return "redirect:/login";
        }

        List<Exam> allExams = examRepository.findAll();

        List<Exam> upcomingExams =
                examRepository
                .findByStatusAndExamDateGreaterThanEqualOrderByExamDateAsc(
                        "SCHEDULED", LocalDate.now());

        long totalExams = examRepository.count();

        long scheduledCount = upcomingExams.size();

        long draftCount = examRepository.countByStatus("DRAFT");

        long completedCount = examRepository.countByStatus("COMPLETED");

        model.addAttribute("allExams", allExams);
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
}
