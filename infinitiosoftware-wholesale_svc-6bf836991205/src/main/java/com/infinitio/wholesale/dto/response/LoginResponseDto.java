package com.infinitio.wholesale.dto.response;

import com.infinitio.wholesale.dto.UserDto;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@Builder
@AllArgsConstructor
@NoArgsConstructor
public class LoginResponseDto {
    private UserDto userDto;
    private String accessToken;
    private String refreshToken;

    private GenericResponseDTO status;
}
