package com.example.rss_reader.controller;

import com.example.rss_reader.service.PostService;
import com.example.rss_reader.service.RssService;
import com.example.rss_reader.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;

@Controller
public class UserController {

  @Autowired
  private UserService userService;

  @Autowired
  private PostService postService;

  @GetMapping("/user")
  public String getUserPage(Model model) {
    model.addAttribute("userList", userService.getAllUsers());
    return "user_page";
  }
}
