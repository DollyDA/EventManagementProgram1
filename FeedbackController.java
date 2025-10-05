package com.example.demo.controller;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

@Controller
public class FeedbackController {

    @PostMapping("/submitFeedback")
    public String submitFeedback(@RequestParam("name") String name,
                                 @RequestParam("email") String email,
                                 @RequestParam("message") String message,
                                 Model model) {
        // Save to database or process it
        System.out.println("Feedback received: " + name + ", " + email + ", " + message);
        model.addAttribute("success", "Thank you for your feedback!");
        return "feedback"; // JSP page name
    }
}
