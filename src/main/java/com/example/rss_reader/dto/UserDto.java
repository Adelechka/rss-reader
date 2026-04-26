package com.example.rss_reader.dto;

import com.example.rss_reader.model.User;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.List;
import java.util.stream.Collectors;

@Data
@Builder
@AllArgsConstructor
@NoArgsConstructor
public class UserDto {
  private Long id;
  private String name;
  private String email;

  public static UserDto form(User user) {
    return new UserDto().builder()
        .id(user.getId())
        .name(user.getName())
        .email(user.getEmail())
        .build();
  }

  public static List<UserDto> form(List<User> users) {
    return users.stream().map(UserDto::form).collect(Collectors.toList());
  }
}
