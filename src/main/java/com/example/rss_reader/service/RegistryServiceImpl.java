package com.example.rss_reader.service;

import com.example.rss_reader.dto.Role;
import com.example.rss_reader.dto.UserForm;
import com.example.rss_reader.excption.UserAlreadyExistsException;
import com.example.rss_reader.model.User;
import com.example.rss_reader.repository.UserRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.security.crypto.password.PasswordEncoder;

@Service
public class RegistryServiceImpl implements RegistryService {

  @Autowired
  private UserRepository userRepository;

  @Autowired
  private PasswordEncoder passwordEncoder;


  @Override
  public User register(UserForm form) {
    if (userRepository.existsByEmail(form.getEmail())) {
      throw new UserAlreadyExistsException("Пользователь с email " + form.getEmail() + " уже существует");
    }
    User user = User.builder()
        .name(form.getName())
        .email(form.getEmail())
        .hashPassword(passwordEncoder.encode(form.getPassword()))
        .role(Role.USER)
        .build();
    userRepository.save(user);
    System.out.println(user.toString());
    return user;
  }
}
