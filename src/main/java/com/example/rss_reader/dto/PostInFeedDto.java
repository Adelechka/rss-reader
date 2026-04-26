package com.example.rss_reader.dto;

import com.example.rss_reader.model.Post;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@Builder
@AllArgsConstructor
@NoArgsConstructor
public class PostInFeedDto {
  private Long id;
  private String title;
  private String link;
  private String rssSourceName;

  public static PostInFeedDto from(Post post) {
    return PostInFeedDto.builder()
        .id(post.getId())
        .link(post.getLink())
        .title(post.getTitle())
        .rssSourceName(post.getRssSource().getName())
        .build();
  }
}
