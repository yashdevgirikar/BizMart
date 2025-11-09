package com.infinitio.wholesale.dto.request;

import lombok.*;
import org.springframework.web.multipart.MultipartFile;

import java.util.List;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class MultipleImagesRequestDTO {

    private List<MultipartFile> imageList;
    private String categoryID;
    private String productUUID;

}
