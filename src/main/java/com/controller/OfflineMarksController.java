
package com.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import com.entity.OfflineMark;
import com.repository.OfflineMarkRepository;

@Controller
public class OfflineMarksController {

    private final OfflineMarkRepository offlineMarkRepository;

    public OfflineMarksController(
            OfflineMarkRepository offlineMarkRepository) {
        this.offlineMarkRepository = offlineMarkRepository;
    }

    @GetMapping("/offline-marks")
    public String offlineMarks() {
        return "offline-marks";
    }

    @PostMapping("/offline-marks/save")
    public String saveMarks(
            @RequestParam String studentName,
            @RequestParam String enrollmentNumber,
            @RequestParam String examName,
            @RequestParam int totalMarks,
            @RequestParam int obtainedMarks,
            Model model) {

        if (totalMarks <= 0 || obtainedMarks < 0
                || obtainedMarks > totalMarks) {

            model.addAttribute("message", "Invalid marks entered!");
            return "offline-marks";
        }

        OfflineMark mark = new OfflineMark();

        mark.setStudentName(studentName);
        mark.setEnrollmentNumber(enrollmentNumber);
        mark.setExamName(examName);
        mark.setTotalMarks(totalMarks);
        mark.setObtainedMarks(obtainedMarks);

        offlineMarkRepository.save(mark);

        return "redirect:/leaderboard";
    }
}
