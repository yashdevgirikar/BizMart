package com.infinitio.wholesale.dto;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Size;
import lombok.*;

import java.util.List;

@Data
@Builder
@AllArgsConstructor
@NoArgsConstructor
public class CategoryDto {
    private String id;

    @NotBlank
    @Size(max = 150)
    private String name;

    @Size(max = 500)
    private String imageUrl;

    private String parentId;

    @Size(max = 50)
    private String hsnCode;

    private String userId;

    private String categoryId;

    private List<ImageDto> imageDtoList;
}
