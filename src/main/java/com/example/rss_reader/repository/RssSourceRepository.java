package com.example.rss_reader.repository;

import com.example.rss_reader.model.RssSource;
import org.springframework.data.jpa.repository.JpaRepository;
import java.util.List;

public interface RssSourceRepository extends JpaRepository<RssSource, Long> {
  List<RssSource> getRssSourcesByUserId(Long id);
}
