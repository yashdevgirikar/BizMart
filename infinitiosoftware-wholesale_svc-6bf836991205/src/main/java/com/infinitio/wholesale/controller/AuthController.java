package com.infinitio.wholesale.controller;

import com.infinitio.wholesale.dto.ApiResponse;
import com.infinitio.wholesale.dto.request.ResetPasswordDTO;
import com.infinitio.wholesale.dto.response.GenericResponseDTO;
import com.infinitio.wholesale.dto.UserDto;
import com.infinitio.wholesale.dto.request.ForgotPasswordRequestDto;
import com.infinitio.wholesale.dto.request.LoginDto;
import com.infinitio.wholesale.dto.request.RefreshTokenRequestDTO;
import com.infinitio.wholesale.dto.response.LoginResponseDto;
import com.infinitio.wholesale.exception.ValidationException;
import com.infinitio.wholesale.model.User;
import com.infinitio.wholesale.security.JwtTokenUtils;
import com.infinitio.wholesale.service.AuthService;
import com.infinitio.wholesale.service.TokenService;
import com.infinitio.wholesale.service.UserService;
import lombok.RequiredArgsConstructor;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.BeanUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.authentication.AuthenticationManager;
import org.springframework.security.authentication.BadCredentialsException;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.security.core.userdetails.UserDetailsService;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.web.bind.annotation.*;

@RestController
@RequiredArgsConstructor
@RequestMapping("/auth")
public class AuthController {
    private final AuthService authService;
    private final AuthenticationManager manager;
    private final UserDetailsService infoService;
    private final JwtTokenUtils jwtTokenUtils;
    private final TokenService tokenService;
    private final UserService userService;


    @Autowired
    private PasswordEncoder passwordEncoder;


    Logger log = LoggerFactory.getLogger(AuthController.class);

    @PostMapping("/login")
    public ResponseEntity<LoginResponseDto> login(@RequestBody LoginDto login) {
        try {
            User user = authService.validateAndLogin(login);
            this.doAuthenticate(user.getUserName(), String.valueOf(login.getPassword()));
            UserDetails userDetails = infoService.loadUserByUsername(login.getUserName());
            UserDto userDto = authService.getUserByUsername(userDetails.getUsername());
            String token = this.jwtTokenUtils.generateToken(userDetails);
            String refreshToken = tokenService.createRefreshToken(userDto.getUserName());
            log.info("token :{}", token);

            LoginResponseDto.LoginResponseDtoBuilder loginResponseDto = LoginResponseDto.builder()
                    .userDto(userDto)
                    .accessToken(token)
                    .refreshToken(refreshToken)
                    .status(GenericResponseDTO.builder()
                            .message("SUCCESSFULLY LOGIN !")
                            .success(Boolean.TRUE)
                            .build());

            return new ResponseEntity<>(loginResponseDto.build(), HttpStatus.OK);
        } catch (Exception e) {
            log.info(e.toString());
            return new ResponseEntity<>(LoginResponseDto.builder()
                    .status(GenericResponseDTO.builder()
                            .message(e.getMessage())
                            .success(Boolean.FALSE)
                            .build())
                    .build(), HttpStatus.UNAUTHORIZED);
        } finally {
            login.clearPassword();
        }
    }

    @PostMapping("/signup")
    public ApiResponse<UserDto> signup(@RequestBody UserDto user) {
        UserDto dto = new UserDto();
        try {
            User savedUser = authService.signUp(user);

            BeanUtils.copyProperties(savedUser, dto);
            dto.setPassword(null); // Always null in response

        } catch (Exception e) {
            log.info(e.toString());
            return new ApiResponse<>(
                    null,
                    null, // metadata
                    new GenericResponseDTO(e.getLocalizedMessage(), false)
            );
        }

        return new ApiResponse<>(
                dto,
                null, // metadata
                new GenericResponseDTO("Signup Successful!", true)
        );
    }

    @PostMapping("/forgot-password")
    public ResponseEntity<?> forgotPassword(@RequestBody ForgotPasswordRequestDto request) {
        try {
            LoginResponseDto message = authService.forgotPassword(request);
            return new ResponseEntity<>(message, HttpStatus.OK);
        } catch (ValidationException e) {
            return ResponseEntity.status(HttpStatus.BAD_REQUEST)
                    .body(new ApiResponse<>(
                            null,
                            null,
                            new GenericResponseDTO(e.getMessage(), false)));
        } catch (Exception e) {
            log.error("Error in forgotPassword: {}", e.getMessage(), e);
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR)
                    .body(new ApiResponse<>(
                            null,
                            null,
                            new GenericResponseDTO("Something went wrong!", false)));
        }
    }

    @PostMapping("/forgot-password-by-email")
    public ResponseEntity<GenericResponseDTO> forgotPassword(@RequestParam String email) {
        try {
            GenericResponseDTO genericResponseDTO = userService.generateResetToken(email);
            return ResponseEntity.ok(genericResponseDTO);
        } catch (ValidationException e) {
            GenericResponseDTO genericResponseDTO = GenericResponseDTO.builder().success(Boolean.FALSE).message(e.getMessage()).build();
            return ResponseEntity.ok(genericResponseDTO);
        } catch (Exception exception) {
            GenericResponseDTO genericResponseDTO = GenericResponseDTO.builder().success(Boolean.FALSE).message(exception.getMessage()).build();
            return new ResponseEntity<>(genericResponseDTO, HttpStatus.INTERNAL_SERVER_ERROR);
        }
    }

    @PostMapping("/reset-password")
    public ResponseEntity<GenericResponseDTO> resetPassword(@RequestBody ResetPasswordDTO resetPasswordDTO) {
        try {
            GenericResponseDTO genericResponseDTO = userService.resetPassword1(resetPasswordDTO.getToken(), passwordEncoder.encode(resetPasswordDTO.getNewPassword()));
            return ResponseEntity.ok(genericResponseDTO);
        } catch (ValidationException e) {
            GenericResponseDTO genericResponseDTO = GenericResponseDTO.builder().success(Boolean.FALSE).message(e.getMessage()).build();
            return ResponseEntity.ok(genericResponseDTO);
        } catch (Exception exception) {
            GenericResponseDTO genericResponseDTO = GenericResponseDTO.builder().success(Boolean.FALSE).message(exception.getMessage()).build();
            return new ResponseEntity<>(genericResponseDTO, HttpStatus.INTERNAL_SERVER_ERROR);
        }
    }


    private void doAuthenticate(String email, String password) {
        UsernamePasswordAuthenticationToken authentication = new UsernamePasswordAuthenticationToken(email, password);
        try {
            manager.authenticate(authentication);
        } catch (BadCredentialsException e) {
            throw new BadCredentialsException(" Invalid Username or Password  !!");
        }
    }

    @PostMapping("/refresh-token")
    public LoginResponseDto refreshToken(@RequestBody RefreshTokenRequestDTO refreshTokenRequestDTO) {
        return tokenService.refreshToken(refreshTokenRequestDTO);
    }

    @ExceptionHandler(BadCredentialsException.class)
    public String exceptionHandler() {
        return "Credentials Invalid !!";
    }
}