package com.homework.foreach;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
public class RegisterController {
    @GetMapping("/register")
    public String showRegisterPage() {
        return "<html>" +
                "<head><title>Register</title>" +
                "<style>.container{max-width:400px;margin:50px auto;}</style>" +
                "</head>" +
                "<body>" +
                "<div class='container'>" +
                "<h3>New User Registration!</h3>" +
                "<form>" +
                "<input type='text' placeholder='Username'><br>" +
                "<input type='password' placeholder='password'><br>" +
                "<input type='email' placeholder='Email'><br>" +
                "<input type='radio' name='gender' checked> Male " +
                "<input type='radio' name='gender'> Female<br>" +
                "<input type='text' placeholder='Date of Birth (yyyy-mm-dd)'><br>" +
                "<button style='background:orange;color:white;border:none;padding:8px 16px;'>Register</button>" +
                "</form>" +
                "</div>" +
                "</body>" +
                "</html>";
    }
}