package com.example.rss_reader.dto;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Size;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;
import org.hibernate.validator.constraints.URL;

@Data
@Builder
@AllArgsConstructor
@NoArgsConstructor
public class RssSourceForm {

  @Size(min = 2, max = 32, message = "Name from 2 to 32 symbols")
  @NotBlank(message = "Name cannot be blank")
  private String name;

  @NotBlank(message = "Link cannot be blank")
  @URL(message = "Please enter a valid Website")
  private String link;
}
