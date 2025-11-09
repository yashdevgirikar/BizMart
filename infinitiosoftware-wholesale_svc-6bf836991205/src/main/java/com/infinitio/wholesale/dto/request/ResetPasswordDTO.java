package com.infinitio.wholesale.dto.request;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.Date;

@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class ResetPasswordDTO {
    private String id;
private String newPassword;
    private String token;
    private String userId; // Reference to User table
    private Date timestamp;
    private boolean status; // false by default

}
