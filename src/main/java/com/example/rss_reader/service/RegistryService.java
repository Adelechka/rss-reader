package com.example.rss_reader.service;

import com.example.rss_reader.dto.UserForm;
import com.example.rss_reader.model.User;

public interface RegistryService {
  User register(UserForm form);
}
