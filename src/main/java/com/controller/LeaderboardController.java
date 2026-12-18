
package com.controller;

import java.util.List;
import java.util.Comparator;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import com.entity.OfflineMark;
import com.repository.OfflineMarkRepository;

@Controller
public class LeaderboardController {

    private final OfflineMarkRepository offlineMarkRepository;

    public LeaderboardController(
            OfflineMarkRepository offlineMarkRepository) {
        this.offlineMarkRepository = offlineMarkRepository;
    }

    @GetMapping("/leaderboard")
    public String leaderboard(Model model) {

        List<OfflineMark> students =
                offlineMarkRepository.findAll();

        students.sort(
            Comparator.comparingDouble(OfflineMark::getPercentage)
                      .reversed()
        );

        model.addAttribute("students", students);

        return "leaderboard";
    }
}
