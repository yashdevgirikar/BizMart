package com.infinitio.wholesale.serviceImpl;

import com.infinitio.wholesale.dto.AddressDto;
import com.infinitio.wholesale.dto.response.GenericResponseDTO;
import com.infinitio.wholesale.dto.response.AddressResponseDto;
import com.infinitio.wholesale.enums.ActiveInd;
import com.infinitio.wholesale.model.Address;
import com.infinitio.wholesale.model.User;
import com.infinitio.wholesale.repository.AddressRepository;
import com.infinitio.wholesale.repository.UserRepository;
import com.infinitio.wholesale.service.AddressService;
import lombok.RequiredArgsConstructor;
import org.springframework.beans.BeanUtils;
import org.springframework.stereotype.Service;

import java.util.Date;
import java.util.List;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
public class AddressServiceImpl implements AddressService {

    private final AddressRepository addressRepository;
    private final UserRepository userRepository;

    @Override
    public AddressResponseDto createAddress(AddressDto dto) {
        Address address = new Address();
        if (dto.getId() != null) {
            var addressOp = addressRepository.findById(dto.getId());
            if (addressOp.isPresent()) {
                address = addressOp.get();
            } else {
                address.setCreatedBy(dto.getUserId());
                address.setCreatedDate(new Date());
            }
        } else {
            address.setCreatedBy(dto.getUserId());
            address.setCreatedDate(new Date());
        }

        BeanUtils.copyProperties(dto, address);
        address.setLastModifiedBy(dto.getUserId());
        address.setLastModifiedDate(new Date());
        address.setActiveInd(ActiveInd.A);

        if (dto.getUserId() != null) {
            User user = userRepository.findById(dto.getUserId())
                    .orElseThrow(() -> new RuntimeException("User not found"));
            address.setUser(user);
        }

        Address saved = addressRepository.saveAndFlush(address);
        AddressDto response = new AddressDto();
        BeanUtils.copyProperties(saved, response);
        response.setUserId(saved.getUser() != null ? saved.getUser().getUserId() : null);

        return AddressResponseDto.builder()
                .addressDto(response)
                .genericResponseDTO(GenericResponseDTO.builder()
                        .message("SUCCESS")
                        .success(Boolean.TRUE)
                        .build())
                .build();
    }

    @Override
    public AddressResponseDto updateAddress(AddressDto dto) {
        Address address = addressRepository.findById(dto.getId())
                .orElseThrow(() -> new RuntimeException("Address not found"));

        BeanUtils.copyProperties(dto, address, "id", "createdBy", "createdDate");
        address.setLastModifiedBy(dto.getUserId());
        address.setLastModifiedDate(new Date());
        address.setActiveInd(ActiveInd.A);

        if (dto.getUserId() != null) {
            User user = userRepository.findById(dto.getUserId())
                    .orElseThrow(() -> new RuntimeException("User not found"));
            address.setUser(user);
        }

        Address updated = addressRepository.saveAndFlush(address);
        AddressDto response = new AddressDto();
        BeanUtils.copyProperties(updated, response);
        response.setUserId(updated.getUser() != null ? updated.getUser().getUserId() : null);

        return AddressResponseDto.builder()
                .addressDto(response)
                .genericResponseDTO(GenericResponseDTO.builder()
                        .message("UPDATED SUCCESSFULLY")
                        .success(Boolean.TRUE)
                        .build())
                .build();
    }

    @Override
    public AddressResponseDto deleteAddress(AddressDto dto) {
        Address existing = addressRepository.findById(dto.getId())
                .orElseThrow(() -> new RuntimeException("Address not found"));

        existing.setActiveInd(ActiveInd.I);
        existing.setLastModifiedBy(dto.getUserId());
        existing.setLastModifiedDate(new Date());

        addressRepository.saveAndFlush(existing);

        return AddressResponseDto.builder()
                .genericResponseDTO(GenericResponseDTO.builder()
                        .success(Boolean.TRUE)
                        .message("DELETED SUCCESSFULLY")
                        .build())
                .build();
    }

    @Override
    public AddressResponseDto getAddressById(String id) {
        Address address = addressRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Address not found"));

        AddressDto dto = new AddressDto();
        BeanUtils.copyProperties(address, dto);
        dto.setUserId(address.getUser() != null ? address.getUser().getUserId() : null);

        return AddressResponseDto.builder()
                .addressDto(dto)
                .genericResponseDTO(GenericResponseDTO.builder()
                        .success(Boolean.TRUE)
                        .message("FETCHED SUCCESSFULLY")
                        .build())
                .build();
    }

    @Override
    public AddressResponseDto getAddressesByUserId(String userId) {
        List<AddressDto> dtoList = addressRepository.findByUser_UserId(userId).stream()
                .map(address -> {
                    AddressDto dto = new AddressDto();
                    BeanUtils.copyProperties(address, dto);
                    dto.setId(address.getAddressId());
                    dto.setUserId(address.getUser() != null ? address.getUser().getUserId() : null);
                    return dto;
                }).collect(Collectors.toList());

        return AddressResponseDto.builder()
                .addressDtoList(dtoList)
                .genericResponseDTO(GenericResponseDTO.builder()
                        .success(Boolean.TRUE)
                        .message("FETCHED SUCCESSFULLY")
                        .build())
                .build();
    }

    @Override
    public AddressResponseDto getAllAddresses() {
        List<AddressDto> dtoList = addressRepository.findAll().stream()
                .map(address -> {
                    AddressDto dto = new AddressDto();
                    BeanUtils.copyProperties(address, dto);
                    dto.setUserId(address.getUser() != null ? address.getUser().getUserId() : null);
                    return dto;
                }).collect(Collectors.toList());

        return AddressResponseDto.builder()
                .addressDtoList(dtoList)
                .genericResponseDTO(GenericResponseDTO.builder()
                        .success(Boolean.TRUE)
                        .message("FETCHED SUCCESSFULLY")
                        .build())
                .build();
    }
}
