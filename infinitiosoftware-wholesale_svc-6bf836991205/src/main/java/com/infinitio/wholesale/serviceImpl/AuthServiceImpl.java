package com.infinitio.wholesale.serviceImpl;

import com.infinitio.wholesale.dto.response.GenericResponseDTO;
import com.infinitio.wholesale.dto.UserDto;
import com.infinitio.wholesale.dto.request.ForgotPasswordRequestDto;
import com.infinitio.wholesale.dto.request.LoginDto;
import com.infinitio.wholesale.dto.response.LoginResponseDto;
import com.infinitio.wholesale.enums.UserRole;
import com.infinitio.wholesale.exception.ValidationException;
import com.infinitio.wholesale.model.Role;
import com.infinitio.wholesale.model.User;
import com.infinitio.wholesale.repository.RoleRepository;
import com.infinitio.wholesale.repository.UserRepository;
import com.infinitio.wholesale.security.UserInfoDetails;
import com.infinitio.wholesale.service.AuthService;
import com.infinitio.wholesale.enums.ActiveInd;
import com.infinitio.wholesale.utility.StaticMethods;
import org.apache.commons.lang3.ObjectUtils;
import org.springframework.context.annotation.Lazy;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.security.core.userdetails.UsernameNotFoundException;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.*;
import java.util.stream.Collectors;

@Service
public class AuthServiceImpl implements AuthService {

    private final UserRepository userRepository;
    private final RoleRepository roleRepository;
    private final PasswordEncoder passwordEncoder;

    public AuthServiceImpl(UserRepository userRepository,
                           RoleRepository roleRepository
            , @Lazy PasswordEncoder passwordEncoder) {
        this.userRepository = userRepository;
        this.roleRepository = roleRepository;
        this.passwordEncoder = passwordEncoder;
    }


