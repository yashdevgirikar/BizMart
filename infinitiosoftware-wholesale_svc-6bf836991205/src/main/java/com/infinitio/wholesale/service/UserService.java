package com.infinitio.wholesale.service;


import com.infinitio.wholesale.dto.UserDto;
import com.infinitio.wholesale.dto.request.UserRequestDto;
import com.infinitio.wholesale.dto.response.GenericResponseDTO;
import com.infinitio.wholesale.dto.response.UserResponseDto;
import com.infinitio.wholesale.exception.ValidationException;



public interface UserService {
    //UserResponseDto validateUserAndSave(UserDto userDto) throws ValidationException;
    UserResponseDto validateUserAndSave(UserRequestDto userRequestDto) throws ValidationException, ValidationException;

    UserDto getUserByUsername(String username);

    GenericResponseDTO resetPassword1(String token, String newPassword) throws Exception;


    GenericResponseDTO generateResetToken(String email) throws Exception;

}
