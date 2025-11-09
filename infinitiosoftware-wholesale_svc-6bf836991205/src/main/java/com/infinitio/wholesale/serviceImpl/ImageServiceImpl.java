package com.infinitio.wholesale.serviceImpl;


import com.infinitio.wholesale.constants.Constants;
import com.infinitio.wholesale.dto.ImageDto;
import com.infinitio.wholesale.dto.request.MultipleImagesRequestDTO;
import com.infinitio.wholesale.dto.response.GenericResponseDTO;
import com.infinitio.wholesale.enums.ActiveInd;
import com.infinitio.wholesale.exception.ValidationException;
import com.infinitio.wholesale.model.Category;
import com.infinitio.wholesale.model.Image;
import com.infinitio.wholesale.model.Product;
import com.infinitio.wholesale.model.User;
import com.infinitio.wholesale.repository.CategoryRepository;
import com.infinitio.wholesale.repository.ImageRepository;
import com.infinitio.wholesale.repository.ProductRepository;
import com.infinitio.wholesale.repository.UserRepository;
import com.infinitio.wholesale.service.ImageService;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.stereotype.Service;
import org.springframework.web.multipart.MultipartFile;

import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.util.List;
import java.util.Optional;
import java.util.zip.DataFormatException;
import java.util.zip.Deflater;
import java.util.zip.Inflater;

@Service
public class ImageServiceImpl implements ImageService {
    private static final Logger log = LoggerFactory.getLogger(ImageServiceImpl.class);

    private final ImageRepository imageRepository;
    private final CategoryRepository categoryRepository;
    private final ProductRepository productRepository;
    private final UserRepository userRepository;

    @Autowired
    public ImageServiceImpl(ImageRepository imageRepository, CategoryRepository categoryRepository, ProductRepository productRepository, UserRepository userRepository) {
        this.imageRepository = imageRepository;

        this.categoryRepository = categoryRepository;
        this.productRepository = productRepository;
        this.userRepository = userRepository;
    }


    @Override
    public ImageDto saveImage(MultipartFile file, String userId) {
        try {
            Authentication authentication = SecurityContextHolder.getContext().getAuthentication();
            User user = this.userRepository.findByUserId(userId).orElseThrow(() -> new ValidationException("User not found"));

//            System.out.println("Original Image Byte Size - " + file.getBytes().length);
//            StudentImages img = new ImageModel(file.getOriginalFilename(), file.getContentType(),
//                    compressBytes(file.getBytes()));
            Image savedImage = this.imageRepository.save(Image.builder()
                    .fileName(file.getOriginalFilename())
                    .type(file.getContentType())
                    .createdBy(authentication.getName())
                    .imagePicByte(compressBytes(file.getBytes()))
                    .activeInd(ActiveInd.A)
                    .build());

            user.setImage(savedImage);
            this.userRepository.save(user);

            return ImageDto.builder()
                    .imageUUID(savedImage.getImageID())
//                    .studentImage(decompressBytes(savedImage.getStudentImage()))
                    .fileName(savedImage.getFileName())
                    .status(GenericResponseDTO.builder()
                            .message(Constants.SUCCESS)
                            .success(Boolean.TRUE)
                            .build())
                    .build();
        } catch (Exception exception) {
            return ImageDto.builder()
                    .status(GenericResponseDTO.builder()
                            .message(Constants.SOMETHING_WENT_WRONG)
                            .success(Boolean.FALSE)
                            .build())
                    .build();
        }
    }

    @Override
    public byte[] getImage(String imageUUID) {
        Optional<Image> imagesOp = imageRepository.findById(imageUUID);
        if (imagesOp.isPresent()) {
            Image images = imagesOp.get();
            return decompressBytes(images.getImagePicByte());
//            return ResponseEntity.ok().contentType(MediaType.IMAGE_JPEG).body(profilePicture);
        } else {
            return null;
        }
    }

