package com.expensetracker.controller;



import com.expensetracker.model.User;
import com.expensetracker.repository.UserRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

@Controller
public class RegisterController {

    @Autowired
    private UserRepository userRepository;

    @GetMapping("/register")
    public String registerPage() {
        System.out.println("REGISTER HIT");
        return "register";
    }

    @PostMapping("/register")
    public String register(
            @RequestParam String name,
            @RequestParam String email,
            @RequestParam String password,
            Model model) {

        // Name validation
        if(!name.matches("^[a-zA-Z ]{3,50}$")){
            model.addAttribute("error",
                    "Name must contain only letters and spaces");
            return "register";
        }

        // Email validation
        if(!email.matches(
                "^[A-Za-z0-9+_.-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}$")){
            model.addAttribute("error",
                    "Enter a valid email address");
            return "register";
        }

        // Password validation
        if(password.length() < 8){
            model.addAttribute("error",
                    "Password must be at least 8 characters");
            return "register";
        }

        // Duplicate email check
        if(userRepository.findByEmail(email).isPresent()){
            model.addAttribute("error",
                    "Email already exists");
            return "register";
        }

        User user = new User();
        user.setName(name);
        user.setEmail(email);
        user.setPassword(password);

        userRepository.save(user);

        return "redirect:/login";
    }
}
