package com.example.demo.controller;

import com.example.demo.model.User;
import com.example.demo.model.Event;
import com.example.demo.repository.EventRepository;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;

import javax.servlet.http.HttpSession;
import java.util.List;

@Controller
public class DashboardController {

    @Autowired
    private EventRepository eventRepository;

    
    @GetMapping("/dashboard")
    public String showDashboard(HttpSession session, Model model) {
        User user = (User) session.getAttribute("loggedInUser");

        if (user == null) {
            return "redirect:/login";
        }

        model.addAttribute("email", user.getEmail());
        return "dashboard"; // JSP file: /WEB-INF/views/dashboard.jsp
    }

    // ✅ Show Create Event form page (GET)
    @GetMapping("/create-event")
    public String showCreateEventForm(Model model) {
        model.addAttribute("event", new Event());
        return "create-event"; // JSP file: /WEB-INF/views/create-event.jsp
    }

   

    @GetMapping("/view-events")
    public String showAllEvents(Model model) {
        List<Event> events = eventRepository.findAll();  // Get events from DB
        model.addAttribute("events", events);            // Pass to JSP
        return "view-events";                            // JSP page name
    }
}
