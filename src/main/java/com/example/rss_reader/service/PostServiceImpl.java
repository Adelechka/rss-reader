package com.example.rss_reader.service;

import com.example.rss_reader.dto.PostInFeedDto;
import com.example.rss_reader.dto.PostPageDto;
import com.example.rss_reader.model.Post;
import com.example.rss_reader.model.RssSource;
import com.example.rss_reader.repository.PostRepository;
import com.example.rss_reader.repository.RssSourceRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageImpl;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;
import java.util.List;
import java.util.stream.Collectors;

@Service
public class PostServiceImpl implements PostService {

  @Autowired
  private RssSourceRepository rssSourceRepository;

  @Autowired
  private PostRepository postRepository;

  @Override
  public Page<PostInFeedDto> getPostsInUsersFeedByUserId(Long userId, Pageable pageable) {
    //хитрое решение, чтобы доставать сразу все айдишники сорсов для одного пользователя,
    // а не проходиться потом по каждому и делать всего 1 запрос в бд, вместо кучи
    List<Long> rssSources = rssSourceRepository
        .getRssSourcesByUserId(userId)
        .stream()
        .map(RssSource::getId)
        .collect(Collectors.toList());

    if (rssSources.isEmpty()) {
      return Page.empty(pageable);
    }

    Page<Post> postsPage = postRepository.findAllByRssSourceIdIn(rssSources, pageable);
    return postsPage.map(PostInFeedDto::from);
  }

  @Override
  public PostPageDto getPostById(Long id) {
    return PostPageDto.from(postRepository.getPostById(id));
  }
}
