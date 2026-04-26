package com.example.rss_reader.service;

import com.example.rss_reader.dto.UserDto;
import com.example.rss_reader.model.User;
import java.util.List;
import java.util.Optional;

public interface UserService {
  List<UserDto> getAllUsers();
  Optional<User> getUserByEmail(String email);
  Optional<User> getUserById(Long id);
}
