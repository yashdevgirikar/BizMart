package com.infinitio.wholesale.serviceImpl;

import com.infinitio.wholesale.constants.Constants;
import com.infinitio.wholesale.dto.FavouriteDto;
import com.infinitio.wholesale.dto.ImageDto;
import com.infinitio.wholesale.dto.ProductDto;
import com.infinitio.wholesale.dto.request.FavouriteRequestDto;
import com.infinitio.wholesale.dto.response.FavouriteResponseDto;
import com.infinitio.wholesale.dto.response.GenericResponseDTO;
import com.infinitio.wholesale.enums.ActiveInd;
import com.infinitio.wholesale.model.Favourite;
import com.infinitio.wholesale.model.Image;
import com.infinitio.wholesale.model.Product;
import com.infinitio.wholesale.model.User;
import com.infinitio.wholesale.repository.FavouriteRepository;
import com.infinitio.wholesale.repository.ProductRepository;
import com.infinitio.wholesale.repository.UserRepository;
import com.infinitio.wholesale.service.FavouriteService;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Objects;
import java.util.Optional;

@Service
public class FavouriteServiceImpl implements FavouriteService {

    private final FavouriteRepository favouriteRepository;
    private final UserRepository userRepository;
    private final ProductRepository productRepository;

    public FavouriteServiceImpl(FavouriteRepository favouriteRepository, UserRepository userRepository, ProductRepository productRepository) {
        this.favouriteRepository = favouriteRepository;
        this.userRepository = userRepository;
        this.productRepository = productRepository;
    }

    @Override
    public FavouriteResponseDto addFavourite(FavouriteRequestDto requestDto) {
        User user = userRepository.findById(requestDto.getUserId())
                .orElseThrow(() -> new RuntimeException("User not found"));
        Product product = productRepository.findById(requestDto.getProductId())
                .orElseThrow(() -> new RuntimeException("Product not found"));

        Optional<Favourite> favouriteOptional = favouriteRepository.findByUser_UserIdAndProduct_ProductIdAndActiveInd(requestDto.getUserId(),requestDto.getProductId(),ActiveInd.A);


        Favourite favourite;

        favourite = favouriteOptional.orElseGet(() -> Favourite.builder()
                .user(user)
                .product(product)
                .activeInd(ActiveInd.A)
                .build());

        favouriteRepository.save(favourite);

        return FavouriteResponseDto.builder()
                .favouriteDto(toDto(favourite))
                .genericResponseDTO(GenericResponseDTO.builder()
                        .message("Favourite added successfully")
                        .success(Boolean.TRUE)
                        .build())
                .build();
    }

    @Override
    public FavouriteResponseDto removeFavourite(String favouriteId) {
        Favourite favourite = favouriteRepository.findById(favouriteId)
                .orElseThrow(() -> new RuntimeException("Favourite not found"));
        favourite.setActiveInd(ActiveInd.I);
        favouriteRepository.save(favourite);

        return FavouriteResponseDto.builder()
                .favouriteDto(toDto(favourite))
                .genericResponseDTO(GenericResponseDTO.builder()
                        .success(Boolean.TRUE)
                        .message("Removed from favourites")
                        .build())
                .build();
    }

    @Override
    public FavouriteResponseDto getFavouritesByUser(String userId) {
        List<Favourite> favourites = favouriteRepository.findByUser_UserIdAndActiveInd(userId, ActiveInd.A);

        if (favourites.isEmpty()) {
            return FavouriteResponseDto.builder()
                    .favouriteDtoList(favourites.stream().map(this::toDto).toList())
                    .genericResponseDTO(GenericResponseDTO.builder()
                            .success(Boolean.TRUE)
                            .message(Constants.NO_RECORD_FOUND)
                            .build())
                    .build();
        }

        return FavouriteResponseDto.builder()
                .favouriteDtoList(favourites.stream().map(this::toDto).toList())
                .genericResponseDTO(GenericResponseDTO.builder()
                        .success(Boolean.TRUE)
                        .message("Fetched favourites...")
                        .build())
                .build();
    }

    private FavouriteDto toDto(Favourite favourite) {
        return FavouriteDto.builder()
                .favouriteId(favourite.getFavouriteId())
                .userId(favourite.getUser().getUserId())
                .productDto(mapToImageDto(favourite.getProduct()))
                .build();
    }

    private ProductDto mapToImageDto(Product product) {
        if (product == null) {
            return null;
        }

        ProductDto productDto = ProductDto.builder()
                .id(product.getProductId())
                .name(product.getName())
                .sellingPrice(product.getSellingPrice())
                .MRP(product.getMrp())
                .moq(product.getMoq())
                .rating(product.getRating())
                .build();

        if (!Objects.isNull(product.getProductImages())) {
            for (Image image : product.getProductImages()) {
                if (image.getActiveInd().equals(ActiveInd.A)) {
                    productDto.setImageDto(ImageDto.builder()
                            .fileName(image.getFileName())
                            .fileData(ImageServiceImpl.decompressByte(image.getImagePicByte()))
                            .type(image.getType())
                            .build());
                    break;
                }
            }
        }

        return productDto;
    }
}

