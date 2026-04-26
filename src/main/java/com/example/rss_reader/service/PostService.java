package com.example.rss_reader.service;

import com.example.rss_reader.dto.PostInFeedDto;
import com.example.rss_reader.dto.PostPageDto;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;

public interface PostService {
  Page<PostInFeedDto> getPostsInUsersFeedByUserId(Long userId, Pageable pageable);
  PostPageDto getPostById(Long id);
}
