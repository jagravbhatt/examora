
package com.controller;

import jakarta.servlet.http.HttpSession;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

@Controller
public class LoginController {

    // Open Login Page
    @GetMapping("/")
    public String login() {
        return "login";
    }

    // Check Login Details
    @PostMapping("/login")
    public String checkLogin(
            @RequestParam String username,
            @RequestParam String password,	
            HttpSession session) {

        // Static Username and Password
        if (username.equals("admin") && password.equals("12345")) {

            session.setAttribute("username", username);

            return "redirect:/dashboard";
        }

        return "redirect:/?error=true";
    }

    // Logout
    @GetMapping("/logout")
    public String logout(HttpSession session) {

        session.invalidate();

        return "redirect:/";
    }

    // Open Register Page
    @GetMapping("/register")
    public String register() {
        return "register";
    }

    // Open Forgot Password Page
    @GetMapping("/forgot-password")
    public String forgotPassword() {
        return "forgot-password";
    }

}
