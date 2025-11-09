package com.infinitio.wholesale.dto;

import com.infinitio.wholesale.dto.response.GenericResponseDTO;
import lombok.Builder;
import lombok.Data;

@Data
@Builder
public class ImageDto {
    private String imageUUID;
    private byte[] fileData;
    private String type;
    private String fileName;
    private GenericResponseDTO status;
}
