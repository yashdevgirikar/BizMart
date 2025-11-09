package com.infinitio.wholesale.dto;

import com.infinitio.wholesale.enums.ActiveInd;
import lombok.Data;

@Data
public class AddressDto {
    private String id;
    private String name;
    private String contactInfo;
    private String building;
    private String locality;
    private String city;
    private String state;
    private String country;
    private String pincode;
    private String userId;
    private String comment;
    private ActiveInd activeInd;
}
