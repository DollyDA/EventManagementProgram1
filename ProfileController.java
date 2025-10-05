package com.example.demo.controller;

import com.example.demo.model.User;
import com.example.demo.repository.UserRepository;
import com.example.demo.service.EmailService;
import com.example.demo.service.EventService;
import com.example.demo.service.EventServiceImpl;
import com.example.demo.service.UserService;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Paths;

//import com.example.demo.service.UserService;
import javax.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.nio.file.Files;
import java.io.IOException;

@Controller
@RequestMapping("/profile") // <-- Unique prefix
public class ProfileController {

    @Autowired
    private UserService userService;

   @Autowired
   EventServiceImpl eventService;
   
   @Autowired  
   UserRepository userRepository;
  
 

   private static final String UPLOAD_DIR = System.getProperty("user.dir") + "/src/main/resources/static/uploads/";
   @PostMapping("/uploadPhoto")
   public String uploadPhoto(@RequestParam("photo") MultipartFile file,
                             HttpSession session,
                             Model model) {
       User user = (User) session.getAttribute("loggedInUser");

       if (user == null) {
           return "redirect:/login";
       }

       if (!file.isEmpty()) {
           try {
               String uploadDir = "src/main/resources/static/uploads/";
               String filename = file.getOriginalFilename();

               Path filepath = Paths.get(uploadDir, filename);
               Files.createDirectories(filepath.getParent());
               file.transferTo(filepath.toFile());

               user.setPhotoPath(filename);
               userRepository.save(user);
               session.setAttribute("loggedInUser", user);

               model.addAttribute("message", "Photo uploaded successfully!");

           } catch (IOException e) {
               model.addAttribute("error", "Upload failed: " + e.getMessage());
               return "upload"; // return to form page
           }
       } else {
           model.addAttribute("error", "Please choose a file.");
           return "upload";
       }

       return "redirect:/my-profile";
   }

 
    @GetMapping("/profile")
    public String showProfile(HttpSession session, Model model) {
        User user = (User) session.getAttribute("user");

        if (user == null) {
            return "redirect:/auth/login";
        }

        model.addAttribute("user", user);

        // Assuming eventService and userService are @Autowired or injected correctly
        model.addAttribute("eventCount", eventService.countByCreatedBy_Id(user.getId()));
        model.addAttribute("totalContributions", userService.getTotalContributions(user.getId()));

        return "profile"; // JSP file name: profile.jsp
    }
    @GetMapping("/upload")
    public String showUploadPage() {
        return "upload"; // This matches upload.jsp
    }
}

  