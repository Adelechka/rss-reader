package com.example.rss_reader.service;

import com.example.rss_reader.dto.RssSourceForm;
import com.example.rss_reader.model.Post;
import com.example.rss_reader.model.RssSource;
import com.example.rss_reader.model.User;
import com.rometools.rome.feed.synd.SyndEntry;
import com.rometools.rome.io.FeedException;
import org.apache.jasper.tagplugins.jstl.core.Url;
import java.io.IOException;
import java.net.MalformedURLException;
import java.net.URL;
import java.util.List;

public interface RssService {
  RssSource addRssService(RssSourceForm rssSource, User user);
  void savePostsByRssSourceLink(RssSource rssSource, String url);
  List<Post> updatePostsFromRssSource(RssSource rssSource);
  void updateAllPosts(Long userId);
}
