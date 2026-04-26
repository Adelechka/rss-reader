package com.example.rss_reader.controller;

import com.example.rss_reader.service.PostService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;

@Controller
public class PostController {

  @Autowired
  private PostService postService;

  @GetMapping("/post/{post_id}")
  public String getPostById(Model model,
                            @PathVariable("post_id") Long postId) {
    model.addAttribute("post", postService.getPostById(postId));
    return "post_page";
  }
}
