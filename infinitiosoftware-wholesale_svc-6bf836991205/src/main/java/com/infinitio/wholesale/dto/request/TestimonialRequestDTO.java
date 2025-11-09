package com.infinitio.wholesale.dto.request;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@AllArgsConstructor
@NoArgsConstructor
@Data
@Builder
public class TestimonialRequestDTO {

    private String personName;
    private String testimonialDescription;
    private String personDesignation;
    private String rating;
    private String imageUUID;


}
