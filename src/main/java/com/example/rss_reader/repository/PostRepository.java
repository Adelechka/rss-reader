package com.example.rss_reader.repository;

import com.example.rss_reader.model.Post;
import com.example.rss_reader.model.RssSource;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import java.util.List;

public interface PostRepository extends JpaRepository<Post, Long> {
  //передаем список айдишников ресурсов и сразу получаем все посты одним запросом,
  // потому что в запросе переданы айдишники списоком (1, 2, 5, 7)
  Page<Post> findAllByRssSourceIdIn(List<Long> rssSourcesId, Pageable pageable);
  Post getPostById(Long id);
}