    @Override
    public byte[] compressBytes(byte[] data) {
        Deflater deflater = new Deflater();
        deflater.setInput(data);
        deflater.finish();

        ByteArrayOutputStream outputStream = new ByteArrayOutputStream(data.length);
        byte[] buffer = new byte[1024];
        while (!deflater.finished()) {
            int count = deflater.deflate(buffer);
            outputStream.write(buffer, 0, count);
        }
        try {
            outputStream.close();
        } catch (IOException e) {
            return null;
        }
        System.out.println("Compressed Image Byte Size - " + outputStream.toByteArray().length);

        return outputStream.toByteArray();
    }

    @Override
    public byte[] decompressBytes(byte[] data) {
        Inflater inflater = new Inflater();
        inflater.setInput(data);
        ByteArrayOutputStream outputStream = new ByteArrayOutputStream(data.length);
        byte[] buffer = new byte[1024];
        try {
            while (!inflater.finished()) {
                int count = inflater.inflate(buffer);
                outputStream.write(buffer, 0, count);
            }
            outputStream.close();
        } catch (IOException | DataFormatException ioe) {
            return null;
        }
        return outputStream.toByteArray();
    }

    /**
     * @param imageUUID
     * @return
     */
    @Override
    public GenericResponseDTO softDeleteImageById(String imageUUID) {
        try {

            Optional<Image> imageOptional = this.imageRepository.findByImageIDAndActiveInd(imageUUID, ActiveInd.A);

            if (imageOptional.isEmpty()) {
                return GenericResponseDTO.builder()
                        .success(Boolean.FALSE)
                        .message("Image Not Found !")
                        .build();
            }
            Image imageEntity = imageOptional.get();

            imageEntity.setActiveInd(ActiveInd.D);
            imageEntity.setComment("Deleted Image of Name : " + imageOptional.get().getFileName());

            this.imageRepository.save(imageEntity);

            return GenericResponseDTO.builder()
                    .message("Image Deleted Successfully")
                    .success(Boolean.TRUE)
                    .build();

        } catch (Exception e) {
            log.info("Exception Occurred in Method deleteImageOfEmployee() , EmployeeId : {}  ,Exception : {} ", imageUUID, e.getLocalizedMessage());
            return GenericResponseDTO.builder()
                    .success(Boolean.FALSE)
                    .message(Constants.SOMETHING_WENT_WRONG)
                    .build();

        }
    }


    public static byte[] decompressByte(byte[] data) {
        Inflater inflater = new Inflater();
        inflater.setInput(data);
        ByteArrayOutputStream outputStream = new ByteArrayOutputStream(data.length);
        byte[] buffer = new byte[1024];
        try {
            while (!inflater.finished()) {
                int count = inflater.inflate(buffer);
                outputStream.write(buffer, 0, count);
            }
            outputStream.close();
        } catch (IOException | DataFormatException ioe) {


            log.info("Exception Occured in Image Service Impl Method : decompressBytes() , while decompressing Image , Exception : {}", ioe.getLocalizedMessage());
            ioe.printStackTrace();
            return null;
        }
        return outputStream.toByteArray();
    }


    @Override
    public GenericResponseDTO saveMultipleImagesOfCategory(List<MultipartFile> images, String categoryId) {


        try {
            Optional<Category> categoryOptional = this.categoryRepository.findByCategoryIdAndActiveInd(categoryId, ActiveInd.A);

            if (categoryOptional.isEmpty()) {
                return GenericResponseDTO.builder()
                        .message(Constants.NO_RECORD_FOUND)
                        .success(Boolean.FALSE)
                        .build();
            }
            for (MultipartFile multipartFile : images) {
                this.saveImageOfCategory(multipartFile, categoryOptional.get());
            }
            return GenericResponseDTO.builder()
                    .success(Boolean.TRUE)
                    .message(Constants.IMAGE_STORED_SUCCESS)
                    .build();

        } catch (Exception e) {
            return GenericResponseDTO.builder()
                    .message(Constants.SOMETHING_WENT_WRONG)
                    .success(Boolean.FALSE)
                    .build();
        }

    }

