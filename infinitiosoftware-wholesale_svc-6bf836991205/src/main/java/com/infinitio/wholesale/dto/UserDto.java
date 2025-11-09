package com.infinitio.wholesale.dto;
import com.infinitio.wholesale.enums.UserRole;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.Date;
import java.util.List;
import java.util.Set;

@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class UserDto {
    private String userId;
    private String userName;
    private String password;
    //   private String schoolUUID;
    private String email;
    private Set<UserRole> roles;
    private String mobileNumber;
    private String firstName;
    private String lastName;
    private Date dob;
    private String gender;
}
