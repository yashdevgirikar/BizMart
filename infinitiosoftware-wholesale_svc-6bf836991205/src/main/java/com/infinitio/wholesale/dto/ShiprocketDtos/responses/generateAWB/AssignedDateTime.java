package com.infinitio.wholesale.dto.ShiprocketDtos.responses.generateAWB;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.Date;

@Builder
@AllArgsConstructor
@NoArgsConstructor
@Data
public class AssignedDateTime {

    private Date date;
    private int timezone_type;
    private String timezone;

}
