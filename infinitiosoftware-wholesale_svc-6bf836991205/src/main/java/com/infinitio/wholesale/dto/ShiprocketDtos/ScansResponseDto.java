package com.infinitio.wholesale.dto.ShiprocketDtos;

import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.Date;

@Builder
@AllArgsConstructor
@NoArgsConstructor
@Data
public class ScansResponseDto {

    public Date date;
    public String status;
    public String activity;
    public String location;

    @JsonProperty("sr-status")
    private String srStatus;

    @JsonProperty("sr-status-label")
    private String srStatusLabel;
}
