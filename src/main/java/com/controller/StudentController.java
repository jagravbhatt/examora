
package com.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.entity.Student;
import com.service.StudentService;

@Controller
public class StudentController {

    private final StudentService studentService;

    public StudentController(StudentService studentService) {
        this.studentService = studentService;
    }

    private void addStudentStatistics(Model model) {
        model.addAttribute("totalStudents", studentService.getTotalStudents());
        model.addAttribute("activeStudents", studentService.getActiveStudents());
        model.addAttribute("newStudents", studentService.getNewStudents());
    }

    @GetMapping("/students")
    public String students(Model model) {
        model.addAttribute("students", studentService.getAllStudents());
        addStudentStatistics(model);
        return "students";
    }

    @PostMapping("/students/save")
    public String saveStudent(
            @ModelAttribute Student student,
            RedirectAttributes redirectAttributes) {

        try {
            studentService.saveStudent(student);
            redirectAttributes.addFlashAttribute("success",
                    "Student added successfully!");
        } catch (IllegalArgumentException e) {
            redirectAttributes.addFlashAttribute("error", e.getMessage());
        }

        return "redirect:/students";
    }

    @GetMapping("/students/edit/{id}")
    public String editStudent(
            @PathVariable Long id,
            Model model,
            RedirectAttributes redirectAttributes) {

        try {
            Student student = studentService.getStudentById(id);
            model.addAttribute("student", student);
            return "student-edit";
        } catch (IllegalArgumentException e) {
            redirectAttributes.addFlashAttribute("error", e.getMessage());
            return "redirect:/students";
        }
    }

    @PostMapping("/students/update/{id}")
    public String updateStudent(
            @PathVariable Long id,
            @ModelAttribute Student student,
            RedirectAttributes redirectAttributes) {

        try {
            studentService.updateStudent(id, student);
            redirectAttributes.addFlashAttribute("success",
                    "Student updated successfully!");
        } catch (IllegalArgumentException e) {
            redirectAttributes.addFlashAttribute("error", e.getMessage());
        }

        return "redirect:/students";
    }

    @PostMapping("/students/delete/{id}")
    public String deleteStudent(
            @PathVariable Long id,
            RedirectAttributes redirectAttributes) {

        try {
            studentService.deleteStudent(id);
            redirectAttributes.addFlashAttribute("success",
                    "Student deleted successfully!");
        } catch (IllegalArgumentException e) {
            redirectAttributes.addFlashAttribute("error", e.getMessage());
        }

        return "redirect:/students";
    }

    @GetMapping("/students/search")
    public String searchStudents(
            @RequestParam(defaultValue = "") String name,
            Model model) {

        model.addAttribute("students", studentService.searchStudents(name));
        model.addAttribute("searchName", name);
        addStudentStatistics(model);

        return "students";
    }
}
