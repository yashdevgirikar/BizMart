package com.infinitio.wholesale.controller;

import com.infinitio.wholesale.dto.AddressDto;
import com.infinitio.wholesale.dto.response.GenericResponseDTO;
import com.infinitio.wholesale.dto.response.AddressResponseDto;
import com.infinitio.wholesale.service.AddressService;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/address")
public class AddressController {

    private final AddressService addressService;

    public AddressController(AddressService addressService) {
        this.addressService = addressService;
    }

    // Create
    @PostMapping("/save")
    public ResponseEntity<AddressResponseDto> createAddress(@RequestBody AddressDto address) {
        try {
            AddressResponseDto addressResponseDto = addressService.createAddress(address);
            return new ResponseEntity<>(AddressResponseDto.builder()
                    .addressDto(addressResponseDto.getAddressDto())
                    .genericResponseDTO(GenericResponseDTO.builder()
                            .success(Boolean.TRUE)
                            .message("SUCCESS")
                            .build())
                    .build(), HttpStatus.OK);
        } catch (Exception e) {
            return new ResponseEntity<>(AddressResponseDto.builder()
                    .genericResponseDTO(GenericResponseDTO.builder()
                            .success(Boolean.FALSE)
                            .message(e.getMessage())
                            .build())
                    .build(), HttpStatus.INTERNAL_SERVER_ERROR);
        }
    }

    // Delete
    @PostMapping("/delete")
    public ResponseEntity<AddressResponseDto> deleteAddress(@RequestBody AddressDto dto) {
        try {
            addressService.deleteAddress(dto);
            return ResponseEntity.ok(AddressResponseDto.builder()
                    .genericResponseDTO(GenericResponseDTO.builder()
                            .success(Boolean.TRUE)
                            .message("Address deleted successfully")
                            .build())
                    .build());
        } catch (Exception e) {
            return new ResponseEntity<>(AddressResponseDto.builder()
                    .genericResponseDTO(GenericResponseDTO.builder()
                            .success(Boolean.FALSE)
                            .message(e.getMessage())
                            .build())
                    .build(), HttpStatus.INTERNAL_SERVER_ERROR);
        }
    }

    // Get by ID
    @GetMapping("/get/{id}")
    public ResponseEntity<AddressResponseDto> getAddressById(@PathVariable String id) {
        try {
            AddressResponseDto dto = addressService.getAddressById(id);
            return ResponseEntity.ok(AddressResponseDto.builder()
                    .addressDto(dto.getAddressDto())
                    .genericResponseDTO(GenericResponseDTO.builder()
                            .success(Boolean.TRUE)
                            .message("SUCCESS")
                            .build())
                    .build());
        } catch (Exception e) {
            return new ResponseEntity<>(AddressResponseDto.builder()
                    .genericResponseDTO(GenericResponseDTO.builder()
                            .success(Boolean.FALSE)
                            .message(e.getMessage())
                            .build())
                    .build(), HttpStatus.NOT_FOUND);
        }
    }

    // Get by User
    @GetMapping("/getAll/{userId}")
    public ResponseEntity<AddressResponseDto> getAddressesByUser(@PathVariable String userId) {
        try {
            AddressResponseDto list = addressService.getAddressesByUserId(userId);
            return ResponseEntity.ok(AddressResponseDto.builder()
                    .addressDtoList(list.getAddressDtoList())
                    .genericResponseDTO(GenericResponseDTO.builder()
                            .success(Boolean.TRUE)
                            .message("SUCCESS")
                            .build())
                    .build());
        } catch (Exception e) {
            return new ResponseEntity<>(AddressResponseDto.builder()
                    .genericResponseDTO(GenericResponseDTO.builder()
                            .success(Boolean.FALSE)
                            .message(e.getMessage())
                            .build())
                    .build(), HttpStatus.INTERNAL_SERVER_ERROR);
        }
    }

    // Get all
    @GetMapping("/getAll")
    public ResponseEntity<AddressResponseDto> getAllAddresses() {
        try {
            AddressResponseDto list = addressService.getAllAddresses();
            return ResponseEntity.ok(AddressResponseDto.builder()
                    .addressDtoList(list.getAddressDtoList())
                    .genericResponseDTO(GenericResponseDTO.builder()
                            .success(Boolean.TRUE)
                            .message("SUCCESS")
                            .build())
                    .build());
        } catch (Exception e) {
            return new ResponseEntity<>(AddressResponseDto.builder()
                    .genericResponseDTO(GenericResponseDTO.builder()
                            .success(Boolean.FALSE)
                            .message(e.getMessage())
                            .build())
                    .build(), HttpStatus.INTERNAL_SERVER_ERROR);
        }
    }

    // Update
    @PutMapping("/update")
    public ResponseEntity<AddressResponseDto> updateAddress(@RequestBody AddressDto dto) {
        try {
            AddressResponseDto updated = addressService.updateAddress(dto);
            return ResponseEntity.ok(AddressResponseDto.builder()
                    .addressDto(updated.getAddressDto())
                    .genericResponseDTO(GenericResponseDTO.builder()
                            .success(Boolean.TRUE)
                            .message("Address updated successfully")
                            .build())
                    .build());
        } catch (Exception e) {
            return new ResponseEntity<>(AddressResponseDto.builder()
                    .genericResponseDTO(GenericResponseDTO.builder()
                            .success(Boolean.FALSE)
                            .message(e.getMessage())
                            .build())
                    .build(), HttpStatus.INTERNAL_SERVER_ERROR);
        }
    }
}
