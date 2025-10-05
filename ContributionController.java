package com.example.demo.controller;

import com.example.demo.model.Contribution;
import com.example.demo.repository.ContributionRepository;
import com.example.demo.service.EmailService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

@Controller
public class ContributionController {

    @Autowired
    private ContributionRepository contributionRepo;

    @Autowired
    private EmailService emailService;

    // Show form for contributing (event-wise)
  
    @GetMapping("/event/{id}/contribute-form")
    public String showContributionForm(@PathVariable("id") int eventId, Model model) {
        model.addAttribute("eventId", eventId); // used in hidden input
        return "payment";
    }

    @PostMapping("/contribute")
    public String saveContribution(@ModelAttribute Contribution contribution, RedirectAttributes redirectAttrs) {
        contributionRepo.save(contribution);

        if (contribution.getEmail() != null && !contribution.getEmail().isEmpty()) {
            emailService.sendThankYouMail(
                contribution.getEmail(),
                contribution.getContributorName(),
                contribution.getAmount()
            );
        }

        redirectAttrs.addFlashAttribute("message", "Thank you for your contribution!");
        return "redirect:/view-events"; // or wherever you want
    }


    // Optional default GET form (not event specific)
    @GetMapping("/contribute")
    public String showForm(Model model) {
        model.addAttribute("contribution", new Contribution());
        return "contribute";
    }
}
