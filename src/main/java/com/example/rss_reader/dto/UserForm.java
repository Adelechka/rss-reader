package com.example.rss_reader.dto;

import jakarta.persistence.Column;
import jakarta.validation.constraints.Email;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Size;
import lombok.Data;
import lombok.NonNull;
import lombok.Singular;
import org.hibernate.validator.constraints.UniqueElements;

@Data
public class UserForm {

  @Size(min = 2, max = 32, message = "Nickname from 2 to 32 symbols")
  @NotBlank(message = "Nickname cannot be blank")
  private String name;

  @NotBlank(message = "Email cannot be blank")
  @Email(message = "Please provide a valid email address")
  @Column(unique = true)
  private String email;

  @Size(min = 6, max = 32, message = "Password from 6 to 32 symbols")
  @NotBlank(message = "Password cannot be blank")
  private String password;
}
