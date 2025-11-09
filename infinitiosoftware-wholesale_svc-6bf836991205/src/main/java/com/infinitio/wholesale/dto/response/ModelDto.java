package com.infinitio.wholesale.dto.response;

import lombok.Builder;
import lombok.Data;

@Data
@Builder
public class ModelDto {
    private String id;
    private String name;
}
