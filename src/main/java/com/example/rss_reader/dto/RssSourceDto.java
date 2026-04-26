package com.example.rss_reader.dto;

import com.example.rss_reader.model.RssSource;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;
import org.hibernate.validator.constraints.URL;

@Data
@Builder
@AllArgsConstructor
@NoArgsConstructor
public class RssSourceDto {
  private Long id;
  private String name;
  private String link;
}
