package com.infinitio.wholesale.service;

import com.infinitio.wholesale.dto.request.RefreshTokenRequestDTO;
import com.infinitio.wholesale.dto.response.LoginResponseDto;
import com.infinitio.wholesale.model.RefreshToken;

import java.util.Optional;

public interface TokenService {

    LoginResponseDto refreshToken(RefreshTokenRequestDTO refreshTokenRequestDTO);
     Optional<RefreshToken> findByToken(String token);
     public RefreshToken verifyExpiration(RefreshToken token) throws RuntimeException;
     public String createRefreshToken(String userName);
}
