
package com.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import com.entity.Question;
import com.repository.QuestionRepository;

@Controller
public class QuestionController {

    private final QuestionRepository questionRepository;

    public QuestionController(QuestionRepository questionRepository) {
        this.questionRepository = questionRepository;
    }

    // Display Question Bank
    @GetMapping("/questionbank")
    public String questionBank(Model model) {

        model.addAttribute("questions",
                questionRepository.findAll());

        return "questionbank";
    }

    // Open Add Question Page
    @GetMapping("/questionbank/add")
    public String addQuestion(Model model) {

        model.addAttribute("questionForm", new Question());

        return "addquestion";
    }

    // Save Question
    @PostMapping("/questionbank/save")
    public String saveQuestion(
            @ModelAttribute("questionForm") Question question) {

        questionRepository.save(question);

        return "redirect:/questionbank";
    }

    // Delete Question
    @GetMapping("/questionbank/delete/{id}")
    public String deleteQuestion(@PathVariable Integer id) {

        questionRepository.deleteById(id);

        return "redirect:/questionbank";
    }
}