    @Override
    public User validateAndLogin(LoginDto login) throws ValidationException {
        if (login.getUserName().isEmpty()) throw new ValidationException("UserName is empty !!");
        if (login.getPassword() == null) throw new ValidationException("Password is empty !!");
        Optional<User> userOp = userRepository.findByUserNameAndActiveInd(login.getUserName(), ActiveInd.A);
        Optional<User> optionalUser = userRepository.findByEmailAndActiveInd(login.getUserName(), ActiveInd.A);
//        if (userOp.isEmpty() && optionalUser.isEmpty() ) throw new ValidationException("User not Found !!");
        return userOp.or(() -> optionalUser).orElseThrow(() -> new ValidationException("User not Found !!"));
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public User signUp(UserDto user) throws ValidationException {
        validateUserDto(user);
        User userEntity = new User();

        if (user.getUserName() != null) {
            var existingUserOp = userRepository.findByUserNameAndActiveInd(user.getUserName(), ActiveInd.A);
            if (existingUserOp.isPresent()) {
                throw new ValidationException("User already exists with the provided credentials.");
            }
        }

        Boolean usernameExist = userRepository.existsByUserNameAndActiveInd(user.getUserName(), ActiveInd.A);
        Boolean emailExist = userRepository.existsByEmailAndActiveInd(user.getEmail(), ActiveInd.A);

        if (usernameExist || emailExist) {
            throw new ValidationException("User already exists with the provided credentials.");
        }


        userEntity.setActiveInd(ActiveInd.A);
        userEntity.setFirstName(user.getFirstName());
        userEntity.setLastName(user.getLastName());
        userEntity.setUserName(user.getUserName());
        userEntity.setDob(user.getDob());
        userEntity.setMobileNumber(user.getMobileNumber());

        userEntity.setPassword(passwordEncoder.encode(user.getPassword()));
        userEntity.setRevpwd(user.getPassword());

        userEntity.setEmail(user.getEmail());

        Collection<Role> roles = new ArrayList<>();
        if (ObjectUtils.isNotEmpty(user.getRoles())) {
            for (UserRole role : user.getRoles()) {
                var roleDb = roleRepository.findByRoleName(role);
                roles.add(roleDb);
            }
        } else {
            var role = roleRepository.findByRoleName(UserRole.BUYER);
            roles.add(role);
        }
        userEntity.setRole(roles);

        return userRepository.saveAndFlush(userEntity);
    }


    @Override
    public LoginResponseDto forgotPassword(ForgotPasswordRequestDto request) throws ValidationException {
        if ((request.getMobileNumber() == null || request.getMobileNumber().isEmpty())
                && request.getDob() == null) {
            throw new ValidationException("Mobile number or DOB must be provided!");
        }
        if (request.getNewPassword() == null || request.getNewPassword().isEmpty()) {
            throw new ValidationException("New password cannot be empty!");
        }

        Optional<User> userOp = userRepository.findByMobileNumberOrDobAndActiveInd(
                request.getMobileNumber(), request.getDob(), ActiveInd.A);

        if (userOp.isEmpty()) {
            throw new ValidationException("User not found");
        }

        User user = userOp.get();

        if (user.getPassword() != null && user.getPassword().equals(request.getNewPassword())) {
            throw new ValidationException("New password cannot be the same as previous password!");
        }

        user.setPassword(passwordEncoder.encode(request.getNewPassword()));
        user.setRevpwd(request.getNewPassword());
        userRepository.save(user);

        return LoginResponseDto.builder()
                .status(GenericResponseDTO.builder()
                        .message("Password has been updated successfully!")
                        .success(Boolean.TRUE)
                        .build())
                .build();
    }

    private void validateUserDto(UserDto user) throws ValidationException {
        // Ensure the password is not null or empty
        if (user.getPassword() == null || user.getPassword().isEmpty())
            throw new ValidationException("Password cannot be null or empty.");
        // Ensure the email is not null or empty
        if (user.getEmail() == null || user.getEmail().isEmpty())
            throw new ValidationException("Email cannot be null or empty.");
        // Ensure the username is not null or empty
        if (user.getUserName() == null || user.getUserName().isEmpty())
            throw new ValidationException("Username cannot be null or empty.");
        // Ensure the first name is not null or empty
        if (user.getFirstName() == null || user.getFirstName().isEmpty())
            throw new ValidationException("First name cannot be null or empty.");
        // Ensure the last name is not null or empty
        if (user.getLastName() == null || user.getLastName().isEmpty())
            throw new ValidationException("Last name cannot be null or empty.");
    }

    @Override
    public UserDetails loadUserByUsername(String username) throws UsernameNotFoundException {
        Optional<User> userByEmailOp = userRepository.findByEmailAndActiveInd(username, ActiveInd.A);
        Optional<User> userByUsernameOp = userRepository.findByUserNameAndActiveInd(username, ActiveInd.A);
//        Optional<User> userByUserMobileNumberOp = userRepository.findByMobileNumber(username, ActiveInd.A);
        User user = userByEmailOp
                .or(() -> userByUsernameOp)
//                .or(() -> userByUserMobileNumberOp)
                .orElseThrow(() -> new UsernameNotFoundException("User not found with username: " + username));

        return UserInfoDetails.build(user);
    }

    @Override
    public UserDto getUserByUsername(String username) {
        Optional<User> userOp = userRepository.findByUserNameAndActiveInd(username, ActiveInd.A);
        if (userOp.isPresent()) {
            User user = userOp.get();
            return UserDto.builder()
                    .userName(user.getUserName())
                    .dob(user.getDob())
                    .userId(user.getUserId())
                    .mobileNumber(user.getMobileNumber())
                    .gender(user.getGender())

                    .firstName(StaticMethods.updateToCapitalLetterFirst(user.getFirstName()))
                    .lastName(StaticMethods.updateToCapitalLetterFirst(user.getLastName()))
                    .roles(user.getRole().stream().map(Role::getRoleName).collect(Collectors.toSet()))
                    .email(user.getEmail())
                    .build();
        }
        return UserDto.builder().userName("").build();
    }
}
