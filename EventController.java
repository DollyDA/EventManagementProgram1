package com.example.demo.controller;

import javax.servlet.http.HttpSession;
import javax.transaction.Transactional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.example.demo.model.Event;
import com.example.demo.repository.EventRepository;
import com.example.demo.service.EmailService;

import antlr.collections.List;

@Controller
public class EventController {
	@Autowired
    private EventRepository eventRepository;
    // Show the form (GET)
	
	@Autowired
	private EmailService emailService;
   

    // Handle form submission (POST)
    @PostMapping("/create-event")
    public String createEvent(@ModelAttribute Event event) {
        eventRepository.save(event);
        return "redirect:/view-events";
    }
    @PostMapping("/view-events")
    public String createEvent(@ModelAttribute Event event, RedirectAttributes redirectAttributes) {
        eventRepository.save(event);
        redirectAttributes.addFlashAttribute("message", "Event created successfully!");
        return "redirect:/view-events";
    }
    @PostMapping("/add-event")
    public String addEvent(@ModelAttribute Event event, RedirectAttributes redirectAttributes) {
        eventRepository.save(event); // ✅ Save the event
        redirectAttributes.addFlashAttribute("message", "Event created successfully!");
        return "redirect:/view-events"; // ✅ Redirect to event list
    }
 // Show edit form
    @GetMapping("/event/edit/{id}")
    public String editEventForm(@PathVariable Long id, Model model) {
        Event event = eventRepository.findById(id).orElseThrow(() -> new IllegalArgumentException("Invalid ID: " + id));
        model.addAttribute("event", event);
        return "edit-event"; // JSP page for editing
    }


    @Transactional
    @PostMapping("/delete-event/{id}")
    public String deleteEvent(@PathVariable Long id, RedirectAttributes redirectAttributes) {
        eventRepository.deleteById(id);
        redirectAttributes.addFlashAttribute("message", "Event deleted successfully!");
        return "redirect:/view-events";
    }
    @GetMapping("/edit-event/{id}")
    public String editEvent(@PathVariable Long id, Model model) {
        Event event = eventRepository.findById(id)
            .orElseThrow(() -> new IllegalArgumentException("Invalid event ID: " + id));
        model.addAttribute("event", event);
        return "update-event"; // JSP page name (placed in /WEB-INF/views/)
    }

    @PostMapping("/update-event")
    public String updateEvent(@ModelAttribute Event event, RedirectAttributes redirectAttributes) {
        eventRepository.save(event);
        redirectAttributes.addFlashAttribute("message", "Event updated successfully!");
        return "redirect:/edit-event/" + event.getId(); // Or redirect to /view-events if preferred
    }
   
    @GetMapping("/send-event-details/{id}")
    public String sendEventEmail(@PathVariable Long id,
                                 HttpSession session,
                                 RedirectAttributes redirectAttributes) {
        Event event = eventRepository.findById(id).orElse(null);
        String email = (String) session.getAttribute("userEmail");

        if (event != null && email != null) {
            String subject = "Event Details: " + event.getName();
            String message = "Hello,\n\nHere are the details of the event:\n\n" +
                             "Event Name: " + event.getName() + "\n" +
                             "Date: " + event.getDate() + "\n" +
                             "Time: " + event.getTime() + "\n" +
                             "Location: " + event.getLocation() + "\n" +
                             "Organizer: " + event.getOrganizer() + "\n\n" +
                             "Regards,\nEventPlannerEase Team";

            emailService.sendEventDetails(email, subject, message);
            redirectAttributes.addFlashAttribute("message", "Event details sent to your email!");
        } else {
            redirectAttributes.addFlashAttribute("message", "Error sending email.");
        }

        return "redirect:/view-events";
    }
    

    @PostMapping("/send-event-email")
    public String sendEventEmail(@RequestParam String email,
                                 @RequestParam String subject,
                                 @RequestParam String message,
                                 Model model) {
        try {
            emailService.sendEmail(email, subject, message);
            model.addAttribute("message", "Email sent successfully!");
        } catch (Exception e) {
            model.addAttribute("error", "Failed to send email: " + e.getMessage());
        }
        return "send-event-email";
    }
    @PostMapping("/sendFeedback")
    public String handleFeedback(@RequestParam("email") String email,
                                 @RequestParam("message") String message) {
        // Call email service to send feedback
        emailService.sendEmail("dolly.dev.contact@gmail.com", "User Feedback from " + email, message);
        return "redirect:/dashboard?feedback=success";
    }
}




