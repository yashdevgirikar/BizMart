package com.infinitio.wholesale.dto.response;

import com.infinitio.wholesale.dto.UserDto;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.List;

@Builder
@Data
@AllArgsConstructor
@NoArgsConstructor
public class UserResponseDto {
    UserDto userDto;
    List<UserDto> userDtoList;
    GenericResponseDTO genericResponseDTO;
}
