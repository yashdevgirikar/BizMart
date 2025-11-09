package com.infinitio.wholesale.service;


import com.infinitio.wholesale.dto.ImageDto;
import com.infinitio.wholesale.dto.request.MultipleImagesRequestDTO;
import com.infinitio.wholesale.dto.response.GenericResponseDTO;
import org.springframework.web.multipart.MultipartFile;

import java.util.List;

public interface ImageService {

    ImageDto saveImage(MultipartFile file, String userId);

    byte[] getImage(String imageName);

    byte[] compressBytes(byte[] data);

    byte[] decompressBytes(byte[] data);

    GenericResponseDTO softDeleteImageById(String imageUUID);


    GenericResponseDTO saveMultipleImagesOfCategory(List<MultipartFile> images, String categoryId);

    GenericResponseDTO saveMultipleImagesOfProduct(List<MultipartFile> images, String product);

    GenericResponseDTO saveImageOfUserProfile(MultipartFile image, String userId);


//    GenericResponseDTO deleteMultipleImages(List<String> images) throws ValidationException;
}
