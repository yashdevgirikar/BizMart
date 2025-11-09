package com.infinitio.wholesale.serviceImpl;


import com.infinitio.wholesale.dto.UserDto;
import com.infinitio.wholesale.dto.request.UserRequestDto;
import com.infinitio.wholesale.dto.response.GenericResponseDTO;
import com.infinitio.wholesale.dto.response.UserResponseDto;
import com.infinitio.wholesale.enums.ActiveInd;
import com.infinitio.wholesale.exception.ValidationException;
import com.infinitio.wholesale.model.PasswordResetToken;
import com.infinitio.wholesale.model.User;
import com.infinitio.wholesale.repository.PasswordResetTokenRepository;
import com.infinitio.wholesale.repository.RoleRepository;
import com.infinitio.wholesale.repository.UserRepository;
import com.infinitio.wholesale.service.UserService;
import jakarta.mail.MessagingException;
import jakarta.mail.internet.InternetHeaders;
import jakarta.mail.internet.MimeMessage;
import jakarta.transaction.Transactional;
import lombok.RequiredArgsConstructor;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.mail.MailException;
import org.springframework.mail.javamail.JavaMailSender;
import org.springframework.mail.javamail.MimeMessageHelper;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;

import java.util.Date;
import java.util.UUID;

@Service
@RequiredArgsConstructor
public class UserServiceImpl implements UserService {

    private final UserRepository userRepository;
    private final RoleRepository roleRepository;
    private final PasswordEncoder passwordEncoder;

    private final JavaMailSender javaMailSender;
    private final PasswordResetTokenRepository tokenRepository;

    private static final Logger logger = LoggerFactory.getLogger(UserServiceImpl.class);

    @Transactional
    public GenericResponseDTO generateResetToken(String email) throws Exception {
        User user = userRepository.findByEmailAndActiveInd(email, ActiveInd.A)
                .orElseThrow(() -> new ValidationException("User Not Found"));


        String token = UUID.randomUUID().toString();

        PasswordResetToken resetToken = new PasswordResetToken();
        resetToken.setToken(token);
        resetToken.setUserId(user.getUserId());
        resetToken.setTimestamp(new Date());
        resetToken.setStatus(false);

        tokenRepository.save(resetToken);

//        String resetLink = "http://localhost:4200/#/reset-password?token=" + token;
        String resetLink = "https://app.starlyte.in/#/reset-password?token=" + token;

//        emailService.sendEmail(email, "Reset Your Password",
//                "Click here to reset your password: " + resetLink);

        MimeMessage message = javaMailSender.createMimeMessage();
        MimeMessageHelper helper;
        try {
            InternetHeaders headers = new InternetHeaders();
            headers.addHeader("Content-type", "text/html; charset=UTF-8");
            helper = new MimeMessageHelper(message, true);
            helper.setFrom("Starlyte");
            helper.setTo(email);
            helper.setSubject("OTP Verification Code for Your Account");
            helper.setText(buildHtmlOtpEmailText(resetLink), true);  // Set true for HTML content
            javaMailSender.send(message);
            logger.info("Email Sent Successfully to {}", email);
        } catch (MessagingException e) {
            logger.info("Failed to send email. Please try again later.");
//            return GenericResponseDTO.builder().success(Boolean.FALSE).message(Constant.SOMETHING_WENT_WRONG).build();
        } catch (MailException e) {
            logger.info("Unable to send email. Please check the email address and try again..");
//            return GenericResponseDTO.builder().success(Boolean.FALSE).message("The email address entered is not valid. Please check and try again").build();
        }
        return GenericResponseDTO.builder().success(Boolean.TRUE).message("Succcess").build();
    }


    @Override
    public UserResponseDto validateUserAndSave(UserRequestDto userRequestDto) throws ValidationException, ValidationException {
        return null;
    }

    @Override
    public UserDto getUserByUsername(String username) {
        return null;
    }

    @Transactional
    public GenericResponseDTO resetPassword1(String token, String newPassword) throws Exception {
        PasswordResetToken resetToken = tokenRepository.findByToken(token)
                .orElseThrow(() -> new ValidationException("Invalid token"));

//        if (resetToken.getStatus() || resetToken.getTimestamp().isBefore(LocalDateTime.now().minusHours(1))) {
//            throw new Exception("Token is invalid or expired");
//        }

        User user = userRepository.findById(resetToken.getUserId())
                .orElseThrow(() -> new Exception("User not found"));

        user.setPassword(newPassword);
        userRepository.save(user);

        resetToken.setStatus(true); // Mark token as used
        resetToken.setToken(null);
        resetToken.setTimestamp(null);
        tokenRepository.save(resetToken);
        return GenericResponseDTO.builder().success(Boolean.TRUE).message("Success").build();
    }

    private String buildHtmlOtpEmailText(String link) {

        return
                "<html>" +
                        "<body style='font-family: Arial, sans-serif; background-color: #f9f9f9; margin: 0; padding: 0;'>" +
                        "<table align='center' width='100%' cellpadding='0' cellspacing='0' style='max-width: 600px; background-color: #ffffff; margin: 20px auto; border-radius: 8px; box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);'>" +
                        "<tr>" +
                        "<td style='padding: 20px; text-align: center; border-bottom: 1px solid #dddddd;'>" +
                        "<img src='https://infinitiosoftware.com/wp-content/uploads/2023/03/cropped-Infinitio-Logo-CC.png' alt='Infinitio Logo' width='150' style='margin-bottom: 10px;' />" +
                        "<h2 style='color: #333;'>Reset Your Password</h2>" +
                        "</td>" +
                        "</tr>" +
                        "<tr>" +
                        "<td style='padding: 20px;'>" +
                        "<p style='color: #555; font-size: 16px;'>Dear User,</p>" +
                        "<p style='color: #555; font-size: 14px; line-height: 1.6;'>We received a request to reset your password for your Starlyte account. To reset your password, please click the button below:</p>" +
                        "<div style='text-align: center; margin: 20px 0;'>" +
                        "<a href='" + link + "' style='background-color: #007bff; color: #ffffff; text-decoration: none; padding: 10px 20px; font-size: 16px; border-radius: 6px; display: inline-block;'>Reset Password</a>" +
                        "</div>" +
                        "<p style='color: #555; font-size: 14px; line-height: 1.6;'>If the button above doesn't work, you can copy and paste the following link into your browser:</p>" +
                        "<p style='color: #007bff; font-size: 14px; word-break: break-word;'>" + link + "</p>" +
                        "<p style='color: #555; font-size: 14px;'>This link is valid for 30 minutes. If you did not request this, please ignore this email.</p>" +
                        "</td>" +
                        "</tr>" +
                        "<tr>" +
                        "<td style='padding: 20px; text-align: center; border-top: 1px solid #dddddd;'>" +
                        "<p style='color: #aaa; font-size: 12px;'>Best regards,</p>" +
                        "<p style='color: #555; font-size: 14px;'><strong>Starlyte Team</strong></p>" +
                        "<p style='color: #aaa; font-size: 12px;'>© " + java.time.Year.now() + " Infinitio. All rights reserved.</p>" +
                        "</td>" +
                        "</tr>" +
                        "</table>" +
                        "</body>" +
                        "</html>";

    }


}
