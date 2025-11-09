package com.infinitio.wholesale.dto.request;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.Arrays;
import java.util.Date;
import java.util.List;
import java.util.Set;

@Builder
@Data
@NoArgsConstructor
@AllArgsConstructor
public class UserRequestDto {
    private String studentUUID;
    private String schoolUUID;
    private String userUUID;
    private String middleName;
    private String firstName;
    private String lastName;
    private String userName;
    private String mobileNumber;
    private String alternateMobileNumber;
    private String email;
    private Date dob;
    private String occupation;

    private boolean sameAsResidentialAddress;


    private String permanentStreet1;
    private String permanentStreet2;
    private String permanentCity;
    private String permanentState;
    private String permanentCountry;

    private String permanentDistrict;
    private String permanentLandmark;

    private int permanentPinCode;


    private Set<String> roles;
    private char[] password;

    public void clearPassword(){
        if(password != null) Arrays.fill(password,'\0');
    }
}
