package com.example.rss_reader.controller;

import com.example.rss_reader.dto.PostInFeedDto;
import com.example.rss_reader.model.User;
import com.example.rss_reader.security.details.UserDetailsImpl;
import com.example.rss_reader.service.PostService;
import com.example.rss_reader.service.RssService;
import com.example.rss_reader.service.UserService;
import com.rometools.rome.io.FeedException;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import java.io.IOException;
import java.util.Optional;

@Controller
public class ProfileController {

  @Autowired
  private PostService postService;

  @Autowired
  private UserService userService;

  @Autowired
  private RssService rssService;

  @GetMapping("/profile")
  public String getProfilePage(@AuthenticationPrincipal UserDetailsImpl userDetails,
                               @RequestParam(defaultValue = "0") int page,
                               Model model) {
    User user = userService.getUserByEmail(userDetails.getUsername()).orElseThrow();
    Pageable pageable = PageRequest.of(page, 10);
    Page<PostInFeedDto> postPage = postService.getPostsInUsersFeedByUserId(user.getId(), pageable);
    model.addAttribute("posts", postPage.getContent());
    model.addAttribute("currentPage", page);
    model.addAttribute("totalPages", postPage.getTotalPages());
    rssService.updateAllPosts(user.getId());
    return "profile";
  }

  @PostMapping("/logout")
  public String logout() {
    return "redirect:/login";
  }
}
