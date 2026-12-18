
package com.controller;

import java.time.LocalDate;
import java.util.List;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import com.entity.Exam;
import com.repository.ExamRepository;

@Controller
public class ExamController {

    private final ExamRepository examRepository;

    // Constructor Injection
    public ExamController(ExamRepository examRepository) {
        this.examRepository = examRepository;
    }

    // Open New Exam Form
    @GetMapping("/exam/new")
    public String newExam(Model model) {

        model.addAttribute("exam", new Exam());

        return "exam";
    }

    // Save Scheduled Exam
    @PostMapping("/exam/save")
    public String saveExam(@ModelAttribute("exam") Exam exam) {

        exam.setStatus("SCHEDULED");

        examRepository.save(exam);

        return "redirect:/exams";
    }

    // Save Exam as Draft
    @PostMapping("/exam/save-draft")
    public String saveDraft(@ModelAttribute("exam") Exam exam) {

        exam.setStatus("DRAFT");

        examRepository.save(exam);

        return "redirect:/exams/drafts";
    }

    // Display All Exams
    @GetMapping("/exams")
    public String allExams(Model model) {

        model.addAttribute("exams", examRepository.findAll());

        return "all-exams";
    }

    // Display Scheduled Exams
    @GetMapping("/exams/scheduled")
    public String scheduledExams(Model model) {

        List<Exam> exams =
                examRepository.findByStatusAndExamDateGreaterThanEqualOrderByExamDateAsc(
                        "SCHEDULED", LocalDate.now());

        model.addAttribute("exams", exams);
        model.addAttribute("totalExams", exams.size());

        return "scheduled-exams";
    }

    // Open Edit Exam Form
    @GetMapping("/exam/edit/{id}")
    public String editExam(@PathVariable Long id, Model model) {

        Exam exam = examRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Exam not found"));

        model.addAttribute("exam", exam);

        return "edit-exam";
    }

    // Update Exam
    @PostMapping("/exam/update")
    public String updateExam(@ModelAttribute("exam") Exam exam) {

        Exam existingExam = examRepository.findById(exam.getId())
                .orElseThrow(() -> new RuntimeException("Exam not found"));

        existingExam.setExamName(exam.getExamName());
        existingExam.setSubject(exam.getSubject());
        existingExam.setExamDate(exam.getExamDate());
        existingExam.setDuration(exam.getDuration());
        existingExam.setTotalMarks(exam.getTotalMarks());

        examRepository.save(existingExam);

        return "redirect:/exams";
    }

    // Delete Exam
    @GetMapping("/exam/delete/{id}")
    public String deleteExam(@PathVariable Long id) {

        examRepository.deleteById(id);

        return "redirect:/exams";
    }

    // Alternative Scheduled Exams URL
    @GetMapping("/all-scheduled-exams")
    public String scheduledExams11(Model model) {

        List<Exam> exams =
                examRepository.findByStatusAndExamDateGreaterThanEqualOrderByExamDateAsc(
                        "SCHEDULED", LocalDate.now());

        model.addAttribute("exams", exams);
        model.addAttribute("totalExams", exams.size());

        return "scheduled-exams";
    }
}