    @Override
    public GenericResponseDTO saveMultipleImagesOfProduct(List<MultipartFile> images, String productId) {
        try {
            Optional<Product> productOptional = this.productRepository.findByProductIdAndActiveInd(productId, ActiveInd.A);
            if (productOptional.isEmpty()) {
                return GenericResponseDTO.builder()
                        .message(Constants.NO_RECORD_FOUND)
                        .success(Boolean.FALSE)
                        .build();
            }
            for (MultipartFile multipartFile : images) {
                this.saveImageOfProduct(multipartFile, productOptional.get());
            }
            return GenericResponseDTO.builder()
                    .success(Boolean.TRUE)
                    .message(Constants.IMAGE_STORED_SUCCESS)
                    .build();

        } catch (Exception e) {
            log.info("Exception Occurred in saveMultipleImagesOfProduct : {} ", e.getLocalizedMessage());
            return GenericResponseDTO.builder()
                    .message(Constants.SOMETHING_WENT_WRONG)
                    .success(Boolean.FALSE)
                    .build();
        }
    }

    @Override
    public GenericResponseDTO saveImageOfUserProfile(MultipartFile image, String userId) {
        return null;
    }

//    @Override
//    public GenericResponseDTO deleteMultipleImages(List<String> images) throws ValidationException {
//        if (images.isEmpty()) {
//            throw new ValidationException(Constant.SOMETHING_WENT_WRONG);
//        }
//        List<Image> images1 = imageRepository.findAllById(images);
//        if (!images1.isEmpty()) {
//            List<Image> imageList = images1.stream().peek(image -> image.setActiveInd(ActiveInd.I)).toList();
//            imageRepository.saveAll(imageList);
//        }
//
//
//        return GenericResponseDTO.builder()
//                .message(Constant.SUCCESS)
//                .success(Boolean.TRUE)
//                .build();
//    }


    private void saveImageOfProduct(MultipartFile file, Product product) throws IOException {

//        Authentication authentication = SecurityContextHolder.getContext().getAuthentication();
        try {
            this.imageRepository.save(Image.builder()
                    .fileName(file.getOriginalFilename())
                    .type(file.getContentType())
//                    .createdBy(authentication.getName())
                    .imagePicByte(compressBytes(file.getBytes()))
                    .product(product)
//                    .createdBy(authentication.getName())
                    .activeInd(ActiveInd.A)
                    .build());
        } catch (IOException e) {
            throw new RuntimeException(e);
        }
    }

    private void saveImageOfCategory(MultipartFile file, Category category) throws IOException {

//        Authentication authentication = SecurityContextHolder.getContext().getAuthentication();
        try {
            this.imageRepository.save(Image.builder()
                    .fileName(file.getOriginalFilename())
                    .type(file.getContentType())
//                    .createdBy(authentication.getName())
                    .imagePicByte(compressBytes(file.getBytes()))
                    .category(category)
//                    .createdBy(authentication.getName())
                    .activeInd(ActiveInd.A)
                    .build());
        } catch (IOException e) {
            throw new RuntimeException(e);
        }
    }

//    private void saveImageOfBankScheme(MultipartFile file, BankScheme bankScheme) throws IOException {
//
////        Authentication authentication = SecurityContextHolder.getContext().getAuthentication();
//        try {
//            this.imageRepository.save(Image.builder()
//                    .fileName(file.getOriginalFilename())
//                    .type(file.getContentType())
////                    .createdBy(authentication.getName())
//                    .imagePicByte(compressBytes(file.getBytes()))
//                    . (bankScheme)
////                    .createdBy(authentication.getName())
//                    .activeInd(ActiveInd.A)
//                    .build());
//        } catch (IOException e) {
//            throw new RuntimeException(e);
//        }
//    }


}