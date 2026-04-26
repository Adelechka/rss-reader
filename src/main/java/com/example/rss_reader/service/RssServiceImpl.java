package com.example.rss_reader.service;

import com.example.rss_reader.dto.RssSourceForm;
import com.example.rss_reader.model.Post;
import com.example.rss_reader.model.RssSource;
import com.example.rss_reader.model.User;
import com.example.rss_reader.repository.PostRepository;
import com.example.rss_reader.repository.RssSourceRepository;
import com.rometools.rome.feed.synd.SyndEntry;
import com.rometools.rome.feed.synd.SyndEntryImpl;
import com.rometools.rome.feed.synd.SyndFeed;
import com.rometools.rome.feed.synd.SyndFeedImpl;
import com.rometools.rome.io.FeedException;
import com.rometools.rome.io.SyndFeedInput;
import com.rometools.rome.io.XmlReader;
import jakarta.transaction.Transactional;
import org.apache.jasper.tagplugins.jstl.core.Url;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.web.server.ResponseStatusException;
import java.io.IOException;
import java.net.MalformedURLException;
import java.net.URL;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;

@Service
public class RssServiceImpl implements RssService {

  @Autowired
  private RssSourceRepository rssSourceRepository;

  @Autowired
  private PostRepository postRepository;

  @Override
  public RssSource addRssService(RssSourceForm form, User user) {
    RssSource rssSource = RssSource.builder()
        .name(form.getName())
        .link(form.getLink())
        .user(user)
        .lastUpdated(new Date())
        .build();
    return rssSourceRepository.save(rssSource);
  }

    @Override
    public void savePostsByRssSourceLink(RssSource rssSource, String url) {
      try (XmlReader reader = new XmlReader(new URL(url))) {
        SyndFeed feed = new SyndFeedInput().build(reader);

        List<SyndEntry> posts = feed.getEntries();
          for (int i = 0; i < posts.size(); i++) {
            SyndEntry post = posts.get(i);
            postRepository.save(new Post().builder()
              .title(post.getTitle())
              .description(post.getDescription().getValue())
              .link(post.getLink())
              .rssSource(rssSource)
              .build());
          }
      } catch (IOException e) {
        throw new ResponseStatusException(HttpStatus.BAD_GATEWAY, "Источник RSS недоступен");
      } catch (FeedException e) {
        throw new ResponseStatusException(HttpStatus.BAD_REQUEST, "Ошибка RSS");
      }
    }

  @Override
  public List<Post> updatePostsFromRssSource(RssSource rssSource) {
    ArrayList<Post> postsFromSource = new ArrayList<>();
    try (XmlReader reader = new XmlReader(new URL(rssSource.getLink()))) {
      SyndFeed feed = new SyndFeedInput().build(reader);
      Date lastUpdated = rssSource.getLastUpdated();
      Date feedPublishedDate = feed.getPublishedDate();

      if (feedPublishedDate != null && lastUpdated != null && !feedPublishedDate.after(lastUpdated)) {
        for (SyndEntry entry : feed.getEntries()) {
          if (lastUpdated.before(entry.getPublishedDate())) {
            postsFromSource.add(Post.builder()
                .title(entry.getTitle())
                .rssSource(rssSource)
                .description(entry.getDescription().getValue())
                .link(entry.getLink())
                .build());
          }
          rssSource.setLastUpdated(
              feed.getPublishedDate() != null ? feed.getPublishedDate() : new Date());
        }
      }
    } catch (Exception e) {
      System.err.println("Ошибка обновления источника " + rssSource.getLink());
    }
    return postsFromSource;
  }


  @Override
  @Transactional
  public void updateAllPosts(Long userId) {
    List<RssSource> rssSources = rssSourceRepository.getRssSourcesByUserId(userId);
    List<Post> newPosts = new ArrayList<>();
    for (RssSource rssSource : rssSources) {
      newPosts.addAll(updatePostsFromRssSource(rssSource));
    }
    postRepository.saveAll(newPosts);
    }

}

