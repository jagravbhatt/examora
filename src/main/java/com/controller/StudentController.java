
package com.controller;

import java.math.BigDecimal;
import java.util.Collections;
import java.util.List;

import jakarta.servlet.http.HttpSession;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.entity.Student;
import com.entity.Fee;
import com.entity.Attendance;

import com.service.StudentService;
import com.repository.AttendanceRepository;
import com.repository.ExamRepository;
import com.repository.FeeRepository;

@Controller
public class StudentController {

    private final StudentService studentService;
    private final AttendanceRepository attendanceRepository;
    private final ExamRepository examRepository;
    private final FeeRepository feeRepository;

    public StudentController(
            StudentService studentService,
            AttendanceRepository attendanceRepository,
            ExamRepository examRepository,
            FeeRepository feeRepository) {

        this.studentService = studentService;
        this.attendanceRepository = attendanceRepository;
        this.examRepository = examRepository;
        this.feeRepository = feeRepository;
    }

    // STAFF ACCESS
    private boolean hasStaffAccess(HttpSession session) {

        String role = (String) session.getAttribute("role");

        return "FACULTY".equalsIgnoreCase(role)
                || "ADMIN".equalsIgnoreCase(role);
    }

    // STUDENT STATISTICS
    private void addStudentStatistics(Model model) {

        model.addAttribute("totalStudents",
                studentService.getTotalStudents());

        model.addAttribute("activeStudents",
                studentService.getActiveStudents());

        model.addAttribute("newStudents",
                studentService.getNewStudents());
    }

    // VIEW ALL STUDENTS
    @GetMapping("/students")
    public String students(Model model, HttpSession session) {

        if (!hasStaffAccess(session)) {
            return "redirect:/login";
        }

        model.addAttribute("students",
                studentService.getAllStudents());

        addStudentStatistics(model);

        return "students";
    }

    // SAVE STUDENT
    @PostMapping("/students/save")
    public String saveStudent(
            @ModelAttribute Student student,
            HttpSession session,
            RedirectAttributes redirectAttributes) {

        if (!hasStaffAccess(session)) {
            return "redirect:/login";
        }

        try {

            studentService.saveStudent(student);

            redirectAttributes.addFlashAttribute(
                    "success", "Student added successfully!");

        } catch (IllegalArgumentException e) {

            redirectAttributes.addFlashAttribute(
                    "error", e.getMessage());
        }

        return "redirect:/students";
    }

    // EDIT STUDENT
    @GetMapping("/students/edit/{id}")
    public String editStudent(
            @PathVariable Long id,
            Model model,
            HttpSession session,
            RedirectAttributes redirectAttributes) {

        if (!hasStaffAccess(session)) {
            return "redirect:/login";
        }

        try {

            model.addAttribute("student",
                    studentService.getStudentById(id));

            return "student-edit";

        } catch (IllegalArgumentException e) {

            redirectAttributes.addFlashAttribute(
                    "error", e.getMessage());

            return "redirect:/students";
        }
    }

    // UPDATE STUDENT
    @PostMapping("/students/update/{id}")
    public String updateStudent(
            @PathVariable Long id,
            @ModelAttribute Student student,
            HttpSession session,
            RedirectAttributes redirectAttributes) {

        if (!hasStaffAccess(session)) {
            return "redirect:/login";
        }

        try {

            studentService.updateStudent(id, student);

            redirectAttributes.addFlashAttribute(
                    "success", "Student updated successfully!");

        } catch (IllegalArgumentException e) {

            redirectAttributes.addFlashAttribute(
                    "error", e.getMessage());
        }

        return "redirect:/students";
    }

    // DELETE STUDENT
    @PostMapping("/students/delete/{id}")
    public String deleteStudent(
            @PathVariable Long id,
            HttpSession session,
            RedirectAttributes redirectAttributes) {

        if (!hasStaffAccess(session)) {
            return "redirect:/login";
        }

        try {

            studentService.deleteStudent(id);

            redirectAttributes.addFlashAttribute(
                    "success", "Student deleted successfully!");

        } catch (IllegalArgumentException e) {

            redirectAttributes.addFlashAttribute(
                    "error", e.getMessage());
        }

        return "redirect:/students";
    }

