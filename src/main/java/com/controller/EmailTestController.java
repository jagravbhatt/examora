
package com.controller;

import org.springframework.web.bind.annotation.*;
import com.service.EmailService;

@RestController
public class EmailTestController {

    private final EmailService emailService;

    public EmailTestController(EmailService emailService) {
        this.emailService = emailService;
    }

    @GetMapping("/test-email")
    public String testEmail(
            @RequestParam String to) {

        emailService.sendEmail(
            to,
            "ExamOra SMTP Test",
            "Congratulations! Your Brevo SMTP email service is working."
        );

        return "Email sent successfully!";
    }
}
