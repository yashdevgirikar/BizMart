package com.infinitio.wholesale.service;

import com.infinitio.wholesale.dto.AddressDto;
import com.infinitio.wholesale.dto.response.AddressResponseDto;

import java.util.List;

public interface AddressService {
    AddressResponseDto createAddress(AddressDto dto);

    AddressResponseDto deleteAddress(AddressDto dto);

    AddressResponseDto getAddressById(String id);

    AddressResponseDto getAddressesByUserId(String userId);

    AddressResponseDto getAllAddresses();

    AddressResponseDto updateAddress(AddressDto dto);
}
