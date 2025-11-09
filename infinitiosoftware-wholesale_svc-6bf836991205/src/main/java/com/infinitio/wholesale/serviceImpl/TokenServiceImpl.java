package com.infinitio.wholesale.serviceImpl;

import com.infinitio.wholesale.dto.request.RefreshTokenRequestDTO;
import com.infinitio.wholesale.dto.response.LoginResponseDto;
import com.infinitio.wholesale.exception.ValidationException;
import com.infinitio.wholesale.model.RefreshToken;
import com.infinitio.wholesale.model.User;
import com.infinitio.wholesale.repository.RefreshTokenRepository;
import com.infinitio.wholesale.repository.UserRepository;
import com.infinitio.wholesale.security.JwtTokenUtils;
import com.infinitio.wholesale.service.TokenService;
import com.infinitio.wholesale.enums.ActiveInd;
import lombok.RequiredArgsConstructor;
import lombok.SneakyThrows;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.stereotype.Service;

import java.time.Instant;
import java.util.Optional;
import java.util.UUID;

@Service
@RequiredArgsConstructor
public class TokenServiceImpl implements TokenService {

    private static final Logger log = LoggerFactory.getLogger(TokenServiceImpl.class);

    private final RefreshTokenRepository refreshTokenRepository;


    private final JwtTokenUtils tokenUtils;


    private final AuthServiceImpl infoService;


    private final UserRepository userRepo;

    @Override
    public LoginResponseDto refreshToken(RefreshTokenRequestDTO refreshTokenRequestDTO) {
        Optional<RefreshToken> refreshToken = findByToken(refreshTokenRequestDTO.getRefreshToken());
        return refreshToken.map(this::verifyExpiration).map(RefreshToken::getUserId).map(users -> {
            String accessToken = generateJwt(users.getUserName());
            return LoginResponseDto.builder()

                    .accessToken(accessToken)
                    .refreshToken(updateRefreshToken(refreshToken.get()))
                    .build();
        }).orElseThrow(() -> new RuntimeException("Refresh Token is not valid!!"));
    }

    @Override
    public Optional<RefreshToken> findByToken(String token) {
        return refreshTokenRepository.findRefreshTokenByToken(token);
    }

    @SneakyThrows
    @Override
    public RefreshToken verifyExpiration(RefreshToken token) {
        if (token.getExpiryDate().compareTo(Instant.now()) < 0) {
            refreshTokenRepository.delete(token);
            throw new ValidationException(" Refresh token is expired. Please make a new login..!");
        }
        return token;
    }

    public String generateJwt(String username) {
        UserDetails userDetails = infoService.loadUserByUsername(username);
        return this.tokenUtils.generateToken(userDetails);
    }

    public String updateRefreshToken(RefreshToken refreshTokenEntity) {
        String refreshTokenString = UUID.randomUUID().toString();
        refreshTokenEntity.setToken(refreshTokenString);
        refreshTokenEntity.setExpiryDate(Instant.now().plusSeconds(1296000));// 10min
//        refreshTokenEntity.setExpiryDate(Instant.now().plusSeconds(864000)); // 10 days

        log.info("refresh token expiration time : {}", refreshTokenEntity.getExpiryDate());
        refreshTokenRepository.save(refreshTokenEntity);
        return refreshTokenString;
    }

    public String createRefreshToken(String userName) {

        Optional<User> userOp = userRepo.findByUserNameAndActiveInd(userName, ActiveInd.A);
        if (userOp.isPresent()) {
            User user = userOp.get();
            Optional<RefreshToken> refreshTokenOptional = refreshTokenRepository.findRefreshTokenByUserId(user.getUserId());

            if (refreshTokenOptional.isPresent()) return updateRefreshToken(refreshTokenOptional.get());

            String refreshTokenString = UUID.randomUUID().toString();

            RefreshToken refreshToken = RefreshToken.builder()
                    .userId(user)
                    .token(refreshTokenString)
                    .expiryDate(Instant.now().plusSeconds(1296000)) // Refresh token expires in 15 days (1296000 seconds)
                    .build();
            refreshTokenRepository.save(refreshToken);
            return refreshTokenString;
        }
        return null;

    }
}
