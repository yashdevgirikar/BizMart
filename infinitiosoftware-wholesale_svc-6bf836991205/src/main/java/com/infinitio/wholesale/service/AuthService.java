package com.infinitio.wholesale.service;


import com.infinitio.wholesale.dto.UserDto;
import com.infinitio.wholesale.dto.request.ForgotPasswordRequestDto;
import com.infinitio.wholesale.dto.request.LoginDto;
import com.infinitio.wholesale.dto.response.LoginResponseDto;
import com.infinitio.wholesale.exception.ValidationException;
import com.infinitio.wholesale.model.User;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.security.core.userdetails.UserDetailsService;

public interface AuthService extends UserDetailsService {
    User validateAndLogin(LoginDto login) throws ValidationException;

    User signUp(UserDto user) throws ValidationException;

    UserDto getUserByUsername(String username);

    LoginResponseDto forgotPassword(ForgotPasswordRequestDto request) throws ValidationException;
}
