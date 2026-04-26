package com.example.rss_reader.controller;

import com.example.rss_reader.dto.UserForm;
import com.example.rss_reader.service.RegistryService;
import jakarta.validation.Valid;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;

@Controller
public class AuthController {

  @Autowired
  private RegistryService registryService;

  @GetMapping("/register")
  public String getRegisterPage() {
    return "register";
  }

  @PostMapping("/register")
  public String register(@Valid @ModelAttribute("userForm") UserForm form) {
    registryService.register(form);
    return "redirect:/login";
  }

  @GetMapping("/login")
  public String getLoginPage() {
    return "login";
  }
}

