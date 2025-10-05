package com.example.demo.controller;

import java.util.Random;
import javax.servlet.http.HttpSession;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.bind.support.SessionStatus;
import org.springframework.web.multipart.MultipartFile;

import com.example.demo.model.User;
import com.example.demo.repository.UserRepository;
import com.example.demo.service.EmailService;

import java.io.File;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;

@Controller
@SessionAttributes("loggedInUser")
public class AuthController {

    @Autowired
    private UserRepository userRepository;

    @Autowired
    private EmailService emailService;

    // Show registration page
    @GetMapping("/register")
    public String showRegisterPage() {
        return "register";
    }

    // Handle registration
    @PostMapping("/register")
    public String registerUser(@ModelAttribute("user") User user, Model model) {
        if (userRepository.findByEmail(user.getEmail()) != null) {
            model.addAttribute("error", "Email already registered.");
            return "register";
        }

        userRepository.save(user);
        model.addAttribute("message", "Registration successful! Please login.");
        return "login";
    }

    @GetMapping("/login")
    public String showLoginPage() {
        return "login";  // ✅ This maps to /WEB-INF/views/login.jsp
    }

    // Handle login
    @PostMapping("/login")
    public String processLogin(@RequestParam String email,
                               @RequestParam String password,
                               HttpSession session,
                               Model model) {
        User user = userRepository.findByEmailAndPassword(email, password);

        if (user != null) {
            session.setAttribute("tempUser", user);

            String otp = generateOTP();
            session.setAttribute("otp", otp);

            try {
                emailService.sendOtpMail(user.getEmail(), "Your Login OTP", otp);
                model.addAttribute("message", "OTP sent to your email.");
                return "enter-otp";
            } catch (Exception e) {
                model.addAttribute("error", "Failed to send OTP: " + e.getMessage());
                return "login";
            }
        } else {
            model.addAttribute("error", "Invalid email or password");
            return "login";
        }
    }

    // OTP verification
    @PostMapping("/verify-otp")
    public String verifyOtp(@RequestParam("otp") String enteredOtp, HttpSession session, Model model) {
        String sessionOtp = (String) session.getAttribute("otp");
        User tempUser = (User) session.getAttribute("tempUser");

        if (enteredOtp != null && enteredOtp.equals(sessionOtp) && tempUser != null) {
            session.removeAttribute("otp");
            session.removeAttribute("tempUser");

            session.setAttribute("loggedInUser", tempUser);
            return "redirect:/dashboar";
        } else {
            model.addAttribute("error", "Invalid OTP. Please try again.");
            return "enter-otp";
        }
    }

    // Save new password
    @PostMapping("/save-password")
    public String savePassword(@RequestParam String password, HttpSession session) {
        User user = (User) session.getAttribute("loggedInUser");

        if (user != null) {
            user.setPassword(password);
            userRepository.save(user);
            session.invalidate();
            return "redirect:/login?message=Password changed. Please login.";
        }

        return "redirect:/login";
    }

    // Logout
    @GetMapping("/logout")
    public String logout(HttpSession session, SessionStatus status) {
        session.invalidate();
        status.setComplete();
        return "redirect:/goodbye";
    }

    // Goodbye page
    @GetMapping("/goodbye")
    public String goodbyePage() {
        return "goodbye";
    }

    // OTP generator
    public String generateOTP() {
        return String.valueOf(new Random().nextInt(900000) + 100000);
    }

    // Helper to fetch current user from session
    private User getCurrentUser(HttpSession session) {
        return (User) session.getAttribute("loggedInUser");
    }

    

    // Delete photo
    @PostMapping("/deletePhoto")
    public String deletePhoto(HttpSession session, Model model) {
        User user = getCurrentUser(session);
        if (user == null) return "redirect:/login";

        if (user.getPhotoPath() != null) {
            File file = new File("src/main/webapp/uploads/" + user.getPhotoPath());
            if (file.exists()) file.delete();
            user.setPhotoPath(null);
            userRepository.save(user);
            session.setAttribute("loggedInUser", user);
            model.addAttribute("message", "Photo deleted successfully");
        } else {
            model.addAttribute("error", "No photo to delete");
        }

        return "redirect:/profile";
    }
}
