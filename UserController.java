package com.example.demo.controller;


import com.example.demo.model.User;
import com.example.demo.repository.UserRepository;

  
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
public class UserController {

	// In UserController.java
	@GetMapping("/my-profile")
	public String showProfile(Model model) {
	    return "profile";
	}

    
}
