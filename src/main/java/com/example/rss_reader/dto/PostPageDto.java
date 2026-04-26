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
public class PostPageDto {
  private String title;
  private String description;
  private String link;

  public static PostPageDto from(Post post) {
    return PostPageDto.builder()
        .link(post.getLink())
        .title(post.getTitle())
        .description(post.getDescription())
        .build();
  }
}
