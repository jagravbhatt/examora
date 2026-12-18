
package com.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.entity.Attendance;
import com.repository.StudentRepository;
import com.repository.BatchRepository;
import com.service.AttendanceService;

@Controller
public class AttendanceController {

    private final AttendanceService attendanceService;
    private final StudentRepository studentRepository;
    private final BatchRepository batchRepository;

    public AttendanceController(
            AttendanceService attendanceService,
            StudentRepository studentRepository,
            BatchRepository batchRepository) {

        this.attendanceService = attendanceService;
        this.studentRepository = studentRepository;
        this.batchRepository = batchRepository;
    }

    private void addFormData(Model model) {
        model.addAttribute("students", studentRepository.findAll());
        model.addAttribute("batches", batchRepository.findAll());
    }

    @GetMapping("/attendance")
    public String attendance(Model model) {

        model.addAttribute("attendanceList",
                attendanceService.getAllAttendance());

        model.addAttribute("attendance", new Attendance());

        addFormData(model);

        return "attendance";
    }

    @PostMapping("/attendance/save")
    public String saveAttendance(
            @ModelAttribute Attendance attendance,
            @RequestParam Long studentId,
            @RequestParam Long batchId,
            RedirectAttributes redirectAttributes) {

        try {
            attendanceService.saveAttendance(
                    attendance, studentId, batchId);

            redirectAttributes.addFlashAttribute(
                    "success", "Attendance added successfully!");

        } catch (Exception e) {
            redirectAttributes.addFlashAttribute(
                    "error", "Unable to save attendance: " + e.getMessage());
        }

        return "redirect:/attendance";
    }

    @GetMapping("/attendance/edit/{id}")
    public String editAttendance(
            @PathVariable Long id, Model model,
            RedirectAttributes redirectAttributes) {

        Attendance attendance = attendanceService.getById(id);

        if (attendance == null) {
            redirectAttributes.addFlashAttribute(
                    "error", "Attendance record not found.");
            return "redirect:/attendance";
        }

        model.addAttribute("attendance", attendance);
        model.addAttribute("attendanceList",
                attendanceService.getAllAttendance());

        addFormData(model);

        return "attendance";
    }

    @PostMapping("/attendance/update/{id}")
    public String updateAttendance(
            @PathVariable Long id,
            @ModelAttribute Attendance attendance,
            @RequestParam Long studentId,
            @RequestParam Long batchId,
            RedirectAttributes redirectAttributes) {

        try {
            attendanceService.updateAttendance(
                    id, attendance, studentId, batchId);

            redirectAttributes.addFlashAttribute(
                    "success", "Attendance updated successfully!");

        } catch (Exception e) {
            redirectAttributes.addFlashAttribute(
                    "error", "Unable to update attendance: " + e.getMessage());
        }

        return "redirect:/attendance";
    }

    @PostMapping("/attendance/delete/{id}")
    public String deleteAttendance(
            @PathVariable Long id,
            RedirectAttributes redirectAttributes) {

        try {
            attendanceService.deleteAttendance(id);

            redirectAttributes.addFlashAttribute(
                    "success", "Attendance deleted successfully!");

        } catch (Exception e) {
            redirectAttributes.addFlashAttribute(
                    "error", "Unable to delete attendance.");
        }

        return "redirect:/attendance";
    }

    @GetMapping("/attendance/search")
    public String searchAttendance(
            @RequestParam(required = false) String date,
            @RequestParam(required = false) String status,
            Model model) {

        try {
            model.addAttribute("attendanceList",
                    attendanceService.searchAttendance(date, status));

        } catch (Exception e) {
            model.addAttribute("attendanceList",
                    attendanceService.getAllAttendance());

            model.addAttribute("error", "Invalid search date.");
        }

        model.addAttribute("attendance", new Attendance());
        model.addAttribute("searchDate", date);
        model.addAttribute("searchStatus", status);

        addFormData(model);

        return "attendance";
    }
}
