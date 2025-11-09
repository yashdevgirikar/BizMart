package com.infinitio.wholesale.controller;


import com.infinitio.wholesale.constants.Constants;
import com.infinitio.wholesale.dto.ImageDto;
import com.infinitio.wholesale.dto.response.GenericResponseDTO;
import com.infinitio.wholesale.repository.CategoryRepository;
import com.infinitio.wholesale.repository.ProductRepository;
import com.infinitio.wholesale.service.ImageService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;
import org.yaml.snakeyaml.scanner.Constant;

import java.io.IOException;
import java.util.List;

@RequestMapping("/image")
@RestController
public class ImageController {

    private final ImageService imagesService;


    @Autowired
    ImageController(ImageService imagesService) {
        this.imagesService = imagesService;
    }

    @PostMapping(value = "/upload")
    public ResponseEntity<ImageDto> uploadImage(@RequestParam("imageFile") MultipartFile file, @RequestParam String userId) {
        try {
            return new ResponseEntity<>(this.imagesService.saveImage(file, userId), HttpStatus.ACCEPTED);
        } catch (Exception e) {
            return new ResponseEntity<>(ImageDto.builder()
                    .status(GenericResponseDTO.builder()
                            .success(Boolean.FALSE).message(Constants.SOMETHING_WENT_WRONG).build())
                    .build(), HttpStatus.INTERNAL_SERVER_ERROR);
        }
    }

    @GetMapping("/getImage")
    public ResponseEntity<byte[]> getImage(@RequestParam("imageUUID") String imageUUID) throws IOException {
        byte[] bytes = this.imagesService.getImage(imageUUID);
        if (bytes != null) {
            return ResponseEntity.ok().contentType(MediaType.IMAGE_JPEG).body(bytes);
        }
        return new ResponseEntity<>(null, HttpStatus.OK);
    }

    @PostMapping("/delete-image-by-id")
    public ResponseEntity<GenericResponseDTO> deleteImageById(@RequestParam("imageUUID") String imageUUID) throws IOException {
        GenericResponseDTO genericResponseDTO = this.imagesService.softDeleteImageById(imageUUID);
        if (genericResponseDTO != null) {
            return ResponseEntity.ok().body(genericResponseDTO);
        }
        return new ResponseEntity<>(null, HttpStatus.OK);
    }


    @PostMapping(value = "/upload-multiple-images-category")
    public ResponseEntity<GenericResponseDTO> uploadImageOfCategory(@RequestParam("images") List<MultipartFile> images, @RequestParam String categoryId) {
        try {
            return new ResponseEntity<>(this.imagesService.saveMultipleImagesOfCategory(images, categoryId), HttpStatus.ACCEPTED);
        } catch (Exception e) {
            return new ResponseEntity<>(GenericResponseDTO.builder()
                    .success(Boolean.FALSE)
                    .message(Constants.SOMETHING_WENT_WRONG).build(), HttpStatus.INTERNAL_SERVER_ERROR);
        }
    }


    @PostMapping(value = "/upload-multiple-images-product")
    public ResponseEntity<GenericResponseDTO> uploadImageOfProducts(@RequestParam("images") List<MultipartFile> images, @RequestParam String productId) {
        try {
            return new ResponseEntity<>(this.imagesService.saveMultipleImagesOfProduct(images, productId), HttpStatus.ACCEPTED);
        } catch (Exception e) {
            return new ResponseEntity<>(GenericResponseDTO.builder()
                    .success(Boolean.FALSE)
                    .message(e.getMessage()).build(), HttpStatus.INTERNAL_SERVER_ERROR);
        }
    }

//    @PostMapping(value = "/upload-multiple-images-bank-scheme")
//    public ResponseEntity<GenericResponseDTO> uploadImageOfBankScheme(@RequestParam("images") List<MultipartFile> images, @RequestParam String bankSchemeUUID) {
//        try {
//            return new ResponseEntity<>(this.imagesService.saveBankSchemeImages(images, bankSchemeUUID), HttpStatus.ACCEPTED);
//        } catch (Exception e) {
//            return new ResponseEntity<>(GenericResponseDTO.builder()
//                    .success(Boolean.FALSE)
//                    .message(Constant.SOMETHING_WENT_WRONG).build(), HttpStatus.INTERNAL_SERVER_ERROR);
//        }
//    }

//    @PostMapping(value = "/delete-multiple-photos")
//    public ResponseEntity<GenericResponseDTO> deleteMultipleImages(@RequestBody List<String> images) {
//        try {
//            return new ResponseEntity<>(this.imagesService.deleteMultipleImages(images), HttpStatus.ACCEPTED);
//        } catch (Exception e) {
//            return new ResponseEntity<>(GenericResponseDTO.builder()
//                    .success(Boolean.FALSE)
//                    .message(Constant.SOMETHING_WENT_WRONG).build(), HttpStatus.INTERNAL_SERVER_ERROR);
//        }
//    }


}