    // SEARCH STUDENTS
    @GetMapping("/students/search")
    public String searchStudents(
            @RequestParam(defaultValue = "") String name,
            Model model,
            HttpSession session) {

        if (!hasStaffAccess(session)) {
            return "redirect:/login";
        }

        model.addAttribute("students",
                studentService.searchStudents(name));

        model.addAttribute("searchName", name);

        addStudentStatistics(model);

        return "students";
    }

    // GET LOGGED-IN STUDENT
    private Student getLoggedInStudent(HttpSession session) {

        // Accept the session role used by student authentication.
        String role = (String) session.getAttribute("studentRole");

        // Also support the existing role attribute.
        if (role == null) {
            role = (String) session.getAttribute("role");
        }

        Object studentId = session.getAttribute("studentId");

        if (!"STUDENT".equalsIgnoreCase(role) || studentId == null) {
            return null;
        }

        try {

            Long id = Long.valueOf(studentId.toString());

            return studentService.getStudentById(id);

        } catch (RuntimeException e) {

            return null;
        }
    }

    // STUDENT DASHBOARD - ALL 8 SECTIONS
    @GetMapping("/student/dashboard")
    public String studentDashboard(
            @RequestParam(defaultValue = "dashboard") String section,
            HttpSession session,
            Model model) {

        Student student = getLoggedInStudent(session);

        if (student == null) {
            return "redirect:/login";
        }

        // PROFILE AND COURSE
        model.addAttribute("student", student);

        // ASSIGNED BATCH
        model.addAttribute("batch", student.getBatch());

        // ATTENDANCE
        List<Attendance> attendanceList =
                attendanceRepository
                .findByStudentOrderByAttendanceDateDesc(student);

        long presentCount =
                attendanceRepository
                .countByStudentAndStatusIgnoreCase(student, "Present");

        long absentCount =
                attendanceRepository
                .countByStudentAndStatusIgnoreCase(student, "Absent");

        long totalAttendance = presentCount + absentCount;

        double attendancePercentage = totalAttendance == 0
                ? 0
                : (presentCount * 100.0 / totalAttendance);

        model.addAttribute("attendanceList", attendanceList);
        model.addAttribute("presentCount", presentCount);
        model.addAttribute("absentCount", absentCount);
        model.addAttribute("totalAttendance", totalAttendance);

        model.addAttribute("attendancePercentage",
                String.format("%.2f", attendancePercentage));

        // EXAMS
        model.addAttribute("examList", examRepository.findAll());

        // FEES
        List<Fee> feeList =
                feeRepository.findByStudentNameIgnoreCase(
                        student.getStudentName());

        BigDecimal totalFees = BigDecimal.ZERO;
        BigDecimal paidFees = BigDecimal.ZERO;

        for (Fee fee : feeList) {

            if (fee.getTotalFees() != null) {
                totalFees = totalFees.add(fee.getTotalFees());
            }

            if (fee.getPaidAmount() != null) {
                paidFees = paidFees.add(fee.getPaidAmount());
            }
        }

        BigDecimal pendingFees = totalFees.subtract(paidFees);

        model.addAttribute("feeList", feeList);
        model.addAttribute("totalFees", totalFees);
        model.addAttribute("paidFees", paidFees);
        model.addAttribute("pendingFees", pendingFees);

        // RESULTS
        model.addAttribute("resultList", Collections.emptyList());

        // CURRENT SECTION
        model.addAttribute("section", section);

        return "studentDashboard";
    }

    // OLD LINKS REDIRECT TO DASHBOARD SECTIONS

    @GetMapping("/student/profile")
    public String studentProfile() {
        return "redirect:/student/dashboard?section=profile";
    }

    @GetMapping("/student/course")
    public String studentCourse() {
        return "redirect:/student/dashboard?section=course";
    }

    @GetMapping("/student/batch")
    public String studentBatch() {
        return "redirect:/student/dashboard?section=batch";
    }

    @GetMapping("/student/attendance")
    public String studentAttendance() {
        return "redirect:/student/dashboard?section=attendance";
    }

    @GetMapping("/student/exams")
    public String studentExams() {
        return "redirect:/student/dashboard?section=exams";
    }

    @GetMapping("/student/results")
    public String studentResults() {
        return "redirect:/student/dashboard?section=results";
    }

    @GetMapping("/student/fees")
    public String studentFees() {
        return "redirect:/student/dashboard?section=fees";
    }

    // LOGOUT
    @GetMapping("/student/logout")
    public String studentLogout(HttpSession session) {

        session.invalidate();

        return "redirect:/login";
    }
}
