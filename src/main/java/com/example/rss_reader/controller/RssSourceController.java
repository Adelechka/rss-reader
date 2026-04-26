package com.example.rss_reader.controller;

import com.example.rss_reader.dto.RssSourceForm;
import com.example.rss_reader.model.RssSource;
import com.example.rss_reader.model.User;
import com.example.rss_reader.security.details.UserDetailsImpl;
import com.example.rss_reader.service.RssService;
import com.example.rss_reader.service.UserService;
import com.rometools.rome.io.FeedException;
import jakarta.validation.Valid;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import java.io.IOException;
import java.net.URL;

@Controller
public class RssSourceController {

  @Autowired
  private RssService rssService;

  @Autowired
  private UserService userService;

  @PostMapping("/add_rss_source")
  public String addRssSource(
      @Valid @ModelAttribute("rssSource") RssSourceForm rssSource,
      @AuthenticationPrincipal UserDetailsImpl userDetails) {

    User user = userService.getUserByEmail(userDetails.getUsername()).orElseThrow();
    RssSource source = rssService.addRssService(rssSource, user);
    rssService.savePostsByRssSourceLink(source, rssSource.getLink());
    return "redirect:/profile";
  }
}
