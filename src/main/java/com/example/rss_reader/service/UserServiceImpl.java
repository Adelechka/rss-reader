package com.example.rss_reader.service;

import com.example.rss_reader.dto.UserDto;
import com.example.rss_reader.model.User;
import com.example.rss_reader.repository.UserRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import java.util.List;
import java.util.Optional;

@Service
public class UserServiceImpl implements UserService {

  @Autowired
  private UserRepository userRepository;

  public List<UserDto> getAllUsers() {
    List<User> users = userRepository.findAll();
    return UserDto.form(users);
  }

  @Override
  public Optional<User> getUserByEmail(String email) {
    return userRepository.getUserByEmail(email);
  }

  @Override
  public Optional<User> getUserById(Long id) {
    return userRepository.getUserById(id);
  }
}
